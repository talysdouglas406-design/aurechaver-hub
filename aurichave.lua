-- AURICLAVE 🗝️ | Brookhaven RP
-- Chavinho, a chave dourada viva, segue você e guarda habilidades no seu inventário.
-- Tudo roda só no SEU cliente e só afeta o SEU personagem. Sem painel.
-- Habilidades (itens da mochila): Chave Guia, Brilho Dourado, Disparo, Salto Áureo, Marionete.

local Players = game:GetService("Players")
local RS = game:GetService("RunService")
local TS = game:GetService("TweenService")
local lp = Players.LocalPlayer

-- reinício limpo se rodar duas vezes
local genv = (getgenv and getgenv()) or _G
if genv.Auriclave_Off then pcall(genv.Auriclave_Off) end

-- ===== Imagem do Chavinho (PNG embutido) =====
local B64 = [==[
iVBORw0KGgoAAAANSUhEUgAAAFQAAADBCAMAAABmHmcDAAAAkFBMVEXy2VyeYxbbpCb41S3y35barFZwVVFwRyCzn2BUJxuziSbg
fAju48yNcVjOuIg8Hx+5p4hZPkAAAAAwBQSSRwauVwZJGAp2NgjIaQX5uA/3pwrphwbRdwhNKSnwlwn8+M/89G85FA7NhBC4ZAlV
JA2EOwX52CxoKQZXNjP89o/7xhT56G79++366FFnSEf8968xU4w8AAAAMHRSTlP///////////////////////8A////////////
//////////////////////////96hdYRAAAOIklEQVR42tWba3fbKrCGAUm+Jt37lIuEhNBdsm7W//9358VOd5s6TVxb58NhrTZd
VvwUmGHmHUDk+70tTe/+VXI381Wka0PP25eSrwzd8N1kBV8Xeq77yZhiVWi6DfqsMk19XhGqaJ9nMkq6dD1ovfWXORMyMapeDcqD
LG8XIU1yn63ugJ5OO7/3hlFIacomXQeq9n02e9oPhYxspc7rQHcLmDYTnaiMrdeAnk+vpG914mVV18ABqvD0NDRV1J/b2AT5ZKqw
oZU19Zed/RyanvhunAcbBfkyMRN1jYhsueVfRKxPoSe1DUaiweyXaVo8W4aNNJZRxTePQvmrv2Q9ISzwfT+b/CBgLDSxN4/+LlWP
QneEkAAoWg5Dm1H4VBjSAwsCEuwfhSrFa6a1NbJmw9A3jQxVI6qkrDg/P26o84mLuNVGdK03N1SoEEvVhPx8esqlOFelNySStmMj
VUhNQgtePOVSmw3HHNDWSxrWizoUkencJ+eNa38PTblrikYCE5vHEc2kElEiuWqkvDzjfwtVRQHLE4/FR6F443nWBHVIk0pxh2YM
D1/5n6Lrh9B9+rrb9X0+t56VHed7Nnsx6y7xlPNOlnrwQN3ttun5Tui/xfabvyyEtENsjxH8iHferH0hrURHXQQ0sfbmPO9JwLd3
QV8VkH3eL9mSj+PMbIQJkKRdaJSA2VQlI2O+ZFmfkzwnW3UPVG39HsTMd5NKxn5kBv7J5kxercTGy5PRv2J3+9PXUE77vsdCZzZJ
jrIyLBg9TOV2zip0NDSex8qoiiJrNckyQtDXf76AbuoTmFNGgJRoVWVM4s2xVIcMKyms4iSKoqrCk8jGzL9Qefo59FTvHDOwiQFS
hGjNMfFa22xfTFFLW8JwaJ2MHDX2Yc+Z8s+h6RYWmvzEMStZXHy8Fglpq+7F8DCxVaeuqyKKZBTHeho90n4O3QKaT1kMZgX3uZoA
HsXmtqSqwYKq38aa8hDTEGNevbYtiv/5BFpTkvcTJjSSjfo5UxzGJ4dOJlH9s1NYBJHVbMmHwQvTT6EeQTKCkSL1q6ekYs7b5jct
lYbGaD32Wnuh+gSqaEuWxSZVFL4LwymP80Ua8c7OKRdYWWTRWof1n6DnM6CI8D1GT991FN+n41SZ+r3znBTG3y5xHKOn5/OHUM4L
Tt144E+/CbGzEgRQXryPobxKtLfE1oZc/RoJf0L3r984FwnsiTm9UXdw/ujmQ06tHrPkiCEUPj1/AEUcobyWMZzkIyicv/595XDk
62U0plH8kNH6Fnqivc+KPfx78e0HOpT75vaz0o0rMogJJIu70+/QE0XciQ+I66Xrqrkpmk7730XkRtF4GDMjkXA8Dx3+z7hv0H0d
zJ5vNOVKJr4fI8ptbtLBjXaD7bMA4bagpCWICz/+2ws0LbZ+PpBvMtEHvhdsmeNEfKpB0Iq60m1PEGwLhiTxIhAK3twD0PO+eO0h
7Xwf625ghapYNmoritP+E5mxh/thoSAk1AHxNHlBSRCzfbE/O+hpX0Mu6pghMF+oCi7gL15Ma/5HIXJC3m7HzC8bVSPpwlszJpEQ
3ZfS7yTdfluWsSVkmhCbGYvbke4bQ7IF2q7+gw4tTv8iPWA+OwySzJcvL4RZ284j8gtJqVN2TsllL8GOHkoWbCn7dpF7QfiHeS1C
95T43w7iFfrS/XMKXg8VxT+D7YmcCl4yJInKEF9A08mQU5L5took5cUfxp9i4iMD58tYw2lpIC9ekCMwrZXgxZm4NR/GMfQiC0KK
9a0qMvklAr/6RNjgSyKKDMt8BgqCuiWuzDANdzGHXKedQoNbBv3lmBlxSY9/UYYh9JskxpgaXlubtFBvyVs3yFs5HzKdsCra7yX+
dysjqb4s7dLOJAmZvBJUHXsiknXxfplyxTQzSgndTwwZuPu8VLiOTyD0L1h+HQ81qeR/upX8DEMtwSI18+I6Km79/nyjxc4K8XRE
PBV7Xo3Rz1xDfi0bFMR4nrWVhG646VehbvrOpY3bDGoLCXek6qMgvaUcBpsBjZIb6Gb/wm5DXxVfoPj14lBvPk4nJ14NXtZG0W08
TWnGbspHQLWDWmTEXwsB8n5PB4lvaZPkdmNnjyh8I28AHWZkn3jLP0nRgMZ+HkPdvM+m5y1F5oZBNu9TDEPwy0rzNZRkA3xZ1O+/
PiIXxfZdgEHk1wNWtDGx+Bzq6XhCMLX4/uvPj9WMD0XSxt3Pb2/+CYeB9JmNvhj+qfa0JVkb2xgFU/rDmWiwzBqFhG1ZmJ7+0xds
8PLMh/79TXr8LiX5QdsEEVoj3Ibhab/f4w/q814bvwsjzzvU6uTaPrwwlxck0xuz/g6thzhJ/GxuB0+zaw2Gmmlskyqj8HXdMnr5
cB+j6oGMd8ki4Z9Dzzx0VATK0UOb57lfeuSgRJAMtQ+oJB/ntm09D6Iz8ykWiuVfKGmY9ACqCfxsgfhH5dOTks1W7PJMStVVMYq9
/NKWxQ8M6jV747631QnM4qgRQ4pAC0pJiZYUWthAXKOSkJJdnhAEMxdRuyL9uo7a7BEFXRHiqhMI6ldfRzR3GzNYvnVodNiJyyMg
LcqW+q4y8rxF+VHGKHog0jtk4KRyJpl6DxqzFvbQdaKKjolFVRGGH1XoHxa857TeUipQ8Sge5FrsCPGXKdgdqNmGThvVYbgVeK7S
09/U+2elUJ6rggeozMJYIxq5dOlKFAQWPHAPz49td2x4QKCraKuHPkRqqzGfcfXVfucX0Ff0dLAmPHh6RlpvkIfL56HFnrWDdXtI
pIErNNJAkj0JvZR2bEhk6I2Y0JCa/wrBZ6CvJ74FVdAeVT9UkSq2a2zKbk4di034rauFFOq0+b4G9PsWw6ZiW3cdXOyenf6voRBa
Q55NPUFIgBJUfA3olodlQCCHS+hE0awCTTnvmspAWzai6S5bCE9bv6gP7ei/TJnvYrOG4nQlzpNQzjzPhaglJ0gxcVxW1QdR+a+h
Q0uWacpnb3BRVjRue+p5KJRd37c6Nojbogll8nRPU3VAcmHBxfRAYvE36vS09dVl05A2nepqBNl9scLah/OHEapE4hlkFyHWcX5X
uiB/ejFqcBRK9UpQVavObcUp1zhfJ6Ck3B0aRcDetUjvhdLSg6LA6Ls1oXrMW3hp1KwILfXcO+h6B4cOOpDcXx2qUdATsTY0J361
ck+nosi9SOLHitBiKpz18WNNaHGFFitDR8zputCL9QMhV7b+PE0jo+tCYyTUnNDjuj3VwURCsS60IORFiGLlnhaurdtTo/OcYJmu
DR2zYOW1bzQZSbQ6NHcBZfXQtz7U/N9Ax/8nPaVwKQdd1U8r25JYUhGFK0IhzMqqgTpdTfaofU3p8UhRoDW12qdrQCElWxRnWY9C
whqzjj49w0xenhFPJ4aKap3irOCdpOW13uu6bs/V8/J8Tw/s4K6zUHk4HCjiX62ehKYFnS/7R1ng06An3mBtuS1OT0EL7pF8gZWC
YPIq4rXaGFR86lmoN/dg0pepZQKVWhRZ8ySUcxZbayX1s0mzsg5dgVJ9dWXmK0OdFRvipApjd7ujqYWIjFDnZ63PC4WCp9trD4WZ
qrGk+D9rrKguMjKkRKquaeRa2x2CsVJ2u64LqVwJ6u43uIoPs+AKvnTF0Fdag9An1izOZOl5ruKrQujfdCUo1fPYooo2Ia+FKk6r
QCF6L4kP6SQ0bJuuDq0GujK04Y3UhxWHby7QUCbt9aTjfds8AnUlzxV61JqQy/kB2su17R6DupLnCjXxMM/jpeX9siwZ2mNQf5ry
gDpDyShJ4ni4NHdo0+LP8hiU+dNIr9a3iaPG+mdr+8eghGRMXP00TpIgsfGv3HH3bgf4btE7EnH1U2kSsjBQrWWXFmtLHoIOkJLV
GzQiTBGGGTBXZ9rq4+PQtxV1uVwQstidbjlSSp/p6Y+1T6pdoGjroM46p63W3pNQwYxYAskr9gN6nYRHoCSfr3MqZUiWIAqL6A36
/XxpD20ijJm89lQd8iyIqroz9E+3Fe5f+25fCstUHeZ+8iFUuk4+C/XdzoSDHhBKphcCaRl2T0LjwJ/ygxv+FgupD5ADRf0sdGhZ
dggd1J2/t7tQyK4TV+tf2yPQ2d1dctCmoIC6UzR6ndOiALJ+MEizq/WhpNlwEIJTc93vLzaIqP8+FFBIPlydvynltg2E6kr4qRu0
2izzo6HvutOLZco8SgPVGWvfUtWm9/Ldgz19gzaSsJqqg5fYsqGH3W7n94P/CNT8Ci3nA6eeTVBSDF7uzutdkH5s+Bn7EaTteHB3
fpGokKFcix+FjllwTSdVcmQ+0tQ1o1zbw+kkkG89TZJj+Z75MPQ/68uj42n9E2mehjby6G6TuLa9/E1jTPLTOeqo3xz0sv/H6zgy
T+Wo6gf0l+KlxgQ8lKNkifwuRdPUGH70Dpoqirb9a+iWNyKKJEq0WnHEv/c9fUhKngva9tftDm2TSNWm/uqg6649FG/OJn/0WBy5
a82qPp9XgFosqEEnlbyUkc+/H+UOuFVDo8SdmHf15YA7fRqqLgfcL5nvz7N7uyOqwqf3UDi7XIuapqXPc7fdUUZH+dWVR/LVphTT
Vs9ZNg4eBGmEWRWAPrcx405iE9ipn7VOjDvgbtxl+c2zc1omx2OMQJxIClsJGTXqeevXbrvDXTnq0Nw1onqVA+5OuAvABwcOm9U2
EO0Aode6KZVRt852h6rRVbQGw6/repX90+vLEIyVmFVRr3tyls0RKr71Nrq/pyJulwUzKut0Neh3Loc8Q4pS971vfOfbxsq2PfL+
HWHvfuhGhfEIQX7ni+H3vhbOzSy7dV+2dm9jeXLtd83du9H16m/Fuyrk7l/9X/tG46DjMTCjAAAAAElFTkSuQmCC
]==]

local function decode(s)
	local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local map = {}
	for i = 1, #chars do map[chars:byte(i)] = i - 1 end
	s = s:gsub("[^%w%+/]", "")
	local out, i = {}, 1
	while i <= #s do
		local a, b, c, d = map[s:byte(i)], map[s:byte(i + 1)], map[s:byte(i + 2)], map[s:byte(i + 3)]
		local n = bit32.lshift(a, 18) + bit32.lshift(b, 12) + (c and bit32.lshift(c, 6) or 0) + (d or 0)
		out[#out + 1] = string.char(bit32.rshift(n, 16) % 256)
		if c then out[#out + 1] = string.char(bit32.rshift(n, 8) % 256) end
		if d then out[#out + 1] = string.char(n % 256) end
		i += 4
	end
	return table.concat(out)
end

local function loadImage()
	if not (writefile and getcustomasset) then return nil end
	local ok, res = pcall(function()
		local name = "auriclave_chavinho.png"
		writefile(name, decode(B64))
		return getcustomasset(name)
	end)
	return ok and res or nil
end

-- ===== Helpers =====
local function root() local c = lp.Character return c and c:FindFirstChild("HumanoidRootPart") end
local function hum() local c = lp.Character return c and c:FindFirstChildOfClass("Humanoid") end
local GOLD = Color3.fromRGB(255, 200, 60)

local folder = Instance.new("Folder")
folder.Name = "Auriclave"
folder.Parent = workspace

-- ===== Chavinho (criatura que segue você) =====
local core = Instance.new("Part")
core.Name = "Chavinho"
core.Size = Vector3.new(1, 1, 1)
core.Transparency = 1
core.Anchored = true
core.CanCollide = false
core.CanQuery = false
core.CanTouch = false
core.Parent = folder

local bb = Instance.new("BillboardGui")
bb.Adornee = core
bb.Size = UDim2.fromScale(2.6, 5.9)
bb.LightInfluence = 0
bb.Parent = core

local imgAsset = loadImage()
local img
if imgAsset then
	img = Instance.new("ImageLabel")
	img.Image = imgAsset
	img.ResampleMode = Enum.ResamplerMode.Pixelated
else
	img = Instance.new("TextLabel") -- plano B se o executor não tiver getcustomasset
	img.Text = "🗝️"
	img.TextScaled = true
end
img.BackgroundTransparency = 1
img.Size = UDim2.fromScale(1, 1)
img.AnchorPoint = Vector2.new(0.5, 0.5)
img.Position = UDim2.fromScale(0.5, 0.5)
img.Parent = bb

local light = Instance.new("PointLight")
light.Color = GOLD
light.Range = 10
light.Brightness = 1.2
light.Parent = core

local sparks = Instance.new("ParticleEmitter")
sparks.Texture = "rbxasset://textures/particles/sparkles_main.dds"
sparks.Color = ColorSequence.new(GOLD)
sparks.LightEmission = 1
sparks.Rate = 7
sparks.Lifetime = NumberRange.new(0.8, 1.4)
sparks.Speed = NumberRange.new(0.5, 1.5)
sparks.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 0) })
sparks.Parent = core

local function pulse()
	bb.Size = UDim2.fromScale(3.4, 7.6)
	TS:Create(bb, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.fromScale(2.6, 5.9) }):Play()
	light.Brightness = 4
	TS:Create(light, TweenInfo.new(0.5), { Brightness = 1.2 }):Play()
end

-- ===== Habilidades =====
local aura = Instance.new("ParticleEmitter")
aura.Texture = "rbxasset://textures/particles/sparkles_main.dds"
aura.Color = ColorSequence.new(GOLD)
aura.LightEmission = 1
aura.Rate = 25
aura.Lifetime = NumberRange.new(0.7, 1.2)
aura.Speed = NumberRange.new(2, 4)
aura.SpreadAngle = Vector2.new(180, 180)
aura.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0) })
aura.Enabled = false
local auraLight = Instance.new("PointLight")
auraLight.Color = GOLD
auraLight.Range = 18
auraLight.Brightness = 0
local function attachAura()
	local r = root()
	if r then aura.Parent = r auraLight.Parent = r end
end

local puppets = {}
local function clearPuppets()
	for _, p in ipairs(puppets) do p:Destroy() end
	puppets = {}
end
local function addPuppet()
	local c = lp.Character
	if not c then return end
	local ok = pcall(function() c.Archivable = true end)
	local clone = ok and c:Clone()
	if not clone then return end
	for _, d in ipairs(clone:GetDescendants()) do
		if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Humanoid") or d:IsA("Tool") then
			d:Destroy()
		end
	end
	for _, d in ipairs(clone:GetDescendants()) do
		if d:IsA("BasePart") then
			d.Anchored = true
			d.CanCollide = false
			d.CanQuery = false
			d.CanTouch = false
			d.Color = GOLD
			d.Material = Enum.Material.Neon
			d.Transparency = math.clamp(d.Transparency, 0, 0.6) + 0.15
		elseif d:IsA("Decal") then
			d.Transparency = 0.4
		end
	end
	clone.Name = "Marionete"
	clone.Parent = folder
	puppets[#puppets + 1] = clone
end

local FORMATION = { Vector3.new(-4, 0, 4), Vector3.new(4, 0, 4), Vector3.new(0, 0, 7) }

local tools = {}
local function newTool(name, tip, fn)
	local t = Instance.new("Tool")
	t.Name = name
	t.ToolTip = tip
	t.RequiresHandle = false
	t.CanBeDropped = false
	t.Activated:Connect(function()
		pulse()
		fn()
	end)
	tools[#tools + 1] = t
	return t
end

local mouse = lp:GetMouse()
local abilities = {
	{ "🗝️ Chave Guia", "Toque no chão pra se teleportar até lá", function()
		local r = root()
		if r and mouse.Hit then r.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3.5, 0)) end
	end },
	{ "✨ Brilho Dourado", "Liga e desliga sua aura dourada", function()
		attachAura()
		aura.Enabled = not aura.Enabled
		TS:Create(auraLight, TweenInfo.new(0.4), { Brightness = aura.Enabled and 2.5 or 0 }):Play()
	end },
	{ "💨 Disparo", "Um impulso rápido pra frente", function()
		local r = root()
		if r then r.AssemblyLinearVelocity = r.CFrame.LookVector * 95 + Vector3.new(0, 18, 0) end
	end },
	{ "🦘 Salto Áureo", "Pulo altíssimo", function()
		local r = root()
		if r then
			local v = r.AssemblyLinearVelocity
			r.AssemblyLinearVelocity = Vector3.new(v.X, 115, v.Z)
		end
	end },
	{ "🎭 Marionete", "Chama um fantoche dourado (até 3). Depois do 3º, dispensa todos", function()
		if #puppets >= 3 then clearPuppets() else addPuppet() end
	end },
}

local function giveTools()
	for _, t in ipairs(tools) do t:Destroy() end
	tools = {}
	local bp = lp:WaitForChild("Backpack")
	for _, a in ipairs(abilities) do
		newTool(a[1], a[2], a[3]).Parent = bp
	end
end

-- ===== Seguir o jogador =====
local t = 0
local first = true
local follow = RS.Heartbeat:Connect(function(dt)
	t += dt
	local r = root()
	if not r then return end
	local target = r.CFrame * CFrame.new(3.2, 3.4 + math.sin(t * 2.2) * 0.5, 1.5)
	if first then core.CFrame = target first = false end
	core.CFrame = core.CFrame:Lerp(target, math.min(1, dt * 7))
	img.Rotation = math.sin(t * 1.6) * 7
	for i, p in ipairs(puppets) do
		local hrp = p:FindFirstChild("HumanoidRootPart")
		if hrp then
			local off = FORMATION[i] or Vector3.zero
			local tcf = r.CFrame * CFrame.new(off.X, math.sin(t * 2 + i) * 0.35, off.Z)
			p:PivotTo(p:GetPivot():Lerp(tcf, math.min(1, dt * 6)))
		end
	end
end)

local respawn = lp.CharacterAdded:Connect(function()
	clearPuppets()
	aura.Enabled = false
	task.wait(1)
	first = true
	attachAura()
	giveTools()
end)

attachAura()
giveTools()

genv.Auriclave_Off = function()
	follow:Disconnect()
	respawn:Disconnect()
	for _, tl in ipairs(tools) do tl:Destroy() end
	aura:Destroy()
	auraLight:Destroy()
	folder:Destroy()
	genv.Auriclave_Off = nil
end-- AURICLAVE 🗝️ | Brookhaven RP
-- Chavinho, a chave dourada viva, segue você e guarda habilidades no seu inventário.
-- Tudo roda só no SEU cliente e só afeta o SEU personagem. Sem painel.
-- Habilidades (itens da mochila): Chave Guia, Brilho Dourado, Disparo, Salto Áureo, Marionete.

local Players = game:GetService("Players")
local RS = game:GetService("RunService")
local TS = game:GetService("TweenService")
local lp = Players.LocalPlayer

-- reinício limpo se rodar duas vezes
local genv = (getgenv and getgenv()) or _G
if genv.Auriclave_Off then pcall(genv.Auriclave_Off) end

-- ===== Imagem do Chavinho (PNG embutido) =====
local B64 = [==[
iVBORw0KGgoAAAANSUhEUgAAAFQAAADBCAMAAABmHmcDAAAAkFBMVEXy2VyeYxbbpCb41S3y35barFZwVVFwRyCzn2BUJxuziSbg
fAju48yNcVjOuIg8Hx+5p4hZPkAAAAAwBQSSRwauVwZJGAp2NgjIaQX5uA/3pwrphwbRdwhNKSnwlwn8+M/89G85FA7NhBC4ZAlV
JA2EOwX52CxoKQZXNjP89o/7xhT56G79++366FFnSEf8968xU4w8AAAAMHRSTlP///////////////////////8A////////////
//////////////////////////96hdYRAAAOIklEQVR42tWba3fbKrCGAUm+Jt37lIuEhNBdsm7W//9358VOd5s6TVxb58NhrTZd
VvwUmGHmHUDk+70tTe/+VXI381Wka0PP25eSrwzd8N1kBV8Xeq77yZhiVWi6DfqsMk19XhGqaJ9nMkq6dD1ovfWXORMyMapeDcqD
LG8XIU1yn63ugJ5OO7/3hlFIacomXQeq9n02e9oPhYxspc7rQHcLmDYTnaiMrdeAnk+vpG914mVV18ABqvD0NDRV1J/b2AT5ZKqw
oZU19Zed/RyanvhunAcbBfkyMRN1jYhsueVfRKxPoSe1DUaiweyXaVo8W4aNNJZRxTePQvmrv2Q9ISzwfT+b/CBgLDSxN4/+LlWP
QneEkAAoWg5Dm1H4VBjSAwsCEuwfhSrFa6a1NbJmw9A3jQxVI6qkrDg/P26o84mLuNVGdK03N1SoEEvVhPx8esqlOFelNySStmMj
VUhNQgtePOVSmw3HHNDWSxrWizoUkencJ+eNa38PTblrikYCE5vHEc2kElEiuWqkvDzjfwtVRQHLE4/FR6F443nWBHVIk0pxh2YM
D1/5n6Lrh9B9+rrb9X0+t56VHed7Nnsx6y7xlPNOlnrwQN3ttun5Tui/xfabvyyEtENsjxH8iHferH0hrURHXQQ0sfbmPO9JwLd3
QV8VkH3eL9mSj+PMbIQJkKRdaJSA2VQlI2O+ZFmfkzwnW3UPVG39HsTMd5NKxn5kBv7J5kxercTGy5PRv2J3+9PXUE77vsdCZzZJ
jrIyLBg9TOV2zip0NDSex8qoiiJrNckyQtDXf76AbuoTmFNGgJRoVWVM4s2xVIcMKyms4iSKoqrCk8jGzL9Qefo59FTvHDOwiQFS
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
]==]

local function decode(s)
	local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local map = {}
	for i = 1, #chars do map[chars:byte(i)] = i - 1 end
	s = s:gsub("[^%w%+/]", "")
	local out, i = {}, 1
	while i <= #s do
		local a, b, c, d = map[s:byte(i)], map[s:byte(i + 1)], map[s:byte(i + 2)], map[s:byte(i + 3)]
		local n = bit32.lshift(a, 18) + bit32.lshift(b, 12) + (c and bit32.lshift(c, 6) or 0) + (d or 0)
		out[#out + 1] = string.char(bit32.rshift(n, 16) % 256)
		if c then out[#out + 1] = string.char(bit32.rshift(n, 8) % 256) end
		if d then out[#out + 1] = string.char(n % 256) end
		i += 4
	end
	return table.concat(out)
end

local function loadImage()
	if not (writefile and getcustomasset) then return nil end
	local ok, res = pcall(function()
		local name = "auriclave_chavinho.png"
		writefile(name, decode(B64))
		return getcustomasset(name)
	end)
	return ok and res or nil
end

-- ===== Helpers =====
local function root() local c = lp.Character return c and c:FindFirstChild("HumanoidRootPart") end
local function hum() local c = lp.Character return c and c:FindFirstChildOfClass("Humanoid") end
local GOLD = Color3.fromRGB(255, 200, 60)

local folder = Instance.new("Folder")
folder.Name = "Auriclave"
folder.Parent = workspace

-- ===== Chavinho (criatura que segue você) =====
local core = Instance.new("Part")
core.Name = "Chavinho"
core.Size = Vector3.new(1, 1, 1)
core.Transparency = 1
core.Anchored = true
core.CanCollide = false
core.CanQuery = false
core.CanTouch = false
core.Parent = folder

local bb = Instance.new("BillboardGui")
bb.Adornee = core
bb.Size = UDim2.fromScale(2.6, 5.9)
bb.LightInfluence = 0
bb.Parent = core

local imgAsset = loadImage()
local img
if imgAsset then
	img = Instance.new("ImageLabel")
	img.Image = imgAsset
	img.ResampleMode = Enum.ResamplerMode.Pixelated
else
	img = Instance.new("TextLabel") -- plano B se o executor não tiver getcustomasset
	img.Text = "🗝️"
	img.TextScaled = true
end
img.BackgroundTransparency = 1
img.Size = UDim2.fromScale(1, 1)
img.AnchorPoint = Vector2.new(0.5, 0.5)
img.Position = UDim2.fromScale(0.5, 0.5)
img.Parent = bb

local light = Instance.new("PointLight")
light.Color = GOLD
light.Range = 10
light.Brightness = 1.2
light.Parent = core

local sparks = Instance.new("ParticleEmitter")
sparks.Texture = "rbxasset://textures/particles/sparkles_main.dds"
sparks.Color = ColorSequence.new(GOLD)
sparks.LightEmission = 1
sparks.Rate = 7
sparks.Lifetime = NumberRange.new(0.8, 1.4)
sparks.Speed = NumberRange.new(0.5, 1.5)
sparks.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 0) })
sparks.Parent = core

local function pulse()
	bb.Size = UDim2.fromScale(3.4, 7.6)
	TS:Create(bb, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = UDim2.fromScale(2.6, 5.9) }):Play()
	light.Brightness = 4
	TS:Create(light, TweenInfo.new(0.5), { Brightness = 1.2 }):Play()
end

-- ===== Habilidades =====
local aura = Instance.new("ParticleEmitter")
aura.Texture = "rbxasset://textures/particles/sparkles_main.dds"
aura.Color = ColorSequence.new(GOLD)
aura.LightEmission = 1
aura.Rate = 25
aura.Lifetime = NumberRange.new(0.7, 1.2)
aura.Speed = NumberRange.new(2, 4)
aura.SpreadAngle = Vector2.new(180, 180)
aura.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0) })
aura.Enabled = false
local auraLight = Instance.new("PointLight")
auraLight.Color = GOLD
auraLight.Range = 18
auraLight.Brightness = 0
local function attachAura()
	local r = root()
	if r then aura.Parent = r auraLight.Parent = r end
end

local puppets = {}
local function clearPuppets()
	for _, p in ipairs(puppets) do p:Destroy() end
	puppets = {}
end
local function addPuppet()
	local c = lp.Character
	if not c then return end
	local ok = pcall(function() c.Archivable = true end)
	local clone = ok and c:Clone()
	if not clone then return end
	for _, d in ipairs(clone:GetDescendants()) do
		if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Humanoid") or d:IsA("Tool") then
			d:Destroy()
		end
	end
	for _, d in ipairs(clone:GetDescendants()) do
		if d:IsA("BasePart") then
			d.Anchored = true
			d.CanCollide = false
			d.CanQuery = false
			d.CanTouch = false
			d.Color = GOLD
			d.Material = Enum.Material.Neon
			d.Transparency = math.clamp(d.Transparency, 0, 0.6) + 0.15
		elseif d:IsA("Decal") then
			d.Transparency = 0.4
		end
	end
	clone.Name = "Marionete"
	clone.Parent = folder
	puppets[#puppets + 1] = clone
end

local FORMATION = { Vector3.new(-4, 0, 4), Vector3.new(4, 0, 4), Vector3.new(0, 0, 7) }

local tools = {}
local function newTool(name, tip, fn)
	local t = Instance.new("Tool")
	t.Name = name
	t.ToolTip = tip
	t.RequiresHandle = false
	t.CanBeDropped = false
	t.Activated:Connect(function()
		pulse()
		fn()
	end)
	tools[#tools + 1] = t
	return t
end

local mouse = lp:GetMouse()
local abilities = {
	{ "🗝️ Chave Guia", "Toque no chão pra se teleportar até lá", function()
		local r = root()
		if r and mouse.Hit then r.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3.5, 0)) end
	end },
	{ "✨ Brilho Dourado", "Liga e desliga sua aura dourada", function()
		attachAura()
		aura.Enabled = not aura.Enabled
		TS:Create(auraLight, TweenInfo.new(0.4), { Brightness = aura.Enabled and 2.5 or 0 }):Play()
	end },
	{ "💨 Disparo", "Um impulso rápido pra frente", function()
		local r = root()
		if r then r.AssemblyLinearVelocity = r.CFrame.LookVector * 95 + Vector3.new(0, 18, 0) end
	end },
	{ "🦘 Salto Áureo", "Pulo altíssimo", function()
		local r = root()
		if r then
			local v = r.AssemblyLinearVelocity
			r.AssemblyLinearVelocity = Vector3.new(v.X, 115, v.Z)
		end
	end },
	{ "🎭 Marionete", "Chama um fantoche dourado (até 3). Depois do 3º, dispensa todos", function()
		if #puppets >= 3 then clearPuppets() else addPuppet() end
	end },
}

local function giveTools()
	for _, t in ipairs(tools) do t:Destroy() end
	tools = {}
	local bp = lp:WaitForChild("Backpack")
	for _, a in ipairs(abilities) do
		newTool(a[1], a[2], a[3]).Parent = bp
	end
end

-- ===== Seguir o jogador =====
local t = 0
local first = true
local follow = RS.Heartbeat:Connect(function(dt)
	t += dt
	local r = root()
	if not r then return end
	local target = r.CFrame * CFrame.new(3.2, 3.4 + math.sin(t * 2.2) * 0.5, 1.5)
	if first then core.CFrame = target first = false end
	core.CFrame = core.CFrame:Lerp(target, math.min(1, dt * 7))
	img.Rotation = math.sin(t * 1.6) * 7
	for i, p in ipairs(puppets) do
		local hrp = p:FindFirstChild("HumanoidRootPart")
		if hrp then
			local off = FORMATION[i] or Vector3.zero
			local tcf = r.CFrame * CFrame.new(off.X, math.sin(t * 2 + i) * 0.35, off.Z)
			p:PivotTo(p:GetPivot():Lerp(tcf, math.min(1, dt * 6)))
		end
	end
end)

local respawn = lp.CharacterAdded:Connect(function()
	clearPuppets()
	aura.Enabled = false
	task.wait(1)
	first = true
	attachAura()
	giveTools()
end)

attachAura()
giveTools()

genv.Auriclave_Off = function()
	follow:Disconnect()
	respawn:Disconnect()
	for _, tl in ipairs(tools) do tl:Destroy() end
	aura:Destroy()
	auraLight:Destroy()
	folder:Destroy()
	genv.Auriclave_Off = nil
end
