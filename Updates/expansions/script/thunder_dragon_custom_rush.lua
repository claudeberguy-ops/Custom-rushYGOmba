Duel.LoadScript("rush_custom_card_helpers.lua")
ThunderDragonCustomRush={}
local t,r=ThunderDragonCustomRush,RushCustomCards
t.dragon={198676004,31786629}
t.dark={198676005,56713174}
t.fusion={198676010,95238394}

function t.card(c)
	return c:IsSetCard(SET_THUNDER_DRAGON)
end

function t.monster(c)
	return c:IsMonster() and t.card(c)
end

function t.search(c,id,names)
	local function legal(tc)
		return tc:IsCode(table.unpack(names)) and tc:IsAbleToHand()
	end
	local function target(e,tp,eg,ep,ev,re,reason,rp,chk)
		if chk==0 then
			return Duel.GetFieldGroupCount(tp,LOCATION_DECK,0)>=4
		end
		Duel.SetPossibleOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK)
	end
	local function operation(e,tp)
		r.excavate(e,tp,4,legal,function(_,p,tc) r.revealAdd(p,tc) end,false,HINTMSG_ATOHAND,true)
	end
	r.ignition(c,id,CATEGORY_TOHAND|CATEGORY_SEARCH,target,operation,r.summoned)
end
