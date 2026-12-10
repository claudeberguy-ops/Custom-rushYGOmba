-- Wake Up Centur-Ion! (Rush Duel custom)
local s,id=GetID()
local SET_CENTURION=0x19b
function s.initial_effect(c)
    local e=Effect.CreateEffect(c)
    e:SetCategory(CATEGORY_SPECIAL_SUMMON)
    e:SetType(EFFECT_TYPE_ACTIVATE)
    e:SetCode(EVENT_FREE_CHAIN)
    e:SetCost(s.cost)
    e:SetTarget(s.target)
    e:SetOperation(s.activate)
    c:RegisterEffect(e)
end
function s.in_gy(c,tp)
    return c:IsLocation(LOCATION_GRAVE) and c:IsControler(tp)
end
function s.cost(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then return Duel.IsPlayerCanDiscardDeckAsCost(tp,3) end
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then return Duel.GetLocationCount(tp,LOCATION_MZONE)>0 end
    Duel.SetPossibleOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_GRAVE)
end
function s.spfilter(c,e,tp)
    return s.in_gy(c,tp) and c:IsSetCard(SET_CENTURION) and c:IsMonster()
        and c:IsCanBeSpecialSummoned(e,0,tp,false,false)
end
function s.activate(e,tp)
    if not Duel.IsPlayerCanDiscardDeckAsCost(tp,3) then return end
    -- Rush Duel pays its requirement when the effect resolves.
    if Duel.DiscardDeck(tp,3,REASON_COST)~=3 then return end
    local g=Duel.GetOperatedGroup():Filter(s.spfilter,nil,e,tp)
    if Duel.GetLocationCount(tp,LOCATION_MZONE)<=0 or #g==0 then return end
    Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
    local tc=g:Select(tp,1,1,nil):GetFirst()
    if not tc then return end
    if not Duel.SpecialSummonStep(tc,0,tp,tp,false,false,POS_FACEUP) then
        Duel.SpecialSummonComplete()
        return
    end
    for _,kind in ipairs({EFFECT_SET_ATTACK_FINAL,EFFECT_SET_DEFENSE_FINAL}) do
        local e1=Effect.CreateEffect(e:GetHandler())
        e1:SetType(EFFECT_TYPE_SINGLE)
        e1:SetCode(kind)
        e1:SetValue(0)
        e1:SetReset(RESET_EVENT|RESETS_STANDARD)
        tc:RegisterEffect(e1)
    end
    Duel.SpecialSummonComplete()
end
