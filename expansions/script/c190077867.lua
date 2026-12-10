-- Stand Up Centur-Ion! (Rush Duel custom)
local s,id=GetID()
local SET_CENTURION=0x19b
function s.initial_effect(c)
    local e1=Effect.CreateEffect(c)
    e1:SetType(EFFECT_TYPE_ACTIVATE)
    e1:SetCode(EVENT_FREE_CHAIN)
    c:RegisterEffect(e1)
    local e2=Effect.CreateEffect(c)
    e2:SetType(EFFECT_TYPE_FIELD)
    e2:SetCode(EFFECT_INDESTRUCTABLE_EFFECT)
    e2:SetRange(LOCATION_FZONE)
    e2:SetTargetRange(LOCATION_MZONE,0)
    e2:SetTarget(s.prottg)
    e2:SetValue(s.protval)
    c:RegisterEffect(e2)
end
function s.other(c)
    return c:IsFaceup() and c:IsMonster() and c:IsSetCard(SET_CENTURION)
end
function s.prottg(e,c)
    return c:IsFaceup() and c:IsType(TYPE_SYNCHRO) and c:IsSetCard(SET_CENTURION)
        and Duel.IsExistingMatchingCard(s.other,e:GetHandlerPlayer(),LOCATION_MZONE,0,1,c)
end
function s.protval(e,re,rp)
    return rp==1-e:GetHandlerPlayer()
end
