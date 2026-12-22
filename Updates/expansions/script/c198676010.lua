-- Thunder Dragon Fusion (Rush)
local s,id=GetID()
Duel.LoadScript("thunder_dragon_custom_rush.lua")
local t=ThunderDragonCustomRush
s.listed_series={SET_THUNDER_DRAGON}

function s.initial_effect(c)
	local effect=Fusion.CreateSummonEff({
		handler=c,
		fusfilter=t.card,
		matfilter=Fusion.OnFieldMat(Card.IsAbleToDeck),
		extrafil=s.graveMaterials,
		extraop=Fusion.ShuffleMaterial,
		desc=aux.Stringid(id,0),
	})
	c:RegisterEffect(effect)
end

function s.graveMaterials(e,tp)
	return Duel.GetMatchingGroup(aux.NecroValleyFilter(Fusion.IsMonsterFilter(Card.IsAbleToDeck)),
		tp,LOCATION_GRAVE,0,nil)
end
