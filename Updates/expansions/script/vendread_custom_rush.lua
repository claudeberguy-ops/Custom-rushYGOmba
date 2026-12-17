-- Shared procedures for the custom Vendread Rush cards.
local v={}
VendreadCustomRush=v
v.slayer_code=198672005

function v.monster(c)
	return c:IsMonster() and c:IsSetCard(SET_VENDREAD)
end
function v.ritual(c)
	return v.monster(c) and c:IsType(TYPE_RITUAL)
end
function v.spell(c)
	return c:IsSpell() and c:IsType(TYPE_RITUAL) and c:IsSetCard(SET_VENDREAD)
end
function v.slayer(c)
	return c:IsCode(v.slayer_code,4388680)
end
function v.faceup_ritual(c)
	return c:IsFaceup() and v.ritual(c)
end
function v.faceup_slayer(c)
	return c:IsFaceup() and c:IsMonster() and v.slayer(c)
end
function v.revivable(c,e,tp)
	return v.monster(c) and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP)
end
function v.number_of_open_zones(tp)
	local count=Duel.GetLocationCount(tp,LOCATION_MZONE)
	return Duel.IsPlayerAffectedByEffect(tp,CARD_BLUEEYES_SPIRIT) and math.min(count,1) or count
end
function v.summoned_this_turn(e)
	return e:GetHandler():IsStatus(STATUS_SUMMON_TURN|STATUS_SPSUMMON_TURN)
end
function v.different_names(group)
	return group:GetClassCount(Card.GetCode)==#group
end
function v.become_slayer(c)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_SINGLE)
	e:SetCode(EFFECT_CHANGE_CODE)
	e:SetProperty(EFFECT_FLAG_SINGLE_RANGE)
	e:SetRange(LOCATION_MZONE|LOCATION_GRAVE)
	e:SetValue(v.slayer_code)
	c:RegisterEffect(e)
end
function v.ignition(c,id,info)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_IGNITION)
	e:SetRange(LOCATION_MZONE)
	e:SetCountLimit(1)
	e:SetDescription(aux.Stringid(id,0))
	if info.category then e:SetCategory(info.category) end
	if info.condition then e:SetCondition(info.condition) end
	if info.cost then e:SetCost(info.cost) end
	if info.targeted then e:SetProperty(EFFECT_FLAG_CARD_TARGET) end
	if info.target then e:SetTarget(info.target) end
	e:SetOperation(info.operation)
	c:RegisterEffect(e)
end
function v.trap(c,id,event,info)
	local e=Effect.CreateEffect(c)
	e:SetType(EFFECT_TYPE_ACTIVATE)
	e:SetCode(event)
	e:SetDescription(aux.Stringid(id,0))
	e:SetCategory(info.category)
	e:SetCondition(info.condition)
	e:SetTarget(info.target)
	e:SetOperation(info.operation)
	c:RegisterEffect(e)
	return e
end
function v.choose(tp,group,hint)
	if #group==0 then return nil end
	Duel.Hint(HINT_SELECTMSG,tp,hint)
	return group:Select(tp,1,1,nil):GetFirst()
end
function v.field_count(tp)
	return Duel.GetFieldGroupCountRush(tp,LOCATION_ONFIELD,0)
end
function v.effect_monster(c)
	return c:IsFaceup() and c:IsType(TYPE_EFFECT) and not c:IsMaximumModeSide()
end

function v.ritual_spell(c,id,kind,source,level_check,level_total)
	local from_grave=source==LOCATION_GRAVE
	local function material(mc,e,tp)
		if not mc:IsLocation(source) or not mc:IsControler(tp) or not mc:HasLevel() then return false end
		if from_grave then return mc:IsAbleToDeck() or mc:IsAbleToExtra() end
		return mc:IsAbleToGrave()
	end
	Ritual.AddProc({handler=c,lvtype=kind,desc=aux.Stringid(id,0),location=LOCATION_EXTRA,
		filter=function(rc) return v.ritual(rc) and level_check(rc) end,
		lv=level_total,requirementfunc=Card.GetLevel,
		extrafil=function(e,tp)
			return Duel.GetMatchingGroup(aux.NecroValleyFilter(material),tp,source,0,nil,e,tp)
		end,
		matfilter=material,
		specificmatfilter=function(mc,rc) return from_grave or mc:IsCanBeRitualMaterial(rc) end,
		customoperation=function(mat,e,tp,eg,ep,ev,re,r,rp,tc)
			tc:SetMaterial(mat)
			if from_grave then
				Duel.SendtoDeck(mat,nil,SEQ_DECKBOTTOM,REASON_EFFECT|REASON_MATERIAL|REASON_RITUAL)
				if mat:IsExists(aux.NOT(Card.IsLocation),1,nil,LOCATION_DECK|LOCATION_EXTRA) then return end
			else
				Duel.SendtoGrave(mat,REASON_EFFECT|REASON_MATERIAL|REASON_RITUAL)
				if mat:IsExists(aux.NOT(Card.IsLocation),1,nil,LOCATION_GRAVE) then return end
			end
			Duel.BreakEffect()
			if Duel.SpecialSummon(tc,SUMMON_TYPE_RITUAL,tp,tp,false,true,POS_FACEUP)>0 then tc:CompleteProcedure() end
		end})
end
