--Noble Knight Pellinore (Rush)
local s,id=GetID()
Duel.LoadScript("noble_custom_rush.lua")
local n=NobleCustomRush
s.listed_series={SET_NOBLE_ARMS}
function s.initial_effect(c)
	n.ignition(c,id,{category=CATEGORY_DESTROY,condition=n.armed,targeted=true,target=s.target,operation=s.operation})
end
function s.equipped_to(c,e,knight)
	return n.arms(c) and c:GetEquipTarget()==knight and c:IsCanBeEffectTarget(e)
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
	if chkc then return false end
	local c=e:GetHandler()
	local equips=c:GetEquipGroup()
	if chk==0 then return equips and equips:IsExists(s.equipped_to,1,nil,e,c)
		and Duel.IsExistingTarget(aux.TRUE,tp,0,LOCATION_STZONE,1,nil) end
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
	local targets=Duel.SelectTarget(tp,aux.TRUE,tp,0,LOCATION_STZONE,1,1,nil)
	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
	local arms=equips:FilterSelect(tp,s.equipped_to,1,1,nil,e,c)
	Duel.SetTargetCard(arms)
	targets:Merge(arms)
	Duel.SetOperationInfo(0,CATEGORY_DESTROY,targets,2,0,0)
end
function s.operation(e)
	local targets=Duel.GetTargetCards(e)
	if #targets>0 then Duel.Destroy(targets,REASON_EFFECT) end
end
