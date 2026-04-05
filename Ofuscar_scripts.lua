-- ============================
-- GUI OFUSCADOR FUNCIONAL + COPIAR PARTES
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
frame.Size = UDim2.new(0, 600, 0, 350)
frame.Position = UDim2.new(0.5, -300, 0.5, -175)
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

-- TextBox Divisiones
local copyPartsBox = Instance.new("TextBox")
copyPartsBox.Size = UDim2.new(0,100,0,30)
copyPartsBox.Position = UDim2.new(0,120,0,140)
copyPartsBox.Text = "1"
copyPartsBox.ClearTextOnFocus = false
copyPartsBox.BackgroundColor3 = Color3.fromRGB(50,50,50)
copyPartsBox.TextColor3 = Color3.new(1,1,1)
copyPartsBox.PlaceholderText = "Divisiones"
copyPartsBox.Parent = frame

-- Botón
local button = Instance.new("TextButton")
button.Size = UDim2.new(0,120,0,30)
button.Position = UDim2.new(0,230,0,140)
button.Text = "Ofuscar"
button.BackgroundColor3 = Color3.fromRGB(70,70,70)
button.TextColor3 = Color3.new(1,1,1)
button.Parent = frame

-- Output
local outputBox = Instance.new("TextBox")
outputBox.Size = UDim2.new(0,580,0,140)
outputBox.Position = UDim2.new(0,10,0,180)
outputBox.MultiLine = true
outputBox.TextWrapped = true
outputBox.TextYAlignment = Enum.TextYAlignment.Top
outputBox.ClearTextOnFocus = false
outputBox.BackgroundColor3 = Color3.fromRGB(25,25,25)
outputBox.TextColor3 = Color3.new(0,1,0)
outputBox.Parent = frame

-- Funciones
local function toTable(str)
    local t = {}
    for i = 1, #str do
        t[#t+1] = string.byte(str:sub(i,i))
    end
    return t
end

local function obfuscate(code, amount)
    amount = tonumber(amount) or 3
    if amount < 1 then amount = 1 end

    local tables = {}
    local realIndex = math.random(1, amount)

    for i = 1, amount do
        local content = ""
        if i == realIndex then
            content = code
        else
            for j = 1, #code do
                content = content .. string.char(math.random(32,126))
            end
        end
        tables[i] = toTable(content)
    end

    local result = "local _={"
    for i = 1, amount do
        result = result .. "{"
        for j = 1, #tables[i] do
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

local function splitText(text, parts)
    local t = {}
    local len = #text
    local partSize = math.floor(len / parts)
    local startIndex = 1

    for i = 1, parts do
        local endIndex = (i == parts) and len or (startIndex + partSize - 1)
        t[i] = text:sub(startIndex, endIndex)
        startIndex = endIndex + 1
    end

    return t
end

-- Selector de partes
local function createPartSelector(parts)
    local oldGui = LocalPlayer.PlayerGui:FindFirstChild("PartSelectorGUI")
    if oldGui then
        oldGui:Destroy()
    end

    local selectorGui = Instance.new("ScreenGui")
    selectorGui.Name = "PartSelectorGUI"
    selectorGui.ResetOnSpawn = false
    selectorGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(0, 420, 0, 260)
    bg.Position = UDim2.new(0.5, -210, 0.5, -130)
    bg.BackgroundColor3 = Color3.fromRGB(30,30,30)
    bg.Parent = selectorGui

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1,0,0,35)
    title.Text = "Selecciona la parte"
    title.BackgroundColor3 = Color3.fromRGB(40,40,40)
    title.TextColor3 = Color3.new(1,1,1)
    title.Parent = bg

    local container = Instance.new("Frame")
    container.Size = UDim2.new(1,-10,1,-45)
    container.Position = UDim2.new(0,5,0,40)
    container.BackgroundTransparency = 1
    container.Parent = bg

    local grid = Instance.new("UIGridLayout")
    grid.CellSize = UDim2.new(0,70,0,40)
    grid.CellPadding = UDim2.new(0,5,0,5)
    grid.FillDirectionMaxCells = 5
    grid.Parent = container

    for i, part in ipairs(parts) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0,70,0,40)
        btn.Text = tostring(i)
        btn.BackgroundColor3 = Color3.fromRGB(60,60,60)
        btn.TextColor3 = Color3.new(1,1,1)
        btn.Parent = container

        btn.MouseButton1Click:Connect(function()
            if setclipboard then
                setclipboard(part)
            end
            outputBox.Text = "Parte "..i.." copiada"
        end)
    end
end

-- Evento del botón
button.MouseButton1Click:Connect(function()
    local code = codeBox.Text
    local amount = tonumber(amountBox.Text) or 3
    local copyParts = tonumber(copyPartsBox.Text) or 1

    local obf = obfuscate(code, amount)
    local parts = splitText(obf, copyParts)

    outputBox.Text = obf

    if copyParts <= 1 then
        if setclipboard then
            setclipboard(obf)
        end
        outputBox.Text = "Código completo copiado"

    elseif copyParts <= 4 then
        for i, part in ipairs(parts) do
            if setclipboard then
                setclipboard(part)
            end
            outputBox.Text = "Parte "..i.." copiada"
            task.wait(0.5)
        end

    else
        createPartSelector(parts)
        outputBox.Text = "Selecciona la parte"
    end
end)
