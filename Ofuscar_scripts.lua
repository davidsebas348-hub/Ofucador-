-- ============================
-- GUI OFUSCADOR FUNCIONAL + COPIAR
-- ============================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Crear GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CodeObfuscatorGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Fondo
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 600, 0, 300)
frame.Position = UDim2.new(0.5, -300, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(35,35,35)
frame.Parent = screenGui

-- TextBox Código
local codeBox = Instance.new("TextBox")
codeBox.Size = UDim2.new(0,580,0,120)
codeBox.Position = UDim2.new(0,10,0,10)
codeBox.PlaceholderText = "Pega tu código aquí..."
codeBox.MultiLine = true
codeBox.ClearTextOnFocus = false
codeBox.TextWrapped = true
codeBox.TextYAlignment = Enum.TextYAlignment.Top
codeBox.BackgroundColor3 = Color3.fromRGB(50,50,50)
codeBox.TextColor3 = Color3.new(1,1,1)
codeBox.Parent = frame

-- TextBox Cantidad
local amountBox = Instance.new("TextBox")
amountBox.Size = UDim2.new(0,100,0,30)
amountBox.Position = UDim2.new(0,10,0,140)
amountBox.Text = "3"
amountBox.ClearTextOnFocus = false
amountBox.BackgroundColor3 = Color3.fromRGB(50,50,50)
amountBox.TextColor3 = Color3.new(1,1,1)
amountBox.Parent = frame

-- Botón
local button = Instance.new("TextButton")
button.Size = UDim2.new(0,120,0,30)
button.Position = UDim2.new(0,120,0,140)
button.Text = "Ofuscar"
button.BackgroundColor3 = Color3.fromRGB(70,70,70)
button.TextColor3 = Color3.new(1,1,1)
button.Parent = frame

-- Output
local outputBox = Instance.new("TextBox")
outputBox.Size = UDim2.new(0,580,0,100)
outputBox.Position = UDim2.new(0,10,0,180)
outputBox.MultiLine = true
outputBox.TextWrapped = true
outputBox.TextYAlignment = Enum.TextYAlignment.Top
outputBox.ClearTextOnFocus = false
outputBox.BackgroundColor3 = Color3.fromRGB(25,25,25)
outputBox.TextColor3 = Color3.new(0,1,0)
outputBox.Parent = frame

-- Convertir texto a tabla ASCII
local function toTable(str)
    local t = {}
    for i=1,#str do
        t[#t+1] = string.byte(str:sub(i,i))
    end
    return t
end

-- Generar código ofuscado
local function obfuscate(code, amount)
    amount = tonumber(amount) or 3 -- ahora puede ser cualquier número
    if amount < 1 then amount = 1 end -- asegurar al menos 1

    local tables = {}
    local realIndex = math.random(1, amount)

    for i=1,amount do
        local content = ""
        if i == realIndex then
            content = code
        else
            for j=1,#code do
                content = content .. string.char(math.random(32,126))
            end
        end
        tables[i] = toTable(content)
    end

    local result = ""
    result = result .. "local _={" 

    for i=1,amount do
        result = result .. "{"
        for j=1,#tables[i] do
            result = result .. tables[i][j]
            if j < #tables[i] then
                result = result .. ","
            end
        end
        result = result .. "}"
        if i < amount then
            result = result .. ","
        end
    end

    result = result .. "}\n"

    result = result .. [[
local function d(t)
local s=""
for i=1,#t do
s=s..string.char(t[i])
end
return s
end
]]

    result = result .. "loadstring(d(_["..realIndex.."]))()"

    return result
end

-- Botón evento
button.MouseButton1Click:Connect(function()
    local code = codeBox.Text
    local amount = amountBox.Text
    local obf = obfuscate(code, amount)
    outputBox.Text = obf

    -- Copiar automáticamente al portapapeles (Studio/Delta)
    if setclipboard then
        setclipboard(obf)
    end
end)
