net.Receive("bonus_open", function()

    local frame = vgui.Create("DFrame")
    frame:SetSize(300, 200)
    frame:Center()
    frame:SetTitle("Бонус")
    frame:MakePopup()

    local button = vgui.Create("DButton", frame)
    button:SetSize(200, 40)
    button:SetPos(50, 80)
    button:SetText("Отримати бонус")

    button.DoClick = function()
        local bonus = math.random(1, 2)

        net.Start("bonus_give")
        net.WriteInt(bonus, 8)
        net.SendToServer()

        frame:Close()
    end

end)