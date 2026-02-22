--[[
    Sincronizador de IP Dinâmico para Discord
    Coloque seu Webhook do Discord abaixo
]]

local webhookURL = "https://discord.com/api/webhooks/1475099259161546844/EYBezdRu6hPeYyEmp0Hs-XkVxflGVU4TR0qlevzs_d7dH10HDtBw3G8fDzMo0lWPhoBu"

addEventHandler("onResourceStart", resourceRoot, function()
    callRemote("https://api.ipify.org?format=json", function(data)
        if data and data.ip then
            local ipCompleto = data.ip .. ":22003"
            fetchRemote(webhookURL, {
                queueName = "discord",
                connectionAttempts = 3,
                connectTimeout = 5000,
                method = "POST",
                headers = {["Content-Type"] = "application/json"},
                postData = toJSON({
                    content = "🚀 **SERVIDOR ONLINE 24/7!**\n📍 IP para Conectar: `connect " .. ipCompleto .. "`"
                }):sub(2, -2) -- Remove os colchetes do JSON
            }, function() end)
        end
    end)
end)