-- Centur-Ion Primera (Rush Duel custom)
local s,id=GetID()
local EMETH_RUSH,EMETH_TCG,GARGOYLE_TCG,GARGOYLE_RUSH=190077861,78888899,97698279,190077863
s.listed_series={0x19b}
s.listed_names={EMETH_RUSH,EMETH_TCG,GARGOYLE_TCG,GARGOYLE_RUSH}
function s.initial_effect(c)
    local e=Effect.CreateEffect(c)
    e:SetDescription(aux.Stringid(id,0))
    e:SetCategory(CATEGORY_TOHAND)
    e:SetType(EFFECT_TYPE_IGNITION)
    e:SetRange(LOCATION_MZONE)
    e:SetCountLimit(1)
    e:SetCondition(s.condition)
    e:SetTarget(s.target)
    e:SetOperation(s.activate)
    c:RegisterEffect(e)
end
function s.condition(e,tp)
    local c=e:GetHandler()
    return Duel.GetTurnPlayer()==tp and Duel.GetCurrentPhase()==PHASE_MAIN1
        and (c:IsStatus(STATUS_SUMMON_TURN) or c:IsStatus(STATUS_SPSUMMON_TURN))
end
function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
    if chk==0 then return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=4 end
    Duel.SetPossibleOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK)
end
function s.thfilter(c)
    return c:IsCode(EMETH_RUSH,EMETH_TCG,GARGOYLE_TCG,GARGOYLE_RUSH) and c:IsAbleToHand()
end
function s.activate(e,tp)
    if Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)<4 then return end
    local top=Duel.GetDecktopGroup(tp,4)
    Duel.ConfirmDecktop(tp,4)
    local eligible=top:Filter(s.thfilter,nil)
    if #eligible>0 and Duel.SelectYesNo(tp,aux.Stringid(id,1)) then
        Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_ATOHAND)
        local chosen=eligible:Select(tp,1,1,nil)
        Duel.DisableShuffleCheck()
        Duel.SendtoHand(chosen,tp,REASON_EFFECT)
    end
    Duel.ShuffleDeck(tp)
end
