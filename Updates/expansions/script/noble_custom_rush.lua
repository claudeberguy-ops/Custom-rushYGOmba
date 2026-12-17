-- Common procedures for the Noble Knight Rush expansion.
local n={}
NobleCustomRush=n

function n.knight(c)
	return c:IsMonster() and c:IsSetCard(SET_NOBLE_KNIGHT)
end
function n.arms(c)
	return c:IsSpell() and c:IsType(TYPE_EQUIP) and c:IsSetCard(SET_NOBLE_ARMS)
end
function n.has_arms(c)
	local equips=c:GetEquipGroup()
	return equips and equips:IsExists(n.arms,1,nil)
end
function n.armed(e)
	return n.has_arms(e:GetHandler())
end
function n.equipped_knight(e)
	local c=e:GetHandler():GetEquipTarget()
	return c and n.knight(c) and c or nil
end

function n.ignition(c,id,info)
	local e=Effect.CreateEffect(c)
	e:SetDescription(aux.Stringid(id,0))
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(info.range or LOCATION_MZONE)
	e:SetCountLimit(1)
	if info.category then e:SetCategory(info.category) end
	if info.condition then e:SetCondition(info.condition) end
	if info.cost then e:SetCost(info.cost) end
	if info.target then e:SetTarget(info.target) end
	if info.targeted then e:SetProperty(EFFECT_FLAG_CARD_TARGET) end
	e:SetOperation(info.operation)
	c:RegisterEffect(e)
end

function n.select_target(filter,own,opp,hint,category)
	return function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
		if chkc then
			return ((chkc:IsControler(tp) and chkc:IsLocation(own))
				or (chkc:IsControler(1-tp) and chkc:IsLocation(opp))) and filter(chkc,e,tp)
		end
		if chk==0 then return Duel.IsExistingTarget(filter,tp,own,opp,1,nil,e,tp) end
		Duel.Hint(HINT_SELECTMSG,tp,hint)
		local g=Duel.SelectTarget(tp,filter,tp,own,opp,1,1,nil,e,tp)
		if category then Duel.SetOperationInfo(0,category,g,1,0,0) end
	end
end

function n.arm_from_gy(c,target,tp)
	return n.arms(c) and c:CheckEquipTarget(target) and c:CheckUniqueOnField(tp)
end
function n.equip(tp,arm,target)
	return Duel.GetLocationCount(tp,LOCATION_SZONE)>0 and target:IsFaceup()
		and target:IsLocation(LOCATION_MZONE) and n.arm_from_gy(arm,target,tp) and Duel.Equip(tp,arm,target)
end
function n.equip_effect(c,code,value,count)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_EQUIP)
	e:SetCode(code)
	e:SetCondition(n.equipped_knight)
	e:SetValue(value)
	if count then e:SetCountLimit(count) end
	c:RegisterEffect(e)
end
function n.revive_target(c,e,tp,pos)
	return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 and n.knight(c)
		and c:IsCanBeSpecialSummoned(e,0,tp,false,false,pos or POS_FACEUP)
end

function n.normal_unarmed(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	e:SetRange(LOCATION_MZONE)
	e:SetCondition(function(e) return not n.armed(e) end)
	e:SetCode(EFFECT_ADD_TYPE)
	e:SetValue(TYPE_NORMAL)
	c:RegisterEffect(e)
	local e2=e:Clone()
	e2:SetCode(EFFECT_REMOVE_TYPE)
	e2:SetValue(TYPE_EFFECT)
	c:RegisterEffect(e2)
end

function n.top_three(c,id,category,check,filter,resolve)
	n.normal_unarmed(c)
	n.ignition(c,id,{category=category,condition=n.armed,
		target=function(e,tp,eg,ep,ev,re,r,rp,chk)
			if chk==0 then return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=3 and check(tp) end
			Duel.SetPossibleOperationInfo(0,category,nil,1,tp,LOCATION_DECK)
		end,
		operation=function(e,tp)
			if Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)<3 then return end
			Duel.ConfirmDecktop(tp,3)
			local g=Duel.GetDecktopGroup(tp,3)
			local candidates=g:Filter(filter,nil,e,tp)
			if #candidates==0 or not check(tp) then return end
			Duel.Hint(HINT_SELECTMSG,tp,category==CATEGORY_SPECIAL_SUMMON and HINTMSG_SPSUMMON or HINTMSG_ATOHAND)
			local selected=candidates:Select(tp,1,1,nil):GetFirst()
			Duel.DisableShuffleCheck()
			if resolve(selected,tp)>0 and c:IsFaceup() and c:IsRelateToEffect(e) then
				c:UpdateLevel(1,RESET_EVENT|RESETS_STANDARD,c)
			end
		end})
end

function n.xyz_king(c,id,rank,variable,category,hint,location,filter,follow_up)
	c:EnableReviveLimit()
	Xyz.AddProcedure(c,n.knight,rank,2,nil,nil,variable and Xyz.InfiniteMats or 2)
	n.ignition(c,id,{category=CATEGORY_EQUIP|category,targeted=true,
		cost=function(e,tp,eg,ep,ev,re,r,rp,chk)
			if chk==0 then return c:CheckRemoveOverlayCard(tp,1,REASON_COST) end
			c:RemoveOverlayCard(tp,1,1,REASON_COST)
		end,
		target=function(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
			if chkc then return chkc:IsControler(tp) and chkc:IsLocation(LOCATION_GRAVE) and n.arm_from_gy(chkc,c,tp) end
			if chk==0 then
				return Duel.GetLocationCount(tp,LOCATION_SZONE)>0
					and Duel.IsExistingTarget(n.arm_from_gy,tp,LOCATION_GRAVE,0,1,nil,c,tp)
					and Duel.IsExistingMatchingCard(filter,tp,0,location,1,nil)
			end
			Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_EQUIP)
			local g=Duel.SelectTarget(tp,n.arm_from_gy,tp,LOCATION_GRAVE,0,1,1,nil,c,tp)
			Duel.SetOperationInfo(0,CATEGORY_EQUIP,g,1,0,0)
			Duel.SetOperationInfo(0,category,nil,1,1-tp,location)
		end,
		operation=function(e,tp)
			local arm=Duel.GetFirstTarget()
			if not arm or not arm:IsRelateToEffect(e) or not c:IsRelateToEffect(e)
				or not aux.NecroValleyFilter(n.arm_from_gy)(arm,c,tp) or not n.equip(tp,arm,c) then return end
			local candidates=Duel.GetMatchingGroup(filter,tp,0,location,nil)
			if #candidates==0 then return end
			Duel.BreakEffect()
			Duel.Hint(HINT_SELECTMSG,tp,hint)
			local group=candidates:Select(tp,1,1,nil):AddMaximumCheck()
			Duel.HintSelection(group,true)
			follow_up(group)
		end})
end
