-- Centur-Ion Emeth VI (Rush Duel custom)
local s,id=GetID()
local SET_CENTUR_ION=0x19b
function s.initial_effect(c)
    -- Special Summon from the hand, in face-up Attack Position.
    local e=Effect.CreateEffect(c)
    e:SetType(EFFECT_TYPE_FIELD)
    e:SetCode(EFFECT_SPSUMMON_PROC)
    e:SetProperty(EFFECT_FLAG_UNCOPYABLE|EFFECT_FLAG_SPSUM_PARAM)
    e:SetRange(LOCATION_HAND)
    e:SetTargetRange(POS_FACEUP_ATTACK,0)
    e:SetCondition(s.spcon)
    c:RegisterEffect(e)
end
function s.spfilter(c)
    -- A Centur-Ion monster in the Spell & Trap Zone can be treated as a Trap.
    return c:IsFaceup() and c:IsSetCard(SET_CENTUR_ION) and c:IsOriginalType(TYPE_MONSTER)
end
function s.spcon(e,c)
    if c==nil then return true end
    local tp=c:GetControler()
    return Duel.GetLocationCount(tp,LOCATION_MZONE)>0
        and Duel.IsExistingMatchingCard(s.spfilter,tp,LOCATION_SZONE,0,1,nil)
end
