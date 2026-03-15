util.AddNetworkString("bonus_open")
util.AddNetworkString("bonus_give")

hook.Add("PlayerSay", "OpenBonusMenu", function(ply, text)
    if text == "!bonus" then
        net.Start("bonus_open")
        net.Send(ply)
        return ""
    end
end)

net.Receive("bonus_give", function(len, ply)
    local bonus = net.ReadInt(8)

    if bonus == 1 then
        ply:SetHealth(ply:Health() + 50)
    elseif bonus == 2 then
        ply:SetArmor(ply:Armor() + 100)
    end
end)