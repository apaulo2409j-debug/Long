local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local KEY_URL = "https://raw.githubusercontent.com/apaulo2409j-debug/Key/refs/heads/main/Key.json"
local SAVE_FILE = "JoaoKey_Save.txt"

function lerKeySalva()
    if isfile and isfile(SAVE_FILE) then return readfile(SAVE_FILE) end
    return ""
end

function salvarKey(key)
    if writefile then writefile(SAVE_FILE, key) end
end

function apagarKeySalva()
    if isfile and isfile(SAVE_FILE) then delfile(SAVE_FILE) end
end

function keyAtiva(key)
    local ok, data = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(KEY_URL))
    end)
    return ok and data[key] == true
end

function iniciarScript(key)
    loadstring(game:HttpGet("https://raw.githubusercontent.com/longhihilonghihi-hub/Devs-LongHiHiV4.5.1/refs/heads/main/Main.TxT.Luau"))()

    task.spawn(function()
        while task.wait(20) do
            if not keyAtiva(key) then
                apagarKeySalva()
                LocalPlayer:Kick("JoaoKey: Sua key foi desativada.")
                break
            end
        end
    end)
end

function mostrarUI()
    local gui = Instance.new("ScreenGui", game.CoreGui)
    local frame = Instance.new("Frame", gui)
    frame.Size = UDim2.new(0, 320, 0, 140)
    frame.Position = UDim2.new(0.5, -160, 0.5, -70)
    frame.BackgroundColor3 = Color3.fromRGB(15,15,15)

    local title = Instance.new("TextLabel", frame)
    title.Size = UDim2.new(1, 0, 0, 30)
    title.Text = "JoaoKey System"
    title.TextColor3 = Color3.fromRGB(0, 170, 255)
    title.BackgroundTransparency = 1

    local box = Instance.new("TextBox", frame)
    box.Size = UDim2.new(1, -20, 0, 30)
    box.Position = UDim2.new(0, 10, 0, 50)
    box.PlaceholderText = "XXXX-joaokey-XXXX"

    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(1, -20, 0, 30)
    btn.Position = UDim2.new(0, 10, 0, 90)
    btn.Text = "Entrar"

    btn.MouseButton1Click:Connect(function()
        local keyDigitada = box.Text
        btn.Text = "Validando..."
        if keyAtiva(keyDigitada) then
            salvarKey(keyDigitada)
            gui:Destroy()
            iniciarScript(keyDigitada)
        else
            btn.Text = "Key desativada ou inválida!"
            task.wait(2)
            btn.Text = "Entrar"
        end
    end)
end

-- Lógica principal
local keySalva = lerKeySalva()
if keySalva ~= "" and keyAtiva(keySalva) then
    iniciarScript(keySalva) -- Key salva tá ativa, entra direto
else
    apagarKeySalva() -- Se tinha key salva mas tá desativada, apaga
    mostrarUI() -- Mostra tela pra digitar
end
