-- Centur-Ion True Awakening (Rush custom)
local s,id=GetID()
local CENTUR_ION=0x19b
s.listed_series={CENTUR_ION}
function s.initial_effect(c)
  local e=Effect.CreateEffect(c)
  e:SetCategory(CATEGORY_DESTROY)
  e:SetType(EFFECT_TYPE_ACTIVATE)
  e:SetCode(EVENT_CHAINING)
  e:SetCondition(s.con)
  e:SetCost(s.cost)
  e:SetTarget(s.tg)
  e:SetOperation(s.op)
  c:RegisterEffect(e)
end
function s.con(e,tp,eg,ep,ev,re,r,rp)
  if rp==tp or not re then return false end
  return (re:IsActiveType(TYPE_MONSTER) and re:GetHandler():IsType(TYPE_EFFECT))
      or (re:IsActiveType(TYPE_SPELL) and re:IsHasType(EFFECT_TYPE_ACTIVATE))
end
function s.costfilter(c)
  return c:IsFaceup() and c:IsSetCard(CENTUR_ION) and c:IsAbleToGraveAsCost()
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
  if chk==0 then
    return Duel.IsExistingMatchingCard(s.costfilter,tp,LOCATION_ONFIELD,0,1,e:GetHandler())
  end
end
function s.desfilter(c)
  return c:IsDestructable() and (c:IsSpellTrap() or (c:IsFaceup() and c:IsType(TYPE_EFFECT)))
end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk)
  if chk==0 then return Duel.IsExistingMatchingCard(s.desfilter,tp,0,LOCATION_ONFIELD,1,nil) end
  Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD)
end
function s.op(e,tp)
  Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_TOGRAVE)
  local paid=Duel.SelectMatchingCard(tp,s.costfilter,tp,LOCATION_ONFIELD,0,1,1,e:GetHandler())
  if #paid==0 or Duel.SendtoGrave(paid,REASON_COST)==0 then return end
  Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
  local g=Duel.SelectMatchingCard(tp,s.desfilter,tp,0,LOCATION_ONFIELD,1,1,nil)
  if #g>0 then Duel.Destroy(g,REASON_EFFECT) end
end
