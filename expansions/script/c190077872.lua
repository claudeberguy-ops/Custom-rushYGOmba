-- Centur-Ion Phalanx (Rush custom)
local s,id=GetID()
local CENTUR_ION=0x19b
s.listed_series={CENTUR_ION}
function s.initial_effect(c)
  local e=Effect.CreateEffect(c)
  e:SetCategory(CATEGORY_SPECIAL_SUMMON|CATEGORY_ATKCHANGE)
  e:SetType(EFFECT_TYPE_ACTIVATE)
  e:SetCode(EVENT_DESTROYED)
  e:SetProperty(EFFECT_FLAG_DAMAGE_STEP)
  e:SetCondition(s.con)
  e:SetTarget(s.tg)
  e:SetOperation(s.op)
  c:RegisterEffect(e)
end
function s.desfilter(c,tp)
  return c:IsPreviousLocation(LOCATION_MZONE) and c:IsPreviousControler(tp)
      and (c:IsReason(REASON_BATTLE) or (c:IsReason(REASON_EFFECT) and c:IsReasonPlayer(1-tp)))
end
function s.con(e,tp,eg,ep,ev,re,r,rp)
  return eg:IsExists(s.desfilter,1,nil,tp)
end
function s.spfilter(c,e,tp)
  return c:IsSetCard(CENTUR_ION) and c:IsType(TYPE_SYNCHRO)
      and c:IsCanBeSpecialSummoned(e,0,tp,false,false,POS_FACEUP)
end
function s.tg(e,tp,eg,ep,ev,re,r,rp,chk)
  if chk==0 then
    return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
      and Duel.IsExistingMatchingCard(s.spfilter,tp,LOCATION_GRAVE,0,1,nil,e,tp)
  end
  Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.op(e,tp)
  if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 then return end
  Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
  local tc=Duel.SelectMatchingCard(tp,s.spfilter,tp,LOCATION_GRAVE,0,1,1,nil,e,tp):GetFirst()
  if not tc or Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP)==0 or not tc:IsFaceup() then return end
  local e1=Effect.CreateEffect(e:GetHandler())
  e1:SetType(EFFECT_TYPE_SINGLE)
  e1:SetCode(EFFECT_UPDATE_ATTACK)
  e1:SetValue(-1500)
  e1:SetReset(RESET_EVENT|RESETS_STANDARD|RESET_PHASE|PHASE_END)
  tc:RegisterEffect(e1)
end
