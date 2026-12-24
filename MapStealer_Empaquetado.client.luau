--!nocheck
-- Reconstruye los descendientes antes de ejecutar el código incorporado.
local packed__ = {root = script, instances = {script}, ids = {}, modules = {}, scripts = {}, results = {}, loading = {}}
packed__.nativeRequire = require

-- Un fallo en una propiedad avisa, pero no detiene el script.
function packed__.set(id, key, value)
	local success, message = pcall(function()
		packed__.instances[id][key] = value
	end)
	if not success then
		warn(("[Empaquetado] %s.%s: %s"):format(packed__.instances[id].Name, key, tostring(message)))
	end
end

function packed__.mesh(content, options)
	local success, part = pcall(function()
		return game:GetService("AssetService"):CreateMeshPartAsync(content, options)
	end)
	if success then
		return part
	end
	warn("[Empaquetado] No se pudo crear la malla: " .. tostring(part))
	return Instance.new("MeshPart")
end

-- Busca un objeto externo subiendo desde el script o desde un servicio.
function packed__.external(start, ...)
	local node
	if type(start) == "string" then
		node = game:GetService(start)
	else
		node = packed__.root
		for _ = 1, start do
			node = node and node.Parent
		end
	end
	for _, name in {...} do
		node = node and node:WaitForChild(name, 10)
	end
	if not node then
		warn("[Empaquetado] Falta un objeto externo: " .. table.concat({tostring(start), ...}, "."))
	end
	return node
end

-- Ejecuta cada módulo una sola vez y comparte su resultado. Lo desconocido usa el require original.
function packed__.require(target)
	local id = typeof(target) == "Instance" and packed__.ids[target]
	local factory = id and packed__.modules[id]
	if not factory then
		return packed__.nativeRequire(target)
	end
	local result = packed__.results[id]
	local loading = packed__.loading[id]
	if not result and loading then
		assert(loading.thread ~= coroutine.running(), "Carga circular de módulos: " .. target.Name)
		loading.event.Event:Wait()
		result = packed__.results[id]
	elseif not result then
		loading = {thread = coroutine.running(), event = Instance.new("BindableEvent")}
		packed__.loading[id] = loading
		local returned = table.pack(pcall(factory))
		if returned[1] and returned.n ~= 2 then
			returned[1], returned[2] = false, "El módulo debe devolver exactamente un valor: " .. target.Name
		end
		result = {success = returned[1], value = returned[2]}
		packed__.results[id] = result
		packed__.loading[id] = nil
		loading.event:Fire()
		task.defer(loading.event.Destroy, loading.event)
	end
	if not result.success then
		error(result.value, 0)
	end
	return result.value
end
local require = packed__.require

print("Inicializando script...")
print("Iniciando instancias...")
task.wait()
packed__.instances[2] = Instance.new("Folder")
packed__.instances[3] = Instance.new("ModuleScript")
packed__.instances[4] = Instance.new("ModuleScript")
packed__.instances[5] = Instance.new("ScreenGui")
packed__.instances[6] = Instance.new("ImageButton")
packed__.instances[7] = Instance.new("UICorner")
packed__.instances[8] = Instance.new("Frame")
packed__.instances[9] = Instance.new("UIPadding")
packed__.instances[10] = Instance.new("ImageButton")
packed__.instances[11] = Instance.new("UICorner")
packed__.instances[12] = Instance.new("UIListLayout")
packed__.instances[13] = Instance.new("Frame")
packed__.instances[14] = Instance.new("UIListLayout")
packed__.instances[15] = Instance.new("TextLabel")
packed__.instances[16] = Instance.new("UICorner")
packed__.instances[17] = Instance.new("ImageLabel")
packed__.instances[18] = Instance.new("UIAspectRatioConstraint")
packed__.instances[19] = Instance.new("Frame")
packed__.instances[20] = Instance.new("UIListLayout")
packed__.instances[21] = Instance.new("ImageButton")
packed__.instances[22] = Instance.new("UICorner")
packed__.instances[23] = Instance.new("ImageLabel")
packed__.instances[24] = Instance.new("UIAspectRatioConstraint")
packed__.instances[25] = Instance.new("UIPadding")
packed__.instances[26] = Instance.new("Frame")
packed__.instances[27] = Instance.new("UICorner")
packed__.instances[28] = Instance.new("ScrollingFrame")
packed__.instances[29] = Instance.new("UIListLayout")
packed__.instances[30] = Instance.new("ImageButton")
packed__.instances[31] = Instance.new("UIAspectRatioConstraint")
packed__.instances[32] = Instance.new("UICorner")
packed__.instances[33] = Instance.new("ImageLabel")
task.wait()
packed__.instances[34] = Instance.new("TextButton")
packed__.instances[35] = Instance.new("TextBox")
packed__.instances[36] = Instance.new("UICorner")
packed__.instances[37] = Instance.new("UIListLayout")
packed__.instances[38] = Instance.new("UIPadding")
packed__.instances[39] = Instance.new("ImageButton")
packed__.instances[40] = Instance.new("ImageLabel")
packed__.instances[41] = Instance.new("UIAspectRatioConstraint")
packed__.instances[42] = Instance.new("UIPadding")
packed__.instances[43] = Instance.new("UIListLayout")
packed__.instances[44] = Instance.new("Frame")
packed__.instances[45] = Instance.new("UIListLayout")
packed__.instances[46] = Instance.new("UIShadow")
packed__.instances[47] = Instance.new("ModuleScript")
packed__.instances[48] = Instance.new("Frame")
packed__.instances[49] = Instance.new("TextLabel")
packed__.instances[50] = Instance.new("UITextSizeConstraint")
packed__.instances[51] = Instance.new("TextButton")
packed__.instances[52] = Instance.new("UICorner")
packed__.instances[53] = Instance.new("UIStroke")
packed__.instances[54] = Instance.new("TextButton")
packed__.instances[55] = Instance.new("UICorner")
packed__.instances[56] = Instance.new("UIStroke")
packed__.instances[57] = Instance.new("Frame")
packed__.instances[58] = Instance.new("TextLabel")
packed__.instances[59] = Instance.new("UITextSizeConstraint")
packed__.instances[60] = Instance.new("TextButton")
packed__.instances[61] = Instance.new("UICorner")
packed__.instances[62] = Instance.new("UIStroke")
packed__.instances[63] = Instance.new("ModuleScript")
packed__.instances[64] = Instance.new("StringValue")
packed__.instances[65] = Instance.new("ModuleScript")
task.wait()
packed__.instances[66] = Instance.new("ScrollingFrame")
packed__.instances[67] = Instance.new("UIListLayout")
packed__.instances[68] = Instance.new("ImageButton")
packed__.instances[69] = Instance.new("UICorner")
packed__.instances[70] = Instance.new("UIAspectRatioConstraint")
packed__.instances[71] = Instance.new("ImageLabel")
packed__.instances[72] = Instance.new("ModuleScript")
packed__.instances[73] = Instance.new("ScrollingFrame")
packed__.instances[74] = Instance.new("TextBox")
packed__.instances[75] = Instance.new("TextBox")
packed__.instances[76] = Instance.new("UIListLayout")
packed__.instances[77] = Instance.new("ScrollingFrame")
packed__.instances[78] = Instance.new("Frame")
packed__.instances[79] = Instance.new("UICorner")
packed__.instances[80] = Instance.new("UIPadding")
packed__.instances[81] = Instance.new("TextLabel")
packed__.instances[82] = Instance.new("UIListLayout")
packed__.instances[83] = Instance.new("UIStroke")
packed__.instances[84] = Instance.new("TextBox")
packed__.instances[85] = Instance.new("UIPadding")
packed__.instances[86] = Instance.new("UIStroke")
packed__.instances[87] = Instance.new("UICorner")
packed__.instances[88] = Instance.new("ImageButton")
packed__.instances[89] = Instance.new("UICorner")
packed__.instances[90] = Instance.new("UIStroke")
packed__.instances[91] = Instance.new("UIPadding")
packed__.instances[92] = Instance.new("TextLabel")
packed__.instances[93] = Instance.new("UIListLayout")
packed__.instances[94] = Instance.new("ImageButton")
packed__.instances[95] = Instance.new("UICorner")
packed__.instances[96] = Instance.new("UIStroke")
packed__.instances[97] = Instance.new("UIPadding")
task.wait()
packed__.instances[98] = Instance.new("TextLabel")
packed__.instances[99] = Instance.new("ImageButton")
packed__.instances[100] = Instance.new("UICorner")
packed__.instances[101] = Instance.new("UIStroke")
packed__.instances[102] = Instance.new("UIPadding")
packed__.instances[103] = Instance.new("TextLabel")
packed__.instances[104] = Instance.new("ScrollingFrame")
packed__.instances[105] = Instance.new("UIListLayout")
packed__.instances[106] = Instance.new("UIPadding")
packed__.instances[107] = Instance.new("TextButton")
packed__.instances[108] = Instance.new("UICorner")
packed__.instances[109] = Instance.new("Frame")
packed__.instances[110] = Instance.new("UIListLayout")
packed__.instances[111] = Instance.new("ImageButton")
packed__.instances[112] = Instance.new("UICorner")
packed__.instances[113] = Instance.new("UIStroke")
packed__.instances[114] = Instance.new("UIPadding")
packed__.instances[115] = Instance.new("TextLabel")
packed__.instances[116] = Instance.new("UIAspectRatioConstraint")
packed__.instances[117] = Instance.new("ModuleScript")
packed__.instances[118] = Instance.new("Frame")
packed__.instances[119] = Instance.new("UIListLayout")
packed__.instances[120] = Instance.new("TextBox")
packed__.instances[121] = Instance.new("Frame")
packed__.instances[122] = Instance.new("UIListLayout")
packed__.instances[123] = Instance.new("TextButton")
packed__.instances[124] = Instance.new("UICorner")
packed__.instances[125] = Instance.new("TextButton")
packed__.instances[126] = Instance.new("UICorner")
packed__.instances[127] = Instance.new("UIAspectRatioConstraint")
packed__.instances[128] = Instance.new("Frame")
packed__.instances[129] = Instance.new("UIListLayout")
task.wait()
packed__.instances[130] = Instance.new("ImageButton")
packed__.instances[131] = Instance.new("UICorner")
packed__.instances[132] = Instance.new("UIStroke")
packed__.instances[133] = Instance.new("UIPadding")
packed__.instances[134] = Instance.new("TextLabel")
packed__.instances[135] = Instance.new("ImageButton")
packed__.instances[136] = Instance.new("UICorner")
packed__.instances[137] = Instance.new("UIStroke")
packed__.instances[138] = Instance.new("UIPadding")
packed__.instances[139] = Instance.new("TextLabel")
packed__.instances[140] = Instance.new("ModuleScript")
packed__.instances[141] = Instance.new("ScrollingFrame")
packed__.instances[142] = Instance.new("UIListLayout")
packed__.instances[143] = Instance.new("UIPadding")
packed__.instances[144] = Instance.new("Frame")
packed__.instances[145] = Instance.new("ImageButton")
packed__.instances[146] = Instance.new("UICorner")
packed__.instances[147] = Instance.new("UIPadding")
packed__.instances[148] = Instance.new("Frame")
packed__.instances[149] = Instance.new("UICorner")
packed__.instances[150] = Instance.new("UIAspectRatioConstraint")
packed__.instances[151] = Instance.new("UIStroke")
packed__.instances[152] = Instance.new("UIAspectRatioConstraint")
packed__.instances[153] = Instance.new("UICorner")
packed__.instances[154] = Instance.new("UIPadding")
packed__.instances[155] = Instance.new("TextLabel")
packed__.instances[156] = Instance.new("UIListLayout")
packed__.instances[157] = Instance.new("UIStroke")
packed__.instances[158] = Instance.new("Frame")
packed__.instances[159] = Instance.new("UICorner")
packed__.instances[160] = Instance.new("UIPadding")
packed__.instances[161] = Instance.new("TextLabel")
task.wait()
packed__.instances[162] = Instance.new("UIListLayout")
packed__.instances[163] = Instance.new("UIStroke")
packed__.instances[164] = Instance.new("TextBox")
packed__.instances[165] = Instance.new("UIPadding")
packed__.instances[166] = Instance.new("UIStroke")
packed__.instances[167] = Instance.new("UICorner")
packed__.instances[168] = Instance.new("Frame")
packed__.instances[169] = Instance.new("ImageButton")
packed__.instances[170] = Instance.new("UICorner")
packed__.instances[171] = Instance.new("UIPadding")
packed__.instances[172] = Instance.new("Frame")
packed__.instances[173] = Instance.new("UICorner")
packed__.instances[174] = Instance.new("UIAspectRatioConstraint")
packed__.instances[175] = Instance.new("UIStroke")
packed__.instances[176] = Instance.new("UIAspectRatioConstraint")
packed__.instances[177] = Instance.new("UICorner")
packed__.instances[178] = Instance.new("UIPadding")
packed__.instances[179] = Instance.new("TextLabel")
packed__.instances[180] = Instance.new("UIListLayout")
packed__.instances[181] = Instance.new("UIStroke")
packed__.instances[182] = Instance.new("ScrollingFrame")
packed__.instances[183] = Instance.new("UIListLayout")
packed__.instances[184] = Instance.new("UIPadding")
packed__.instances[185] = Instance.new("ImageButton")
packed__.instances[186] = Instance.new("UICorner")
packed__.instances[187] = Instance.new("UIStroke")
packed__.instances[188] = Instance.new("UIPadding")
packed__.instances[189] = Instance.new("TextLabel")
packed__.instances[190] = Instance.new("ImageButton")
packed__.instances[191] = Instance.new("UICorner")
packed__.instances[192] = Instance.new("UIStroke")
packed__.instances[193] = Instance.new("UIPadding")
task.wait()
packed__.instances[194] = Instance.new("TextLabel")
packed__.instances[195] = Instance.new("ModuleScript")
packed__.instances[196] = Instance.new("Frame")
packed__.instances[197] = Instance.new("UIPadding")
packed__.instances[198] = Instance.new("UIListLayout")
packed__.instances[199] = Instance.new("ScrollingFrame")
packed__.instances[200] = Instance.new("UIStroke")
packed__.instances[201] = Instance.new("UICorner")
packed__.instances[202] = Instance.new("UIPadding")
packed__.instances[203] = Instance.new("TextLabel")
packed__.instances[204] = Instance.new("TextBox")
packed__.instances[205] = Instance.new("UIStroke")
packed__.instances[206] = Instance.new("UICorner")
packed__.instances[207] = Instance.new("Frame")
packed__.instances[208] = Instance.new("UIListLayout")
packed__.instances[209] = Instance.new("TextButton")
packed__.instances[210] = Instance.new("UICorner")
packed__.instances[211] = Instance.new("TextButton")
packed__.instances[212] = Instance.new("UICorner")
packed__.instances[213] = Instance.new("TextButton")
packed__.instances[214] = Instance.new("UICorner")
packed__.instances[215] = Instance.new("TextLabel")
packed__.instances[216] = Instance.new("ModuleScript")
packed__.instances[217] = Instance.new("ScreenGui")
packed__.instances[218] = Instance.new("TextLabel")
packed__.instances[219] = Instance.new("UIStroke")
packed__.instances[220] = Instance.new("ImageButton")
packed__.instances[221] = Instance.new("ModuleScript")
packed__.instances[222] = Instance.new("ModuleScript")
packed__.instances[223] = Instance.new("ModuleScript")
packed__.instances[224] = Instance.new("ModuleScript")
packed__.instances[225] = Instance.new("ModuleScript")
task.wait()
packed__.instances[226] = Instance.new("ModuleScript")
packed__.instances[227] = Instance.new("ModuleScript")
packed__.instances[228] = Instance.new("ModuleScript")
packed__.instances[229] = Instance.new("ScreenGui")
packed__.instances[230] = Instance.new("Frame")
packed__.instances[231] = Instance.new("UIListLayout")
packed__.instances[232] = Instance.new("UIPadding")
packed__.instances[233] = Instance.new("Frame")
packed__.instances[234] = Instance.new("Frame")
packed__.instances[235] = Instance.new("UIPadding")
packed__.instances[236] = Instance.new("ImageLabel")
packed__.instances[237] = Instance.new("UIAspectRatioConstraint")
packed__.instances[238] = Instance.new("UICorner")
packed__.instances[239] = Instance.new("TextLabel")
packed__.instances[240] = Instance.new("UICorner")
packed__.instances[241] = Instance.new("UIListLayout")
packed__.instances[242] = Instance.new("UICorner")
packed__.instances[243] = Instance.new("ImageButton")
packed__.instances[244] = Instance.new("UICorner")
packed__.instances[245] = Instance.new("UIShadow")
packed__.instances[246] = Instance.new("ModuleScript")
packed__.instances[247] = Instance.new("ModuleScript")
packed__.instances[248] = Instance.new("ModuleScript")
packed__.instances[249] = Instance.new("ModuleScript")
packed__.instances[250] = Instance.new("ModuleScript")
packed__.instances[251] = Instance.new("ModuleScript")
packed__.instances[252] = Instance.new("ModuleScript")
packed__.instances[253] = Instance.new("ScrollingFrame")
packed__.instances[254] = Instance.new("UIListLayout")
packed__.instances[255] = Instance.new("ModuleScript")
packed__.instances[256] = Instance.new("ModuleScript")
packed__.instances[257] = Instance.new("ModuleScript")
task.wait()
packed__.instances[258] = Instance.new("Frame")
packed__.instances[259] = Instance.new("UICorner")
packed__.instances[260] = Instance.new("UIPadding")
packed__.instances[261] = Instance.new("TextLabel")
packed__.instances[262] = Instance.new("UIListLayout")
packed__.instances[263] = Instance.new("UIStroke")
packed__.instances[264] = Instance.new("TextBox")
packed__.instances[265] = Instance.new("UIPadding")
packed__.instances[266] = Instance.new("UIStroke")
packed__.instances[267] = Instance.new("UICorner")
packed__.instances[268] = Instance.new("UITextSizeConstraint")
packed__.instances[269] = Instance.new("Frame")
packed__.instances[270] = Instance.new("UICorner")
packed__.instances[271] = Instance.new("UIPadding")
packed__.instances[272] = Instance.new("TextLabel")
packed__.instances[273] = Instance.new("UIListLayout")
packed__.instances[274] = Instance.new("UIStroke")
packed__.instances[275] = Instance.new("TextBox")
packed__.instances[276] = Instance.new("UIPadding")
packed__.instances[277] = Instance.new("UIStroke")
packed__.instances[278] = Instance.new("UICorner")
packed__.instances[279] = Instance.new("UITextSizeConstraint")
packed__.instances[280] = Instance.new("ImageButton")
packed__.instances[281] = Instance.new("UICorner")
packed__.instances[282] = Instance.new("UIStroke")
packed__.instances[283] = Instance.new("UIPadding")
packed__.instances[284] = Instance.new("TextLabel")
packed__.instances[285] = Instance.new("Frame")
packed__.instances[286] = Instance.new("UICorner")
packed__.instances[287] = Instance.new("UIPadding")
packed__.instances[288] = Instance.new("TextLabel")
packed__.instances[289] = Instance.new("UIStroke")
task.wait()
packed__.instances[290] = Instance.new("Frame")
packed__.instances[291] = Instance.new("ImageButton")
packed__.instances[292] = Instance.new("UICorner")
packed__.instances[293] = Instance.new("UIPadding")
packed__.instances[294] = Instance.new("Frame")
packed__.instances[295] = Instance.new("UICorner")
packed__.instances[296] = Instance.new("UIAspectRatioConstraint")
packed__.instances[297] = Instance.new("UIStroke")
packed__.instances[298] = Instance.new("UIAspectRatioConstraint")
packed__.instances[299] = Instance.new("UICorner")
packed__.instances[300] = Instance.new("UIPadding")
packed__.instances[301] = Instance.new("TextLabel")
packed__.instances[302] = Instance.new("UIListLayout")
packed__.instances[303] = Instance.new("UIStroke")
packed__.instances[304] = Instance.new("ModuleScript")
packed__.instances[305] = Instance.new("ModuleScript")
packed__.instances[306] = Instance.new("ModuleScript")
packed__.instances[307] = Instance.new("ModuleScript")
packed__.instances[308] = Instance.new("ModuleScript")
packed__.instances[309] = Instance.new("Folder")
packed__.instances[310] = Instance.new("BindableEvent")
packed__.instances[311] = Instance.new("BindableEvent")
packed__.instances[312] = Instance.new("Folder")
packed__.instances[313] = Instance.new("ModuleScript")
packed__.instances[314] = Instance.new("Frame")
packed__.instances[315] = Instance.new("UIPadding")
packed__.instances[316] = Instance.new("ScrollingFrame")
packed__.instances[317] = Instance.new("UIListLayout")
packed__.instances[318] = Instance.new("Frame")
packed__.instances[319] = Instance.new("UICorner")
packed__.instances[320] = Instance.new("TextBox")
packed__.instances[321] = Instance.new("UICorner")
task.wait()
packed__.instances[322] = Instance.new("UIPadding")
packed__.instances[323] = Instance.new("ModuleScript")
packed__.instances[324] = Instance.new("ModuleScript")
packed__.instances[325] = Instance.new("ModuleScript")
packed__.instances[326] = Instance.new("ModuleScript")
packed__.instances[327] = Instance.new("ModuleScript")
packed__.instances[328] = Instance.new("ModuleScript")
packed__.instances[329] = Instance.new("ModuleScript")
packed__.instances[330] = Instance.new("ModuleScript")
packed__.instances[331] = Instance.new("ModuleScript")
packed__.instances[332] = Instance.new("ModuleScript")
for id, instance in packed__.instances do packed__.ids[instance] = id end
print("Iniciando propiedades...")
task.wait()
packed__.set(2, "Name", "Dependencias")
packed__.set(3, "Name", "SafeModeConfig")
packed__.set(4, "Name", "CreateApplicationUI")
packed__.set(5, "Name", "ApplicationsScreenGui")
packed__.set(5, "ClipToDeviceSafeArea", false)
packed__.set(5, "DisplayOrder", 999999990)
packed__.set(5, "IgnoreGuiInset", true)
packed__.set(5, "ScreenInsets", Enum.ScreenInsets.DeviceSafeInsets)
packed__.set(5, "ResetOnSpawn", false)
packed__.set(5, "ZIndexBehavior", Enum.ZIndexBehavior.Sibling)
packed__.set(6, "Name", "ExampleApplication")
packed__.set(6, "ImageTransparency", 1)
packed__.set(6, "AutoButtonColor", false)
packed__.set(6, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(6, "BackgroundColor", BrickColor.new(199))
packed__.set(6, "BackgroundColor3", Color3.new(0.38039219379425049, 0.38039219379425049, 0.38039219379425049))
packed__.set(6, "BorderColor", BrickColor.new(1003))
packed__.set(6, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(6, "BorderSizePixel", 0)
packed__.set(6, "Position", UDim2.new(0.46360152959823608, 0, 0.5, 0))
packed__.set(6, "Size", UDim2.new(0.42720305919647217, 0, 0.5, 0))
task.wait()
packed__.set(6, "ZIndex", 999999990)
packed__.set(7, "Name", "UICorner")
packed__.set(8, "Name", "Frame")
packed__.set(8, "BackgroundColor", BrickColor.new(1001))
packed__.set(8, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(8, "BackgroundTransparency", 1)
packed__.set(8, "BorderColor", BrickColor.new(1003))
packed__.set(8, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(8, "BorderSizePixel", 0)
packed__.set(8, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(8, "Transparency", 1)
packed__.set(9, "Name", "UIPadding")
packed__.set(9, "PaddingBottom", UDim.new(0, 5))
packed__.set(9, "PaddingLeft", UDim.new(0, 5))
packed__.set(9, "PaddingRight", UDim.new(0, 5))
packed__.set(9, "PaddingTop", UDim.new(0, 5))
packed__.set(10, "Name", "Bar")
packed__.set(10, "AutoButtonColor", false)
packed__.set(10, "AnchorPoint", Vector2.new(0.5, 0))
packed__.set(10, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(10, "BackgroundColor", BrickColor.new(1003))
packed__.set(10, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(10, "BackgroundTransparency", 0.60000002384185791)
packed__.set(10, "BorderColor", BrickColor.new(1003))
packed__.set(10, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(10, "BorderSizePixel", 0)
packed__.set(10, "Position", UDim2.new(0.5, 0, 0, 0))
packed__.set(10, "Size", UDim2.new(1, 0, 0, 15))
packed__.set(10, "Transparency", 0.60000002384185791)
packed__.set(11, "Name", "UICorner")
packed__.set(12, "Name", "UIListLayout")
packed__.set(12, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
task.wait()
packed__.set(12, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(12, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(12, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(12, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(13, "Name", "Left")
packed__.set(13, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(13, "BackgroundColor", BrickColor.new(1001))
packed__.set(13, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(13, "BackgroundTransparency", 1)
packed__.set(13, "BorderColor", BrickColor.new(1003))
packed__.set(13, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(13, "BorderSizePixel", 0)
packed__.set(13, "Size", UDim2.new(0, 15, 0, 15))
packed__.set(13, "Transparency", 1)
packed__.set(14, "Name", "UIListLayout")
packed__.set(14, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(14, "ItemLineAlignment", Enum.ItemLineAlignment.Center)
packed__.set(14, "Padding", UDim.new(0, 10))
packed__.set(14, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(14, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(14, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(15, "Name", "Textlabel")
packed__.set(15, "Text", "example_Application")
packed__.set(15, "TextColor", BrickColor.new(1001))
packed__.set(15, "TextColor3", Color3.new(1, 1, 1))
packed__.set(15, "TextScaled", true)
packed__.set(15, "TextWrapped", true)
packed__.set(15, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(15, "Active", true)
packed__.set(15, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(15, "BackgroundColor", BrickColor.new(1003))
packed__.set(15, "BackgroundColor3", Color3.new(0, 0, 0))
task.wait()
packed__.set(15, "BackgroundTransparency", 1)
packed__.set(15, "BorderColor", BrickColor.new(1003))
packed__.set(15, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(15, "BorderSizePixel", 0)
packed__.set(15, "LayoutOrder", 1)
packed__.set(15, "Size", UDim2.new(0, 0, 1, 0))
packed__.set(15, "Transparency", 1)
packed__.set(16, "Name", "UICorner")
packed__.set(17, "Name", "Icon")
packed__.set(17, "Image", "rbxassetid://76353728742756")
packed__.set(17, "ImageContent", Content.fromUri("rbxassetid://76353728742756"))
packed__.set(17, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(17, "BackgroundColor", BrickColor.new(1001))
packed__.set(17, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(17, "BackgroundTransparency", 1)
packed__.set(17, "BorderColor", BrickColor.new(1003))
packed__.set(17, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(17, "BorderSizePixel", 0)
packed__.set(17, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(17, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(17, "Transparency", 1)
packed__.set(18, "Name", "UIAspectRatioConstraint")
packed__.set(19, "Name", "Right")
packed__.set(19, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(19, "BackgroundColor", BrickColor.new(1001))
packed__.set(19, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(19, "BackgroundTransparency", 1)
packed__.set(19, "BorderColor", BrickColor.new(1003))
packed__.set(19, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(19, "BorderSizePixel", 0)
packed__.set(19, "Size", UDim2.new(0, 15, 0, 15))
packed__.set(19, "Transparency", 1)
task.wait()
packed__.set(20, "Name", "UIListLayout")
packed__.set(20, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(20, "ItemLineAlignment", Enum.ItemLineAlignment.Center)
packed__.set(20, "Padding", UDim.new(0, 2))
packed__.set(20, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(20, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(20, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(20, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(21, "Name", "ExampleButton")
packed__.set(21, "BackgroundColor", BrickColor.new(1003))
packed__.set(21, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(21, "BackgroundTransparency", 1)
packed__.set(21, "BorderColor", BrickColor.new(1003))
packed__.set(21, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(21, "BorderSizePixel", 0)
packed__.set(21, "LayoutOrder", 5)
packed__.set(21, "Size", UDim2.new(0, 30, 1, 0))
packed__.set(21, "Transparency", 1)
packed__.set(22, "Name", "UICorner")
packed__.set(23, "Name", "ImageLabel")
packed__.set(23, "Image", "rbxassetid://103344771690872")
packed__.set(23, "ImageContent", Content.fromUri("rbxassetid://103344771690872"))
packed__.set(23, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(23, "BackgroundColor", BrickColor.new(1001))
packed__.set(23, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(23, "BackgroundTransparency", 1)
packed__.set(23, "BorderColor", BrickColor.new(1003))
packed__.set(23, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(23, "BorderSizePixel", 0)
packed__.set(23, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(23, "Size", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(23, "Transparency", 1)
task.wait()
packed__.set(24, "Name", "UIAspectRatioConstraint")
packed__.set(25, "Name", "UIPadding")
packed__.set(25, "PaddingBottom", UDim.new(0, 3))
packed__.set(25, "PaddingLeft", UDim.new(0, 3))
packed__.set(25, "PaddingRight", UDim.new(0, 3))
packed__.set(25, "PaddingTop", UDim.new(0, 3))
packed__.set(26, "Name", "TabsFrame")
packed__.set(26, "AnchorPoint", Vector2.new(0.5, 1))
packed__.set(26, "BackgroundColor", BrickColor.new(1003))
packed__.set(26, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(26, "BackgroundTransparency", 0.60000002384185791)
packed__.set(26, "BorderColor", BrickColor.new(1003))
packed__.set(26, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(26, "BorderSizePixel", 0)
packed__.set(26, "Position", UDim2.new(0.5, 0, 1, 0))
packed__.set(26, "Size", UDim2.new(1, 0, 1, -30))
packed__.set(26, "Transparency", 0.60000002384185791)
packed__.set(27, "Name", "UICorner")
packed__.set(28, "Name", "Tabs")
packed__.set(28, "AutomaticCanvasSize", Enum.AutomaticSize.X)
packed__.set(28, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(28, "HorizontalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(28, "ScrollBarThickness", 4)
packed__.set(28, "ScrollingDirection", Enum.ScrollingDirection.X)
packed__.set(28, "VerticalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(28, "Active", true)
packed__.set(28, "BackgroundColor", BrickColor.new(1001))
packed__.set(28, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(28, "BackgroundTransparency", 1)
packed__.set(28, "BorderColor", BrickColor.new(1003))
packed__.set(28, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(28, "BorderSizePixel", 0)
task.wait()
packed__.set(28, "Size", UDim2.new(1, 0, 0, 25))
packed__.set(28, "Transparency", 1)
packed__.set(29, "Name", "UIListLayout")
packed__.set(29, "Padding", UDim.new(0, 5))
packed__.set(29, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(29, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(29, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(30, "Name", "AddTabButton")
packed__.set(30, "ImageTransparency", 1)
packed__.set(30, "BackgroundColor", BrickColor.new(1003))
packed__.set(30, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(30, "BackgroundTransparency", 1)
packed__.set(30, "BorderColor", BrickColor.new(1003))
packed__.set(30, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(30, "BorderSizePixel", 0)
packed__.set(30, "LayoutOrder", 1)
packed__.set(30, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(30, "Transparency", 1)
packed__.set(31, "Name", "UIAspectRatioConstraint")
packed__.set(32, "Name", "UICorner")
packed__.set(32, "BottomLeftRadius", UDim.new(0, 5))
packed__.set(32, "BottomRightRadius", UDim.new(0, 5))
packed__.set(32, "CornerRadius", UDim.new(0, 5))
packed__.set(32, "TopLeftRadius", UDim.new(0, 5))
packed__.set(32, "TopRightRadius", UDim.new(0, 5))
packed__.set(33, "Name", "ImageLabel")
packed__.set(33, "Image", "rbxassetid://78654787894867")
packed__.set(33, "ImageContent", Content.fromUri("rbxassetid://78654787894867"))
packed__.set(33, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(33, "BackgroundColor", BrickColor.new(1001))
packed__.set(33, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(33, "BackgroundTransparency", 1)
task.wait()
packed__.set(33, "BorderColor", BrickColor.new(1003))
packed__.set(33, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(33, "BorderSizePixel", 0)
packed__.set(33, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(33, "Size", UDim2.new(0.75, 0, 0.75, 0))
packed__.set(33, "Transparency", 1)
packed__.set(34, "Name", "ExampleTabButton")
packed__.set(34, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(34, "Text", "")
packed__.set(34, "TextColor", BrickColor.new(1001))
packed__.set(34, "TextColor3", Color3.new(1, 1, 1))
packed__.set(34, "TextSize", 14)
packed__.set(34, "TextTransparency", 1)
packed__.set(34, "TextWrapped", true)
packed__.set(34, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(34, "BackgroundColor", BrickColor.new(1003))
packed__.set(34, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(34, "BackgroundTransparency", 0.60000002384185791)
packed__.set(34, "BorderColor", BrickColor.new(1003))
packed__.set(34, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(34, "BorderSizePixel", 0)
packed__.set(34, "Size", UDim2.new(0, 0, 1, 0))
packed__.set(34, "Transparency", 0.60000002384185791)
packed__.set(35, "Name", "TextBox")
packed__.set(35, "ClearTextOnFocus", false)
packed__.set(35, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(35, "PlaceholderText", "Tab name")
packed__.set(35, "Text", "")
packed__.set(35, "TextColor", BrickColor.new(1001))
packed__.set(35, "TextColor3", Color3.new(1, 1, 1))
packed__.set(35, "TextSize", 14)
packed__.set(35, "AutomaticSize", Enum.AutomaticSize.X)
task.wait()
packed__.set(35, "BackgroundColor", BrickColor.new(1001))
packed__.set(35, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(35, "BackgroundTransparency", 1)
packed__.set(35, "BorderColor", BrickColor.new(1003))
packed__.set(35, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(35, "BorderSizePixel", 0)
packed__.set(35, "Size", UDim2.new(0, 0, 1, 0))
packed__.set(35, "Transparency", 1)
packed__.set(36, "Name", "UICorner")
packed__.set(36, "BottomLeftRadius", UDim.new(0, 5))
packed__.set(36, "BottomRightRadius", UDim.new(0, 5))
packed__.set(36, "CornerRadius", UDim.new(0, 5))
packed__.set(36, "TopLeftRadius", UDim.new(0, 5))
packed__.set(36, "TopRightRadius", UDim.new(0, 5))
packed__.set(37, "Name", "UIListLayout")
packed__.set(37, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(37, "Padding", UDim.new(0, 3))
packed__.set(37, "VerticalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(37, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(37, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(37, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(38, "Name", "UIPadding")
packed__.set(38, "PaddingBottom", UDim.new(0, 1))
packed__.set(38, "PaddingLeft", UDim.new(0, 1))
packed__.set(38, "PaddingRight", UDim.new(0, 1))
packed__.set(38, "PaddingTop", UDim.new(0, 1))
packed__.set(39, "Name", "CloseButton")
packed__.set(39, "ImageTransparency", 1)
packed__.set(39, "BackgroundColor", BrickColor.new(1003))
packed__.set(39, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(39, "BackgroundTransparency", 1)
packed__.set(39, "BorderColor", BrickColor.new(1003))
task.wait()
packed__.set(39, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(39, "BorderSizePixel", 0)
packed__.set(39, "LayoutOrder", 1)
packed__.set(39, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(39, "Transparency", 1)
packed__.set(40, "Name", "ImageLabel")
packed__.set(40, "Image", "rbxassetid://103344771690872")
packed__.set(40, "ImageContent", Content.fromUri("rbxassetid://103344771690872"))
packed__.set(40, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(40, "BackgroundColor", BrickColor.new(1001))
packed__.set(40, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(40, "BackgroundTransparency", 1)
packed__.set(40, "BorderColor", BrickColor.new(1003))
packed__.set(40, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(40, "BorderSizePixel", 0)
packed__.set(40, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(40, "Size", UDim2.new(0.75, 0, 0.75, 0))
packed__.set(40, "Transparency", 1)
packed__.set(41, "Name", "UIAspectRatioConstraint")
packed__.set(42, "Name", "UIPadding")
packed__.set(42, "PaddingBottom", UDim.new(0, 5))
packed__.set(42, "PaddingLeft", UDim.new(0, 5))
packed__.set(42, "PaddingRight", UDim.new(0, 5))
packed__.set(42, "PaddingTop", UDim.new(0, 5))
packed__.set(43, "Name", "UIListLayout")
packed__.set(43, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(43, "Padding", UDim.new(0, 2))
packed__.set(43, "VerticalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(43, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(43, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(44, "Name", "Frame")
packed__.set(44, "BackgroundColor", BrickColor.new(1001))
task.wait()
packed__.set(44, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(44, "BackgroundTransparency", 1)
packed__.set(44, "BorderColor", BrickColor.new(1003))
packed__.set(44, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(44, "BorderSizePixel", 0)
packed__.set(44, "Size", UDim2.new(1, 0, 1, -17))
packed__.set(44, "Transparency", 1)
packed__.set(45, "Name", "UIListLayout")
packed__.set(45, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(45, "Padding", UDim.new(0, 5))
packed__.set(45, "VerticalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(45, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(45, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(45, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(46, "Name", "UIShadow")
packed__.set(46, "BlurRadius", UDim.new(0, 30))
packed__.set(46, "Offset", UDim2.new(0, 5, 0, 5))
packed__.set(46, "Spread", UDim2.new(0, 10, 0, 10))
packed__.set(47, "Name", "TempApps")
packed__.set(48, "Name", "ExampleWarningYesOrNo")
packed__.set(48, "BackgroundColor", BrickColor.new(1001))
packed__.set(48, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(48, "BackgroundTransparency", 1)
packed__.set(48, "BorderColor", BrickColor.new(1003))
packed__.set(48, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(48, "BorderSizePixel", 0)
packed__.set(48, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(48, "Transparency", 1)
packed__.set(49, "Name", "TextLabel")
packed__.set(49, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(49, "TextColor", BrickColor.new(1001))
packed__.set(49, "TextColor3", Color3.new(1, 1, 1))
task.wait()
packed__.set(49, "TextScaled", true)
packed__.set(49, "TextSize", 30)
packed__.set(49, "TextWrapped", true)
packed__.set(49, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(49, "TextYAlignment", Enum.TextYAlignment.Top)
packed__.set(49, "BackgroundColor", BrickColor.new(1001))
packed__.set(49, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(49, "BackgroundTransparency", 1)
packed__.set(49, "BorderColor", BrickColor.new(1003))
packed__.set(49, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(49, "BorderSizePixel", 0)
packed__.set(49, "Position", UDim2.new(0.016714233905076981, 0, 0.017870917916297913, 0))
packed__.set(49, "Size", UDim2.new(0.95070821046829224, 0, 0.65734738111495972, 0))
packed__.set(49, "Transparency", 1)
packed__.set(50, "Name", "UITextSizeConstraint")
packed__.set(50, "MaxTextSize", 30)
packed__.set(51, "Name", "Decline")
packed__.set(51, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(51, "Text", "Decline")
packed__.set(51, "TextColor", BrickColor.new(1003))
packed__.set(51, "TextColor3", Color3.new(0, 0, 0))
packed__.set(51, "TextScaled", true)
packed__.set(51, "TextSize", 14)
packed__.set(51, "TextWrapped", true)
packed__.set(51, "BackgroundColor", BrickColor.new(1004))
packed__.set(51, "BackgroundColor3", Color3.new(1, 0, 0))
packed__.set(51, "BackgroundTransparency", 0.5)
packed__.set(51, "BorderColor", BrickColor.new(1003))
packed__.set(51, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(51, "BorderSizePixel", 0)
packed__.set(51, "Position", UDim2.new(0.018291747197508812, 0, 0.72069799900054932, 0))
packed__.set(51, "Size", UDim2.new(0.45103314518928528, 0, 0.26356020569801331, 0))
task.wait()
packed__.set(51, "Transparency", 0.5)
packed__.set(52, "Name", "UICorner")
packed__.set(53, "Name", "UIStroke")
packed__.set(53, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(53, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(53, "Thickness", 3)
packed__.set(53, "Transparency", 0.5)
packed__.set(54, "Name", "Accept")
packed__.set(54, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(54, "Text", "Accept")
packed__.set(54, "TextColor", BrickColor.new(1003))
packed__.set(54, "TextColor3", Color3.new(0, 0, 0))
packed__.set(54, "TextScaled", true)
packed__.set(54, "TextSize", 14)
packed__.set(54, "TextWrapped", true)
packed__.set(54, "BackgroundColor", BrickColor.new(1020))
packed__.set(54, "BackgroundColor3", Color3.new(0.066666670143604279, 1, 0))
packed__.set(54, "BackgroundTransparency", 0.5)
packed__.set(54, "BorderColor", BrickColor.new(1003))
packed__.set(54, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(54, "BorderSizePixel", 0)
packed__.set(54, "Position", UDim2.new(0.51638942956924438, 0, 0.72069799900054932, 0))
packed__.set(54, "Size", UDim2.new(0.45103311538696289, 0, 0.26356020569801331, 0))
packed__.set(54, "Transparency", 0.5)
packed__.set(55, "Name", "UICorner")
packed__.set(56, "Name", "UIStroke")
packed__.set(56, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(56, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(56, "Thickness", 3)
packed__.set(56, "Transparency", 0.5)
packed__.set(57, "Name", "ExampleCreateOkWarn")
packed__.set(57, "BackgroundColor", BrickColor.new(1001))
task.wait()
packed__.set(57, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(57, "BackgroundTransparency", 1)
packed__.set(57, "BorderColor", BrickColor.new(1003))
packed__.set(57, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(57, "BorderSizePixel", 0)
packed__.set(57, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(57, "Transparency", 1)
packed__.set(58, "Name", "TextLabel")
packed__.set(58, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(58, "TextColor", BrickColor.new(1001))
packed__.set(58, "TextColor3", Color3.new(1, 1, 1))
packed__.set(58, "TextScaled", true)
packed__.set(58, "TextSize", 30)
packed__.set(58, "TextWrapped", true)
packed__.set(58, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(58, "TextYAlignment", Enum.TextYAlignment.Top)
packed__.set(58, "BackgroundColor", BrickColor.new(1001))
packed__.set(58, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(58, "BackgroundTransparency", 1)
packed__.set(58, "BorderColor", BrickColor.new(1003))
packed__.set(58, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(58, "BorderSizePixel", 0)
packed__.set(58, "Position", UDim2.new(0.016714233905076981, 0, 0.017870917916297913, 0))
packed__.set(58, "Size", UDim2.new(0.95070821046829224, 0, 0.65734738111495972, 0))
packed__.set(58, "Transparency", 1)
packed__.set(59, "Name", "UITextSizeConstraint")
packed__.set(59, "MaxTextSize", 30)
packed__.set(60, "Name", "Ok")
packed__.set(60, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(60, "Text", "Ok")
packed__.set(60, "TextColor", BrickColor.new(1003))
packed__.set(60, "TextColor3", Color3.new(0, 0, 0))
task.wait()
packed__.set(60, "TextScaled", true)
packed__.set(60, "TextSize", 14)
packed__.set(60, "TextWrapped", true)
packed__.set(60, "BackgroundColor", BrickColor.new(1020))
packed__.set(60, "BackgroundColor3", Color3.new(0.066666670143604279, 1, 0))
packed__.set(60, "BackgroundTransparency", 0.5)
packed__.set(60, "BorderColor", BrickColor.new(1003))
packed__.set(60, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(60, "BorderSizePixel", 0)
packed__.set(60, "Position", UDim2.new(0.51638942956924438, 0, 0.72069799900054932, 0))
packed__.set(60, "Size", UDim2.new(0.45103311538696289, 0, 0.26356020569801331, 0))
packed__.set(60, "Transparency", 0.5)
packed__.set(61, "Name", "UICorner")
packed__.set(62, "Name", "UIStroke")
packed__.set(62, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(62, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(62, "Thickness", 3)
packed__.set(62, "Transparency", 0.5)
packed__.set(63, "Name", "DataSaver")
packed__.set(64, "Name", "DataID")
packed__.set(64, "Value", "MapStealer")
packed__.set(65, "Name", "PrincipalUIMapStealer")
packed__.set(66, "Name", "PrincipalMenu")
packed__.set(66, "AutomaticCanvasSize", Enum.AutomaticSize.X)
packed__.set(66, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(66, "HorizontalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(66, "ScrollBarImageColor3", Color3.new(0, 0, 0))
packed__.set(66, "ScrollBarThickness", 3)
packed__.set(66, "ScrollingDirection", Enum.ScrollingDirection.X)
packed__.set(66, "VerticalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(66, "Active", true)
packed__.set(66, "BackgroundColor", BrickColor.new(1001))
task.wait()
packed__.set(66, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(66, "BackgroundTransparency", 1)
packed__.set(66, "BorderColor", BrickColor.new(1003))
packed__.set(66, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(66, "BorderSizePixel", 0)
packed__.set(66, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(66, "Transparency", 1)
packed__.set(67, "Name", "UIListLayout")
packed__.set(67, "Padding", UDim.new(0, 5))
packed__.set(67, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(67, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(68, "Name", "ExampleButton")
packed__.set(68, "ImageTransparency", 1)
packed__.set(68, "BackgroundColor", BrickColor.new(1003))
packed__.set(68, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(68, "BackgroundTransparency", 0.60000002384185791)
packed__.set(68, "BorderColor", BrickColor.new(1003))
packed__.set(68, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(68, "BorderSizePixel", 0)
packed__.set(68, "Size", UDim2.new(0, 100, 1, 0))
packed__.set(68, "Transparency", 0.60000002384185791)
packed__.set(69, "Name", "UICorner")
packed__.set(70, "Name", "UIAspectRatioConstraint")
packed__.set(71, "Name", "ImageLabel")
packed__.set(71, "Image", "rbxasset://textures/ui/GuiImagePlaceholder.png")
packed__.set(71, "ImageContent", Content.fromUri("rbxasset://textures/ui/GuiImagePlaceholder.png"))
packed__.set(71, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(71, "BackgroundColor", BrickColor.new(1001))
packed__.set(71, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(71, "BackgroundTransparency", 1)
packed__.set(71, "BorderColor", BrickColor.new(1003))
packed__.set(71, "BorderColor3", Color3.new(0, 0, 0))
task.wait()
packed__.set(71, "BorderSizePixel", 0)
packed__.set(71, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(71, "Size", UDim2.new(0.75, 0, 0.75, 0))
packed__.set(71, "Transparency", 1)
packed__.set(72, "Name", "Import")
packed__.set(73, "Name", "ImportMapDataAppUI")
packed__.set(73, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(73, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(73, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(73, "ScrollBarImageColor3", Color3.new(0, 0, 0))
packed__.set(73, "ScrollBarImageTransparency", 0.5)
packed__.set(73, "ScrollBarThickness", 6)
packed__.set(73, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(73, "Active", true)
packed__.set(73, "BackgroundColor", BrickColor.new(1001))
packed__.set(73, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(73, "BackgroundTransparency", 1)
packed__.set(73, "BorderColor", BrickColor.new(1003))
packed__.set(73, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(73, "BorderSizePixel", 0)
packed__.set(73, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(73, "Transparency", 1)
packed__.set(74, "Name", "MapName")
packed__.set(74, "ClearTextOnFocus", false)
packed__.set(74, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(74, "PlaceholderText", "Map name")
packed__.set(74, "Text", "")
packed__.set(74, "TextColor", BrickColor.new(1001))
packed__.set(74, "TextColor3", Color3.new(1, 1, 1))
packed__.set(74, "TextSize", 15)
packed__.set(74, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(74, "TextYAlignment", Enum.TextYAlignment.Top)
task.wait()
packed__.set(74, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(74, "BackgroundColor", BrickColor.new(1001))
packed__.set(74, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(74, "BackgroundTransparency", 1)
packed__.set(74, "BorderColor", BrickColor.new(1003))
packed__.set(74, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(74, "BorderSizePixel", 0)
packed__.set(74, "Size", UDim2.new(1, 0, 0, 0))
packed__.set(74, "Transparency", 1)
packed__.set(75, "Name", "TextBox")
packed__.set(75, "ClearTextOnFocus", false)
packed__.set(75, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(75, "PlaceholderText", "Map data to import")
packed__.set(75, "Text", "")
packed__.set(75, "TextColor", BrickColor.new(1001))
packed__.set(75, "TextColor3", Color3.new(1, 1, 1))
packed__.set(75, "TextSize", 15)
packed__.set(75, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(75, "TextYAlignment", Enum.TextYAlignment.Top)
packed__.set(75, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(75, "BackgroundColor", BrickColor.new(1001))
packed__.set(75, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(75, "BackgroundTransparency", 1)
packed__.set(75, "BorderColor", BrickColor.new(1003))
packed__.set(75, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(75, "BorderSizePixel", 0)
packed__.set(75, "Size", UDim2.new(1, 0, 0, 0))
packed__.set(75, "Transparency", 1)
packed__.set(76, "Name", "UIListLayout")
packed__.set(76, "Padding", UDim.new(0, 5))
packed__.set(76, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(77, "Name", "DataVieverUI")
task.wait()
packed__.set(77, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(77, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(77, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(77, "ScrollBarImageColor3", Color3.new(0, 0, 0))
packed__.set(77, "ScrollBarImageTransparency", 0.5)
packed__.set(77, "ScrollBarThickness", 6)
packed__.set(77, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(77, "Active", true)
packed__.set(77, "BackgroundColor", BrickColor.new(1001))
packed__.set(77, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(77, "BackgroundTransparency", 1)
packed__.set(77, "BorderColor", BrickColor.new(1003))
packed__.set(77, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(77, "BorderSizePixel", 0)
packed__.set(77, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(77, "Transparency", 1)
packed__.set(78, "Name", "MapName")
packed__.set(78, "BackgroundColor", BrickColor.new(1003))
packed__.set(78, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(78, "BackgroundTransparency", 0.60000002384185791)
packed__.set(78, "BorderColor", BrickColor.new(1003))
packed__.set(78, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(78, "BorderSizePixel", 0)
packed__.set(78, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(78, "Transparency", 0.60000002384185791)
packed__.set(79, "Name", "UICorner")
packed__.set(80, "Name", "UIPadding")
packed__.set(80, "PaddingBottom", UDim.new(0, 5))
packed__.set(80, "PaddingLeft", UDim.new(0, 5))
packed__.set(80, "PaddingRight", UDim.new(0, 5))
packed__.set(80, "PaddingTop", UDim.new(0, 5))
packed__.set(81, "Name", "Information")
task.wait()
packed__.set(81, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(81, "Text", "Map name")
packed__.set(81, "TextColor", BrickColor.new(1001))
packed__.set(81, "TextColor3", Color3.new(1, 1, 1))
packed__.set(81, "TextScaled", true)
packed__.set(81, "TextSize", 14)
packed__.set(81, "TextWrapped", true)
packed__.set(81, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(81, "BackgroundColor", BrickColor.new(1001))
packed__.set(81, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(81, "BackgroundTransparency", 1)
packed__.set(81, "BorderColor", BrickColor.new(1003))
packed__.set(81, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(81, "BorderSizePixel", 0)
packed__.set(81, "Size", UDim2.new(0.60000002384185791, 0, 1, 0))
packed__.set(81, "Transparency", 1)
packed__.set(82, "Name", "UIListLayout")
packed__.set(82, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(82, "Padding", UDim.new(0, 5))
packed__.set(82, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(82, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(82, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(82, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(83, "Name", "UIStroke")
packed__.set(83, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(83, "Color", Color3.new(1, 1, 1))
packed__.set(83, "Transparency", 0.80000001192092896)
packed__.set(84, "Name", "TextBoxNormal")
packed__.set(84, "ClearTextOnFocus", false)
packed__.set(84, "PlaceholderColor3", Color3.new(0.49803924560546875, 0.49803924560546875, 0.49803924560546875))
packed__.set(84, "Text", "")
packed__.set(84, "TextColor", BrickColor.new(1001))
task.wait()
packed__.set(84, "TextColor3", Color3.new(1, 1, 1))
packed__.set(84, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(84, "BackgroundColor", BrickColor.new(1003))
packed__.set(84, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(84, "BackgroundTransparency", 0.60000002384185791)
packed__.set(84, "BorderColor", BrickColor.new(1003))
packed__.set(84, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(84, "BorderSizePixel", 0)
packed__.set(84, "LayoutOrder", 1)
packed__.set(84, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(84, "Size", UDim2.new(0.40000000596046448, 0, 1, 0))
packed__.set(84, "Transparency", 0.60000002384185791)
packed__.set(85, "Name", "UIPadding")
packed__.set(85, "PaddingBottom", UDim.new(0, 5))
packed__.set(85, "PaddingLeft", UDim.new(0, 5))
packed__.set(85, "PaddingRight", UDim.new(0, 5))
packed__.set(85, "PaddingTop", UDim.new(0, 5))
packed__.set(86, "Name", "UIStroke")
packed__.set(86, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(86, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(86, "Color", Color3.new(1, 1, 1))
packed__.set(86, "Thickness", 2)
packed__.set(86, "Transparency", 0.80000001192092896)
packed__.set(87, "Name", "UICorner")
packed__.set(88, "Name", "DeleteMap")
packed__.set(88, "Active", false)
packed__.set(88, "BackgroundColor", BrickColor.new(1004))
packed__.set(88, "BackgroundColor3", Color3.new(1, 0, 0.015686275437474251))
packed__.set(88, "BackgroundTransparency", 0.60000002384185791)
packed__.set(88, "BorderColor", BrickColor.new(1003))
packed__.set(88, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(88, "BorderSizePixel", 0)
task.wait()
packed__.set(88, "LayoutOrder", 10)
packed__.set(88, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(88, "Transparency", 0.60000002384185791)
packed__.set(89, "Name", "UICorner")
packed__.set(90, "Name", "UIStroke")
packed__.set(90, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(90, "Thickness", 2.5)
packed__.set(90, "Transparency", 0.80000001192092896)
packed__.set(91, "Name", "UIPadding")
packed__.set(91, "PaddingBottom", UDim.new(0, 5))
packed__.set(91, "PaddingLeft", UDim.new(0, 5))
packed__.set(91, "PaddingRight", UDim.new(0, 5))
packed__.set(91, "PaddingTop", UDim.new(0, 5))
packed__.set(92, "Name", "Information")
packed__.set(92, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(92, "Text", "Delete map")
packed__.set(92, "TextColor", BrickColor.new(1001))
packed__.set(92, "TextColor3", Color3.new(1, 1, 1))
packed__.set(92, "TextScaled", true)
packed__.set(92, "TextSize", 14)
packed__.set(92, "TextWrapped", true)
packed__.set(92, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(92, "BackgroundColor", BrickColor.new(1001))
packed__.set(92, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(92, "BackgroundTransparency", 1)
packed__.set(92, "BorderColor", BrickColor.new(1003))
packed__.set(92, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(92, "BorderSizePixel", 0)
packed__.set(92, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(92, "Transparency", 1)
packed__.set(93, "Name", "UIListLayout")
packed__.set(93, "Padding", UDim.new(0, 5))
task.wait()
packed__.set(93, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(93, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(94, "Name", "CopyMapInformation")
packed__.set(94, "Active", false)
packed__.set(94, "BackgroundColor", BrickColor.new(1003))
packed__.set(94, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(94, "BackgroundTransparency", 0.60000002384185791)
packed__.set(94, "BorderColor", BrickColor.new(1003))
packed__.set(94, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(94, "BorderSizePixel", 0)
packed__.set(94, "LayoutOrder", 9)
packed__.set(94, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(94, "Transparency", 0.60000002384185791)
packed__.set(95, "Name", "UICorner")
packed__.set(96, "Name", "UIStroke")
packed__.set(96, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(96, "Color", Color3.new(1, 1, 1))
packed__.set(96, "Transparency", 0.80000001192092896)
packed__.set(97, "Name", "UIPadding")
packed__.set(97, "PaddingBottom", UDim.new(0, 5))
packed__.set(97, "PaddingLeft", UDim.new(0, 5))
packed__.set(97, "PaddingRight", UDim.new(0, 5))
packed__.set(97, "PaddingTop", UDim.new(0, 5))
packed__.set(98, "Name", "Information")
packed__.set(98, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(98, "Text", "Copy map information")
packed__.set(98, "TextColor", BrickColor.new(1001))
packed__.set(98, "TextColor3", Color3.new(1, 1, 1))
packed__.set(98, "TextScaled", true)
packed__.set(98, "TextSize", 14)
packed__.set(98, "TextWrapped", true)
packed__.set(98, "TextXAlignment", Enum.TextXAlignment.Left)
task.wait()
packed__.set(98, "BackgroundColor", BrickColor.new(1001))
packed__.set(98, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(98, "BackgroundTransparency", 1)
packed__.set(98, "BorderColor", BrickColor.new(1003))
packed__.set(98, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(98, "BorderSizePixel", 0)
packed__.set(98, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(98, "Transparency", 1)
packed__.set(99, "Name", "ImportMap")
packed__.set(99, "Active", false)
packed__.set(99, "BackgroundColor", BrickColor.new(1013))
packed__.set(99, "BackgroundColor3", Color3.new(0, 0.56862747669219971, 1))
packed__.set(99, "BackgroundTransparency", 0.60000002384185791)
packed__.set(99, "BorderColor", BrickColor.new(1003))
packed__.set(99, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(99, "BorderSizePixel", 0)
packed__.set(99, "LayoutOrder", 9)
packed__.set(99, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(99, "Transparency", 0.60000002384185791)
packed__.set(100, "Name", "UICorner")
packed__.set(101, "Name", "UIStroke")
packed__.set(101, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(101, "Color", Color3.new(1, 1, 1))
packed__.set(101, "Transparency", 0.80000001192092896)
packed__.set(102, "Name", "UIPadding")
packed__.set(102, "PaddingBottom", UDim.new(0, 5))
packed__.set(102, "PaddingLeft", UDim.new(0, 5))
packed__.set(102, "PaddingRight", UDim.new(0, 5))
packed__.set(102, "PaddingTop", UDim.new(0, 5))
packed__.set(103, "Name", "Information")
packed__.set(103, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(103, "Text", "Import map")
task.wait()
packed__.set(103, "TextColor", BrickColor.new(1001))
packed__.set(103, "TextColor3", Color3.new(1, 1, 1))
packed__.set(103, "TextScaled", true)
packed__.set(103, "TextSize", 14)
packed__.set(103, "TextWrapped", true)
packed__.set(103, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(103, "BackgroundColor", BrickColor.new(1001))
packed__.set(103, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(103, "BackgroundTransparency", 1)
packed__.set(103, "BorderColor", BrickColor.new(1003))
packed__.set(103, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(103, "BorderSizePixel", 0)
packed__.set(103, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(103, "Transparency", 1)
packed__.set(104, "Name", "ImportAppUI")
packed__.set(104, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(104, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(104, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(104, "ScrollBarImageColor3", Color3.new(0, 0, 0))
packed__.set(104, "ScrollBarImageTransparency", 0.60000002384185791)
packed__.set(104, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(104, "Active", true)
packed__.set(104, "BackgroundColor", BrickColor.new(1001))
packed__.set(104, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(104, "BackgroundTransparency", 1)
packed__.set(104, "BorderColor", BrickColor.new(1003))
packed__.set(104, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(104, "BorderSizePixel", 0)
packed__.set(104, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(104, "Transparency", 1)
packed__.set(105, "Name", "UIListLayout")
packed__.set(105, "Padding", UDim.new(0, 5))
task.wait()
packed__.set(105, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(105, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(106, "Name", "UIPadding")
packed__.set(106, "PaddingRight", UDim.new(0, 5))
packed__.set(107, "Name", "Example")
packed__.set(107, "TextColor", BrickColor.new(1001))
packed__.set(107, "TextColor3", Color3.new(1, 1, 1))
packed__.set(107, "TextScaled", true)
packed__.set(107, "TextWrapped", true)
packed__.set(107, "BackgroundColor", BrickColor.new(1003))
packed__.set(107, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(107, "BackgroundTransparency", 0.80000001192092896)
packed__.set(107, "BorderColor", BrickColor.new(1003))
packed__.set(107, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(107, "BorderSizePixel", 0)
packed__.set(107, "Size", UDim2.new(1, 0, 0, 40))
packed__.set(107, "Transparency", 0.80000001192092896)
packed__.set(108, "Name", "UICorner")
packed__.set(109, "Name", "FinishImportUI")
packed__.set(109, "BackgroundColor", BrickColor.new(1001))
packed__.set(109, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(109, "BackgroundTransparency", 1)
packed__.set(109, "BorderColor", BrickColor.new(1003))
packed__.set(109, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(109, "BorderSizePixel", 0)
packed__.set(109, "ClipsDescendants", true)
packed__.set(109, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(109, "Transparency", 1)
packed__.set(110, "Name", "UIListLayout")
packed__.set(110, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(110, "Padding", UDim.new(0, 5))
packed__.set(110, "VerticalFlex", Enum.UIFlexAlignment.Fill)
task.wait()
packed__.set(110, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(110, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(110, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(110, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(111, "Name", "Confirm")
packed__.set(111, "Active", false)
packed__.set(111, "BackgroundColor", BrickColor.new(313))
packed__.set(111, "BackgroundColor3", Color3.new(0.098039224743843079, 0.53333336114883423, 0))
packed__.set(111, "BackgroundTransparency", 0.60000002384185791)
packed__.set(111, "BorderColor", BrickColor.new(1003))
packed__.set(111, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(111, "BorderSizePixel", 0)
packed__.set(111, "LayoutOrder", 3)
packed__.set(111, "Size", UDim2.new(1, -30, 0, 30))
packed__.set(111, "Transparency", 0.60000002384185791)
packed__.set(112, "Name", "UICorner")
packed__.set(113, "Name", "UIStroke")
packed__.set(113, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(113, "Color", Color3.new(1, 1, 1))
packed__.set(113, "Transparency", 0.80000001192092896)
packed__.set(114, "Name", "UIPadding")
packed__.set(114, "PaddingBottom", UDim.new(0, 5))
packed__.set(114, "PaddingLeft", UDim.new(0, 5))
packed__.set(114, "PaddingRight", UDim.new(0, 5))
packed__.set(114, "PaddingTop", UDim.new(0, 5))
packed__.set(115, "Name", "Information")
packed__.set(115, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(115, "Text", "Confirm")
packed__.set(115, "TextColor", BrickColor.new(1001))
packed__.set(115, "TextColor3", Color3.new(1, 1, 1))
packed__.set(115, "TextScaled", true)
packed__.set(115, "TextSize", 14)
task.wait()
packed__.set(115, "TextWrapped", true)
packed__.set(115, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(115, "BackgroundColor", BrickColor.new(1001))
packed__.set(115, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(115, "BackgroundTransparency", 1)
packed__.set(115, "BorderColor", BrickColor.new(1003))
packed__.set(115, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(115, "BorderSizePixel", 0)
packed__.set(115, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(115, "Transparency", 1)
packed__.set(116, "Name", "FinishImportUIAspect")
packed__.set(117, "Name", "Export")
packed__.set(118, "Name", "UI")
packed__.set(118, "BackgroundColor", BrickColor.new(1001))
packed__.set(118, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(118, "BackgroundTransparency", 1)
packed__.set(118, "BorderColor", BrickColor.new(1003))
packed__.set(118, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(118, "BorderSizePixel", 0)
packed__.set(118, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(118, "Transparency", 1)
packed__.set(119, "Name", "UIListLayout")
packed__.set(119, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(119, "Padding", UDim.new(0, 10))
packed__.set(119, "VerticalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(119, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(120, "Name", "ExportName")
packed__.set(120, "ClearTextOnFocus", false)
packed__.set(120, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(120, "PlaceholderText", "Export Name")
packed__.set(120, "Text", "")
packed__.set(120, "TextColor", BrickColor.new(1001))
task.wait()
packed__.set(120, "TextColor3", Color3.new(1, 1, 1))
packed__.set(120, "TextScaled", true)
packed__.set(120, "TextSize", 14)
packed__.set(120, "TextWrapped", true)
packed__.set(120, "BackgroundColor", BrickColor.new(1001))
packed__.set(120, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(120, "BackgroundTransparency", 1)
packed__.set(120, "BorderColor", BrickColor.new(1003))
packed__.set(120, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(120, "BorderSizePixel", 0)
packed__.set(120, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(120, "Transparency", 1)
packed__.set(121, "Name", "Buttons")
packed__.set(121, "BackgroundColor", BrickColor.new(1001))
packed__.set(121, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(121, "BackgroundTransparency", 1)
packed__.set(121, "BorderColor", BrickColor.new(1003))
packed__.set(121, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(121, "BorderSizePixel", 0)
packed__.set(121, "Position", UDim2.new(-0.01568981260061264, 0, 0.52182269096374512, 0))
packed__.set(121, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(121, "Transparency", 1)
packed__.set(122, "Name", "UIListLayout")
packed__.set(122, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(122, "Padding", UDim.new(0, 10))
packed__.set(122, "VerticalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(122, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(122, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(122, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(122, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(123, "Name", "ExportArea")
packed__.set(123, "Text", "Export Area")
task.wait()
packed__.set(123, "TextColor", BrickColor.new(1001))
packed__.set(123, "TextColor3", Color3.new(1, 1, 1))
packed__.set(123, "TextScaled", true)
packed__.set(123, "TextWrapped", true)
packed__.set(123, "BackgroundColor", BrickColor.new(1003))
packed__.set(123, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(123, "BackgroundTransparency", 0.80000001192092896)
packed__.set(123, "BorderColor", BrickColor.new(1003))
packed__.set(123, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(123, "BorderSizePixel", 0)
packed__.set(123, "Size", UDim2.new(0, 100, 0, 100))
packed__.set(123, "Transparency", 0.80000001192092896)
packed__.set(124, "Name", "UICorner")
packed__.set(125, "Name", "ExportAll")
packed__.set(125, "Text", "Export All")
packed__.set(125, "TextColor", BrickColor.new(1001))
packed__.set(125, "TextColor3", Color3.new(1, 1, 1))
packed__.set(125, "TextScaled", true)
packed__.set(125, "TextWrapped", true)
packed__.set(125, "BackgroundColor", BrickColor.new(1003))
packed__.set(125, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(125, "BackgroundTransparency", 0.80000001192092896)
packed__.set(125, "BorderColor", BrickColor.new(1003))
packed__.set(125, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(125, "BorderSizePixel", 0)
packed__.set(125, "Size", UDim2.new(0, 100, 0, 100))
packed__.set(125, "Transparency", 0.80000001192092896)
packed__.set(126, "Name", "UICorner")
packed__.set(127, "Name", "UIAspectRatioConstraint")
packed__.set(127, "AspectRatio", 1.3266359567642212)
packed__.set(128, "Name", "HandleConfigurerTab2")
packed__.set(128, "BackgroundColor", BrickColor.new(1001))
task.wait()
packed__.set(128, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(128, "BackgroundTransparency", 1)
packed__.set(128, "BorderColor", BrickColor.new(1003))
packed__.set(128, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(128, "BorderSizePixel", 0)
packed__.set(128, "ClipsDescendants", true)
packed__.set(128, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(128, "Transparency", 1)
packed__.set(129, "Name", "UIListLayout")
packed__.set(129, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(129, "Padding", UDim.new(0, 5))
packed__.set(129, "VerticalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(129, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(129, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(129, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(129, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(130, "Name", "Cancel")
packed__.set(130, "Active", false)
packed__.set(130, "BackgroundColor", BrickColor.new(327))
packed__.set(130, "BackgroundColor3", Color3.new(0.70588237047195435, 0, 0.011764707043766975))
packed__.set(130, "BackgroundTransparency", 0.60000002384185791)
packed__.set(130, "BorderColor", BrickColor.new(1003))
packed__.set(130, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(130, "BorderSizePixel", 0)
packed__.set(130, "LayoutOrder", 2)
packed__.set(130, "Size", UDim2.new(1, -30, 0, 30))
packed__.set(130, "Transparency", 0.60000002384185791)
packed__.set(131, "Name", "UICorner")
packed__.set(132, "Name", "UIStroke")
packed__.set(132, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(132, "Color", Color3.new(1, 1, 1))
packed__.set(132, "Transparency", 0.80000001192092896)
task.wait()
packed__.set(133, "Name", "UIPadding")
packed__.set(133, "PaddingBottom", UDim.new(0, 5))
packed__.set(133, "PaddingLeft", UDim.new(0, 5))
packed__.set(133, "PaddingRight", UDim.new(0, 5))
packed__.set(133, "PaddingTop", UDim.new(0, 5))
packed__.set(134, "Name", "Information")
packed__.set(134, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(134, "Text", "Cancel")
packed__.set(134, "TextColor", BrickColor.new(1001))
packed__.set(134, "TextColor3", Color3.new(1, 1, 1))
packed__.set(134, "TextScaled", true)
packed__.set(134, "TextSize", 14)
packed__.set(134, "TextWrapped", true)
packed__.set(134, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(134, "BackgroundColor", BrickColor.new(1001))
packed__.set(134, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(134, "BackgroundTransparency", 1)
packed__.set(134, "BorderColor", BrickColor.new(1003))
packed__.set(134, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(134, "BorderSizePixel", 0)
packed__.set(134, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(134, "Transparency", 1)
packed__.set(135, "Name", "Confirm")
packed__.set(135, "Active", false)
packed__.set(135, "BackgroundColor", BrickColor.new(313))
packed__.set(135, "BackgroundColor3", Color3.new(0.098039224743843079, 0.53333336114883423, 0))
packed__.set(135, "BackgroundTransparency", 0.60000002384185791)
packed__.set(135, "BorderColor", BrickColor.new(1003))
packed__.set(135, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(135, "BorderSizePixel", 0)
packed__.set(135, "LayoutOrder", 3)
packed__.set(135, "Size", UDim2.new(1, -30, 0, 30))
task.wait()
packed__.set(135, "Transparency", 0.60000002384185791)
packed__.set(136, "Name", "UICorner")
packed__.set(137, "Name", "UIStroke")
packed__.set(137, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(137, "Color", Color3.new(1, 1, 1))
packed__.set(137, "Transparency", 0.80000001192092896)
packed__.set(138, "Name", "UIPadding")
packed__.set(138, "PaddingBottom", UDim.new(0, 5))
packed__.set(138, "PaddingLeft", UDim.new(0, 5))
packed__.set(138, "PaddingRight", UDim.new(0, 5))
packed__.set(138, "PaddingTop", UDim.new(0, 5))
packed__.set(139, "Name", "Information")
packed__.set(139, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(139, "Text", "Confirm")
packed__.set(139, "TextColor", BrickColor.new(1001))
packed__.set(139, "TextColor3", Color3.new(1, 1, 1))
packed__.set(139, "TextScaled", true)
packed__.set(139, "TextSize", 14)
packed__.set(139, "TextWrapped", true)
packed__.set(139, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(139, "BackgroundColor", BrickColor.new(1001))
packed__.set(139, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(139, "BackgroundTransparency", 1)
packed__.set(139, "BorderColor", BrickColor.new(1003))
packed__.set(139, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(139, "BorderSizePixel", 0)
packed__.set(139, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(139, "Transparency", 1)
packed__.set(140, "Name", "MapStealerConfigs")
packed__.set(141, "Name", "HandleConfigurerTab1")
packed__.set(141, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(141, "CanvasSize", UDim2.new(0, 0, 0, 0))
task.wait()
packed__.set(141, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(141, "ScrollBarImageColor3", Color3.new(0, 0, 0))
packed__.set(141, "ScrollBarImageTransparency", 0.60000002384185791)
packed__.set(141, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(141, "Active", true)
packed__.set(141, "BackgroundColor", BrickColor.new(1001))
packed__.set(141, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(141, "BackgroundTransparency", 1)
packed__.set(141, "BorderColor", BrickColor.new(1003))
packed__.set(141, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(141, "BorderSizePixel", 0)
packed__.set(141, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(141, "Transparency", 1)
packed__.set(142, "Name", "UIListLayout")
packed__.set(142, "Padding", UDim.new(0, 5))
packed__.set(142, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(143, "Name", "UIPadding")
packed__.set(143, "PaddingRight", UDim.new(0, 5))
packed__.set(144, "Name", "CopyDependencies")
packed__.set(144, "BackgroundColor", BrickColor.new(1003))
packed__.set(144, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(144, "BackgroundTransparency", 0.60000002384185791)
packed__.set(144, "BorderColor", BrickColor.new(1003))
packed__.set(144, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(144, "BorderSizePixel", 0)
packed__.set(144, "LayoutOrder", 2)
packed__.set(144, "Size", UDim2.new(1, -30, 0, 30))
packed__.set(144, "Transparency", 0.60000002384185791)
packed__.set(145, "Name", "ToggleButton")
packed__.set(145, "Image", "rbxasset://textures/ui/GuiImagePlaceholder.png")
packed__.set(145, "ImageContent", Content.fromUri("rbxasset://textures/ui/GuiImagePlaceholder.png"))
packed__.set(145, "ImageTransparency", 1)
task.wait()
packed__.set(145, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(145, "BackgroundColor", BrickColor.new(1003))
packed__.set(145, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(145, "BackgroundTransparency", 0.60000002384185791)
packed__.set(145, "BorderColor", BrickColor.new(1003))
packed__.set(145, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(145, "BorderSizePixel", 0)
packed__.set(145, "LayoutOrder", 1)
packed__.set(145, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(145, "Size", UDim2.new(0.25, 0, 1, 0))
packed__.set(145, "Transparency", 0.60000002384185791)
packed__.set(146, "Name", "UICorner")
packed__.set(146, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(146, "BottomRightRadius", UDim.new(1, 0))
packed__.set(146, "CornerRadius", UDim.new(1, 0))
packed__.set(146, "TopLeftRadius", UDim.new(1, 0))
packed__.set(146, "TopRightRadius", UDim.new(1, 0))
packed__.set(147, "Name", "UIPadding")
packed__.set(147, "PaddingBottom", UDim.new(0, 5))
packed__.set(147, "PaddingLeft", UDim.new(0, 5))
packed__.set(147, "PaddingRight", UDim.new(0, 5))
packed__.set(147, "PaddingTop", UDim.new(0, 5))
packed__.set(148, "Name", "ToggleCirculo")
packed__.set(148, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(148, "BackgroundColor", BrickColor.new(1001))
packed__.set(148, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(148, "BackgroundTransparency", 0.60000002384185791)
packed__.set(148, "BorderColor", BrickColor.new(1003))
packed__.set(148, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(148, "BorderSizePixel", 0)
packed__.set(148, "Interactable", false)
packed__.set(148, "Position", UDim2.new(0, 0, 0.5, 0))
task.wait()
packed__.set(148, "Size", UDim2.new(0, 100, 1, 0))
packed__.set(148, "Transparency", 0.60000002384185791)
packed__.set(149, "Name", "UICorner")
packed__.set(149, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(149, "BottomRightRadius", UDim.new(1, 0))
packed__.set(149, "CornerRadius", UDim.new(1, 0))
packed__.set(149, "TopLeftRadius", UDim.new(1, 0))
packed__.set(149, "TopRightRadius", UDim.new(1, 0))
packed__.set(150, "Name", "UIAspectRatioConstraint")
packed__.set(151, "Name", "UIStroke")
packed__.set(151, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(151, "Color", Color3.new(1, 1, 1))
packed__.set(151, "Thickness", 2)
packed__.set(151, "Transparency", 0.80000001192092896)
packed__.set(152, "Name", "UIAspectRatioConstraint")
packed__.set(152, "AspectRatio", 1.6000000238418579)
packed__.set(153, "Name", "UICorner")
packed__.set(154, "Name", "UIPadding")
packed__.set(154, "PaddingBottom", UDim.new(0, 5))
packed__.set(154, "PaddingLeft", UDim.new(0, 5))
packed__.set(154, "PaddingRight", UDim.new(0, 5))
packed__.set(154, "PaddingTop", UDim.new(0, 5))
packed__.set(155, "Name", "Information")
packed__.set(155, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(155, "Text", "Copy dependencies")
packed__.set(155, "TextColor", BrickColor.new(1001))
packed__.set(155, "TextColor3", Color3.new(1, 1, 1))
packed__.set(155, "TextScaled", true)
packed__.set(155, "TextSize", 14)
packed__.set(155, "TextWrapped", true)
packed__.set(155, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(155, "BackgroundColor", BrickColor.new(1001))
task.wait()
packed__.set(155, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(155, "BackgroundTransparency", 1)
packed__.set(155, "BorderColor", BrickColor.new(1003))
packed__.set(155, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(155, "BorderSizePixel", 0)
packed__.set(155, "Size", UDim2.new(0.75, 0, 1, 0))
packed__.set(155, "Transparency", 1)
packed__.set(156, "Name", "UIListLayout")
packed__.set(156, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(156, "Padding", UDim.new(0, 5))
packed__.set(156, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(156, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(156, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(156, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(157, "Name", "UIStroke")
packed__.set(157, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(157, "Color", Color3.new(1, 1, 1))
packed__.set(157, "Transparency", 0.80000001192092896)
packed__.set(158, "Name", "Grid")
packed__.set(158, "BackgroundColor", BrickColor.new(1003))
packed__.set(158, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(158, "BackgroundTransparency", 0.60000002384185791)
packed__.set(158, "BorderColor", BrickColor.new(1003))
packed__.set(158, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(158, "BorderSizePixel", 0)
packed__.set(158, "LayoutOrder", 2)
packed__.set(158, "Size", UDim2.new(1, -30, 0, 30))
packed__.set(158, "Transparency", 0.60000002384185791)
packed__.set(159, "Name", "UICorner")
packed__.set(160, "Name", "UIPadding")
packed__.set(160, "PaddingBottom", UDim.new(0, 5))
packed__.set(160, "PaddingLeft", UDim.new(0, 5))
task.wait()
packed__.set(160, "PaddingRight", UDim.new(0, 5))
packed__.set(160, "PaddingTop", UDim.new(0, 5))
packed__.set(161, "Name", "Information")
packed__.set(161, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(161, "Text", "Grid")
packed__.set(161, "TextColor", BrickColor.new(1001))
packed__.set(161, "TextColor3", Color3.new(1, 1, 1))
packed__.set(161, "TextScaled", true)
packed__.set(161, "TextSize", 14)
packed__.set(161, "TextWrapped", true)
packed__.set(161, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(161, "BackgroundColor", BrickColor.new(1001))
packed__.set(161, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(161, "BackgroundTransparency", 1)
packed__.set(161, "BorderColor", BrickColor.new(1003))
packed__.set(161, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(161, "BorderSizePixel", 0)
packed__.set(161, "Size", UDim2.new(0.60000002384185791, 0, 1, 0))
packed__.set(161, "Transparency", 1)
packed__.set(162, "Name", "UIListLayout")
packed__.set(162, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(162, "Padding", UDim.new(0, 5))
packed__.set(162, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(162, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(162, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(162, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(163, "Name", "UIStroke")
packed__.set(163, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(163, "Color", Color3.new(1, 1, 1))
packed__.set(163, "Transparency", 0.80000001192092896)
packed__.set(164, "Name", "TextBoxNumerico")
packed__.set(164, "ClearTextOnFocus", false)
task.wait()
packed__.set(164, "PlaceholderColor3", Color3.new(0.49803924560546875, 0.49803924560546875, 0.49803924560546875))
packed__.set(164, "Text", "4.5")
packed__.set(164, "TextColor", BrickColor.new(1001))
packed__.set(164, "TextColor3", Color3.new(1, 1, 1))
packed__.set(164, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(164, "BackgroundColor", BrickColor.new(1003))
packed__.set(164, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(164, "BackgroundTransparency", 0.60000002384185791)
packed__.set(164, "BorderColor", BrickColor.new(1003))
packed__.set(164, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(164, "BorderSizePixel", 0)
packed__.set(164, "LayoutOrder", 1)
packed__.set(164, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(164, "Size", UDim2.new(0.40000000596046448, 0, 1, 0))
packed__.set(164, "Transparency", 0.60000002384185791)
packed__.set(165, "Name", "UIPadding")
packed__.set(165, "PaddingBottom", UDim.new(0, 5))
packed__.set(165, "PaddingLeft", UDim.new(0, 5))
packed__.set(165, "PaddingRight", UDim.new(0, 5))
packed__.set(165, "PaddingTop", UDim.new(0, 5))
packed__.set(166, "Name", "UIStroke")
packed__.set(166, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(166, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(166, "Color", Color3.new(1, 1, 1))
packed__.set(166, "Thickness", 2)
packed__.set(166, "Transparency", 0.80000001192092896)
packed__.set(167, "Name", "UICorner")
packed__.set(168, "Name", "GridEnabled")
packed__.set(168, "BackgroundColor", BrickColor.new(1003))
packed__.set(168, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(168, "BackgroundTransparency", 0.60000002384185791)
packed__.set(168, "BorderColor", BrickColor.new(1003))
task.wait()
packed__.set(168, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(168, "BorderSizePixel", 0)
packed__.set(168, "LayoutOrder", 2)
packed__.set(168, "Size", UDim2.new(1, -30, 0, 30))
packed__.set(168, "Transparency", 0.60000002384185791)
packed__.set(169, "Name", "ToggleButton")
packed__.set(169, "Image", "rbxasset://textures/ui/GuiImagePlaceholder.png")
packed__.set(169, "ImageContent", Content.fromUri("rbxasset://textures/ui/GuiImagePlaceholder.png"))
packed__.set(169, "ImageTransparency", 1)
packed__.set(169, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(169, "BackgroundColor", BrickColor.new(1003))
packed__.set(169, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(169, "BackgroundTransparency", 0.60000002384185791)
packed__.set(169, "BorderColor", BrickColor.new(1003))
packed__.set(169, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(169, "BorderSizePixel", 0)
packed__.set(169, "LayoutOrder", 1)
packed__.set(169, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(169, "Size", UDim2.new(0.25, 0, 1, 0))
packed__.set(169, "Transparency", 0.60000002384185791)
packed__.set(170, "Name", "UICorner")
packed__.set(170, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(170, "BottomRightRadius", UDim.new(1, 0))
packed__.set(170, "CornerRadius", UDim.new(1, 0))
packed__.set(170, "TopLeftRadius", UDim.new(1, 0))
packed__.set(170, "TopRightRadius", UDim.new(1, 0))
packed__.set(171, "Name", "UIPadding")
packed__.set(171, "PaddingBottom", UDim.new(0, 5))
packed__.set(171, "PaddingLeft", UDim.new(0, 5))
packed__.set(171, "PaddingRight", UDim.new(0, 5))
packed__.set(171, "PaddingTop", UDim.new(0, 5))
packed__.set(172, "Name", "ToggleCirculo")
task.wait()
packed__.set(172, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(172, "BackgroundColor", BrickColor.new(1001))
packed__.set(172, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(172, "BackgroundTransparency", 0.60000002384185791)
packed__.set(172, "BorderColor", BrickColor.new(1003))
packed__.set(172, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(172, "BorderSizePixel", 0)
packed__.set(172, "Interactable", false)
packed__.set(172, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(172, "Size", UDim2.new(0, 100, 1, 0))
packed__.set(172, "Transparency", 0.60000002384185791)
packed__.set(173, "Name", "UICorner")
packed__.set(173, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(173, "BottomRightRadius", UDim.new(1, 0))
packed__.set(173, "CornerRadius", UDim.new(1, 0))
packed__.set(173, "TopLeftRadius", UDim.new(1, 0))
packed__.set(173, "TopRightRadius", UDim.new(1, 0))
packed__.set(174, "Name", "UIAspectRatioConstraint")
packed__.set(175, "Name", "UIStroke")
packed__.set(175, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(175, "Color", Color3.new(1, 1, 1))
packed__.set(175, "Thickness", 2)
packed__.set(175, "Transparency", 0.80000001192092896)
packed__.set(176, "Name", "UIAspectRatioConstraint")
packed__.set(176, "AspectRatio", 1.6000000238418579)
packed__.set(177, "Name", "UICorner")
packed__.set(178, "Name", "UIPadding")
packed__.set(178, "PaddingBottom", UDim.new(0, 5))
packed__.set(178, "PaddingLeft", UDim.new(0, 5))
packed__.set(178, "PaddingRight", UDim.new(0, 5))
packed__.set(178, "PaddingTop", UDim.new(0, 5))
packed__.set(179, "Name", "Information")
task.wait()
packed__.set(179, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(179, "Text", "Grid is enabled?")
packed__.set(179, "TextColor", BrickColor.new(1001))
packed__.set(179, "TextColor3", Color3.new(1, 1, 1))
packed__.set(179, "TextScaled", true)
packed__.set(179, "TextSize", 14)
packed__.set(179, "TextWrapped", true)
packed__.set(179, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(179, "BackgroundColor", BrickColor.new(1001))
packed__.set(179, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(179, "BackgroundTransparency", 1)
packed__.set(179, "BorderColor", BrickColor.new(1003))
packed__.set(179, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(179, "BorderSizePixel", 0)
packed__.set(179, "Size", UDim2.new(0.75, 0, 1, 0))
packed__.set(179, "Transparency", 1)
packed__.set(180, "Name", "UIListLayout")
packed__.set(180, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(180, "Padding", UDim.new(0, 5))
packed__.set(180, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(180, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(180, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(180, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(181, "Name", "UIStroke")
packed__.set(181, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(181, "Color", Color3.new(1, 1, 1))
packed__.set(181, "Transparency", 0.80000001192092896)
packed__.set(182, "Name", "HandleConfigurerTab3")
packed__.set(182, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(182, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(182, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(182, "ScrollBarImageColor3", Color3.new(0, 0, 0))
task.wait()
packed__.set(182, "ScrollBarImageTransparency", 0.60000002384185791)
packed__.set(182, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(182, "Active", true)
packed__.set(182, "BackgroundColor", BrickColor.new(1001))
packed__.set(182, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(182, "BackgroundTransparency", 1)
packed__.set(182, "BorderColor", BrickColor.new(1003))
packed__.set(182, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(182, "BorderSizePixel", 0)
packed__.set(182, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(182, "Transparency", 1)
packed__.set(183, "Name", "UIListLayout")
packed__.set(183, "Padding", UDim.new(0, 5))
packed__.set(183, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(184, "Name", "UIPadding")
packed__.set(184, "PaddingRight", UDim.new(0, 5))
packed__.set(185, "Name", "MoveTool")
packed__.set(185, "Active", false)
packed__.set(185, "BackgroundColor", BrickColor.new(303))
packed__.set(185, "BackgroundColor3", Color3.new(0.0039215688593685627, 0.16862745583057404, 0.74901962280273438))
packed__.set(185, "BackgroundTransparency", 0.60000002384185791)
packed__.set(185, "BorderColor", BrickColor.new(1003))
packed__.set(185, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(185, "BorderSizePixel", 0)
packed__.set(185, "LayoutOrder", 2)
packed__.set(185, "Size", UDim2.new(1, -30, 0, 30))
packed__.set(185, "Transparency", 0.60000002384185791)
packed__.set(186, "Name", "UICorner")
packed__.set(187, "Name", "UIStroke")
packed__.set(187, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(187, "Color", Color3.new(1, 1, 1))
packed__.set(187, "Transparency", 0.80000001192092896)
task.wait()
packed__.set(188, "Name", "UIPadding")
packed__.set(188, "PaddingBottom", UDim.new(0, 5))
packed__.set(188, "PaddingLeft", UDim.new(0, 5))
packed__.set(188, "PaddingRight", UDim.new(0, 5))
packed__.set(188, "PaddingTop", UDim.new(0, 5))
packed__.set(189, "Name", "Information")
packed__.set(189, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(189, "Text", "Set Move Tool")
packed__.set(189, "TextColor", BrickColor.new(1001))
packed__.set(189, "TextColor3", Color3.new(1, 1, 1))
packed__.set(189, "TextScaled", true)
packed__.set(189, "TextSize", 14)
packed__.set(189, "TextWrapped", true)
packed__.set(189, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(189, "BackgroundColor", BrickColor.new(1001))
packed__.set(189, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(189, "BackgroundTransparency", 1)
packed__.set(189, "BorderColor", BrickColor.new(1003))
packed__.set(189, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(189, "BorderSizePixel", 0)
packed__.set(189, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(189, "Transparency", 1)
packed__.set(190, "Name", "ResizeButton")
packed__.set(190, "Active", false)
packed__.set(190, "BackgroundColor", BrickColor.new(1014))
packed__.set(190, "BackgroundColor3", Color3.new(0.69019609689712524, 0.51764708757400513, 0))
packed__.set(190, "BackgroundTransparency", 0.60000002384185791)
packed__.set(190, "BorderColor", BrickColor.new(1003))
packed__.set(190, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(190, "BorderSizePixel", 0)
packed__.set(190, "LayoutOrder", 3)
packed__.set(190, "Size", UDim2.new(1, -30, 0, 30))
task.wait()
packed__.set(190, "Transparency", 0.60000002384185791)
packed__.set(191, "Name", "UICorner")
packed__.set(192, "Name", "UIStroke")
packed__.set(192, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(192, "Color", Color3.new(1, 1, 1))
packed__.set(192, "Transparency", 0.80000001192092896)
packed__.set(193, "Name", "UIPadding")
packed__.set(193, "PaddingBottom", UDim.new(0, 5))
packed__.set(193, "PaddingLeft", UDim.new(0, 5))
packed__.set(193, "PaddingRight", UDim.new(0, 5))
packed__.set(193, "PaddingTop", UDim.new(0, 5))
packed__.set(194, "Name", "Information")
packed__.set(194, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(194, "Text", "Set Resize Tool")
packed__.set(194, "TextColor", BrickColor.new(1001))
packed__.set(194, "TextColor3", Color3.new(1, 1, 1))
packed__.set(194, "TextScaled", true)
packed__.set(194, "TextSize", 14)
packed__.set(194, "TextWrapped", true)
packed__.set(194, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(194, "BackgroundColor", BrickColor.new(1001))
packed__.set(194, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(194, "BackgroundTransparency", 1)
packed__.set(194, "BorderColor", BrickColor.new(1003))
packed__.set(194, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(194, "BorderSizePixel", 0)
packed__.set(194, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(194, "Transparency", 1)
packed__.set(195, "Name", "SafeModeUI")
packed__.set(196, "Name", "UI")
packed__.set(196, "BackgroundColor", BrickColor.new(1001))
packed__.set(196, "BackgroundColor3", Color3.new(1, 1, 1))
task.wait()
packed__.set(196, "BackgroundTransparency", 1)
packed__.set(196, "BorderSizePixel", 0)
packed__.set(196, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(196, "Transparency", 1)
packed__.set(197, "Name", "UIPadding")
packed__.set(197, "PaddingBottom", UDim.new(0, 8))
packed__.set(197, "PaddingLeft", UDim.new(0, 8))
packed__.set(197, "PaddingRight", UDim.new(0, 8))
packed__.set(197, "PaddingTop", UDim.new(0, 8))
packed__.set(198, "Name", "UIListLayout")
packed__.set(198, "Padding", UDim.new(0, 6))
packed__.set(198, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(199, "Name", "Instructions")
packed__.set(199, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(199, "CanvasSize", UDim2.new(1, 0, 0, 0))
packed__.set(199, "ScrollBarThickness", 6)
packed__.set(199, "ScrollingDirection", Enum.ScrollingDirection.Y)
packed__.set(199, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(199, "Active", true)
packed__.set(199, "BackgroundColor", BrickColor.new(149))
packed__.set(199, "BackgroundColor3", Color3.new(0.11764705926179886, 0.11764705926179886, 0.11764705926179886))
packed__.set(199, "BorderSizePixel", 0)
packed__.set(199, "LayoutOrder", 1)
packed__.set(199, "Selectable", false)
packed__.set(199, "Size", UDim2.new(1, 0, 0, 180))
packed__.set(200, "Name", "UIStroke")
packed__.set(200, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(200, "Color", Color3.new(0.47058823704719543, 0.47058823704719543, 0.47058823704719543))
packed__.set(200, "Transparency", 0.40000000596046448)
packed__.set(201, "Name", "UICorner")
packed__.set(201, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(201, "BottomRightRadius", UDim.new(0, 4))
task.wait()
packed__.set(201, "CornerRadius", UDim.new(0, 4))
packed__.set(201, "TopLeftRadius", UDim.new(0, 4))
packed__.set(201, "TopRightRadius", UDim.new(0, 4))
packed__.set(202, "Name", "UIPadding")
packed__.set(202, "PaddingBottom", UDim.new(0, 6))
packed__.set(202, "PaddingLeft", UDim.new(0, 8))
packed__.set(202, "PaddingRight", UDim.new(0, 8))
packed__.set(202, "PaddingTop", UDim.new(0, 6))
packed__.set(203, "Name", "InstructionsText")
packed__.set(203, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(203, "Text", "SAFE DATA SAVING MODE\nThis mode does NOT save files to your device: your maps and configurations only live in this session's memory.\n\nHOW TO EXPORT YOUR DATA:\n1. Export your maps as usual with the tool you always use.\n2. Press \"Copy data\": all your maps and configurations will be copied to the clipboard.\n3. Paste and save the text somewhere safe, such as a notepad.\n4. If you close the session without copying the text, or without pasting it elsewhere, the data is lost.\n\nHOW TO IMPORT IN ANOTHER INSTANCE:\n1. When MapStealer starts, choose safe mode in the initial prompt.\n2. Paste the saved text into the box below, replacing everything already there.\n3. Press \"Import data\" and confirm. Your current maps and configurations will be replaced.\n\nWARNINGS:\n- The text is readable JSON: do not share private data.\n- Do not paste data from untrusted sources.\n- Importing replaces your current data.\n- Do not close the session without copying your data.")
packed__.set(203, "TextColor", BrickColor.new(40))
packed__.set(203, "TextColor3", Color3.new(0.92156863212585449, 0.92156863212585449, 0.92156863212585449))
packed__.set(203, "TextSize", 15)
packed__.set(203, "TextWrapped", true)
packed__.set(203, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(203, "TextYAlignment", Enum.TextYAlignment.Top)
packed__.set(203, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(203, "BackgroundTransparency", 1)
packed__.set(203, "BorderSizePixel", 0)
packed__.set(203, "Size", UDim2.new(1, 0, 0, 0))
packed__.set(203, "Transparency", 1)
packed__.set(204, "Name", "Editor")
packed__.set(204, "ClearTextOnFocus", false)
packed__.set(204, "FontFace", Font.new("rbxasset://fonts/families/Inconsolata.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(204, "MultiLine", true)
packed__.set(204, "PlaceholderColor3", Color3.new(0.54901963472366333, 0.54901963472366333, 0.54901963472366333))
packed__.set(204, "PlaceholderText", "Paste here the JSON text copied from another session...")
packed__.set(204, "Text", "")
packed__.set(204, "TextColor", BrickColor.new(40))
packed__.set(204, "TextColor3", Color3.new(0.92156863212585449, 0.92156863212585449, 0.92156863212585449))
packed__.set(204, "TextSize", 14)
task.wait()
packed__.set(204, "TextWrapped", true)
packed__.set(204, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(204, "TextYAlignment", Enum.TextYAlignment.Top)
packed__.set(204, "BackgroundColor", BrickColor.new(1003))
packed__.set(204, "BackgroundColor3", Color3.new(0.070588238537311554, 0.070588238537311554, 0.070588238537311554))
packed__.set(204, "BorderSizePixel", 0)
packed__.set(204, "ClipsDescendants", true)
packed__.set(204, "LayoutOrder", 2)
packed__.set(204, "Size", UDim2.new(1, 0, 1, -280))
packed__.set(205, "Name", "UIStroke")
packed__.set(205, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(205, "Color", Color3.new(0.47058823704719543, 0.47058823704719543, 0.47058823704719543))
packed__.set(205, "Transparency", 0.40000000596046448)
packed__.set(206, "Name", "UICorner")
packed__.set(206, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(206, "BottomRightRadius", UDim.new(0, 4))
packed__.set(206, "CornerRadius", UDim.new(0, 4))
packed__.set(206, "TopLeftRadius", UDim.new(0, 4))
packed__.set(206, "TopRightRadius", UDim.new(0, 4))
packed__.set(207, "Name", "Buttons")
packed__.set(207, "BackgroundTransparency", 1)
packed__.set(207, "BorderSizePixel", 0)
packed__.set(207, "LayoutOrder", 3)
packed__.set(207, "Size", UDim2.new(1, 0, 0, 36))
packed__.set(207, "Transparency", 1)
packed__.set(208, "Name", "UIListLayout")
packed__.set(208, "Padding", UDim.new(0, 8))
packed__.set(208, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(208, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(208, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(209, "Name", "CopyButton")
packed__.set(209, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
task.wait()
packed__.set(209, "Text", "Copy data")
packed__.set(209, "TextColor", BrickColor.new(1001))
packed__.set(209, "TextColor3", Color3.new(1, 1, 1))
packed__.set(209, "TextSize", 16)
packed__.set(209, "BackgroundColor", BrickColor.new(141))
packed__.set(209, "BackgroundColor3", Color3.new(0.14901961386203766, 0.36078432202339172, 0.21176470816135406))
packed__.set(209, "BorderSizePixel", 0)
packed__.set(209, "LayoutOrder", 1)
packed__.set(209, "Size", UDim2.new(0, 150, 1, 0))
packed__.set(210, "Name", "UICorner")
packed__.set(210, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(210, "BottomRightRadius", UDim.new(0, 4))
packed__.set(210, "CornerRadius", UDim.new(0, 4))
packed__.set(210, "TopLeftRadius", UDim.new(0, 4))
packed__.set(210, "TopRightRadius", UDim.new(0, 4))
packed__.set(211, "Name", "ImportButton")
packed__.set(211, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(211, "Text", "Import data")
packed__.set(211, "TextColor", BrickColor.new(1001))
packed__.set(211, "TextColor3", Color3.new(1, 1, 1))
packed__.set(211, "TextSize", 16)
packed__.set(211, "BackgroundColor", BrickColor.new(154))
packed__.set(211, "BackgroundColor3", Color3.new(0.47058823704719543, 0.17647059261798859, 0.17647059261798859))
packed__.set(211, "BorderSizePixel", 0)
packed__.set(211, "LayoutOrder", 2)
packed__.set(211, "Size", UDim2.new(0, 160, 1, 0))
packed__.set(212, "Name", "UICorner")
packed__.set(212, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(212, "BottomRightRadius", UDim.new(0, 4))
packed__.set(212, "CornerRadius", UDim.new(0, 4))
packed__.set(212, "TopLeftRadius", UDim.new(0, 4))
packed__.set(212, "TopRightRadius", UDim.new(0, 4))
task.wait()
packed__.set(213, "Name", "RefreshButton")
packed__.set(213, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(213, "Text", "Refresh")
packed__.set(213, "TextColor", BrickColor.new(1001))
packed__.set(213, "TextColor3", Color3.new(1, 1, 1))
packed__.set(213, "TextSize", 16)
packed__.set(213, "BackgroundColor", BrickColor.new(361))
packed__.set(213, "BackgroundColor3", Color3.new(0.24313725531101227, 0.24313725531101227, 0.24313725531101227))
packed__.set(213, "BorderSizePixel", 0)
packed__.set(213, "LayoutOrder", 3)
packed__.set(213, "Size", UDim2.new(0, 120, 1, 0))
packed__.set(214, "Name", "UICorner")
packed__.set(214, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(214, "BottomRightRadius", UDim.new(0, 4))
packed__.set(214, "CornerRadius", UDim.new(0, 4))
packed__.set(214, "TopLeftRadius", UDim.new(0, 4))
packed__.set(214, "TopRightRadius", UDim.new(0, 4))
packed__.set(215, "Name", "StatusLabel")
packed__.set(215, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(215, "Text", "Ready")
packed__.set(215, "TextColor", BrickColor.new(325))
packed__.set(215, "TextColor3", Color3.new(0.88235294818878174, 0.88235294818878174, 0.88235294818878174))
packed__.set(215, "TextSize", 14)
packed__.set(215, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(215, "BackgroundTransparency", 1)
packed__.set(215, "BorderSizePixel", 0)
packed__.set(215, "ClipsDescendants", true)
packed__.set(215, "LayoutOrder", 4)
packed__.set(215, "Size", UDim2.new(1, 0, 0, 24))
packed__.set(215, "Transparency", 1)
packed__.set(216, "Name", "UIFuncs")
packed__.set(217, "Name", "UIFuncsScreenGui")
task.wait()
packed__.set(217, "ClipToDeviceSafeArea", false)
packed__.set(217, "DisplayOrder", 999999999)
packed__.set(217, "SafeAreaCompatibility", Enum.SafeAreaCompatibility.None)
packed__.set(217, "ResetOnSpawn", false)
packed__.set(218, "Name", "ExtraInformation")
packed__.set(218, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(218, "RichText", true)
packed__.set(218, "Text", "adadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfja")
packed__.set(218, "TextColor", BrickColor.new(1001))
packed__.set(218, "TextColor3", Color3.new(1, 1, 1))
packed__.set(218, "TextSize", 25)
packed__.set(218, "TextWrapped", true)
packed__.set(218, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(218, "TextYAlignment", Enum.TextYAlignment.Top)
packed__.set(218, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(218, "BackgroundColor", BrickColor.new(1001))
packed__.set(218, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(218, "BackgroundTransparency", 1)
packed__.set(218, "BorderColor", BrickColor.new(1003))
packed__.set(218, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(218, "BorderSizePixel", 0)
packed__.set(218, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(218, "Transparency", 1)
packed__.set(218, "Visible", false)
packed__.set(218, "ZIndex", 999999999)
packed__.set(219, "Name", "UIStroke")
packed__.set(220, "Name", "ExampleResizerButton")
packed__.set(220, "Image", "rbxasset://textures/ui/GuiImagePlaceholder.png")
packed__.set(220, "ImageContent", Content.fromUri("rbxasset://textures/ui/GuiImagePlaceholder.png"))
packed__.set(220, "ImageTransparency", 1)
packed__.set(220, "BackgroundColor", BrickColor.new(1003))
packed__.set(220, "BackgroundColor3", Color3.new(0, 0, 0))
task.wait()
packed__.set(220, "BackgroundTransparency", 1)
packed__.set(220, "BorderColor", BrickColor.new(1003))
packed__.set(220, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(220, "BorderSizePixel", 0)
packed__.set(220, "Position", UDim2.new(0.41340294480323792, 0, 0.55885851383209229, 0))
packed__.set(220, "Size", UDim2.new(0, 100, 0, 100))
packed__.set(220, "Transparency", 1)
packed__.set(220, "ZIndex", 999999999)
packed__.set(221, "Name", "GetExampleFunc")
packed__.set(222, "Name", "AllDataShared")
packed__.set(223, "Name", "Janitor")
packed__.set(224, "Name", "SaveFramesData")
packed__.set(225, "Name", "UniqueIdCreator")
packed__.set(226, "Name", "TableModule")
packed__.set(227, "Name", "MultiFind")
packed__.set(228, "Name", "Notification")
packed__.set(229, "Name", "NotificationScreenGui")
packed__.set(229, "ClipToDeviceSafeArea", false)
packed__.set(229, "DisplayOrder", 999999990)
packed__.set(229, "IgnoreGuiInset", true)
packed__.set(229, "ScreenInsets", Enum.ScreenInsets.DeviceSafeInsets)
packed__.set(229, "ResetOnSpawn", false)
packed__.set(229, "ZIndexBehavior", Enum.ZIndexBehavior.Sibling)
packed__.set(230, "Name", "NotificationContainer")
packed__.set(230, "BackgroundColor", BrickColor.new(1001))
packed__.set(230, "BackgroundColor3", Color3.new(0.97254908084869385, 0.97254908084869385, 0.97254908084869385))
packed__.set(230, "BackgroundTransparency", 1)
packed__.set(230, "BorderColor", BrickColor.new(1003))
packed__.set(230, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(230, "BorderSizePixel", 0)
packed__.set(230, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(230, "Transparency", 1)
task.wait()
packed__.set(230, "ZIndex", 999999990)
packed__.set(231, "Name", "UIListLayout")
packed__.set(231, "Padding", UDim.new(0, 5))
packed__.set(231, "Wraps", true)
packed__.set(231, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(231, "VerticalAlignment", Enum.VerticalAlignment.Bottom)
packed__.set(232, "Name", "UIPadding")
packed__.set(232, "PaddingBottom", UDim.new(0, 25))
packed__.set(232, "PaddingLeft", UDim.new(0, 5))
packed__.set(232, "PaddingRight", UDim.new(0, 25))
packed__.set(232, "PaddingTop", UDim.new(0, 5))
packed__.set(233, "Name", "NotificationExample")
packed__.set(233, "BackgroundColor", BrickColor.new(1003))
packed__.set(233, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(233, "BackgroundTransparency", 0.60000002384185791)
packed__.set(233, "BorderColor", BrickColor.new(1003))
packed__.set(233, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(233, "BorderSizePixel", 0)
packed__.set(233, "LayoutOrder", 157)
packed__.set(233, "Size", UDim2.new(0, 300, 0, 50))
packed__.set(233, "Transparency", 0.60000002384185791)
packed__.set(234, "Name", "Frame")
packed__.set(234, "BackgroundColor", BrickColor.new(1001))
packed__.set(234, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(234, "BackgroundTransparency", 14)
packed__.set(234, "BorderColor", BrickColor.new(1003))
packed__.set(234, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(234, "BorderSizePixel", 0)
packed__.set(234, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(234, "Transparency", 14)
packed__.set(235, "Name", "UIPadding")
packed__.set(235, "PaddingBottom", UDim.new(0, 6))
task.wait()
packed__.set(235, "PaddingLeft", UDim.new(0, 6))
packed__.set(235, "PaddingRight", UDim.new(0, 6))
packed__.set(235, "PaddingTop", UDim.new(0, 6))
packed__.set(236, "Name", "ImageLabel")
packed__.set(236, "Image", "rbxassetid://11401835376")
packed__.set(236, "ImageContent", Content.fromUri("rbxassetid://11401835376"))
packed__.set(236, "BackgroundColor", BrickColor.new(1003))
packed__.set(236, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(236, "BackgroundTransparency", 0.60000002384185791)
packed__.set(236, "BorderColor", BrickColor.new(1003))
packed__.set(236, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(236, "BorderSizePixel", 0)
packed__.set(236, "Size", UDim2.new(0, 100, 1, 0))
packed__.set(236, "Transparency", 0.60000002384185791)
packed__.set(237, "Name", "UIAspectRatioConstraint")
packed__.set(238, "Name", "UICorner")
packed__.set(239, "Name", "TextLabel")
packed__.set(239, "Text", "Instances converted into piggy data")
packed__.set(239, "TextColor", BrickColor.new(1001))
packed__.set(239, "TextColor3", Color3.new(0.97254908084869385, 0.97254908084869385, 0.97254908084869385))
packed__.set(239, "TextScaled", true)
packed__.set(239, "TextTransparency", 0.60000002384185791)
packed__.set(239, "TextWrapped", true)
packed__.set(239, "BackgroundColor", BrickColor.new(1003))
packed__.set(239, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(239, "BackgroundTransparency", 0.60000002384185791)
packed__.set(239, "BorderColor", BrickColor.new(1003))
packed__.set(239, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(239, "BorderSizePixel", 0)
packed__.set(239, "LayoutOrder", 1)
packed__.set(239, "Size", UDim2.new(0, 100, 1, 0))
packed__.set(239, "Transparency", 0.60000002384185791)
task.wait()
packed__.set(240, "Name", "UICorner")
packed__.set(241, "Name", "UIListLayout")
packed__.set(241, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(241, "Padding", UDim.new(0, 6))
packed__.set(241, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(241, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(241, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(241, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(242, "Name", "UICorner")
packed__.set(243, "Name", "Close")
packed__.set(243, "Image", "rbxassetid://109757326745560")
packed__.set(243, "ImageContent", Content.fromUri("rbxassetid://109757326745560"))
packed__.set(243, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(243, "BackgroundColor", BrickColor.new(1003))
packed__.set(243, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(243, "BackgroundTransparency", 0.60000002384185791)
packed__.set(243, "BorderColor", BrickColor.new(1003))
packed__.set(243, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(243, "BorderSizePixel", 0)
packed__.set(243, "Position", UDim2.new(1, 0, 0, 0))
packed__.set(243, "Size", UDim2.new(0, 20, 0, 20))
packed__.set(243, "Transparency", 0.60000002384185791)
packed__.set(244, "Name", "UICorner")
packed__.set(245, "Name", "UIShadow")
packed__.set(245, "BlurRadius", UDim.new(0, 15))
packed__.set(245, "Color", Color3.new(1, 1, 1))
packed__.set(245, "Spread", UDim2.new(0, 15, 0, 15))
packed__.set(245, "Transparency", 0.89999997615814209)
packed__.set(246, "Name", "SchedulerSystem")
packed__.set(247, "Name", "JsonEncoder")
packed__.set(248, "Name", "PiggyInformation")
packed__.set(249, "Name", "ModelsConverters")
task.wait()
packed__.set(250, "Name", "ToGrid")
packed__.set(251, "Name", "GetBoundingBox")
packed__.set(252, "Name", "FreeCamera")
packed__.set(253, "Name", "Configurations")
packed__.set(253, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(253, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(253, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(253, "ScrollBarImageColor3", Color3.new(0, 0, 0))
packed__.set(253, "ScrollBarImageTransparency", 0.5)
packed__.set(253, "ScrollBarThickness", 6)
packed__.set(253, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(253, "Active", true)
packed__.set(253, "BackgroundColor", BrickColor.new(1001))
packed__.set(253, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(253, "BackgroundTransparency", 1)
packed__.set(253, "BorderColor", BrickColor.new(1003))
packed__.set(253, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(253, "BorderSizePixel", 0)
packed__.set(253, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(253, "Transparency", 1)
packed__.set(254, "Name", "UIListLayout")
packed__.set(254, "Padding", UDim.new(0, 5))
packed__.set(254, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(254, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(255, "Name", "PiggyRemotesSimplificados")
packed__.set(256, "Name", "Device")
packed__.set(257, "Name", "ConfigurationsBuilder")
packed__.set(258, "Name", "TextBoxNormal")
packed__.set(258, "BackgroundColor", BrickColor.new(1003))
packed__.set(258, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(258, "BackgroundTransparency", 0.60000002384185791)
packed__.set(258, "BorderColor", BrickColor.new(1003))
task.wait()
packed__.set(258, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(258, "BorderSizePixel", 0)
packed__.set(258, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(258, "Transparency", 0.60000002384185791)
packed__.set(259, "Name", "UICorner")
packed__.set(260, "Name", "UIPadding")
packed__.set(260, "PaddingBottom", UDim.new(0, 5))
packed__.set(260, "PaddingLeft", UDim.new(0, 5))
packed__.set(260, "PaddingRight", UDim.new(0, 5))
packed__.set(260, "PaddingTop", UDim.new(0, 5))
packed__.set(261, "Name", "Information")
packed__.set(261, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(261, "TextColor", BrickColor.new(1001))
packed__.set(261, "TextColor3", Color3.new(1, 1, 1))
packed__.set(261, "TextScaled", true)
packed__.set(261, "TextSize", 14)
packed__.set(261, "TextWrapped", true)
packed__.set(261, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(261, "BackgroundColor", BrickColor.new(1001))
packed__.set(261, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(261, "BackgroundTransparency", 1)
packed__.set(261, "BorderColor", BrickColor.new(1003))
packed__.set(261, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(261, "BorderSizePixel", 0)
packed__.set(261, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(261, "Transparency", 1)
packed__.set(262, "Name", "UIListLayout")
packed__.set(262, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(262, "Padding", UDim.new(0, 5))
packed__.set(262, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(262, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(262, "SortOrder", Enum.SortOrder.LayoutOrder)
task.wait()
packed__.set(262, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(263, "Name", "UIStroke")
packed__.set(263, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(263, "Color", Color3.new(1, 1, 1))
packed__.set(263, "Transparency", 0.80000001192092896)
packed__.set(264, "Name", "TextBoxNormal")
packed__.set(264, "ClearTextOnFocus", false)
packed__.set(264, "PlaceholderColor3", Color3.new(0.49803924560546875, 0.49803924560546875, 0.49803924560546875))
packed__.set(264, "Text", "")
packed__.set(264, "TextColor", BrickColor.new(1001))
packed__.set(264, "TextColor3", Color3.new(1, 1, 1))
packed__.set(264, "TextScaled", true)
packed__.set(264, "TextWrapped", true)
packed__.set(264, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(264, "BackgroundColor", BrickColor.new(1003))
packed__.set(264, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(264, "BackgroundTransparency", 0.60000002384185791)
packed__.set(264, "BorderColor", BrickColor.new(1003))
packed__.set(264, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(264, "BorderSizePixel", 0)
packed__.set(264, "LayoutOrder", 1)
packed__.set(264, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(264, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(264, "Transparency", 0.60000002384185791)
packed__.set(265, "Name", "UIPadding")
packed__.set(265, "PaddingBottom", UDim.new(0, 5))
packed__.set(265, "PaddingLeft", UDim.new(0, 5))
packed__.set(265, "PaddingRight", UDim.new(0, 5))
packed__.set(265, "PaddingTop", UDim.new(0, 5))
packed__.set(266, "Name", "UIStroke")
packed__.set(266, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(266, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
task.wait()
packed__.set(266, "Color", Color3.new(1, 1, 1))
packed__.set(266, "Thickness", 2)
packed__.set(266, "Transparency", 0.80000001192092896)
packed__.set(267, "Name", "UICorner")
packed__.set(268, "Name", "UITextSizeConstraint")
packed__.set(268, "MaxTextSize", 8)
packed__.set(269, "Name", "TextBoxNumerico")
packed__.set(269, "BackgroundColor", BrickColor.new(1003))
packed__.set(269, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(269, "BackgroundTransparency", 0.60000002384185791)
packed__.set(269, "BorderColor", BrickColor.new(1003))
packed__.set(269, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(269, "BorderSizePixel", 0)
packed__.set(269, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(269, "Transparency", 0.60000002384185791)
packed__.set(270, "Name", "UICorner")
packed__.set(271, "Name", "UIPadding")
packed__.set(271, "PaddingBottom", UDim.new(0, 5))
packed__.set(271, "PaddingLeft", UDim.new(0, 5))
packed__.set(271, "PaddingRight", UDim.new(0, 5))
packed__.set(271, "PaddingTop", UDim.new(0, 5))
packed__.set(272, "Name", "Information")
packed__.set(272, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(272, "TextColor", BrickColor.new(1001))
packed__.set(272, "TextColor3", Color3.new(1, 1, 1))
packed__.set(272, "TextScaled", true)
packed__.set(272, "TextSize", 14)
packed__.set(272, "TextWrapped", true)
packed__.set(272, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(272, "BackgroundColor", BrickColor.new(1001))
packed__.set(272, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(272, "BackgroundTransparency", 1)
task.wait()
packed__.set(272, "BorderColor", BrickColor.new(1003))
packed__.set(272, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(272, "BorderSizePixel", 0)
packed__.set(272, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(272, "Transparency", 1)
packed__.set(273, "Name", "UIListLayout")
packed__.set(273, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(273, "Padding", UDim.new(0, 5))
packed__.set(273, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(273, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(273, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(273, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(274, "Name", "UIStroke")
packed__.set(274, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(274, "Color", Color3.new(1, 1, 1))
packed__.set(274, "Transparency", 0.80000001192092896)
packed__.set(275, "Name", "TextBoxNumerico")
packed__.set(275, "ClearTextOnFocus", false)
packed__.set(275, "PlaceholderColor3", Color3.new(0.49803924560546875, 0.49803924560546875, 0.49803924560546875))
packed__.set(275, "Text", "")
packed__.set(275, "TextColor", BrickColor.new(1001))
packed__.set(275, "TextColor3", Color3.new(1, 1, 1))
packed__.set(275, "TextScaled", true)
packed__.set(275, "TextWrapped", true)
packed__.set(275, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(275, "BackgroundColor", BrickColor.new(1003))
packed__.set(275, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(275, "BackgroundTransparency", 0.60000002384185791)
packed__.set(275, "BorderColor", BrickColor.new(1003))
packed__.set(275, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(275, "BorderSizePixel", 0)
packed__.set(275, "LayoutOrder", 1)
task.wait()
packed__.set(275, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(275, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(275, "Transparency", 0.60000002384185791)
packed__.set(276, "Name", "UIPadding")
packed__.set(276, "PaddingBottom", UDim.new(0, 5))
packed__.set(276, "PaddingLeft", UDim.new(0, 5))
packed__.set(276, "PaddingRight", UDim.new(0, 5))
packed__.set(276, "PaddingTop", UDim.new(0, 5))
packed__.set(277, "Name", "UIStroke")
packed__.set(277, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(277, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(277, "Color", Color3.new(1, 1, 1))
packed__.set(277, "Thickness", 2)
packed__.set(277, "Transparency", 0.80000001192092896)
packed__.set(278, "Name", "UICorner")
packed__.set(279, "Name", "UITextSizeConstraint")
packed__.set(279, "MaxTextSize", 8)
packed__.set(280, "Name", "Button")
packed__.set(280, "Active", false)
packed__.set(280, "BackgroundColor", BrickColor.new(1003))
packed__.set(280, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(280, "BackgroundTransparency", 0.60000002384185791)
packed__.set(280, "BorderColor", BrickColor.new(1003))
packed__.set(280, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(280, "BorderSizePixel", 0)
packed__.set(280, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(280, "Transparency", 0.60000002384185791)
packed__.set(281, "Name", "UICorner")
packed__.set(282, "Name", "UIStroke")
packed__.set(282, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(282, "Color", Color3.new(1, 1, 1))
packed__.set(282, "Transparency", 0.80000001192092896)
task.wait()
packed__.set(283, "Name", "UIPadding")
packed__.set(283, "PaddingBottom", UDim.new(0, 5))
packed__.set(283, "PaddingLeft", UDim.new(0, 5))
packed__.set(283, "PaddingRight", UDim.new(0, 5))
packed__.set(283, "PaddingTop", UDim.new(0, 5))
packed__.set(284, "Name", "Information")
packed__.set(284, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(284, "TextColor", BrickColor.new(1001))
packed__.set(284, "TextColor3", Color3.new(1, 1, 1))
packed__.set(284, "TextScaled", true)
packed__.set(284, "TextSize", 14)
packed__.set(284, "TextWrapped", true)
packed__.set(284, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(284, "BackgroundColor", BrickColor.new(1001))
packed__.set(284, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(284, "BackgroundTransparency", 1)
packed__.set(284, "BorderColor", BrickColor.new(1003))
packed__.set(284, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(284, "BorderSizePixel", 0)
packed__.set(284, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(284, "Transparency", 1)
packed__.set(285, "Name", "TextLabel")
packed__.set(285, "BackgroundColor", BrickColor.new(1003))
packed__.set(285, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(285, "BackgroundTransparency", 0.60000002384185791)
packed__.set(285, "BorderColor", BrickColor.new(1003))
packed__.set(285, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(285, "BorderSizePixel", 0)
packed__.set(285, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(285, "Transparency", 0.60000002384185791)
packed__.set(286, "Name", "UICorner")
packed__.set(287, "Name", "UIPadding")
task.wait()
packed__.set(287, "PaddingBottom", UDim.new(0, 5))
packed__.set(287, "PaddingLeft", UDim.new(0, 5))
packed__.set(287, "PaddingRight", UDim.new(0, 5))
packed__.set(287, "PaddingTop", UDim.new(0, 5))
packed__.set(288, "Name", "Information")
packed__.set(288, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(288, "TextColor", BrickColor.new(1001))
packed__.set(288, "TextColor3", Color3.new(1, 1, 1))
packed__.set(288, "TextScaled", true)
packed__.set(288, "TextSize", 14)
packed__.set(288, "TextWrapped", true)
packed__.set(288, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(288, "BackgroundColor", BrickColor.new(1001))
packed__.set(288, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(288, "BackgroundTransparency", 1)
packed__.set(288, "BorderColor", BrickColor.new(1003))
packed__.set(288, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(288, "BorderSizePixel", 0)
packed__.set(288, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(288, "Transparency", 1)
packed__.set(289, "Name", "UIStroke")
packed__.set(289, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(289, "Color", Color3.new(1, 1, 1))
packed__.set(289, "Transparency", 0.80000001192092896)
packed__.set(290, "Name", "Toggle")
packed__.set(290, "BackgroundColor", BrickColor.new(1003))
packed__.set(290, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(290, "BackgroundTransparency", 0.60000002384185791)
packed__.set(290, "BorderColor", BrickColor.new(1003))
packed__.set(290, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(290, "BorderSizePixel", 0)
packed__.set(290, "Size", UDim2.new(1, 0, 0, 30))
task.wait()
packed__.set(290, "Transparency", 0.60000002384185791)
packed__.set(291, "Name", "ToggleButton")
packed__.set(291, "Image", "rbxasset://textures/ui/GuiImagePlaceholder.png")
packed__.set(291, "ImageContent", Content.fromUri("rbxasset://textures/ui/GuiImagePlaceholder.png"))
packed__.set(291, "ImageTransparency", 1)
packed__.set(291, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(291, "BackgroundColor", BrickColor.new(1003))
packed__.set(291, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(291, "BackgroundTransparency", 0.60000002384185791)
packed__.set(291, "BorderColor", BrickColor.new(1003))
packed__.set(291, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(291, "BorderSizePixel", 0)
packed__.set(291, "LayoutOrder", 1)
packed__.set(291, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(291, "Size", UDim2.new(0.25, 0, 1, 0))
packed__.set(291, "Transparency", 0.60000002384185791)
packed__.set(292, "Name", "UICorner")
packed__.set(292, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(292, "BottomRightRadius", UDim.new(1, 0))
packed__.set(292, "CornerRadius", UDim.new(1, 0))
packed__.set(292, "TopLeftRadius", UDim.new(1, 0))
packed__.set(292, "TopRightRadius", UDim.new(1, 0))
packed__.set(293, "Name", "UIPadding")
packed__.set(293, "PaddingBottom", UDim.new(0, 5))
packed__.set(293, "PaddingLeft", UDim.new(0, 5))
packed__.set(293, "PaddingRight", UDim.new(0, 5))
packed__.set(293, "PaddingTop", UDim.new(0, 5))
packed__.set(294, "Name", "ToggleCirculo")
packed__.set(294, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(294, "BackgroundColor", BrickColor.new(1001))
packed__.set(294, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(294, "BackgroundTransparency", 0.60000002384185791)
task.wait()
packed__.set(294, "BorderColor", BrickColor.new(1003))
packed__.set(294, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(294, "BorderSizePixel", 0)
packed__.set(294, "Interactable", false)
packed__.set(294, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(294, "Size", UDim2.new(0, 100, 1, 0))
packed__.set(294, "Transparency", 0.60000002384185791)
packed__.set(295, "Name", "UICorner")
packed__.set(295, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(295, "BottomRightRadius", UDim.new(1, 0))
packed__.set(295, "CornerRadius", UDim.new(1, 0))
packed__.set(295, "TopLeftRadius", UDim.new(1, 0))
packed__.set(295, "TopRightRadius", UDim.new(1, 0))
packed__.set(296, "Name", "UIAspectRatioConstraint")
packed__.set(297, "Name", "UIStroke")
packed__.set(297, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(297, "Color", Color3.new(1, 1, 1))
packed__.set(297, "Thickness", 2)
packed__.set(297, "Transparency", 0.80000001192092896)
packed__.set(298, "Name", "UIAspectRatioConstraint")
packed__.set(298, "AspectRatio", 1.6000000238418579)
packed__.set(299, "Name", "UICorner")
packed__.set(300, "Name", "UIPadding")
packed__.set(300, "PaddingBottom", UDim.new(0, 5))
packed__.set(300, "PaddingLeft", UDim.new(0, 5))
packed__.set(300, "PaddingRight", UDim.new(0, 5))
packed__.set(300, "PaddingTop", UDim.new(0, 5))
packed__.set(301, "Name", "Information")
packed__.set(301, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(301, "TextColor", BrickColor.new(1001))
packed__.set(301, "TextColor3", Color3.new(1, 1, 1))
packed__.set(301, "TextScaled", true)
task.wait()
packed__.set(301, "TextSize", 14)
packed__.set(301, "TextWrapped", true)
packed__.set(301, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(301, "BackgroundColor", BrickColor.new(1001))
packed__.set(301, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(301, "BackgroundTransparency", 1)
packed__.set(301, "BorderColor", BrickColor.new(1003))
packed__.set(301, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(301, "BorderSizePixel", 0)
packed__.set(301, "Size", UDim2.new(0.75, 0, 1, 0))
packed__.set(301, "Transparency", 1)
packed__.set(302, "Name", "UIListLayout")
packed__.set(302, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(302, "Padding", UDim.new(0, 5))
packed__.set(302, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(302, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(302, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(302, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(303, "Name", "UIStroke")
packed__.set(303, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(303, "Color", Color3.new(1, 1, 1))
packed__.set(303, "Transparency", 0.80000001192092896)
packed__.set(304, "Name", "toClipBoard")
packed__.set(305, "Name", "PaintSelectionInBlocks")
packed__.set(306, "Name", "ModelsInformation")
packed__.set(307, "Name", "Icons")
packed__.set(308, "Name", "Bindables")
packed__.set(309, "Name", "Events")
packed__.set(310, "Name", "Notify")
packed__.set(311, "Name", "CustomConsoleFuncs")
packed__.set(312, "Name", "Functions")
packed__.set(313, "Name", "CustomConsole")
task.wait()
packed__.set(314, "Name", "ConsoleUI")
packed__.set(314, "BackgroundColor", BrickColor.new(1003))
packed__.set(314, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(314, "BackgroundTransparency", 1)
packed__.set(314, "BorderColor", BrickColor.new(1003))
packed__.set(314, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(314, "BorderSizePixel", 0)
packed__.set(314, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(314, "Transparency", 1)
packed__.set(315, "Name", "UIPadding")
packed__.set(315, "PaddingBottom", UDim.new(0, 10))
packed__.set(315, "PaddingLeft", UDim.new(0, 10))
packed__.set(315, "PaddingRight", UDim.new(0, 10))
packed__.set(315, "PaddingTop", UDim.new(0, 10))
packed__.set(316, "Name", "Scroll")
packed__.set(316, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(316, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(316, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(316, "ScrollBarImageColor3", Color3.new(0, 0, 0))
packed__.set(316, "ScrollBarImageTransparency", 0.60000002384185791)
packed__.set(316, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(316, "BackgroundColor", BrickColor.new(1003))
packed__.set(316, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(316, "BackgroundTransparency", 0.60000002384185791)
packed__.set(316, "BorderColor", BrickColor.new(1003))
packed__.set(316, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(316, "BorderSizePixel", 0)
packed__.set(316, "LayoutOrder", 1)
packed__.set(316, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(316, "Transparency", 0.60000002384185791)
packed__.set(317, "Name", "UIListLayout")
packed__.set(317, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
task.wait()
packed__.set(317, "Padding", UDim.new(0, 5))
packed__.set(317, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(318, "Name", "ExampleConsoleMessage")
packed__.set(318, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(318, "BackgroundColor", BrickColor.new(1003))
packed__.set(318, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(318, "BackgroundTransparency", 0.60000002384185791)
packed__.set(318, "BorderColor", BrickColor.new(1003))
packed__.set(318, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(318, "BorderSizePixel", 0)
packed__.set(318, "Size", UDim2.new(1, 0, 0, 25))
packed__.set(318, "Transparency", 0.60000002384185791)
packed__.set(319, "Name", "UICorner")
packed__.set(320, "Name", "TextLabel")
packed__.set(320, "ClearTextOnFocus", false)
packed__.set(320, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(320, "Text", "asdasdasdasdasdasdasdasd")
packed__.set(320, "TextColor", BrickColor.new(1001))
packed__.set(320, "TextColor3", Color3.new(0.97254908084869385, 0.97254908084869385, 0.97254908084869385))
packed__.set(320, "TextEditable", false)
packed__.set(320, "TextSize", 18)
packed__.set(320, "TextWrapped", true)
packed__.set(320, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(320, "Active", false)
packed__.set(320, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(320, "BackgroundColor", BrickColor.new(1003))
packed__.set(320, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(320, "BackgroundTransparency", 1)
packed__.set(320, "BorderColor", BrickColor.new(1003))
packed__.set(320, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(320, "BorderSizePixel", 0)
packed__.set(320, "Size", UDim2.new(1, -10, 1, 0))
task.wait()
packed__.set(320, "Transparency", 1)
packed__.set(321, "Name", "UICorner")
packed__.set(322, "Name", "UIPadding")
packed__.set(322, "PaddingBottom", UDim.new(0, 5))
packed__.set(322, "PaddingLeft", UDim.new(0, 5))
packed__.set(322, "PaddingRight", UDim.new(0, 5))
packed__.set(322, "PaddingTop", UDim.new(0, 5))
packed__.set(323, "Name", "CustomConsoleFuncs")
packed__.set(324, "Name", "WaitPerWorking")
packed__.set(325, "Name", "WaitPerTime")
packed__.set(326, "Name", "NetworkController")
packed__.set(327, "Name", "SoundModule")
packed__.set(328, "Name", "WaitForAll")
packed__.set(329, "Name", "variableToString")
packed__.set(330, "Name", "Hash")
packed__.set(331, "Name", "Future")
packed__.set(332, "Name", "pressKey")
print("Iniciando jerarquía...")
task.wait()
packed__.instances[3].Parent = packed__.instances[2]
packed__.instances[4].Parent = packed__.instances[2]
packed__.instances[5].Parent = packed__.instances[4]
packed__.instances[6].Parent = packed__.instances[5]
packed__.instances[7].Parent = packed__.instances[6]
packed__.instances[8].Parent = packed__.instances[6]
packed__.instances[9].Parent = packed__.instances[8]
packed__.instances[10].Parent = packed__.instances[8]
packed__.instances[11].Parent = packed__.instances[10]
packed__.instances[12].Parent = packed__.instances[10]
packed__.instances[13].Parent = packed__.instances[10]
packed__.instances[14].Parent = packed__.instances[13]
packed__.instances[15].Parent = packed__.instances[13]
packed__.instances[16].Parent = packed__.instances[15]
packed__.instances[17].Parent = packed__.instances[13]
task.wait()
packed__.instances[18].Parent = packed__.instances[17]
packed__.instances[19].Parent = packed__.instances[10]
packed__.instances[20].Parent = packed__.instances[19]
packed__.instances[21].Parent = packed__.instances[19]
packed__.instances[22].Parent = packed__.instances[21]
packed__.instances[23].Parent = packed__.instances[21]
packed__.instances[24].Parent = packed__.instances[21]
packed__.instances[25].Parent = packed__.instances[10]
packed__.instances[26].Parent = packed__.instances[8]
packed__.instances[27].Parent = packed__.instances[26]
packed__.instances[28].Parent = packed__.instances[26]
packed__.instances[29].Parent = packed__.instances[28]
packed__.instances[30].Parent = packed__.instances[28]
packed__.instances[31].Parent = packed__.instances[30]
packed__.instances[32].Parent = packed__.instances[30]
packed__.instances[33].Parent = packed__.instances[30]
packed__.instances[34].Parent = packed__.instances[28]
packed__.instances[35].Parent = packed__.instances[34]
packed__.instances[36].Parent = packed__.instances[34]
packed__.instances[37].Parent = packed__.instances[34]
packed__.instances[38].Parent = packed__.instances[34]
packed__.instances[39].Parent = packed__.instances[34]
packed__.instances[40].Parent = packed__.instances[39]
packed__.instances[41].Parent = packed__.instances[39]
packed__.instances[42].Parent = packed__.instances[26]
packed__.instances[43].Parent = packed__.instances[26]
packed__.instances[44].Parent = packed__.instances[26]
packed__.instances[45].Parent = packed__.instances[8]
packed__.instances[46].Parent = packed__.instances[6]
packed__.instances[47].Parent = packed__.instances[2]
packed__.instances[48].Parent = packed__.instances[47]
packed__.instances[49].Parent = packed__.instances[48]
task.wait()
packed__.instances[50].Parent = packed__.instances[49]
packed__.instances[51].Parent = packed__.instances[48]
packed__.instances[52].Parent = packed__.instances[51]
packed__.instances[53].Parent = packed__.instances[51]
packed__.instances[54].Parent = packed__.instances[48]
packed__.instances[55].Parent = packed__.instances[54]
packed__.instances[56].Parent = packed__.instances[54]
packed__.instances[57].Parent = packed__.instances[47]
packed__.instances[58].Parent = packed__.instances[57]
packed__.instances[59].Parent = packed__.instances[58]
packed__.instances[60].Parent = packed__.instances[57]
packed__.instances[61].Parent = packed__.instances[60]
packed__.instances[62].Parent = packed__.instances[60]
packed__.instances[63].Parent = packed__.instances[2]
packed__.instances[64].Parent = packed__.instances[63]
packed__.instances[65].Parent = packed__.instances[2]
packed__.instances[66].Parent = packed__.instances[65]
packed__.instances[67].Parent = packed__.instances[66]
packed__.instances[68].Parent = packed__.instances[66]
packed__.instances[69].Parent = packed__.instances[68]
packed__.instances[70].Parent = packed__.instances[68]
packed__.instances[71].Parent = packed__.instances[68]
packed__.instances[72].Parent = packed__.instances[2]
packed__.instances[73].Parent = packed__.instances[72]
packed__.instances[74].Parent = packed__.instances[73]
packed__.instances[75].Parent = packed__.instances[73]
packed__.instances[76].Parent = packed__.instances[73]
packed__.instances[77].Parent = packed__.instances[72]
packed__.instances[78].Parent = packed__.instances[77]
packed__.instances[79].Parent = packed__.instances[78]
packed__.instances[80].Parent = packed__.instances[78]
packed__.instances[81].Parent = packed__.instances[78]
task.wait()
packed__.instances[82].Parent = packed__.instances[78]
packed__.instances[83].Parent = packed__.instances[78]
packed__.instances[84].Parent = packed__.instances[78]
packed__.instances[85].Parent = packed__.instances[84]
packed__.instances[86].Parent = packed__.instances[84]
packed__.instances[87].Parent = packed__.instances[84]
packed__.instances[88].Parent = packed__.instances[77]
packed__.instances[89].Parent = packed__.instances[88]
packed__.instances[90].Parent = packed__.instances[88]
packed__.instances[91].Parent = packed__.instances[88]
packed__.instances[92].Parent = packed__.instances[88]
packed__.instances[93].Parent = packed__.instances[77]
packed__.instances[94].Parent = packed__.instances[77]
packed__.instances[95].Parent = packed__.instances[94]
packed__.instances[96].Parent = packed__.instances[94]
packed__.instances[97].Parent = packed__.instances[94]
packed__.instances[98].Parent = packed__.instances[94]
packed__.instances[99].Parent = packed__.instances[77]
packed__.instances[100].Parent = packed__.instances[99]
packed__.instances[101].Parent = packed__.instances[99]
packed__.instances[102].Parent = packed__.instances[99]
packed__.instances[103].Parent = packed__.instances[99]
packed__.instances[104].Parent = packed__.instances[72]
packed__.instances[105].Parent = packed__.instances[104]
packed__.instances[106].Parent = packed__.instances[104]
packed__.instances[107].Parent = packed__.instances[104]
packed__.instances[108].Parent = packed__.instances[107]
packed__.instances[109].Parent = packed__.instances[72]
packed__.instances[110].Parent = packed__.instances[109]
packed__.instances[111].Parent = packed__.instances[109]
packed__.instances[112].Parent = packed__.instances[111]
packed__.instances[113].Parent = packed__.instances[111]
task.wait()
packed__.instances[114].Parent = packed__.instances[111]
packed__.instances[115].Parent = packed__.instances[111]
packed__.instances[116].Parent = packed__.instances[72]
packed__.instances[117].Parent = packed__.instances[2]
packed__.instances[118].Parent = packed__.instances[117]
packed__.instances[119].Parent = packed__.instances[118]
packed__.instances[120].Parent = packed__.instances[118]
packed__.instances[121].Parent = packed__.instances[118]
packed__.instances[122].Parent = packed__.instances[121]
packed__.instances[123].Parent = packed__.instances[121]
packed__.instances[124].Parent = packed__.instances[123]
packed__.instances[125].Parent = packed__.instances[121]
packed__.instances[126].Parent = packed__.instances[125]
packed__.instances[127].Parent = packed__.instances[117]
packed__.instances[128].Parent = packed__.instances[117]
packed__.instances[129].Parent = packed__.instances[128]
packed__.instances[130].Parent = packed__.instances[128]
packed__.instances[131].Parent = packed__.instances[130]
packed__.instances[132].Parent = packed__.instances[130]
packed__.instances[133].Parent = packed__.instances[130]
packed__.instances[134].Parent = packed__.instances[130]
packed__.instances[135].Parent = packed__.instances[128]
packed__.instances[136].Parent = packed__.instances[135]
packed__.instances[137].Parent = packed__.instances[135]
packed__.instances[138].Parent = packed__.instances[135]
packed__.instances[139].Parent = packed__.instances[135]
packed__.instances[140].Parent = packed__.instances[2]
packed__.instances[141].Parent = packed__.instances[140]
packed__.instances[142].Parent = packed__.instances[141]
packed__.instances[143].Parent = packed__.instances[141]
packed__.instances[144].Parent = packed__.instances[141]
packed__.instances[145].Parent = packed__.instances[144]
task.wait()
packed__.instances[146].Parent = packed__.instances[145]
packed__.instances[147].Parent = packed__.instances[145]
packed__.instances[148].Parent = packed__.instances[145]
packed__.instances[149].Parent = packed__.instances[148]
packed__.instances[150].Parent = packed__.instances[148]
packed__.instances[151].Parent = packed__.instances[145]
packed__.instances[152].Parent = packed__.instances[145]
packed__.instances[153].Parent = packed__.instances[144]
packed__.instances[154].Parent = packed__.instances[144]
packed__.instances[155].Parent = packed__.instances[144]
packed__.instances[156].Parent = packed__.instances[144]
packed__.instances[157].Parent = packed__.instances[144]
packed__.instances[158].Parent = packed__.instances[141]
packed__.instances[159].Parent = packed__.instances[158]
packed__.instances[160].Parent = packed__.instances[158]
packed__.instances[161].Parent = packed__.instances[158]
packed__.instances[162].Parent = packed__.instances[158]
packed__.instances[163].Parent = packed__.instances[158]
packed__.instances[164].Parent = packed__.instances[158]
packed__.instances[165].Parent = packed__.instances[164]
packed__.instances[166].Parent = packed__.instances[164]
packed__.instances[167].Parent = packed__.instances[164]
packed__.instances[168].Parent = packed__.instances[141]
packed__.instances[169].Parent = packed__.instances[168]
packed__.instances[170].Parent = packed__.instances[169]
packed__.instances[171].Parent = packed__.instances[169]
packed__.instances[172].Parent = packed__.instances[169]
packed__.instances[173].Parent = packed__.instances[172]
packed__.instances[174].Parent = packed__.instances[172]
packed__.instances[175].Parent = packed__.instances[169]
packed__.instances[176].Parent = packed__.instances[169]
packed__.instances[177].Parent = packed__.instances[168]
task.wait()
packed__.instances[178].Parent = packed__.instances[168]
packed__.instances[179].Parent = packed__.instances[168]
packed__.instances[180].Parent = packed__.instances[168]
packed__.instances[181].Parent = packed__.instances[168]
packed__.instances[182].Parent = packed__.instances[140]
packed__.instances[183].Parent = packed__.instances[182]
packed__.instances[184].Parent = packed__.instances[182]
packed__.instances[185].Parent = packed__.instances[182]
packed__.instances[186].Parent = packed__.instances[185]
packed__.instances[187].Parent = packed__.instances[185]
packed__.instances[188].Parent = packed__.instances[185]
packed__.instances[189].Parent = packed__.instances[185]
packed__.instances[190].Parent = packed__.instances[182]
packed__.instances[191].Parent = packed__.instances[190]
packed__.instances[192].Parent = packed__.instances[190]
packed__.instances[193].Parent = packed__.instances[190]
packed__.instances[194].Parent = packed__.instances[190]
packed__.instances[195].Parent = packed__.instances[2]
packed__.instances[196].Parent = packed__.instances[195]
packed__.instances[197].Parent = packed__.instances[196]
packed__.instances[198].Parent = packed__.instances[196]
packed__.instances[199].Parent = packed__.instances[196]
packed__.instances[200].Parent = packed__.instances[199]
packed__.instances[201].Parent = packed__.instances[199]
packed__.instances[202].Parent = packed__.instances[199]
packed__.instances[203].Parent = packed__.instances[199]
packed__.instances[204].Parent = packed__.instances[196]
packed__.instances[205].Parent = packed__.instances[204]
packed__.instances[206].Parent = packed__.instances[204]
packed__.instances[207].Parent = packed__.instances[196]
packed__.instances[208].Parent = packed__.instances[207]
packed__.instances[209].Parent = packed__.instances[207]
task.wait()
packed__.instances[210].Parent = packed__.instances[209]
packed__.instances[211].Parent = packed__.instances[207]
packed__.instances[212].Parent = packed__.instances[211]
packed__.instances[213].Parent = packed__.instances[207]
packed__.instances[214].Parent = packed__.instances[213]
packed__.instances[215].Parent = packed__.instances[196]
packed__.instances[216].Parent = packed__.instances[2]
packed__.instances[217].Parent = packed__.instances[216]
packed__.instances[218].Parent = packed__.instances[217]
packed__.instances[219].Parent = packed__.instances[218]
packed__.instances[220].Parent = packed__.instances[217]
packed__.instances[221].Parent = packed__.instances[2]
packed__.instances[222].Parent = packed__.instances[2]
packed__.instances[223].Parent = packed__.instances[2]
packed__.instances[224].Parent = packed__.instances[2]
packed__.instances[225].Parent = packed__.instances[2]
packed__.instances[226].Parent = packed__.instances[2]
packed__.instances[227].Parent = packed__.instances[2]
packed__.instances[228].Parent = packed__.instances[2]
packed__.instances[229].Parent = packed__.instances[228]
packed__.instances[230].Parent = packed__.instances[229]
packed__.instances[231].Parent = packed__.instances[230]
packed__.instances[232].Parent = packed__.instances[230]
packed__.instances[233].Parent = packed__.instances[230]
packed__.instances[234].Parent = packed__.instances[233]
packed__.instances[235].Parent = packed__.instances[234]
packed__.instances[236].Parent = packed__.instances[234]
packed__.instances[237].Parent = packed__.instances[236]
packed__.instances[238].Parent = packed__.instances[236]
packed__.instances[239].Parent = packed__.instances[234]
packed__.instances[240].Parent = packed__.instances[239]
packed__.instances[241].Parent = packed__.instances[234]
task.wait()
packed__.instances[242].Parent = packed__.instances[233]
packed__.instances[243].Parent = packed__.instances[233]
packed__.instances[244].Parent = packed__.instances[243]
packed__.instances[245].Parent = packed__.instances[233]
packed__.instances[246].Parent = packed__.instances[2]
packed__.instances[247].Parent = packed__.instances[2]
packed__.instances[248].Parent = packed__.instances[2]
packed__.instances[249].Parent = packed__.instances[2]
packed__.instances[250].Parent = packed__.instances[2]
packed__.instances[251].Parent = packed__.instances[2]
packed__.instances[252].Parent = packed__.instances[2]
packed__.instances[253].Parent = packed__.instances[252]
packed__.instances[254].Parent = packed__.instances[253]
packed__.instances[255].Parent = packed__.instances[2]
packed__.instances[256].Parent = packed__.instances[2]
packed__.instances[257].Parent = packed__.instances[2]
packed__.instances[258].Parent = packed__.instances[257]
packed__.instances[259].Parent = packed__.instances[258]
packed__.instances[260].Parent = packed__.instances[258]
packed__.instances[261].Parent = packed__.instances[258]
packed__.instances[262].Parent = packed__.instances[258]
packed__.instances[263].Parent = packed__.instances[258]
packed__.instances[264].Parent = packed__.instances[258]
packed__.instances[265].Parent = packed__.instances[264]
packed__.instances[266].Parent = packed__.instances[264]
packed__.instances[267].Parent = packed__.instances[264]
packed__.instances[268].Parent = packed__.instances[264]
packed__.instances[269].Parent = packed__.instances[257]
packed__.instances[270].Parent = packed__.instances[269]
packed__.instances[271].Parent = packed__.instances[269]
packed__.instances[272].Parent = packed__.instances[269]
packed__.instances[273].Parent = packed__.instances[269]
task.wait()
packed__.instances[274].Parent = packed__.instances[269]
packed__.instances[275].Parent = packed__.instances[269]
packed__.instances[276].Parent = packed__.instances[275]
packed__.instances[277].Parent = packed__.instances[275]
packed__.instances[278].Parent = packed__.instances[275]
packed__.instances[279].Parent = packed__.instances[275]
packed__.instances[280].Parent = packed__.instances[257]
packed__.instances[281].Parent = packed__.instances[280]
packed__.instances[282].Parent = packed__.instances[280]
packed__.instances[283].Parent = packed__.instances[280]
packed__.instances[284].Parent = packed__.instances[280]
packed__.instances[285].Parent = packed__.instances[257]
packed__.instances[286].Parent = packed__.instances[285]
packed__.instances[287].Parent = packed__.instances[285]
packed__.instances[288].Parent = packed__.instances[285]
packed__.instances[289].Parent = packed__.instances[285]
packed__.instances[290].Parent = packed__.instances[257]
packed__.instances[291].Parent = packed__.instances[290]
packed__.instances[292].Parent = packed__.instances[291]
packed__.instances[293].Parent = packed__.instances[291]
packed__.instances[294].Parent = packed__.instances[291]
packed__.instances[295].Parent = packed__.instances[294]
packed__.instances[296].Parent = packed__.instances[294]
packed__.instances[297].Parent = packed__.instances[291]
packed__.instances[298].Parent = packed__.instances[291]
packed__.instances[299].Parent = packed__.instances[290]
packed__.instances[300].Parent = packed__.instances[290]
packed__.instances[301].Parent = packed__.instances[290]
packed__.instances[302].Parent = packed__.instances[290]
packed__.instances[303].Parent = packed__.instances[290]
packed__.instances[304].Parent = packed__.instances[2]
packed__.instances[305].Parent = packed__.instances[2]
task.wait()
packed__.instances[306].Parent = packed__.instances[2]
packed__.instances[307].Parent = packed__.instances[2]
packed__.instances[308].Parent = packed__.instances[2]
packed__.instances[309].Parent = packed__.instances[308]
packed__.instances[310].Parent = packed__.instances[309]
packed__.instances[311].Parent = packed__.instances[309]
packed__.instances[312].Parent = packed__.instances[308]
packed__.instances[313].Parent = packed__.instances[2]
packed__.instances[314].Parent = packed__.instances[313]
packed__.instances[315].Parent = packed__.instances[314]
packed__.instances[316].Parent = packed__.instances[314]
packed__.instances[317].Parent = packed__.instances[316]
packed__.instances[318].Parent = packed__.instances[316]
packed__.instances[319].Parent = packed__.instances[318]
packed__.instances[320].Parent = packed__.instances[318]
packed__.instances[321].Parent = packed__.instances[316]
packed__.instances[322].Parent = packed__.instances[316]
packed__.instances[323].Parent = packed__.instances[313]
packed__.instances[324].Parent = packed__.instances[2]
packed__.instances[325].Parent = packed__.instances[2]
packed__.instances[326].Parent = packed__.instances[2]
packed__.instances[327].Parent = packed__.instances[2]
packed__.instances[328].Parent = packed__.instances[2]
packed__.instances[329].Parent = packed__.instances[2]
packed__.instances[330].Parent = packed__.instances[2]
packed__.instances[331].Parent = packed__.instances[2]
packed__.instances[332].Parent = packed__.instances[2]
packed__.instances[2].Parent = packed__.instances[1]
packed__.modules[3] = function(...)
local script = packed__.instances[3]
-- Description: Shared state of the MapStealer safe data saving mode.
-- Enabled = data only in memory; Deferred = DataSaver does not read files yet.
-- No dependencies; required by DataSaver, MapStealer and SafeModeUI.

local module = {}

module.Enabled = false
module.Deferred = false

return module

end
packed__.modules[4] = function(...)
local script = packed__.instances[4]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UIFuncs = require(packed__.instances[216])
local GetExampleFunc = require(packed__.instances[221])
local AllDataShared = require(packed__.instances[222])
local Janitor = require(packed__.instances[223])
local SaveFramesData = require(packed__.instances[224])
local UniqueIdCreator = require(packed__.instances[225])
local TableModule = require(packed__.instances[226])

local MultiFind = require(packed__.instances[227])

local GlobalJanitor = AllDataShared.GlobalJanitor
local PlayerGui = AllDataShared.PlayerGui
local AllAppsPriority = {}

local function SetNewAppWithPriority(NewPriorityApp)
	for AppUI, Priority in pairs(AllAppsPriority) do
		AllAppsPriority[AppUI] = Priority-1
		AppUI.ZIndex = AllAppsPriority[AppUI]
	end
	AllAppsPriority[NewPriorityApp] = 1000
	NewPriorityApp.ZIndex = AllAppsPriority[NewPriorityApp]
end

module.Images = {
	Close = 103344771690872,
	Minimize = 108225148244406,
	Warn = 85147473315465,
	Notification = 11401835376,
}

local Application = {}
Application.__index = Application

local Tab = {}
Tab.__index = Tab

local ApplicationsScreenGui = script.ApplicationsScreenGui
ApplicationsScreenGui.Parent = PlayerGui
GlobalJanitor:AddInstance(ApplicationsScreenGui,nil,{Destruir = true})
local ExampleApplication = GetExampleFunc(ApplicationsScreenGui.ExampleApplication)
local ExampleButton = GetExampleFunc(ExampleApplication.Frame.Bar.Right.ExampleButton)
local ExampleTabButton = GetExampleFunc(ExampleApplication.Frame.TabsFrame.Tabs.ExampleTabButton)
local ExampleTabFrame = GetExampleFunc(ExampleApplication.Frame.TabsFrame.Frame)

--[[

	Funcion para crear nueva app

	Settings
	Title:string,
	Icon:number,
	OnTabAdded:(app:application) -> (),
]]
function module.new(Configs:ApplicationConfigs?)
	local self = setmetatable({}, Application)
	
	local UIClon = ExampleApplication:Clone()
	UIClon.Parent = ApplicationsScreenGui

	UIFuncs.SetButtonDragger(UIClon.Frame.Bar,UIClon)
	UIFuncs.SetButtonResizer(UIClon)
	

	local ApplicationJanitor = Janitor.new()
	
	GlobalJanitor:AddJanitor(ApplicationJanitor,nil,{DestruirTarget = true, Destruir = true})
	ApplicationJanitor:LinkToInstance(UIClon,nil,{Destruir = true, DestroyInstance = true})
	
	ApplicationJanitor:AddConnection(
		UIClon.MouseButton1Down:Connect(function()
			SetNewAppWithPriority(UIClon)
		end),nil,{Destruir = true}
	)
	
	ApplicationJanitor:AddConnection(
		UIClon.Changed:Connect(function(pro)
			if pro == "Visible" and UIClon.Visible then
				SetNewAppWithPriority(UIClon)
			end
		end),nil,{Destruir = true}
	)
	
	ApplicationJanitor:AddTask(function()
		if self.AddTabConn then
			self.AddTabConn:Disconnect()
			self.AddTabConn = nil
		end
	end,nil,{Destruir = true})
		
	self.Janitor = ApplicationJanitor
	self.Tabs = {}
	self.UI = UIClon

	self:SetConfigs(Configs or {})

	ApplicationJanitor:AddTask(function()
		self.Tabs = nil
		self.UI = nil
	end,nil,{Destruir = true})
	
	return self :: application
end

--[[
	Title:string,
	Icon:number,
	OnTabAdded:(app:application) -> (),
]]
function Application:SetConfigs(Configs:ApplicationConfigs)
	if self.Janitor:IsDestroyed() then return end
	
	local LeftBar = self.UI.Frame.Bar.Left
	if Configs.Title then
		LeftBar.Textlabel.Text = Configs.Title
		self.UI.Name = Configs and Configs.Title or "App"	
	end
	if Configs.Icon then
		LeftBar.Icon.Image = "rbxassetid://".. Configs.Icon
	end
	local AddTabButton = self.UI.Frame.TabsFrame.Tabs.AddTabButton
	if self.AddTabConn then
		self.AddTabConn:Disconnect()
		self.AddTabConn = nil
	end
	if Configs.OnTabAdded then
		AddTabButton.Visible = true
		self.AddTabConn = AddTabButton.MouseButton1Up:Connect(function()
			Configs.OnTabAdded(self)
		end)
	else
		AddTabButton.Visible = false
	end
end

function Application:Destroy()
	if self.Janitor:IsDestroyed() then return end
	self.Janitor:Destroy()
end

--Puedes configurar extratext y icon
--Icon:number,
--ExtraText:string?,
--IconScale:number,
--Order:number,
function Application:AddTopbarButton(Configs:TopbarButtonConfigs)
	if self.Janitor:IsDestroyed() then return end
	local ButtonClone = ExampleButton:Clone()
	ButtonClone.Parent = self.UI.Frame.Bar.Right
	
	if Configs.ExtraText then
		UIFuncs.SetExtraInformationMessage(
			ButtonClone,
			Configs.ExtraText
		)
	end
	if Configs.Icon then
		ButtonClone.ImageLabel.Image = "rbxassetid://"..Configs.Icon
	end
	if Configs.IconScale then
		ButtonClone.ImageLabel.Size = UDim2.new(Configs.IconScale,0,Configs.IconScale,0)
	end
	if Configs.Order then
		ButtonClone.LayoutOrder = Configs.Order
	else
		ButtonClone.LayoutOrder = 0
	end
	
	local conn = {}
	
	conn.Button = ButtonClone
	
	return conn
end

function Application:SetTabActive(TabButton:GuiObject)
	if self.Janitor:IsDestroyed() then return end
	if not TabButton then
		local used = false
		for i,child in ipairs(self.Tabs) do
			local Frame = child[1]
			Frame.Visible = not used
			used = true
		end
	else
		for i,child in ipairs(self.Tabs) do
			local Button = child[2]
			local Frame = child[1]
			if Button == TabButton then
				Button.BackgroundColor3 = Color3.fromRGB(88, 88, 88)
				Frame.Visible = true
			else
				Button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				Frame.Visible = false
			end
		end
	end
end

function Application:_UpdateTabView()
	if self.Janitor:IsDestroyed() then return end
	local Tabs = MultiFind(self.UI,{"Frame","TabsFrame","Tabs"})
	if not Tabs then return end
	if #self.Tabs > 1 or self.AddTabConn then
		Tabs.Visible = true
	else
		Tabs.Visible = false
	end
end

--[[
	configs
	
	OnTabBeClosed:(TabJanitor:Janitor.JanitorObj)->(),
	TabName:string,
	OnTabNameChanged:(NewName:string) -> (),

]]
function Application:AddTab(Configs:TabConfigs): Tab
	if self.Janitor:IsDestroyed() then return end
	local ButtonClone = ExampleTabButton:Clone()
	
	local tabsframe = self.UI.Frame.TabsFrame
	local tabframe = ExampleTabFrame:Clone()
	tabframe.Visible = false
	tabframe.Parent = tabsframe
	
	ButtonClone.Parent = tabsframe.Tabs
	
	local TabJanitor = Janitor.new()

	--Sincronizar con otro janitor
	self.Janitor:AddJanitor(TabJanitor,nil,{DestruirTarget = true, Destruir = true})

	--Sincronizar con objeto
	TabJanitor:LinkToInstance(tabframe,nil,{Destruir = true,DestroyJanitor = true, DestroyInstance = true})
	TabJanitor:LinkToInstance(ButtonClone,nil,{Destruir = true,DestroyJanitor = true, DestroyInstance = true})
	
	TabJanitor:AddTask(function()
		if not self.Tabs then return end
		for i, child in ipairs(self.Tabs) do
			if child[2] == ButtonClone then
				table.remove(self.Tabs, i)
				break
			end
		end
		local tabbutton = self.Tabs[1]
		if tabbutton then
			self:SetTabActive(tabbutton[2])
		end
		self:_UpdateTabView()
	end,nil,{Destruir = true})
	
	self.Tabs[#self.Tabs+1] = {tabframe,ButtonClone}
	local textbox = ButtonClone.TextBox
	textbox.Interactable = false
	textbox.Text = Configs.TabName or ""
	local pressed = false
	TabJanitor:AddConnection(ButtonClone.MouseButton1Up:Connect(function()
		self:SetTabActive(ButtonClone)
		if Configs.OnTabNameChanged then
			if pressed then
				textbox.Interactable = true
				textbox.FocusLost:Wait()
				textbox.Interactable = false
				Configs.OnTabNameChanged(textbox.Text)	
			else
				pressed = true
				task.wait(0.5)
				pressed = false
			end
		end
	end),nil,{Destruir = true})
	if Configs.OnTabBeClosed ~= nil then
		TabJanitor:AddConnection(ButtonClone.CloseButton.MouseButton1Up:Connect(function()
			Configs.OnTabBeClosed(TabJanitor)
		end),nil,{Destruir = true})
	else
		ButtonClone.CloseButton:Destroy()
	end
	
	self:_UpdateTabView()
	self:SetTabActive(ButtonClone)
	
	local tabconn = setmetatable({},Tab)
	
	tabconn.TabJanitor = TabJanitor
	tabconn.App = self
	tabconn.Tab = tabframe
	tabconn.Button = ButtonClone
	
	return tabconn
end

function Tab:PutUI(UI)
	UI.Parent = self.Tab
end

function Application:SavePosition(ID,ExtraPropertiesToSave:{string})
	local t = {
		"Position",
		"Size",
		"AnchorPoint",
	}
	
	local Result
	
	if ExtraPropertiesToSave then
		Result = TableModule.MergeArrays(t,ExtraPropertiesToSave)
	else
		Result = t
	end

	SaveFramesData.RestoreFramePosition(self.UI,ID,Result)
end

type ApplicationConfigs = {
	Title:string,
	Icon:number,
	OnTabAdded:(app:application) -> (),
}

type TabConfigs = {
	OnTabBeClosed:(TabJanitor:Janitor.JanitorObj)->(),
	TabName:string,
	OnTabNameChanged:(NewName:string) -> (),
}

type TopbarButtonConfigs = {
	Icon:number,
	ExtraText:string?,
	IconScale:number,
	Order:number,
}

type Tab = typeof(Tab) & {
	TabJanitor:Janitor.JanitorObj,
	App:application,
	Tab:GuiObject,
	Button:GuiObject,
}

 type application = typeof(Application) & {
	UI: ImageButton,
	Janitor: Janitor.JanitorObj,
}

 type module = typeof(module)

return module :: module
end
packed__.modules[47] = function(...)
local script = packed__.instances[47]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CreateApplicationUI = require(packed__.instances[4])
local GetExampleFunc = require(packed__.instances[221])
local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor
local ExampleWarningYesOrNo = GetExampleFunc(script.ExampleWarningYesOrNo)
local ExampleCreateOkWarn = GetExampleFunc(script.ExampleCreateOkWarn)

 type WarningYesOrNoConfigs = {
	CloseButtonText:string,
	AcceptButtonText:string,
}
 type CreateOkWarnConfigs = {
	OkButtonText:string,
}
function module.CreateWarningYesOrNo(Title,Icon,Text,OnClosed,OnAccept,ExtraConfigs:WarningYesOrNoConfigs)
	ExtraConfigs = ExtraConfigs or {}
	local App = CreateApplicationUI.new({
		Title = Title,
		Icon = CreateApplicationUI.Images.Warn
	})
	
	local ClonUI = ExampleWarningYesOrNo:Clone()

	App:AddTab({
		TabName = "",
		TabCanBeClosed = false
	}):PutUI(ClonUI)
	
	ClonUI.TextLabel.Text = Text
	if ExtraConfigs.CloseButtonText then
		ClonUI.Decline.Text = ExtraConfigs.CloseButtonText
	end
	if ExtraConfigs.AcceptButtonText then
		ClonUI.Accept.Text = ExtraConfigs.AcceptButtonText
	end
	
	
	App.Janitor:AddConnection(
		ClonUI.Decline.MouseButton1Up:Connect(function()
			App:Destroy()
			if OnClosed then
				OnClosed()
			end
		end),nil,{Destruir = true}
	)
	App.Janitor:AddConnection(
		ClonUI.Accept.MouseButton1Up:Connect(function()
			App:Destroy()
			if OnAccept then
				OnAccept()
			end
		end),nil,{Destruir = true}
	)
	App.UI.Size = UDim2.new(0, 350, 0, 200)
	App.UI.Position = UDim2.fromScale(0.5,0.5)
	App.UI.AnchorPoint = Vector2.new(0.5,0.5)
	App:SavePosition("WarningYesOrNo")
	App.UI.Position += UDim2.fromOffset(5,5)
	
	local conn = {}
	
	function conn:Wait()
		return ClonUI.Destroying:Wait()
	end
	
	return conn
end
function module.CreateOkWarn(Title,Icon,Text,OnOk,ExtraConfigs:CreateOkWarnConfigs)
	ExtraConfigs = ExtraConfigs or {}
	local App = CreateApplicationUI.new({
		Title = Title,
		Icon = CreateApplicationUI.Images.Warn
	})
	
	local ClonUI = ExampleCreateOkWarn:Clone()

	App:AddTab({
		TabName = "",
		TabCanBeClosed = false
	}):PutUI(ClonUI)
	
	ClonUI.TextLabel.Text = Text
	if ExtraConfigs.CloseButtonText then
		ClonUI.Decline.Text = ExtraConfigs.CloseButtonText
	end
	if ExtraConfigs.AcceptButtonText then
		ClonUI.Accept.Text = ExtraConfigs.AcceptButtonText
	end
	
	
	ClonUI.Ok.Text = ExtraConfigs.OkButtonText or ClonUI.Ok.Text
	App.Janitor:AddConnection(
		ClonUI.Ok.MouseButton1Up:Connect(function()
			App:Destroy()
			if OnOk then
				OnOk()
			end
		end),nil,{Destruir = true}
	)
	App.UI.Size = UDim2.new(0, 250, 0, 150)
	App.UI.Position = UDim2.fromScale(0.5,0.5)
	App.UI.AnchorPoint = Vector2.new(0.5,0.5)
	App:SavePosition("OkWarn")
	App.UI.Position += UDim2.fromOffset(5,5)
	
	local conn = {}
	
	function conn:Wait()
		return ClonUI.Destroying:Wait()
	end
	
	return conn
end

return module

end
packed__.modules[63] = function(...)
local script = packed__.instances[63]
-- Description: Local data storage for MapStealer (chunked files).
-- Deferred loading with SafeModeConfig; in safe mode it never touches files.
-- Exposes JSON copy/import to transfer data between sessions.
local DataID = tostring(script.DataID.Value)

local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Notification = require(packed__.instances[228])
local SchedulerSystem = require(packed__.instances[246])
local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor
local GlobalSchedulerWaitPerWorking = AllDataShared.GlobalSchedulerWaitPerWorking
local SafeModeConfig = require(packed__.instances[3])

local DataScheduler
DataScheduler = SchedulerSystem.new({
	SequentialExecution = true,
})

local module = {}
local JsonEncoder = require(packed__.instances[247])

local CanSave = true
if 
	not (
		getfenv().writefile or
			getfenv().readfile or
			getfenv().isfile or
			getfenv().delfile or

			getfenv().makefolder or
			getfenv().isfolder or
			getfenv().delfolder
	)
then
	CanSave = false
end

local maxAmount = 20000
local CopyDataKeys = {"MapStealerData", "ConfigsData"}
-- Validates accepted types when importing ConfigsData
local ConfigsDataRules = {
	Grid = function(Value) return type(Value) == "number" and Value > 0 and Value < math.huge end,
	GridEnabled = function(Value) return type(Value) == "boolean" end,
	Tool = function(Value) return Value == "resize" or Value == "position" end,
	CopyDependencies = function(Value) return type(Value) == "boolean" end,
	CopyPiggyData = function(Value) return type(Value) == "boolean" end,
	CopyInvisibleBlocks = function(Value) return type(Value) == "boolean" end,
}
-- Serializes the given value and saves it
local function Save(fileName:string,Data:string)
	if SafeModeConfig.Enabled then return end
	if not CanSave then return end
	if not Data then return end
	
	DataScheduler:WaitForFinish()
	module.BlockDataChanging()
	xpcall(function()
		local serialized = JsonEncoder.Serialize(Data)
		if not serialized then
			return
		end
		if not getfenv().isfolder(fileName) then
			getfenv().makefolder(fileName)
		end
		GlobalSchedulerWaitPerWorking:AddTaskAsync(function(Funcs: SchedulerSystem.Funcs, ...): ...any 
			local chunks = math.ceil(#serialized / maxAmount)
			for i = 1, chunks do
				Funcs.YieldFunction()
				local Start = (i*maxAmount) - maxAmount + 1
				local End = (i*maxAmount)
				local stringsub = string.sub(serialized,Start,End)
				local name = fileName .. "/" .. fileName .. tostring(i) .. ".txt" 
				getfenv().writefile(name,stringsub)
			end
			local actualnumber = chunks
			while true do
				Funcs.YieldFunction()
				actualnumber += 1
				local str = fileName .. "/" .. fileName .. tostring(actualnumber) .. ".txt"
				if getfenv().isfile(str) then
					getfenv().delfile(str)
				else
					break
				end
			end
			
			for i = 1, 2 do
				while true do
					local breaking = true
					for i = 1, chunks do
						Funcs.YieldFunction()
						local Start = (i*maxAmount) - maxAmount + 1
						local End = (i*maxAmount)
						local stringsub = string.sub(serialized,Start,End)
						local name = fileName .. "/" .. fileName .. tostring(i) .. ".txt" 

						if not (getfenv().isfile(name) and getfenv().readfile(name) == stringsub) then
							breaking = false
							break
						end
					end
					if breaking then
						break
					end
				end
			end
		end):Await()
		task.wait(1)
		
	end,function(e)
		warn("Error saving data:",e,debug.traceback())
	end)
	module.UnbloockDataChanging()
end

-- Reads a file's content and deserializes it
local function Get(fileName:string):any?
	if SafeModeConfig.Enabled then return nil end
	if not CanSave then return end
	local ok, err = pcall(function()
		if not getfenv().isfolder(fileName) then
			return
		end
		local i = 1
		local data = {}
		GlobalSchedulerWaitPerWorking:AddTaskAsync(function(Funcs: SchedulerSystem.Funcs, ...): ...any 
			while true do
				Funcs.YieldFunction()
				local dat = getfenv().readfile(fileName .. "/" .. fileName .. tostring(i) .. ".txt")
				if type(dat) == "string" and dat ~= "" then
					table.insert(data,dat)
				else
					break
				end
				i += 1
			end
		end):Await()
		data = table.concat(data,"")
		if not data or data == "" then
			return 
		end
		return JsonEncoder.Deserialize(data)
	end)
	if not ok then
		warn("Error getting data:",err)
		return nil
	else
		return err
	end
end	

local function DeleteFile(filename:string)
	if SafeModeConfig.Enabled then return end
	if not CanSave then return end
	if not getfenv().isfile(filename) then
		return
	end
	getfenv().delfile(filename)
end
-- Copies Source keys into Target without replacing the table (keeps references)
local function ReplaceTableContents(Target, Source)
	table.clear(Target)
	for Key, Value in pairs(Source) do
		Target[Key] = Value
	end
	return Target
end

-- Extracts only known keys with valid types from imported ConfigsData
local function ExtractValidConfigs(Source)
	local Result = {}
	for Key, IsValid in pairs(ConfigsDataRules) do
		local Value = Source[Key]
		if IsValid(Value) then
			Result[Key] = Value
		end
	end
	return Result
end

local AllData
local StorageLoaded = false
if SafeModeConfig.Deferred == true then
	AllData = {}
	module.FirstLoad = true
else
	AllData = Get(DataID)
	module.FirstLoad = false
	if AllData == nil or AllData == "" then
		module.FirstLoad = true
		AllData = {}
	end
	StorageLoaded = true
end
module.Updated = Instance.new("BindableEvent")
AllDataShared.GlobalJanitor:AddInstance(module.Updated,nil,{Destruir = true})

-- Applies deferred loading; in safe mode leaves default data in memory
function module.LoadDeferredStorage()
	if SafeModeConfig.Deferred == true then
		SafeModeConfig.Deferred = false
	end
	if StorageLoaded then return end
	StorageLoaded = true
	if SafeModeConfig.Enabled then
		module.FirstLoad = true
		return
	end
	local Loaded = Get(DataID)
	if type(Loaded) ~= "table" then
		module.FirstLoad = true
		return
	end
	for Key, Value in pairs(Loaded) do
		AllData[Key] = Value
	end
	module.FirstLoad = false
end

local inited = false
function module.Init()
	if inited then return end
	inited = true

	if not SafeModeConfig.Deferred then
		module.LoadDeferredStorage()
	end

	if not SafeModeConfig.Enabled and not CanSave then
		Notification.Notify(
			"Your executor can't save data",
			71503984286896,
			30
		)
	end

	if SafeModeConfig.Enabled then return end

	GlobalJanitor:AddThreadTask(function()
		while true do
			task.wait(150)
			DataScheduler:WaitForFinish()
			module.Save()
		end
	end,nil,{Destruir = true})
end

local saving = false
local blocked = false
local RealSavingState = false

local function WaitForBlocked()
	while blocked do
		task.wait()
	end
end

function module.Save()
	if SafeModeConfig.Enabled then return end
	if RealSavingState then return end
	Notification.Notify("Saving data, don't leave the game")
	RealSavingState = true
	Save(DataID,AllData)
	RealSavingState = false
	Notification.Notify("Data saved")
end


-- Lets you update the data value asynchronously
function module.UpdateAsync<T>(
	callback:((OldData:{any}?)->{any}?)
)
	WaitForBlocked()
	local ThisTask = DataScheduler:AddTaskAsync(function(Funcs, ...: any?) 
		local NewData = callback(AllData)
		if NewData ~= nil then
			AllData = NewData
		end
		return AllData
	end)
	
	if not saving then
		saving = true
		task.spawn(function()
			DataScheduler:WaitForFinish()
			saving = false
			module.Updated:Fire()
		end)
	end
	
	local promise = {}
	
	function promise:Await()
		return ThisTask:Await()
	end
	
	return promise
end

-- Lets you get the original data table with the updated data
function module.GetAsync()
	DataScheduler:WaitForFinish()
	return AllData
end

-- Waits until the data scheduler has finished its tasks
function module.WaitForData()
	DataScheduler:WaitForFinish()
end
-- Returns the manual copy JSON with only MapStealerData and ConfigsData
function module.GetCopyDataString(): string?
	DataScheduler:WaitForFinish()
	local Snapshot = {}
	for _, Key in ipairs(CopyDataKeys) do
		if AllData[Key] ~= nil then
			Snapshot[Key] = AllData[Key]
		end
	end
	return JsonEncoder.Serialize(Snapshot)
end

-- Imports a manual copy JSON by mutating existing tables in place
function module.ImportCopyDataString(Text:string?): (boolean, string?)
	if type(Text) ~= "string" or Text == "" then
		return false, "The text is empty"
	end
	local Ok, Decoded = pcall(JsonEncoder.Deserialize, Text)
	if not Ok then
		return false, "Invalid JSON text"
	end
	if type(Decoded) ~= "table" then
		return false, "The text does not contain valid data"
	end
	local ImportedMapStealerData = Decoded.MapStealerData
	if type(ImportedMapStealerData) ~= "table" then
		return false, "Missing MapStealerData"
	end
	local ImportedExportedMaps = ImportedMapStealerData.ExportedMaps
	if type(ImportedExportedMaps) ~= "table" then
		return false, "Missing MapStealerData with ExportedMaps"
	end
	local SanitizedMaps = {}
	for Key, Value in pairs(ImportedExportedMaps) do
		if type(Key) ~= "string" then
			return false, "Map names must be text"
		end
		if type(Value) ~= "table" then
			return false, "Each map's data must be a table"
		end
		SanitizedMaps[Key] = Value
	end
	local ImportedConfigsData = Decoded.ConfigsData
	if type(ImportedConfigsData) ~= "table" then
		return false, "Missing ConfigsData"
	end
	-- Only known valid keys are applied; missing or invalid ones keep their value
	local ValidConfigs = ExtractValidConfigs(ImportedConfigsData)
	local ApplyOk, ApplyErr = pcall(function()
		module.UpdateAsync(function(Old)
			local CurrentMapData = Old.MapStealerData
			if type(CurrentMapData) ~= "table" then
				CurrentMapData = {}
				Old.MapStealerData = CurrentMapData
			end
			local CurrentExportedMaps = CurrentMapData.ExportedMaps
			if type(CurrentExportedMaps) ~= "table" then
				CurrentExportedMaps = {}
			end
			table.clear(CurrentMapData)
			CurrentMapData.ExportedMaps = CurrentExportedMaps
			ReplaceTableContents(CurrentExportedMaps, SanitizedMaps)

			local CurrentConfigsData = Old.ConfigsData
			if type(CurrentConfigsData) ~= "table" then
				CurrentConfigsData = {}
				Old.ConfigsData = CurrentConfigsData
			end
			for Key, Value in pairs(ValidConfigs) do
				CurrentConfigsData[Key] = Value
			end
			return Old
		end):Await()
	end)
	if not ApplyOk then
		warn("Error importing data:", ApplyErr)
		return false, "The data could not be applied"
	end
	return true
end

function module.GetFunctionsWithID<T>(ID:string,DefaultData:T)
	local funcs = {}
		
	module.UpdateAsync(function(Old)
		
		Old[ID] = Old[ID] or DefaultData or {}
		
		return Old
	end):Await()
	
	function funcs.Update(
		callback:((OldData:T)->(T))
	)
		return module.UpdateAsync(function(Old)
			Old[ID] = callback(Old[ID])
			return Old
		end)
	end
	function funcs.Get(): T
		return module.GetAsync()[ID]
	end
	
	return funcs
end

function module.BlockDataChanging()
	blocked = true
end

function module.UnbloockDataChanging()
	blocked = false
end

return module

end
packed__.modules[65] = function(...)
local script = packed__.instances[65]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CreateApplicationUI = require(packed__.instances[4])
local DataSaver = require(packed__.instances[63])
local TempApps = require(packed__.instances[47])
local AllDataShared = require(packed__.instances[222])
local GetExampleFunc = require(packed__.instances[221])
local UIFuncs = require(packed__.instances[216])
local StarterPlayer = game:GetService("StarterPlayer")
local PiggyInformation = require(packed__.instances[248])
local RunService = game:GetService("RunService")

local module = {}

local PrincipalMenu = script.PrincipalMenu
local ExampleButton = GetExampleFunc(PrincipalMenu.ExampleButton)

function module.Init()
	local PiggyApp = CreateApplicationUI.new({
		Title = "Map stealer v2",
		Icon = 127904742940104,
	})

	local AnteriorSize = PiggyApp.UI.Size
	local StateMinimize = false
	local ConnMinimizeButton = PiggyApp:AddTopbarButton({
		Icon = CreateApplicationUI.Images.Minimize,
		ExtraText = "Minimize UI"
	})
	PiggyApp.Janitor:AddConnection(ConnMinimizeButton.Button.Activated:Connect(function()
		StateMinimize = not StateMinimize
		if StateMinimize then
			AnteriorSize = PiggyApp.UI.Size
			PiggyApp.UI.Size = UDim2.new(PiggyApp.UI.Size.X.Scale, PiggyApp.UI.Size.X.Offset, 0, 35)
			PiggyApp.UI.Frame.TabsFrame.Visible = false
		else
			PiggyApp.UI.Size = AnteriorSize
			PiggyApp.UI.Frame.TabsFrame.Visible = true
		end
	end),nil,{Destruir = true})

	local connCloseButton = PiggyApp:AddTopbarButton({
		Icon = 9405925508,
		ExtraText = "Clear script",
		Order = 1,
		IconScale = 0.75,
	})
	PiggyApp.Janitor:AddConnection(connCloseButton.Button.Activated:Connect(function()
		DataSaver.Save()
		TempApps.CreateWarningYesOrNo(
			"Message",
			CreateApplicationUI.Images.Warn,
			"Are you sure you want to close the script?",
			nil,
			function()
				AllDataShared.GlobalJanitor:Destroy()
			end
		)
	end),nil,{Destruir = true})

	local PrincipalTab = PiggyApp:AddTab({
		TabName = "TabPrincipal",
		TabCanBeClosed = false,
	})

	PrincipalTab:PutUI(PrincipalMenu)

	PiggyApp.UI.Size = UDim2.new(0, 270, 0, 110)
	PiggyApp.UI.Position = UDim2.new(0,10,1,-10)
	PiggyApp.UI.AnchorPoint = Vector2.new(0,1)

	PiggyApp.UI.Visible = true

	PiggyApp:SavePosition("PiggyBuildModePrincipalUI")
end

 type ButtonConfigs = {
	Icon: number?,
	IconScale: number?,
	Order: number?,
	ExtraText: string?,
}

--añade un boton a la UI principal del script
--Icon para poner una imagen, solamente pon el ID
---Order para poner el orden en el que se mostrara el boton
---ExtraText para poner el texto extra que se muestra al pasar el mouse por encima
---IconScale para cambiar el tamaño de la imagen
function module.AddButton(Configs:ButtonConfigs)
	local conn = {}
	
	local button = ExampleButton:Clone()
	button.Parent = PrincipalMenu
	
	conn.Button = button
	conn.ImageLabel = button.ImageLabel
	
	if Configs.Icon then
		button.ImageLabel.Image = "rbxassetid://"..Configs.Icon
	end
	if Configs.IconScale then
		button.ImageLabel.Size = UDim2.new(Configs.IconScale,0,Configs.IconScale,0)
	end
	if Configs.Order then
		button.LayoutOrder = Configs.Order
	else
		button.LayoutOrder = 0
	end
	if Configs.ExtraText then
		UIFuncs.SetExtraInformationMessage(
			button,
			Configs.ExtraText
		)
	end
	
	return conn
end


return module

end
packed__.modules[72] = function(...)
local script = packed__.instances[72]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataSaver = require(packed__.instances[63])
local ModelsConverters = require(packed__.instances[249])
local PrincipalUIMapStealer = require(packed__.instances[65])
local CreateApplicationUI = require(packed__.instances[4])

local ToGrid = require(packed__.instances[250])
local GetBoundingBox = require(packed__.instances[251])

local GetExampleFunc = require(packed__.instances[221])
local TempApps = require(packed__.instances[47])

local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor
local PlayerGui = AllDataShared.PlayerGui
local GlobalSchedulerWaitPerWorking = AllDataShared.GlobalSchedulerWaitPerWorking
local FreeCamera = require(packed__.instances[252])

local Notification = require(packed__.instances[228])
local PiggyRemotesSimplificados = require(packed__.instances[255])

local Janitor = require(packed__.instances[223])

local Device = require(packed__.instances[256])

local PiggyInformation = require(packed__.instances[248])

local ConfigurationsBuilder = require(packed__.instances[257])
local toClipBoard = require(packed__.instances[304])
local JsonEncoder = require(packed__.instances[247])

local MapStealerData = DataSaver.GetFunctionsWithID("MapStealerData",{
	ExportedMaps = {}
})

local ConfigsData = DataSaver.GetFunctionsWithID("ConfigsData",{
	Grid = 4.5,
	GridEnabled = true,
	Tool = "resize",
	CopyDependencies = true,
	CopyPiggyData = true,
	CopyInvisibleBlocks = false,
})

local RunService = game:GetService("RunService")

local MapStealerDataGetted = MapStealerData.Get()

local FinishImportUI = script.FinishImportUI

function module.Init()
	if not RunService:IsStudio() and not PiggyInformation.ThisGameIsPiggyBuildMode() then return end
	

	local ImportMapDataAppUI = script.ImportMapDataAppUI
	local ImportMapDataApp = CreateApplicationUI.new({
		Title = "Import",
		Icon = 83856799245957,
	})
	local ImportAppUI = script.ImportAppUI
	local ImportApp = CreateApplicationUI.new({
		Title = "Import",
		Icon = 83856799245957,
	})
	do

		local AnteriorSize = ImportMapDataApp.UI.Size
		local StateMinimize = false
		local ConnMinimizeButton = ImportMapDataApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Minimize,
			ExtraText = "Minimize UI",
			Order = 1
		})
		ImportMapDataApp.Janitor:AddConnection(ConnMinimizeButton.Button.Activated:Connect(function()
			StateMinimize = not StateMinimize
			if StateMinimize then
				AnteriorSize = ImportMapDataApp.UI.Size
				ImportMapDataApp.UI.Size = UDim2.new(ImportMapDataApp.UI.Size.X.Scale, ImportMapDataApp.UI.Size.X.Offset, 0, 35)
				ImportMapDataApp.UI.Frame.TabsFrame.Visible = false
			else
				ImportMapDataApp.UI.Size = AnteriorSize
				ImportMapDataApp.UI.Frame.TabsFrame.Visible = true
			end
		end),nil,{Destruir = true})

		local connCloseButton = ImportMapDataApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Close,
			ExtraText = "Close",
			Order = 2
		})
		ImportMapDataApp.Janitor:AddConnection(connCloseButton.Button.Activated:Connect(function()
			ImportMapDataApp.UI.Visible = false
			ImportApp.UI.Visible = true
		end),nil,{Destruir = true})

		local PrincipalTab = ImportMapDataApp:AddTab({
			TabName = "TabPrincipal",
		})

		PrincipalTab:PutUI(ImportMapDataAppUI)

		ImportMapDataApp.UI.Size = UDim2.new(0.5,0 , 0.5,0 )
		ImportMapDataApp.UI.Position = UDim2.new(0.5,0,0.5,0)
		ImportMapDataApp.UI.AnchorPoint = Vector2.new(0.5,0.5)

		ImportMapDataApp.UI.Visible = false

		ImportMapDataApp:SavePosition("ImportMapDataApp",{
			"Visible"
		})
	end
	
	
	do

		local AnteriorSize = ImportApp.UI.Size
		local StateMinimize = false
		local ConnMinimizeButton = ImportApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Minimize,
			ExtraText = "Minimize UI",
			Order = 4
		})
		ImportApp.Janitor:AddConnection(ConnMinimizeButton.Button.Activated:Connect(function()
			StateMinimize = not StateMinimize
			if StateMinimize then
				AnteriorSize = ImportApp.UI.Size
				ImportApp.UI.Size = UDim2.new(ImportApp.UI.Size.X.Scale, ImportApp.UI.Size.X.Offset, 0, 35)
				ImportApp.UI.Frame.TabsFrame.Visible = false
			else
				ImportApp.UI.Size = AnteriorSize
				ImportApp.UI.Frame.TabsFrame.Visible = true
			end
		end),nil,{Destruir = true})

		local connCloseButton = ImportApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Close,
			ExtraText = "Close",
			Order = 5
		})
		ImportApp.Janitor:AddConnection(connCloseButton.Button.Activated:Connect(function()
			ImportApp.UI.Visible = false
		end),nil,{Destruir = true})

		local ConnImport = ImportApp:AddTopbarButton({
			Icon = 83856799245957,
			ExtraText = "Import map data",
			Order = 3,
			IconScale = 0.75
		})
		ImportApp.Janitor:AddConnection(ConnImport.Button.Activated:Connect(function()
			ImportApp.UI.Visible = false
			ImportMapDataApp.UI.Visible = true
		end),nil,{Destruir = true})

		local PrincipalTab = ImportApp:AddTab({
			TabName = "TabPrincipal",
		})

		PrincipalTab:PutUI(ImportAppUI)

		ImportApp.UI.Size = UDim2.new(0.5,0 , 0.5,0 )
		ImportApp.UI.Position = UDim2.new(0.5,0,0.5,0)
		ImportApp.UI.AnchorPoint = Vector2.new(0.5,0.5)

		ImportApp.UI.Visible = false

		ImportApp:SavePosition("ImportApp",{
			"Visible"
		})
	end
	local DataVieverUI = script.DataVieverUI
	local DataViewerApp = CreateApplicationUI.new({
		Title = "DataViewer",
		Icon = 83856799245957,
	})
	do

		local AnteriorSize = DataViewerApp.UI.Size
		local StateMinimize = false
		local ConnMinimizeButton = DataViewerApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Minimize,
			ExtraText = "Minimize UI"
		})
		DataViewerApp.Janitor:AddConnection(ConnMinimizeButton.Button.Activated:Connect(function()
			StateMinimize = not StateMinimize
			if StateMinimize then
				AnteriorSize = DataViewerApp.UI.Size
				DataViewerApp.UI.Size = UDim2.new(DataViewerApp.UI.Size.X.Scale, DataViewerApp.UI.Size.X.Offset, 0, 35)
				DataViewerApp.UI.Frame.TabsFrame.Visible = false
			else
				DataViewerApp.UI.Size = AnteriorSize
				DataViewerApp.UI.Frame.TabsFrame.Visible = true
			end
		end),nil,{Destruir = true})

		local connCloseButton = DataViewerApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Close,
			ExtraText = "Close",
			Order = 1
		})
		DataViewerApp.Janitor:AddConnection(connCloseButton.Button.Activated:Connect(function()
			DataViewerApp.UI.Visible = false
			ImportApp.UI.Visible = true
		end),nil,{Destruir = true})

		local PrincipalTab = DataViewerApp:AddTab({
			TabName = "TabPrincipal",
		})

		PrincipalTab:PutUI(DataVieverUI)

		DataViewerApp.UI.Size = UDim2.new(0,250 , 0,250 )
		DataViewerApp.UI.Position = UDim2.new(0.5,0,0.5,0)
		DataViewerApp.UI.AnchorPoint = Vector2.new(0.5,0.5)

		DataViewerApp.UI.Visible = false

		DataViewerApp:SavePosition("DataViewerApp")
	end
	

	local FinishImportUIApp = CreateApplicationUI.new({
		Title = "Import",
		Icon = 83856799245957,
	})
	do
		local AnteriorSize = FinishImportUIApp.UI.Size
		local StateMinimize = false
		local ConnMinimizeButton = FinishImportUIApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Minimize,
			ExtraText = "Minimize UI"
		})
		FinishImportUIApp.Janitor:AddConnection(ConnMinimizeButton.Button.Activated:Connect(function()
			StateMinimize = not StateMinimize
			if StateMinimize then
				AnteriorSize = FinishImportUIApp.UI.Size
				FinishImportUIApp.UI.Size = UDim2.new(FinishImportUIApp.UI.Size.X.Scale, FinishImportUIApp.UI.Size.X.Offset, 0, 35)
				FinishImportUIApp.UI.Frame.TabsFrame.Visible = false
			else
				FinishImportUIApp.UI.Size = AnteriorSize
				FinishImportUIApp.UI.Frame.TabsFrame.Visible = true
			end
		end),nil,{Destruir = true})

		local FinalButtons = FinishImportUIApp:AddTab({
			TabName = "Export",
		})

		FinalButtons:PutUI(FinishImportUI)

		FinishImportUIApp.UI.Size = UDim2.new(0, 100,0, 100)
		FinishImportUIApp.UI.Position = UDim2.new(1,-10,1,-10)
		FinishImportUIApp.UI.AnchorPoint = Vector2.new(1,1)
		script.FinishImportUIAspect.Parent = FinishImportUIApp.UI

		FinishImportUIApp.UI.Visible = false

		FinishImportUIApp:SavePosition("FinishImportUIApp")
	end


	local Button = PrincipalUIMapStealer.AddButton(
		{
			ExtraText = "Import",
			Icon = 83856799245957,
			IconScale = 0.75,
			Order = 1,
		}
	)
	ImportApp.Janitor:AddConnection(Button.Button.MouseButton1Up:Connect(function()
		ImportApp.UI.Visible = not ImportApp.UI.Visible
	end),nil,{})
	
	local example = GetExampleFunc(ImportAppUI.Example)
	
	local DataViewerJanitor = Janitor.new()
	GlobalJanitor:AddJanitor(DataViewerJanitor,nil,{Destruir = true, DestruirTarget = true})
	
	local tempJanitor = Janitor.new()
	local tempJanitor2 = Janitor.new()
	GlobalJanitor:AddJanitor(tempJanitor,nil,{Destruir = true, DestruirTarget = true})
	GlobalJanitor:AddJanitor(tempJanitor2,nil,{Destruir = true, DestruirTarget = true})
	
	local function ImportMapfunc(Data)
		tempJanitor2:Cleanup()
		local blocks = ModelsConverters.ConvertDataToModels(Data,{
			GetOffsetFunc = function(boxsize,boxcenter)
				local characterpos = AllDataShared.GetCharacter():GetPivot().Position - boxcenter
				characterpos = characterpos + Vector3.new(boxsize.X/2,boxsize.Y/2,boxsize.Z/2)
				return Vector3.new(
					ToGrid.ToGrid(characterpos.X,4.5),
					ToGrid.ToGrid(characterpos.Y,4.5),
					ToGrid.ToGrid(characterpos.Z,4.5)
				)
			end,
		})
		local NormalTable = {}
		for i, child in pairs(blocks) do
			NormalTable[#NormalTable+1] = child
		end
		local Data = GetBoundingBox.GetBoundingBox(NormalTable)
		local Center,Size = Data.CenterPosition,Data.TotalSize

		local Cube = Instance.new("Part")
		Cube.Parent = workspace
		Cube.Size = Size
		Cube.CastShadow = false
		Cube.CanCollide = false
		Cube.Transparency = 0.75
		Cube.Color = Color3.new(0, 0.701961, 1)
		Cube.Material = Enum.Material.Neon
		Cube.Anchored = true
		Cube.Position = Center
		tempJanitor2:AddInstance(Cube,nil,{})

		local Border = Instance.new("SelectionBox")
		Border.Parent = workspace
		Border.Adornee = Cube
		Border.LineThickness = 0.05
		Border.Color3 = Color3.new(0, 0, 1)
		tempJanitor2:AddInstance(Border,nil,{})

		local PositionHandle

		FreeCamera.SetFreeCameraState(true)
		tempJanitor2:AddTask(function()
			FreeCamera.SetFreeCameraState(false)
		end,nil,{})

		GlobalSchedulerWaitPerWorking:AddTaskAsync(function(Funcs, ...): ...any 
			for i, child in ipairs(NormalTable) do
				child:SetAttribute("InitCFrame",child:GetPivot())
				Funcs.YieldFunction()
			end
		end):Await()

		local InitialCFrame = Cube.CFrame
		local InitialCFrame2 = Cube.CFrame
		local temp = Janitor.new()
		tempJanitor2:AddJanitor(temp,nil,{DestruirTarget = true})
		local function CreatePosition()
			temp:Cleanup()
			PositionHandle = Instance.new("Handles")
			PositionHandle.Parent = PlayerGui
			PositionHandle.Adornee = Cube
			PositionHandle.Color3 = Color3.new(0, 0, 1)
			PositionHandle.Style = Enum.HandlesStyle.Movement
			PositionHandle.Visible = true
			temp:AddInstance(PositionHandle,nil,{})
			temp:AddConnection(PositionHandle.Destroying:Once(function()
				CreatePosition()
			end),nil,{})
			temp:AddConnection(PositionHandle.MouseButton1Up:Connect(function()
				FreeCamera.SetCameraMovementBlocked(false)
				local diference = Cube.Position-InitialCFrame2.Position

				PiggyRemotesSimplificados.CancelBuildPetitions()
				GlobalSchedulerWaitPerWorking:AddTask(function(Funcs, ...): ...any 
					for i, child in ipairs(NormalTable) do
						local InitCFrame = child:GetAttribute("InitCFrame")
						if not InitCFrame then
							InitCFrame = child:GetPivot()
							child:SetAttribute("InitCFrame",InitCFrame)
						end
						PiggyRemotesSimplificados.Move(child,InitCFrame+diference)
						Funcs.YieldFunction()
					end
				end)
			end),nil,{})

			temp:AddTask(function()
				GlobalSchedulerWaitPerWorking:AddTask(function(Funcs, ...): ...any 
					for i, child in ipairs(NormalTable) do
						child:SetAttribute("InitCFrame",nil)
						Funcs.YieldFunction()
					end
				end)
			end,nil,{})

			temp:AddConnection(PositionHandle.MouseButton1Down:Connect(function()
				InitialCFrame = Cube.CFrame
				if Device.IsMobile() then
					FreeCamera.SetCameraMovementBlocked(true)
				end
			end),nil,{})

			temp:AddConnection(PositionHandle.MouseDrag:Connect(function(face,distance)
				if ConfigsData.Get().GridEnabled then
					distance = ToGrid.ToGrid(distance,ConfigsData.Get().Grid)
				end
				local Axis = Vector3.FromNormalId(face)
				local NewCFrame = InitialCFrame * CFrame.new(Axis * distance)
				Cube.CFrame = NewCFrame

				local diference = NewCFrame.Position-InitialCFrame2.Position

				PiggyRemotesSimplificados.CancelBuildPetitions()
				GlobalSchedulerWaitPerWorking:AddTask(function(Funcs, ...): ...any 
					for i, child in ipairs(NormalTable) do
						local InitCFrame = child:GetAttribute("InitCFrame")
						if not InitCFrame then
							InitCFrame = child:GetPivot()
							child:SetAttribute("InitCFrame",InitCFrame)
						end
						PiggyRemotesSimplificados.Move(child,InitCFrame+diference)
						Funcs.YieldFunction()
					end
				end)
			end),nil,{})

		end
		CreatePosition()

		FinishImportUIApp.UI.Visible = true
		tempJanitor2:AddConnection(FinishImportUI.Confirm.MouseButton1Up:Connect(function()
			tempJanitor2:Cleanup()
			FinishImportUIApp.UI.Visible = false
		end),nil,{})

		Notification.Notify("Imported map successfully!")
	end
	
	local function UpdateButtons()
		tempJanitor:Cleanup()
		for i, Data in pairs(MapStealerDataGetted.ExportedMaps) do
			local Button = example:Clone()
			Button.Name = i
			Button.Text = i
			Button.Parent = ImportAppUI
			tempJanitor:AddInstance(Button,nil,{})
			tempJanitor:AddConnection(Button.MouseButton1Up:Connect(function()
				ImportApp.UI.Visible = false
				DataViewerJanitor:Cleanup()

				local MapName = ConfigurationsBuilder.GetTextBoxNormal(DataVieverUI.MapName,"Map name", "The map id")
				DataViewerJanitor:AddJanitor(MapName.Janitor,nil,{DestruirTarget = true})
				MapName.SetText(i)
				MapName.Janitor:AddConnection(MapName.OnFocusLost.Event:Connect(function(NewName,EnterPressed)
					if EnterPressed then
						MapStealerData.Update(function(OldData)
							OldData.ExportedMaps[i] = nil	
							OldData.ExportedMaps[NewName] = Data
							i = NewName
							return OldData
						end):Await()
						UpdateButtons()
					end
				end),nil,{})

				local ImportMap = ConfigurationsBuilder.GetButton(DataVieverUI.ImportMap,"Import Map","")
				DataViewerJanitor:AddJanitor(ImportMap.Janitor,nil,{DestruirTarget = true})
				ImportMap.Janitor:AddConnection(ImportMap.Clicked.Event:Connect(function(...) 
					DataViewerApp.UI.Visible = false
					ImportMapfunc(Data)
				end),nil,{})

				local DeleteMap = ConfigurationsBuilder.GetButton(DataVieverUI.DeleteMap,"Delete Map","Delete map information")
				DataViewerJanitor:AddJanitor(DeleteMap.Janitor,nil,{DestruirTarget = true})
				DeleteMap.Janitor:AddConnection(DeleteMap.Clicked.Event:Connect(function(...)

					DataViewerApp.UI.Visible = false
					TempApps.CreateWarningYesOrNo(
						"Delete Map",
						CreateApplicationUI.Images.Warn,
						"Sure to delete this map, this action cannot be undone",
						function()
							DataViewerApp.UI.Visible = true
						end,
						function()
							DataViewerApp.UI.Visible = false
							MapStealerData.Update(function(OldData)
								OldData.ExportedMaps[i] = nil
								i = nil
								return OldData
							end):Await()
							UpdateButtons()
						end,
						{
							AcceptButtonText = "Delete",
							CloseButtonText = "Cancel"
						}
					):Wait()

				end),nil,{})

				local CopyMapInformation = ConfigurationsBuilder.GetButton(DataVieverUI.CopyMapInformation,"Copy Map Information","Copy the map information in compressed JSON format to share or save it")
				DataViewerJanitor:AddJanitor(CopyMapInformation.Janitor,nil,{DestruirTarget = true})
				CopyMapInformation.Janitor:AddConnection(CopyMapInformation.Clicked.Event:Connect(function(...) 
					toClipBoard(JsonEncoder.Serialize(Data))
				end),nil,{})
				
				DataViewerApp.UI.Visible = true
				
			end),nil,{})
		end
	end
	UpdateButtons()

	GlobalJanitor:AddConnection(ImportMapDataAppUI.TextBox.FocusLost:Connect(function(enterPressed: boolean, inputThatCausedFocusLoss: InputObject) 
		if enterPressed then
			local mapname = ImportMapDataAppUI.MapName.Text
			if mapname == "" then
				TempApps.CreateOkWarn("Map name is empty",CreateApplicationUI.Images.Warn,"Can't create map with empty name")
				return
			end
			if MapStealerDataGetted.ExportedMaps[mapname] then
				local overwritemap = false
				TempApps.CreateWarningYesOrNo(
					"Map already exists",
					CreateApplicationUI.Images.Warn,
					"Do you want to overwrite the map?",
					function()
						overwritemap = false
					end,
					function()
						overwritemap = true
					end,
					{
						AcceptButtonText = "Yes",
						CloseButtonText = "No",
					}
				):Wait()
				if not overwritemap then return end
			end
			local dat = MapStealerData.Update(function(old)
				old.ExportedMaps[mapname] = JsonEncoder.Deserialize(ImportMapDataAppUI.TextBox.Text)
				return old
			end):Await()
			if dat.Success then
				Notification.Notify(
					"Map imported successfully"
				)
			else
				Notification.Notify(
					"Error importing, ".. tostring(dat.Result or "Unknown error")
				)
			end
			UpdateButtons()
		end	
	end),nil,{Destruir = true})
	module.Update = UpdateButtons
	
end

return module
end
packed__.modules[117] = function(...)
local script = packed__.instances[117]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataSaver = require(packed__.instances[63])
local ModelsConverters = require(packed__.instances[249])
local PrincipalUIMapStealer = require(packed__.instances[65])
local CreateApplicationUI = require(packed__.instances[4])
local Notification = require(packed__.instances[228])
local Janitor = require(packed__.instances[223])

local UI = script.UI
local HandleConfigurerTab2 = script.HandleConfigurerTab2
local BuildModel = workspace:FindFirstChild("BuildModel")
local AllDataShared = require(packed__.instances[222])
local Camera = AllDataShared.Camera
local ToGrid = require(packed__.instances[250])
local PlayerGui = AllDataShared.PlayerGui
local ConfigurationsBuilder = require(packed__.instances[257])
local PaintSelectionInBlocks = require(packed__.instances[305])
local Import = require(packed__.instances[72])
local Device = require(packed__.instances[256])
local FreeCamera = require(packed__.instances[252])
local PiggyInformation = require(packed__.instances[248])
local ModelsInformation = require(packed__.instances[306])


local GlobalSchedulerWaitPerWorking = AllDataShared.GlobalSchedulerWaitPerWorking

local TempApps = require(packed__.instances[47])

local MapStealerData = DataSaver.GetFunctionsWithID("MapStealerData",{
	ExportedMaps = {}
})

local ConfigsData = DataSaver.GetFunctionsWithID("ConfigsData",{
	Grid = 4.5,
	GridEnabled = true,
	Tool = "resize",
	CopyDependencies = true,
	CopyPiggyData = true,
	CopyInvisibleBlocks = false,
})

function module.Init()
	local ExportApp = CreateApplicationUI.new({
		Title = "Export",
		Icon = 85502241059648,
	})
	do
		local AnteriorSize = ExportApp.UI.Size
		local StateMinimize = false
		local ConnMinimizeButton = ExportApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Minimize,
			ExtraText = "Minimize UI"
		})
		ExportApp.Janitor:AddConnection(ConnMinimizeButton.Button.Activated:Connect(function()
			StateMinimize = not StateMinimize
			if StateMinimize then
				AnteriorSize = ExportApp.UI.Size
				ExportApp.UI.Size = UDim2.new(ExportApp.UI.Size.X.Scale, ExportApp.UI.Size.X.Offset, 0, 35)
				ExportApp.UI.Frame.TabsFrame.Visible = false
			else
				ExportApp.UI.Size = AnteriorSize
				ExportApp.UI.Frame.TabsFrame.Visible = true
			end
		end),nil,{Destruir = true})

		local connCloseButton = ExportApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Close,
			ExtraText = "Close",
			Order = 1
		})
		ExportApp.Janitor:AddConnection(connCloseButton.Button.Activated:Connect(function()
			ExportApp.UI.Visible = false
		end),nil,{Destruir = true})

		local PrincipalTab = ExportApp:AddTab({
			TabName = "TabPrincipal",
		})

		PrincipalTab:PutUI(UI)

		ExportApp.UI.Size = UDim2.new(0,230,0,135)
		ExportApp.UI.Position = UDim2.new(0.5,0,0.5,0)
		ExportApp.UI.AnchorPoint = Vector2.new(0.5,0.5)

		ExportApp.UI.Visible = false

		ExportApp:SavePosition("ExportApp",{
			"Visible"
		})
	end
	local HandleConfigurerApp = CreateApplicationUI.new({
		Title = "Import",
		Icon = 85502241059648,
	})
	do
		local AnteriorSize = HandleConfigurerApp.UI.Size
		local StateMinimize = false
		local ConnMinimizeButton = HandleConfigurerApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Minimize,
			ExtraText = "Minimize UI"
		})
		HandleConfigurerApp.Janitor:AddConnection(ConnMinimizeButton.Button.Activated:Connect(function()
			StateMinimize = not StateMinimize
			if StateMinimize then
				AnteriorSize = HandleConfigurerApp.UI.Size
				HandleConfigurerApp.UI.Size = UDim2.new(HandleConfigurerApp.UI.Size.X.Scale, HandleConfigurerApp.UI.Size.X.Offset, 0, 35)
				HandleConfigurerApp.UI.Frame.TabsFrame.Visible = false
			else
				HandleConfigurerApp.UI.Size = AnteriorSize
				HandleConfigurerApp.UI.Frame.TabsFrame.Visible = true
			end
		end),nil,{Destruir = true})

		local FinalButtons = HandleConfigurerApp:AddTab({
			TabName = "Export",
		})

		FinalButtons:PutUI(HandleConfigurerTab2)

		HandleConfigurerApp.UI.Size = UDim2.new(0, 133,0, 100)
		HandleConfigurerApp.UI.Position = UDim2.new(1,-10,1,-10)
		HandleConfigurerApp.UI.AnchorPoint = Vector2.new(1,1)
		script.UIAspectRatioConstraint.Parent = HandleConfigurerApp.UI

		HandleConfigurerApp.UI.Visible = false

		HandleConfigurerApp:SavePosition("HandleConfigurerApp")
	end
	
	local Button = PrincipalUIMapStealer.AddButton(
		{
			ExtraText = "Export",
			Icon = 85502241059648,
			IconScale = 0.75,
			Order = 1,
		}
	)
	ExportApp.Janitor:AddConnection(Button.Button.MouseButton1Up:Connect(function()
		ExportApp.UI.Visible = not ExportApp.UI.Visible
	end),nil,{})
	
	local TextBoxName = UI.ExportName
	
	local function CanChangeSlot(Name)
		local Data = MapStealerData.Get()
		local Name = TextBoxName.Text
		local success = true
		if #Name <= 0 then
			TempApps.CreateOkWarn(
				"Warn",
				CreateApplicationUI.Images.Warn,
				"You must enter a name"
			)
			ExportApp.UI.Visible = true
			success = false
		end
		if Data.ExportedMaps[Name] then
			TempApps.CreateWarningYesOrNo(
				"Warn",
				CreateApplicationUI.Images.Warn,
				"Already exists a map with this name, do you want to overwrite it?",
				function()
					success = false
				end
			):Wait()
		end
		return success
	end
	local function SetData(Name,Blocks,configs:ModelsConverters.ModeToDataConfigs)
		local ExportedData
		if PiggyInformation.ThisGameIsPiggyBuildMode() and ConfigsData.Get().CopyPiggyData then
			ExportedData = ModelsConverters.ConvertModelsToData(Blocks,configs)
		else
			ExportedData = ModelsConverters.ConvertInstancesToData(Blocks,{
				CopyInvisibleBlocks = ConfigsData.Get().CopyInvisibleBlocks,
			})
		end
		MapStealerData.Update(function(OldData) 
			OldData.ExportedMaps[Name] = ExportedData
			return OldData
		end):Await()
		if Import.Update then
			Import.Update()
		end
		DataSaver.Save()
	end
	
	ExportApp.Janitor:AddConnection(UI.Buttons.ExportAll.MouseButton1Up:Connect(function()
		ExportApp.UI.Visible = false
		local Name = TextBoxName.Text
		if not CanChangeSlot(Name) then return end
		SetData(
			Name,
			workspace:GetDescendants(),
			{
				CopyDependencies = ConfigsData.Get().CopyDependencies
			}
		)
	end),nil,{})
	
	local ToolJanitor = Janitor.new()
	AllDataShared.GlobalJanitor:AddJanitor(ToolJanitor,nil,{Destruir = true, DestruirTarget = true})
	local Configurations = ConfigsData.Get()
	ExportApp.Janitor:AddConnection(UI.Buttons.ExportArea.MouseButton1Up:Connect(function()
		ExportApp.UI.Visible = false
		local Name = TextBoxName.Text
		if not CanChangeSlot(Name) then return end
		ToolJanitor:Cleanup()
		HandleConfigurerApp.UI.Visible = true
		
		local Cube = Instance.new("Part")
		Cube.Parent = workspace
		Cube.Size = Vector3.new(13.5,13.5,13.5)
		Cube.CastShadow = false
		Cube.CanCollide = false
		Cube.CanQuery = false
		Cube.CanTouch = false
		Cube.Transparency = 0.5
		Cube.Color = Color3.new(0, 0, 0)
		Cube.Material = Enum.Material.Neon
		Cube.Anchored = true
		local pos = (Camera.CFrame * CFrame.new(0,0,-22.5)).Position
		pos = Vector3.new(
			ToGrid.ToGrid(pos.X,Configurations.Grid),
			ToGrid.ToGrid(pos.Y,Configurations.Grid),
			ToGrid.ToGrid(pos.Z,Configurations.Grid)
		)
		Cube.Position = pos
		ToolJanitor:AddInstance(Cube,nil,{})
		
		local Border = Instance.new("SelectionBox")
		Border.Parent = workspace
		Border.Adornee = Cube
		Border.LineThickness = 0.05
		Border.Color3 = Color3.new(0, 0, 0)
		ToolJanitor:AddInstance(Border,nil,{})
		
		local ResizeHandle
		local PositionHandle
		
		local TempJanitor = Janitor.new()
		ToolJanitor:AddJanitor(TempJanitor,nil,{DestruirTarget = true})

		local InitialCFrame = Cube.CFrame
		local InitialSize = Cube.Size
		local Seleccionados = {}
		ToolJanitor:AddTable(Seleccionados,nil,{})

		local function GetRealModel(model)
			while true do
				if not model then return end
				if model.Parent == BuildModel then
					return model
				else
					model = model:FindFirstAncestorOfClass("Model")
				end
			end
		end
				
		local function UpdateTool()
			TempJanitor:Cleanup()
			if Configurations.Tool == "position" then
				PositionHandle.Visible = true
				TempJanitor:AddTask(function()
					PositionHandle.Visible = false
				end,nil,{})
				TempJanitor:AddConnection(PositionHandle.MouseButton1Down:Connect(function()
					InitialCFrame = Cube.CFrame
					InitialSize = Cube.Size
					InitialSize = Cube.Size
					if Device.IsMobile() then
						FreeCamera.SetCameraMovementBlocked(true)
					end
				end),nil,{})
				TempJanitor:AddConnection(ResizeHandle.MouseButton1Up:Connect(function()
					FreeCamera.SetCameraMovementBlocked(false)
				end),nil,{})
				TempJanitor:AddConnection(PositionHandle.MouseDrag:Connect(function(face: Enum.NormalId, distance: number) 
					if Configurations.GridEnabled then
						distance = ToGrid.ToGrid(distance,Configurations.Grid)
					end
					local Axis = Vector3.FromNormalId(face)
					local NewCFrame = InitialCFrame * CFrame.new(Axis * distance)
					Cube.CFrame = NewCFrame
				end),nil,{})
			else
				ResizeHandle.Visible = true
				TempJanitor:AddTask(function()
					ResizeHandle.Visible = false
				end,nil,{})
				TempJanitor:AddConnection(ResizeHandle.MouseButton1Down:Connect(function()
					InitialCFrame = Cube.CFrame
					InitialSize = Cube.Size
					if Device.IsMobile() then
						FreeCamera.SetCameraMovementBlocked(true)
					end
				end),nil,{})
				TempJanitor:AddConnection(ResizeHandle.MouseButton1Up:Connect(function()
					FreeCamera.SetCameraMovementBlocked(false)
				end),nil,{})
				TempJanitor:AddConnection(ResizeHandle.MouseDrag:Connect(function(face: Enum.NormalId, distance: number) 
					if Configurations.GridEnabled then
						distance = ToGrid.ToGrid(distance,Configurations.Grid)
					end

					local Axis = Vector3.FromNormalId(face)
					local AxisAbs = Vector3.new(math.abs(Axis.X),math.abs(Axis.Y),math.abs(Axis.Z))
					
					local NewSize = InitialSize + AxisAbs * distance
					Cube.Size = NewSize
					local NewCFrame = InitialCFrame * CFrame.new(Axis * distance/2)
					Cube.CFrame = NewCFrame
				end),nil,{})
			end
		end

		local function CreateResize()
			ResizeHandle = Instance.new("Handles")
			ResizeHandle.Parent = PlayerGui
			ResizeHandle.Adornee = Cube
			ResizeHandle.Color3 = Color3.new(1, 0.533333, 0)
			ResizeHandle.Style = Enum.HandlesStyle.Resize
			ResizeHandle.Visible = false
			ToolJanitor:AddInstance(ResizeHandle,nil,{})
			ToolJanitor:AddConnection(ResizeHandle.Destroying:Once(function()
				CreateResize()
				UpdateTool()
			end),nil,{})
		end
		CreateResize()

		local function CreatePosition()
			PositionHandle = Instance.new("Handles")
			PositionHandle.Parent = PlayerGui
			PositionHandle.Adornee = Cube
			PositionHandle.Color3 = Color3.new(0, 0, 1)
			PositionHandle.Style = Enum.HandlesStyle.Movement
			PositionHandle.Visible = false
			ToolJanitor:AddInstance(PositionHandle,nil,{})
			ToolJanitor:AddConnection(PositionHandle.Destroying:Once(function()
				CreatePosition()
				UpdateTool()
			end),nil,{})
		end
		CreatePosition()
		UpdateTool()
		
		local camerajanitor = Janitor.new()
		AllDataShared.GlobalJanitor:AddJanitor(camerajanitor,nil,{Destruir= true, DestruirTarget = true})
		FreeCamera.SetFreeCameraState(true)
		camerajanitor:AddTask(
			function()
				FreeCamera.SetFreeCameraState(false)
			end,nil,{}
		)


		ToolJanitor:AddConnection(HandleConfigurerTab2.Confirm.MouseButton1Up:Once(function()
			HandleConfigurerApp.UI.Visible = false
			local FinalSeleccionados = {}
			local cf = Cube.CFrame
			local size = Cube.Size

			local half = size / 2
			
			ToolJanitor:Cleanup()

			GlobalSchedulerWaitPerWorking:AddTaskAsync(function(funcs)
				if PiggyInformation.ThisGameIsPiggyBuildMode() then
					for _, part in ipairs(workspace:GetDescendants()) do
						pcall(function()
							local localPos = cf:PointToObjectSpace(part.Position)

							if math.abs(localPos.X) <= half.X
								and math.abs(localPos.Y) <= half.Y
								and math.abs(localPos.Z) <= half.Z 
							then
								local model = ModelsInformation.GetModelOfPart(part)
								if model and not table.find(FinalSeleccionados, model) then
									table.insert(FinalSeleccionados, model)
								end
							end
						end)
						funcs.YieldFunction()
					end
				else
					for _, part in ipairs(workspace:GetDescendants()) do
						pcall(function()
							local localPos = cf:PointToObjectSpace(part.Position)

							if math.abs(localPos.X) <= half.X
								and math.abs(localPos.Y) <= half.Y
								and math.abs(localPos.Z) <= half.Z 
							then
								table.insert(FinalSeleccionados, part)
							end
						end)
						funcs.YieldFunction()
					end
				end
			end):Await()
			
			camerajanitor:Destroy()
			
			local ex = SetData(
				Name,
				FinalSeleccionados,
				{
					CopyDependencies = Configurations.CopyDependencies
				}
			)
		end),nil,{})

		ToolJanitor:AddConnection(HandleConfigurerTab2.Cancel.MouseButton1Up:Once(function()
			HandleConfigurerApp.UI.Visible = false
			Notification.Notify("Operation canceled!")
			ToolJanitor:Cleanup()
			camerajanitor:Destroy()
		end),nil,{})
		
		local ActualTool = Configurations.Tool
		ToolJanitor:AddConnection(DataSaver.Updated.Event:Connect(function()
			if Configurations.Tool ~= ActualTool then
				ActualTool = Configurations.Tool
				UpdateTool()
			end
		end),nil,{})

	end),nil,{})
end

return module
end
packed__.modules[140] = function(...)
local script = packed__.instances[140]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataSaver = require(packed__.instances[63])
local ModelsConverters = require(packed__.instances[249])
local PrincipalUIMapStealer = require(packed__.instances[65])
local CreateApplicationUI = require(packed__.instances[4])
local Notification = require(packed__.instances[228])
local Janitor = require(packed__.instances[223])

local HandleConfigurerTab1 = script.HandleConfigurerTab1
local HandleConfigurerTab3 = script.HandleConfigurerTab3
local BuildModel = workspace:FindFirstChild("BuildModel")
local AllDataShared = require(packed__.instances[222])
local Camera = AllDataShared.Camera
local ToGrid = require(packed__.instances[250])
local PlayerGui = AllDataShared.PlayerGui
local ConfigurationsBuilder = require(packed__.instances[257])
local PaintSelectionInBlocks = require(packed__.instances[305])
local Import = require(packed__.instances[72])
local Device = require(packed__.instances[256])
local FreeCamera = require(packed__.instances[252])
local PiggyInformation = require(packed__.instances[248])
local ModelsInformation = require(packed__.instances[306])


local GlobalJanitor = AllDataShared.GlobalJanitor

local TempApps = require(packed__.instances[47])

local Icons = require(packed__.instances[307])
local ConfigsData = DataSaver.GetFunctionsWithID("ConfigsData",{
	Grid = 4.5,
	GridEnabled = true,
	Tool = "resize",
	CopyDependencies = true,
	CopyPiggyData = true,
	CopyInvisibleBlocks = false,
})
local Configurations = ConfigsData.Get()

function module.Init()
	local ConfigsUIApp = CreateApplicationUI.new({
		Title = "ConfigsUI",
		Icon = Icons.ConfigurationsIcon,
	})
	do
		local AnteriorSize = ConfigsUIApp.UI.Size
		local StateMinimize = false
		local ConnMinimizeButton = ConfigsUIApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Minimize,
			ExtraText = "Minimize UI"
		})
		ConfigsUIApp.Janitor:AddConnection(ConnMinimizeButton.Button.Activated:Connect(function()
			StateMinimize = not StateMinimize
			if StateMinimize then
				AnteriorSize = ConfigsUIApp.UI.Size
				ConfigsUIApp.UI.Size = UDim2.new(ConfigsUIApp.UI.Size.X.Scale, ConfigsUIApp.UI.Size.X.Offset, 0, 35)
				ConfigsUIApp.UI.Frame.TabsFrame.Visible = false
			else
				ConfigsUIApp.UI.Size = AnteriorSize
				ConfigsUIApp.UI.Frame.TabsFrame.Visible = true
			end
		end),nil,{Destruir = true})

		local connCloseButton = ConfigsUIApp:AddTopbarButton({
			Icon = CreateApplicationUI.Images.Close,
			ExtraText = "Close",
			Order = 1
		})
		ConfigsUIApp.Janitor:AddConnection(connCloseButton.Button.Activated:Connect(function()
			ConfigsUIApp.UI.Visible = false
		end),nil,{Destruir = true})


		local ConfigurationsTab = ConfigsUIApp:AddTab({
			TabName = "Configurations",
		})

		ConfigurationsTab:PutUI(HandleConfigurerTab1)

		local Tools = ConfigsUIApp:AddTab({
			TabName = "Tools",
		})

		Tools:PutUI(HandleConfigurerTab3)

		--------------------------------
		local Putposition = ConfigurationsBuilder.GetButton(
			HandleConfigurerTab3.MoveTool,
			"Set move tool",
			""
		)
		GlobalJanitor:AddJanitor(Putposition.Janitor,nil,{DestruirTarget = true})
		Putposition.Janitor:AddConnection(Putposition.Clicked.Event:Connect(function()
			ConfigsData.Update(function(OldData) 
				OldData.Tool = "position"
				return OldData
			end):Await()
		end),nil,{Destruir = true})


		--------------------------------
		local Putresize = ConfigurationsBuilder.GetButton(
			HandleConfigurerTab3.ResizeButton,
			"Set resize tool",
			""
		)
		GlobalJanitor:AddJanitor(Putresize.Janitor,nil,{DestruirTarget = true})
		Putresize.Janitor:AddConnection(Putresize.Clicked.Event:Connect(function()
			ConfigsData.Update(function(OldData) 
				OldData.Tool = "resize"
				return OldData
			end):Await()
		end),nil,{Destruir = true})


		--------------------------------
		local CopyDependenciesState = ConfigurationsBuilder.GetToggle(
			HandleConfigurerTab1.CopyDependencies,
			"Dependencies",
			"Copy links dependencies"
		)
		GlobalJanitor:AddJanitor(CopyDependenciesState.Janitor,nil,{DestruirTarget = true})
		CopyDependenciesState.Janitor:AddConnection(CopyDependenciesState.OnChanged.Event:Connect(function()
			ConfigsData.Update(function(OldData) 
				OldData.CopyDependencies = CopyDependenciesState.GetState()
				return OldData
			end)
		end),nil,{Destruir = true})
		CopyDependenciesState.SetState(Configurations.CopyDependencies)


		--------------------------------
		local GridState = ConfigurationsBuilder.GetToggle(
			HandleConfigurerTab1.GridEnabled,
			"Grid state",
			"Set grid state"
		)
		GlobalJanitor:AddJanitor(GridState.Janitor,nil,{DestruirTarget = true})
		GridState.Janitor:AddConnection(GridState.OnChanged.Event:Connect(function()
			ConfigsData.Update(function(OldData) 
				OldData.GridEnabled = GridState.GetState()
				return OldData
			end)
		end),nil,{Destruir = true})
		GridState.SetState(Configurations.GridEnabled)


		--------------------------------
		local CopyPiggyData = ConfigurationsBuilder.GetToggle(
			nil,
			"Copy piggy data",
			"Copy piggy data, or copy direct instances"
		)
		GlobalJanitor:AddJanitor(CopyPiggyData.Janitor,nil,{DestruirTarget = true})
		CopyPiggyData.Instance.Parent = HandleConfigurerTab1
		CopyPiggyData.Janitor:AddConnection(CopyPiggyData.OnChanged.Event:Connect(function()
			ConfigsData.Update(function(OldData) 
				OldData.CopyPiggyData = CopyPiggyData.GetState()
				return OldData
			end)
		end),nil,{Destruir = true})
		CopyPiggyData.SetState(Configurations.CopyPiggyData)


		--------------------------------
		local CopyInvisibleBlocks = ConfigurationsBuilder.GetToggle(
			nil,
			"copy invisible blocks",
			"copy invisible blocks, only works for instance copy"
		)
		GlobalJanitor:AddJanitor(CopyInvisibleBlocks.Janitor,nil,{DestruirTarget = true})
		CopyInvisibleBlocks.Instance.Parent = HandleConfigurerTab1
		CopyInvisibleBlocks.Janitor:AddConnection(CopyInvisibleBlocks.OnChanged.Event:Connect(function()
			ConfigsData.Update(function(OldData) 
				OldData.CopyInvisibleBlocks = CopyInvisibleBlocks.GetState()
				return OldData
			end)
		end),nil,{Destruir = true})
		CopyInvisibleBlocks.SetState(Configurations.CopyInvisibleBlocks)


		--------------------------------
		local GridValue = ConfigurationsBuilder.GetTextBoxNumerico(
			HandleConfigurerTab1.Grid,
			"Grid value",
			"Set grid value"
		)
		GlobalJanitor:AddJanitor(GridValue.Janitor,nil,{DestruirTarget = true})
		GridValue.Janitor:AddConnection(GridValue.OnChanged.Event:Connect(function()
			ConfigsData.Update(function(OldData)
				OldData.Grid = GridValue.GetNumber()
				return OldData
			end)
		end),nil,{Destruir = true})
		GridValue.SetNumber(Configurations.Grid)
		GridValue.UpdateTextBox()
		

		ConfigsUIApp.UI.Size = UDim2.new(0,230,0,230)
		ConfigsUIApp.UI.Position = UDim2.new(0.5,0,0.5,0)
		ConfigsUIApp.UI.AnchorPoint = Vector2.new(0.5,0.5)

		ConfigsUIApp.UI.Visible = false

		ConfigsUIApp:SavePosition("ConfigsUIApp",{
			"Visible"
		})
	end
	
	local Button = PrincipalUIMapStealer.AddButton(
		{
			ExtraText = "Configurations ",
			Icon = Icons.ConfigurationsIcon,
			IconScale = 0.75,
			Order = 3,
		}
	)
	ConfigsUIApp.Janitor:AddConnection(Button.Button.MouseButton1Up:Connect(function()
		ConfigsUIApp.UI.Visible = not ConfigsUIApp.UI.Visible
	end),nil,{})
end

return module
end
packed__.modules[195] = function(...)
local script = packed__.instances[195]
-- Description: Safe data saving mode window for MapStealer (copy/import data in memory).
-- Uses this ModuleScript's child UI template and opens on start in safe mode.
-- Depends on CreateApplicationUI, DataSaver, JsonEncoder, toClipBoard, TempApps, Notification,
-- PrincipalUIMapStealer and Import.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CreateApplicationUI = require(packed__.instances[4])
local DataSaver = require(packed__.instances[63])
local JsonEncoder = require(packed__.instances[247])
local toClipBoard = require(packed__.instances[304])
local TempApps = require(packed__.instances[47])
local Notification = require(packed__.instances[228])
local PrincipalUIMapStealer = require(packed__.instances[65])
local Import = require(packed__.instances[72])
local Janitor = require(packed__.instances[223])
local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor

local DEFAULT_CONFIG = {
	Title = "Safe Data Mode",
	Icon = CreateApplicationUI.Images.Warn,
	WindowSize = UDim2.new(0.9, 0, 0.8, 0),
	WindowPosition = UDim2.fromScale(0.5, 0.5),
	WindowAnchorPoint = Vector2.new(0.5, 0.5),
	SavePositionID = "SafeModeUIApp",
	DebounceTime = 0.5,
	ButtonIcon = CreateApplicationUI.Images.Warn,
	ButtonIconScale = 0.75,
	ButtonOrder = 2,
	ButtonExtraText = "Safe data mode: copy / import",
	CopySuccessText = "Data copied to clipboard",
	CopyErrorText = "The data could not be copied",
	ImportSuccessText = "Data imported successfully",
	ImportConfirmTitle = "Import data",
	ImportConfirmText = "Replace your current maps and configurations with the data in the box?",
}

local module = {}

local UI = script.UI
local inited = false

function module.Init()
	if inited then return end
	inited = true

	local SafeModeJanitor = Janitor.new()
	GlobalJanitor:AddJanitor(SafeModeJanitor, nil, {Destruir = true, DestruirTarget = true})

	local SafeModeApp = CreateApplicationUI.new({
		Title = DEFAULT_CONFIG.Title,
		Icon = DEFAULT_CONFIG.Icon,
	})

	local AnteriorSize = SafeModeApp.UI.Size
	local StateMinimize = false
	local ConnMinimizeButton = SafeModeApp:AddTopbarButton({
		Icon = CreateApplicationUI.Images.Minimize,
		ExtraText = "Minimize UI",
	})
	SafeModeJanitor:AddConnection(ConnMinimizeButton.Button.Activated:Connect(function()
		StateMinimize = not StateMinimize
		if StateMinimize then
			AnteriorSize = SafeModeApp.UI.Size
			SafeModeApp.UI.Size = UDim2.new(SafeModeApp.UI.Size.X.Scale, SafeModeApp.UI.Size.X.Offset, 0, 35)
			SafeModeApp.UI.Frame.TabsFrame.Visible = false
		else
			SafeModeApp.UI.Size = AnteriorSize
			SafeModeApp.UI.Frame.TabsFrame.Visible = true
		end
	end), nil, {Destruir = true})

	local ConnCloseButton = SafeModeApp:AddTopbarButton({
		Icon = CreateApplicationUI.Images.Close,
		ExtraText = "Hide window",
		Order = 1,
	})
	SafeModeJanitor:AddConnection(ConnCloseButton.Button.Activated:Connect(function()
		SafeModeApp.UI.Visible = false
	end), nil, {Destruir = true})

	local DataTab = SafeModeApp:AddTab({
		TabName = "Data",
		TabCanBeClosed = false,
	})
	DataTab:PutUI(UI)

	SafeModeJanitor:LinkToInstance(SafeModeApp.UI, nil, {
		Destruir = true,
		DestroyInstance = false,
	})

	SafeModeApp.UI.Size = DEFAULT_CONFIG.WindowSize
	SafeModeApp.UI.Position = DEFAULT_CONFIG.WindowPosition
	SafeModeApp.UI.AnchorPoint = DEFAULT_CONFIG.WindowAnchorPoint
	SafeModeApp:SavePosition(DEFAULT_CONFIG.SavePositionID)
	SafeModeApp.UI.Visible = true

	local Editor = UI.Editor
	local StatusLabel = UI.StatusLabel
	local CopyButton = UI.Buttons.CopyButton
	local ImportButton = UI.Buttons.ImportButton
	local RefreshButton = UI.Buttons.RefreshButton

	local LastProgrammaticText = ""
	local ManualEdit = false
	local RefreshVersion = 0

	local function GetMapCount(): number
		local AllData = DataSaver.GetAsync()
		local MapData = AllData and AllData.MapStealerData
		local ExportedMaps = type(MapData) == "table" and MapData.ExportedMaps
		if type(ExportedMaps) ~= "table" then
			return 0
		end
		local Count = 0
		for _ in pairs(ExportedMaps) do
			Count += 1
		end
		return Count
	end

	local function UpdateStatus(State: string, Length: number?)
		local Chars = Length or #Editor.Text
		StatusLabel.Text = string.format("%s | Maps: %d | Characters: %d", State, GetMapCount(), Chars)
	end

	local function SetEditorText(Text: string)
		LastProgrammaticText = Text
		Editor.Text = Text
		ManualEdit = false
	end

	local function RefreshFromData(State: string)
		local Text = DataSaver.GetCopyDataString()
		if type(Text) ~= "string" then
			UpdateStatus("Error generating the data")
			return
		end
		SetEditorText(Text)
		UpdateStatus(State, #Text)
	end

	local function ScheduleAutoRefresh()
		RefreshVersion += 1
		local Version = RefreshVersion
		task.delay(DEFAULT_CONFIG.DebounceTime, function()
			if Version ~= RefreshVersion then return end
			if SafeModeJanitor:IsDestroyed() then return end
			if not Editor.Parent then return end
			if ManualEdit then
				UpdateStatus("Data changed; press Refresh")
				return
			end
			RefreshFromData("Data refreshed")
		end)
	end

	SafeModeJanitor:AddConnection(Editor:GetPropertyChangedSignal("Text"):Connect(function()
		if Editor.Text == LastProgrammaticText then return end
		ManualEdit = true
	end), nil, {Destruir = true})

	SafeModeJanitor:AddConnection(DataSaver.Updated.Event:Connect(ScheduleAutoRefresh), nil, {Destruir = true})

	SafeModeJanitor:AddConnection(CopyButton.MouseButton1Up:Connect(function()
		local Text = DataSaver.GetCopyDataString()
		if type(Text) ~= "string" or Text == "" then
			UpdateStatus("Error generating the data")
			Notification.Notify(DEFAULT_CONFIG.CopyErrorText)
			return
		end
		toClipBoard(Text)
		UpdateStatus("Data copied", #Text)
		Notification.Notify(DEFAULT_CONFIG.CopySuccessText)
	end), nil, {Destruir = true})

	SafeModeJanitor:AddConnection(RefreshButton.MouseButton1Up:Connect(function()
		RefreshVersion += 1
		RefreshFromData("Data refreshed")
	end), nil, {Destruir = true})

	SafeModeJanitor:AddConnection(ImportButton.MouseButton1Up:Connect(function()
		local Text = Editor.Text
		if type(Text) ~= "string" or Text == "" then
			UpdateStatus("Error: paste the JSON text first")
			return
		end
		local ParseOk, Parsed = pcall(JsonEncoder.Deserialize, Text)
		if not ParseOk or type(Parsed) ~= "table" then
			UpdateStatus("Error: the text is not valid JSON")
			Notification.Notify("The pasted text is not valid")
			return
		end
		local Confirmed = false
		TempApps.CreateWarningYesOrNo(
			DEFAULT_CONFIG.ImportConfirmTitle,
			CreateApplicationUI.Images.Warn,
			DEFAULT_CONFIG.ImportConfirmText,
			function()
				Confirmed = false
			end,
			function()
				Confirmed = true
			end,
			{
				AcceptButtonText = "Import",
				CloseButtonText = "Cancel",
			}
		):Wait()
		if not Confirmed then
			UpdateStatus("Import cancelled")
			return
		end
		local Success, Reason = DataSaver.ImportCopyDataString(Text)
		if not Success then
			local ErrorText = tostring(Reason or "unknown")
			UpdateStatus("Error importing: " .. ErrorText)
			Notification.Notify("Error importing: " .. ErrorText)
			return
		end
		if Import.Update then
			Import.Update()
		end
		RefreshVersion += 1
		RefreshFromData("Data imported")
		Notification.Notify(DEFAULT_CONFIG.ImportSuccessText)
	end), nil, {Destruir = true})

	RefreshFromData("Ready")

	local ToggleButton = PrincipalUIMapStealer.AddButton({
		ExtraText = DEFAULT_CONFIG.ButtonExtraText,
		Icon = DEFAULT_CONFIG.ButtonIcon,
		IconScale = DEFAULT_CONFIG.ButtonIconScale,
		Order = DEFAULT_CONFIG.ButtonOrder,
	})
	SafeModeJanitor:AddConnection(ToggleButton.Button.MouseButton1Up:Connect(function()
		SafeModeApp.UI.Visible = not SafeModeApp.UI.Visible
	end), nil, {Destruir = true})
end

return module

end
packed__.modules[216] = function(...)
local script = packed__.instances[216]

local module = {}

local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[223])
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local UniqueIDCreator = require(packed__.instances[225])
local Bindables = require(packed__.instances[308])
local DataSaver = require(packed__.instances[63])
local CustomConsoleFuncs = require(packed__.instances[323])
local UniqueIdCreator = require(packed__.instances[225])

local AllDataShared = require(packed__.instances[222])

local TweenInfoDraggers = TweenInfo.new(0.1)
local AnteriorTweenAnimation

local PlayerMouse = AllDataShared.Mouse

local ScreenGui = script.UIFuncsScreenGui
ScreenGui.Parent = AllDataShared.PlayerGui

local GlobalJanitor = AllDataShared.GlobalJanitor
GlobalJanitor:AddInstance(ScreenGui,nil,{Destruir = true})

local Ids = {}
local function CheckID(ID:string)
	if Ids[ID] then
		CustomConsoleFuncs.Warn(true,"Id is already in use")
	end
	Ids[ID] = true
end

--DataFuncs

-- Guardamos la última posición válida (touch o mouse)
local lastInputPosition = Vector2.new(0, 0)

GlobalJanitor:AddConnection(UserInputService.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch then

		local pos = input.Position
		lastInputPosition = Vector2.new(pos.X, pos.Y) 
	end
end),nil,{Destruir = true})

GlobalJanitor:AddConnection(UserInputService.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		local pos = input.Position
		lastInputPosition = Vector2.new(pos.X, pos.Y) 
	end
end),nil,{Destruir = true})

---------------------------------------------------------------
-- 📌 1. POSICIÓN CRUDA (sin inset)
----------------------------------------------------------------
function module.GetPointerPosition(): Vector2
	-- En PC usamos el mouse directamente
	if UserInputService.MouseEnabled then
		return UserInputService:GetMouseLocation()
	end

	return lastInputPosition
end
function module.ApplyGuiInset(position: Vector2, gui: ScreenGui?): Vector2
	if not gui then
		-- comportamiento por defecto (como Roblox)
		return position - GuiService:GetGuiInset()
	end

	if gui.IgnoreGuiInset then
		return position
	else
		return position - GuiService:GetGuiInset()
	end
end
function module.ApplyGuiInsetForced(position: Vector2): Vector2
	return position - GuiService:GetGuiInset()
end

----------------------------------------------------------------
-- 📌 2. APLICAR GUI INSET CORRECTAMENTE
----------------------------------------------------------------

local ExampleResizerButton = ScreenGui.ExampleResizerButton
ExampleResizerButton.Parent = nil
GlobalJanitor:AddInstance(ExampleResizerButton,nil,{Destruir = true})
function module.SetButtonResizer(FrameToMove:GuiObject,MinSize:Vector2?)

	local conn = {}
	
	MinSize = MinSize or Vector2.new(75,75)

	local FrameJanitor = Janitor.new()
	FrameJanitor:LinkToInstance(FrameToMove,nil,{
		Destruir = true,
		DestroyInstance = false,
		DestroyJanitor = true
	})
	GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

	local tempjanitor = Janitor.new()
	FrameJanitor:AddJanitor(tempjanitor,nil,{Destruir = true, DestruirTarget = true})

	conn.OnChanged = Bindables.GetBindableEvent("OnChangedResizer")
	conn.Janitor = FrameJanitor
	
	FrameJanitor:AddConnection(FrameToMove:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() 
		local diferenceX = MinSize.X - FrameToMove.AbsoluteSize.X
		local diferenceY = MinSize.Y - FrameToMove.AbsoluteSize.Y
		if diferenceX > 5 then
			MinSize = Vector2.new(
				FrameToMove.AbsoluteSize.X,
				MinSize.Y
			)
		end
		if diferenceY > 5 then
			MinSize = Vector2.new(
				MinSize.X,
				FrameToMove.AbsoluteSize.Y
			)
		end
	end),nil,{Destruir = true})

	local AxisConfigurations = {

		["X+"] = {
			ZIndex = 0,
			Position = UDim2.new(1,0,0.5,0),
			Size = UDim2.new(0,20,1,20),
			CalculationFunc = function(
				InitialMousePosition:Vector2,
				InitialApplicationPosition:UDim2,
				InitialSize:UDim2,
				AnchorPoint:Vector2
			)
				local MouseMovement = module.GetPointerPosition() - InitialMousePosition

				local SizeX = MouseMovement.X
				-- Compensación: el anchor point determina cuánto se mueve la posición
				local PositionX = SizeX * AnchorPoint.X

				local OffsetPosition = UDim2.new(0, PositionX, 0, 0)
				local OffsetSize = UDim2.new(0, SizeX, 0, 0)

				return OffsetSize, OffsetPosition, Vector2.new(1,1)
			end
		},

		["X-"] = {
			ZIndex = 0,
			Position = UDim2.new(0,0,0.5,0),
			Size = UDim2.new(0,20,1,20),
			CalculationFunc = function(
				InitialMousePosition:Vector2,
				InitialApplicationPosition:UDim2,
				InitialSize:UDim2,
				AnchorPoint:Vector2
			)
				local MouseMovement = module.GetPointerPosition() - InitialMousePosition

				local SizeX = -MouseMovement.X
				-- Para X-: el movimiento es inverso, pero la compensación también es inversa
				-- Cuando el anchor point es 0, la posición no debería moverse (esquina fija)
				-- Cuando el anchor point es 1, la posición debería moverse completamente
				local PositionX = SizeX * (AnchorPoint.X - 1)

				local OffsetPosition = UDim2.new(0, PositionX, 0, 0)
				local OffsetSize = UDim2.new(0, SizeX, 0, 0)

				return OffsetSize, OffsetPosition, Vector2.new(-1,1)
			end
		},

		["Y+"] = {
			ZIndex = 0,
			Position = UDim2.new(0.5,0,1,0),
			Size = UDim2.new(1,20,0,20),
			CalculationFunc = function(
				InitialMousePosition:Vector2,
				InitialApplicationPosition:UDim2,
				InitialSize:UDim2,
				AnchorPoint:Vector2
			)
				local MouseMovement = module.GetPointerPosition() - InitialMousePosition

				local SizeY = MouseMovement.Y
				-- Compensación: el anchor point determina cuánto se mueve la posición
				local PositionY = SizeY * AnchorPoint.Y

				local OffsetPosition = UDim2.new(0, 0, 0, PositionY)
				local OffsetSize = UDim2.new(0, 0, 0, SizeY)

				return OffsetSize, OffsetPosition, Vector2.new(1,1)
			end
		},

		["Y-"] = {
			ZIndex = 0,
			Position = UDim2.new(0.5,0,0,0),
			Size = UDim2.new(1,20,0,20),
			CalculationFunc = function(
				InitialMousePosition:Vector2,
				InitialApplicationPosition:UDim2,
				InitialSize:UDim2,
				AnchorPoint:Vector2
			)
				local MouseMovement = module.GetPointerPosition() - InitialMousePosition

				local SizeY = -MouseMovement.Y
				-- Para Y-: movimiento inverso con compensación inversa
				local PositionY = SizeY * (AnchorPoint.Y - 1)

				local OffsetPosition = UDim2.new(0, 0, 0, PositionY)
				local OffsetSize = UDim2.new(0, 0, 0, SizeY)

				return OffsetSize, OffsetPosition, Vector2.new(1,-1)
			end
		},

		["X+Y+"] = {
			ZIndex = 10,
			Position = UDim2.new(1,0,1,0),
			Size = UDim2.new(0,20,0,20),
			CalculationFunc = function(
				InitialMousePosition:Vector2,
				InitialApplicationPosition:UDim2,
				InitialSize:UDim2,
				AnchorPoint:Vector2
			)
				local MouseMovement = module.GetPointerPosition() - InitialMousePosition

				local SizeX = MouseMovement.X
				local SizeY = MouseMovement.Y

				local PositionX = SizeX * AnchorPoint.X
				local PositionY = SizeY * AnchorPoint.Y

				local OffsetPosition = UDim2.new(0, PositionX, 0, PositionY)
				local OffsetSize = UDim2.new(0, SizeX, 0, SizeY)

				return OffsetSize, OffsetPosition, Vector2.new(1,1)
			end
		},

		["X+Y-"] = {
			ZIndex = 10,
			Position = UDim2.new(1,0,0,0),
			Size = UDim2.new(0,20,0,20),
			CalculationFunc = function(
				InitialMousePosition:Vector2,
				InitialApplicationPosition:UDim2,
				InitialSize:UDim2,
				AnchorPoint:Vector2
			)
				local MouseMovement = module.GetPointerPosition() - InitialMousePosition

				local SizeX = MouseMovement.X
				local SizeY = -MouseMovement.Y

				local PositionX = SizeX * AnchorPoint.X
				local PositionY = SizeY * (AnchorPoint.Y - 1)

				local OffsetPosition = UDim2.new(0, PositionX, 0, PositionY)
				local OffsetSize = UDim2.new(0, SizeX, 0, SizeY)

				return OffsetSize, OffsetPosition, Vector2.new(1,-1)
			end
		},

		["X-Y+"] = {
			ZIndex = 10,
			Position = UDim2.new(0,0,1,0),
			Size = UDim2.new(0,20,0,20),
			CalculationFunc = function(
				InitialMousePosition:Vector2,
				InitialApplicationPosition:UDim2,
				InitialSize:UDim2,
				AnchorPoint:Vector2
			)
				local MouseMovement = module.GetPointerPosition() - InitialMousePosition

				local SizeX = -MouseMovement.X
				local SizeY = MouseMovement.Y

				local PositionX = SizeX * (AnchorPoint.X - 1)
				local PositionY = SizeY * AnchorPoint.Y

				local OffsetPosition = UDim2.new(0, PositionX, 0, PositionY)
				local OffsetSize = UDim2.new(0, SizeX, 0, SizeY)

				return OffsetSize, OffsetPosition, Vector2.new(-1,1)
			end
		},

		["X-Y-"] = {
			ZIndex = 10,
			Position = UDim2.new(0,0,0,0),
			Size = UDim2.new(0,20,0,20),
			CalculationFunc = function(
				InitialMousePosition:Vector2,
				InitialApplicationPosition:UDim2,
				InitialSize:UDim2,
				AnchorPoint:Vector2
			)
				local MouseMovement = module.GetPointerPosition() - InitialMousePosition

				local SizeX = -MouseMovement.X
				local SizeY = -MouseMovement.Y

				local PositionX = SizeX * (AnchorPoint.X - 1)
				local PositionY = SizeY * (AnchorPoint.Y - 1)

				local OffsetPosition = UDim2.new(0, PositionX, 0, PositionY)
				local OffsetSize = UDim2.new(0, SizeX, 0, SizeY)

				return OffsetSize, OffsetPosition, Vector2.new(-1,-1)
			end
		},

	}

	for i, info in pairs(AxisConfigurations) do
		local Button = ExampleResizerButton:Clone()
		Button.Name = "DraggerAxis"..i
		Button.Parent = FrameToMove

		Button.Position = info.Position
		Button.Size = info.Size
		Button.AnchorPoint = Vector2.new(0.5,0.5)
		Button.ZIndex = info.ZIndex

		local Func = info.CalculationFunc

		FrameJanitor:AddConnection(Button.MouseButton1Down:Connect(function(input)
			tempjanitor:Cleanup()

			local InitialPosition
			local InitialMousePos
			local InitialSize
			local AnchorPoint = FrameToMove.AnchorPoint

			tempjanitor:AddConnection(UserInputService.InputEnded:Connect(function(input)
				if not (
					input.UserInputType == Enum.UserInputType.MouseButton1 or 
						input.UserInputType == Enum.UserInputType.Touch
					) 
				then
					return
				end
				tempjanitor:Cleanup()
			end),nil,{Destruir = false})

			tempjanitor:AddConnection(UserInputService.InputChanged:Connect(function(input)
				if not (
					input.UserInputType == Enum.UserInputType.MouseMovement or 
						input.UserInputType == Enum.UserInputType.Touch
					) 
				then
					return
				end
				if not( FrameToMove and FrameToMove.Parent) then
					tempjanitor:Cleanup()
					return
				end
				if not InitialMousePos then
					InitialMousePos = module.GetPointerPosition()
					InitialPosition = FrameToMove.Position
					InitialSize = FrameToMove.Size
				end

				local SizeOffset,PositionOffset,vec = Func(InitialMousePos, InitialPosition, InitialSize, AnchorPoint)
				
				local result = module.ScaleToOffset(InitialSize + SizeOffset,FrameToMove.Parent) 
				
				local OffsetX = 0
				local OffsetY = 0
				if result.X.Offset < MinSize.X then
					OffsetX = MinSize.X - result.X.Offset
				end
				if result.Y.Offset < MinSize.Y then
					OffsetY = MinSize.Y - result.Y.Offset
				end
				
				if AnteriorTweenAnimation then
					AnteriorTweenAnimation:Destroy()
				end
				
				local MultiplicatorX
				if vec.X == 1 then
					MultiplicatorX = AnchorPoint.X
				else
					MultiplicatorX = 1-AnchorPoint.X
				end
				
				local MultiplicatorY
				if vec.Y == 1 then
					MultiplicatorY = AnchorPoint.Y
				else
					MultiplicatorY = 1-AnchorPoint.Y
				end
				
				local result2 = UDim2.fromOffset(
					(OffsetX*MultiplicatorX)*vec.X,
					(OffsetY*MultiplicatorY)*vec.Y
				)
				
				local Animacion = TweenService:Create(FrameToMove,TweenInfoDraggers,{
					Size = result + UDim2.fromOffset(OffsetX,OffsetY),
					Position = InitialPosition + PositionOffset + result2
				})
				
				Animacion:Play()
				AnteriorTweenAnimation = Animacion
				conn.OnChanged:Fire()
			end),nil,{Destruir = false})
		end),nil,{Destruir = true})
	end
		
	return conn
end

function module.SetButtonDragger(Button:GuiButton?,FrameToMove:GuiObject)
	if not Button:IsA("GuiButton") then
		Button = nil
	end
	if not Button then
		if FrameToMove:IsA("GuiButton") then
			Button = FrameToMove
		end
	end
	if not Button then
		Button = FrameToMove:FindFirstChild("DraggerOfUIFuncs")
	end
	if not Button then
		Button = Instance.new("TextButton")
		Button.Parent = FrameToMove
		Button.BackgroundTransparency = 1
		Button.Size = UDim2.new(1,-15,1,-15)
		Button.Position = UDim2.new(0.5,0,0.5,0)
		Button.AnchorPoint = Vector2.new(0.5,0.5)
		Button.ZIndex = Button.ZIndex + 1
		Button.AutoButtonColor = false
		Button.Name = "DraggerOfUIFuncs"
		Button.Text = ""
		Button.TextTransparency = 1
	end
	
	local conn = {}

	local FrameJanitor = Janitor.new()
	FrameJanitor:LinkToInstance(Button,nil,{
		Destruir = true,
		DestroyInstance = false,
		DestroyJanitor = true
	})
	FrameJanitor:LinkToInstance(FrameToMove,nil,{
		Destruir = true,
		DestroyInstance = false,
		DestroyJanitor = true
	})
	GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

	local tempjanitor = Janitor.new()
	FrameJanitor:AddJanitor(tempjanitor,nil,{Destruir = true, DestruirTarget = true})

	conn.OnChanged = Bindables.GetBindableEvent("OnChangedDragger")
	conn.Janitor = FrameJanitor
	
	FrameJanitor:AddConnection(Button.MouseButton1Down:Connect(function(input)
		tempjanitor:Cleanup()

		local InitialPosition
		local InitialMousePos

		tempjanitor:AddConnection(UserInputService.InputEnded:Connect(function(input)
			if not (
				input.UserInputType == Enum.UserInputType.MouseButton1 or 
					input.UserInputType == Enum.UserInputType.Touch
				) 
			then
				return
			end
			tempjanitor:Cleanup()
		end),nil,{Destruir = false})

		tempjanitor:AddConnection(UserInputService.InputChanged:Connect(function(input)
			if not (
				input.UserInputType == Enum.UserInputType.MouseMovement or 
					input.UserInputType == Enum.UserInputType.Touch
				) 
			then
				return
			end
			if not FrameToMove and FrameToMove.Parent then
				tempjanitor:Cleanup()
				return
			end
			if not InitialMousePos then
				InitialMousePos = module.GetPointerPosition()
				InitialPosition = FrameToMove.Position
			end
			local ActualMousePosition = module.GetPointerPosition()
			local Delta = ActualMousePosition - InitialMousePos

			local NewPosition = InitialPosition + UDim2.new(
				0, Delta.X, 
				0, Delta.Y
			)

				
			if AnteriorTweenAnimation then
				AnteriorTweenAnimation:Destroy()
			end
			local Animacion = TweenService:Create(FrameToMove,TweenInfoDraggers,{
				Position = module.ClampFrameToScreen(FrameToMove,NewPosition)
			})
			Animacion:Play()
			AnteriorTweenAnimation = Animacion
			conn.OnChanged:Fire()
		end),nil,{Destruir = false})
	end),nil,{Destruir = true})
		
	return conn
end

local ActualmenteViendo = nil
local ExtraInformationTextlabel = ScreenGui.ExtraInformation


local ExtraInformationJanitor = Janitor.new()
GlobalJanitor:AddJanitor(ExtraInformationJanitor,"ExtraInformationJanitor",{
	DestruirTarget = true,
	Destruir = true,
})

GlobalJanitor:AddConnection(
	ExtraInformationTextlabel.Changed:Connect(function(prop)
		if prop ~= "Visible" then return end
		ExtraInformationJanitor:Cleanup()
		if ExtraInformationTextlabel.Visible then
			
			ExtraInformationJanitor:AddConnection(
				UserInputService.InputChanged:Connect(function(Input)
					if 
						ExtraInformationTextlabel.Visible and (
							Input.UserInputType == Enum.UserInputType.MouseMovement or
								Input.UserInputType == Enum.UserInputType.Touch
						)	
					then

						local mousePos = module.ApplyGuiInset(module.GetPointerPosition(),ScreenGui) + Vector2.new(15,15)

						local MaxPositionOfTextLabel = mousePos + Vector2.new(
							ExtraInformationTextlabel.TextBounds.X,
							ExtraInformationTextlabel.TextBounds.Y
						)
						local screenSize = ScreenGui.AbsoluteSize

						local PositionRemoverX = 0
						local PositionRemoverY = 0
						if MaxPositionOfTextLabel.X > screenSize.X or MaxPositionOfTextLabel.Y > screenSize.Y then
							PositionRemoverX = MaxPositionOfTextLabel.X - screenSize.X
							PositionRemoverY = MaxPositionOfTextLabel.Y - screenSize.Y
							if PositionRemoverX < 0 then
								PositionRemoverX = 0
							end
							if PositionRemoverY < 0 then
								PositionRemoverY = 0
							end
						end
						mousePos = mousePos - Vector2.new(PositionRemoverX, PositionRemoverY)


						-- Convertir a escala (0 - 1)
						local scaleX = mousePos.X / screenSize.X
						local scaleY = mousePos.Y / screenSize.Y

						-- Clamp por seguridad
						scaleX = math.clamp(scaleX, 0, 1)
						scaleY = math.clamp(scaleY, 0, 1)

						-- Tamaño restante de pantalla
						local sizeX = 1 - scaleX
						local sizeY = 1 - scaleY

						-- Aplicar
						ExtraInformationTextlabel.Position = UDim2.new(scaleX, 0, scaleY, 0)
						ExtraInformationTextlabel.Size = UDim2.new(sizeX, 0, sizeY, 0)
					end
				end),nil,{Destruir = false}
			)
			
		end
	end),nil,{Destruir = true}
)
	
local FrameJanitors = {}

--Funcion para hacer que el frame otorgado tenga un mensaje de informacion
function module.SetExtraInformationMessage(Frame:GuiButton,Information:string)
	
	Information = Information or ""
	Frame:SetAttribute("ExtraInformation",Information)
	
	if FrameJanitors[Frame] then return end

	Information = Information or ""

	local function OnMouseEnter()
		ActualmenteViendo = Frame
		ExtraInformationTextlabel.Visible = true
		ExtraInformationTextlabel.Text = Frame:GetAttribute("ExtraInformation")
	end
	

	---
	
	local FrameJanitor = Janitor.new()
	GlobalJanitor:AddJanitor(FrameJanitor,"FrameJanitor",{
		DestruirTarget = true,
		Destruir = true,
	})
	FrameJanitor:LinkToInstance(Frame,nil,{
		Destruir = true,
		DestroyInstance = false,
		DestroyJanitor = true
	})
	
	---

	FrameJanitor:AddConnection(
		Frame.MouseEnter:Connect(OnMouseEnter),nil,{Destruir = true}
	)
	FrameJanitor:AddConnection(
		Frame.MouseLeave:Connect(function()
			ActualmenteViendo = nil
			ExtraInformationTextlabel.Visible = false
		end),nil,{Destruir = true}
	)
	FrameJanitors[Frame] = FrameJanitor

end

function module.OpenExtraInformation()
	ExtraInformationTextlabel.Visible = true
end
function module.CloseExtraInformation()
	ExtraInformationTextlabel.Visible = false
end
function module.SetTextToExtraInformation(Text:string)
	ExtraInformationTextlabel.Text = Text
end

--Funcion para obtener en que porcentaje esta el mouse en una barra de progreso
function module.GetMousePercentageInBar(bar: GuiObject,ScreenGui): number
	local mousePos = module.ApplyGuiInset(module.GetPointerPosition(),ScreenGui)
	return math.clamp((mousePos.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
end

--Funcion para cambiar el anchorpoint de un frame pero volver a la posicion original
--antes del cambio
function module.SetAnchorPointWithoutMoving(gui: GuiObject, newAnchor: Vector2)
	local oldAnchor = gui.AnchorPoint
	local oldPos = gui.Position
	local size = gui.Size

	local deltaAnchor = newAnchor - oldAnchor

	gui.AnchorPoint = newAnchor

	gui.Position = UDim2.new(
		oldPos.X.Scale + size.X.Scale * deltaAnchor.X,
		oldPos.X.Offset + size.X.Offset * deltaAnchor.X,
		oldPos.Y.Scale + size.Y.Scale * deltaAnchor.Y,
		oldPos.Y.Offset + size.Y.Offset * deltaAnchor.Y
	)
end

function module.ScaleToOffset(Udim:UDim2,Parent:GuiObject):UDim2
	return UDim2.new(
		0,
		Udim.X.Scale * Parent.AbsoluteSize.X + Udim.X.Offset,
		0,
		Udim.Y.Scale * Parent.AbsoluteSize.Y + Udim.Y.Offset
	)
end

function module.OffsetToScale(Udim:UDim2,Parent:GuiObject):UDim2
	return UDim2.new(
		Udim.X.Offset / Parent.AbsoluteSize.X + Udim.X.Scale,
		0,
		Udim.Y.Offset / Parent.AbsoluteSize.Y + Udim.Y.Scale,
		0
	)
end

function module.ClampFrameToScreen(frame: GuiObject, desiredPosition: UDim2?): UDim2
    local viewportSize = AllDataShared.Camera.ViewportSize
    
    if viewportSize.X <= 0 or viewportSize.Y <= 0 then
        return desiredPosition or frame.Position
    end
    
    local targetPosition = desiredPosition or frame.Position
    local absSize = frame.AbsoluteSize
    local anchorPoint = frame.AnchorPoint
    
    -- Get parent info
    local parent = frame.Parent
    local parentAbsPos = Vector2.new(0, 0)
    local parentAbsSize = viewportSize
    
    if parent and parent:IsA("GuiObject") then
        parentAbsPos = parent.AbsolutePosition
        parentAbsSize = parent.AbsoluteSize
    end
    
    -- Account for anchor point offset
    local anchorOffsetX = anchorPoint.X * absSize.X
    local anchorOffsetY = anchorPoint.Y * absSize.Y
    
    -- Convert UDim2 to absolute top-left position
    local absX = parentAbsPos.X + (targetPosition.X.Scale * parentAbsSize.X) + targetPosition.X.Offset - anchorOffsetX
    local absY = parentAbsPos.Y + (targetPosition.Y.Scale * parentAbsSize.Y) + targetPosition.Y.Offset - anchorOffsetY
    
    -- Calculate bounds
    local maxX = math.max(0, viewportSize.X - absSize.X)
    local maxY = math.max(0, viewportSize.Y - absSize.Y)
    
    -- Clamp to screen
    local clampedX = math.clamp(absX, 0, maxX)
    local clampedY = math.clamp(absY, 0, maxY)
    
    -- Convert back to UDim2 (add anchor offset back)
    return UDim2.new(
        targetPosition.X.Scale,
        clampedX - parentAbsPos.X - (targetPosition.X.Scale * parentAbsSize.X) + anchorOffsetX,
        targetPosition.Y.Scale,
        clampedY - parentAbsPos.Y - (targetPosition.Y.Scale * parentAbsSize.Y) + anchorOffsetY
    )
end

return module

end
packed__.modules[221] = function(...)
local script = packed__.instances[221]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor

local function GetExample<T>(Example:T & GuiObject):T
	Example.Parent = nil
	GlobalJanitor:AddInstance(Example,nil,{Destruir = true})
	return Example
end

return GetExample
end
packed__.modules[222] = function(...)
local script = packed__.instances[222]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[223])
local WaitPerWorking = require(packed__.instances[324])
local WaitPerTime = require(packed__.instances[325])
local SchedulerSystem = require(packed__.instances[246])
local NetworkController = require(packed__.instances[326])
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = CoreGui
if RunService:IsStudio() then
	PlayerGui = LocalPlayer:WaitForChild("PlayerGui",5) or CoreGui
end
local Camera = workspace.CurrentCamera

module.GlobalJanitor = Janitor.new("GlobalJanitor")

module.PlayerGui = PlayerGui
module.Player = LocalPlayer
module.Mouse = LocalPlayer:GetMouse()
module.Camera = Camera

function module.GetCharacter():Model
	return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

function module.GetHumanoid():Humanoid
	local character = module.GetCharacter()
	local Humanoid = character:WaitForChild("Humanoid")
	return Humanoid
end

local waitobj = WaitPerWorking.new(0.005)
local scheduler = SchedulerSystem.new({
	YieldFunction = function()
		waitobj:Step()
	end,
	OnLoopStart = function()
		waitobj:SetLastYield()
	end,
	SequentialExecution = true,
})


local pingItem = Stats.Network.ServerStatsItem["Data Ping"]
function module.getPing()
	if RunService:IsStudio() then
		return 60
	else
		return pingItem:GetValue()
	end
end

local USE_NETWORK_CONTROLLER = true
local schedulerRemotes
if USE_NETWORK_CONTROLLER then
	-- Adaptive controller: priority queue, real concurrency limit and rate pacing
	schedulerRemotes = NetworkController.new()
else
	-- Rollback: previous scheduler without rate control (no longer runs the ping loop)
	schedulerRemotes = SchedulerSystem.new({
		WaitForAllTasksInNoSequentialExecution = true,
	})
end

module.GlobalSchedulerWaitPerWorking = scheduler
module.GlobalSchedulerPerRemotes = schedulerRemotes


module.GlobalJanitor:AddTask(function()
	print(debug.traceback())
end,nil,{Destruir = true})
if getfenv().ModuleContainer then
	module.GlobalJanitor:LinkToInstance(getfenv().ModuleContainer,nil,{Destruir = true,DestroyInstance = true})
end

return module

end
packed__.modules[223] = function(...)
local script = packed__.instances[223]
local module = {}
local JanitorObj = {}

local JanitorsOfInstances = {}

local RunService = game:GetService("RunService")

local table_clear = table.clear
local insert = table.insert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UniqueIdCreator = require(packed__.instances[225])
local TableModule = require(packed__.instances[226])

local WaitPerWorking = require(packed__.instances[324])

local function Execute(Task,obj)
	local ok,err = xpcall(function()
		Task(obj)
	end,debug.traceback)

	if not ok then
		warn("[Janitor Error]" .. err)
	end
end

local function ValidateJanitor(self)
	if self.Destroyed then
		return false
	end
	return true
end

function module.new():JanitorObj
	local self:JanitorObj = setmetatable({},{__index = JanitorObj}):: JanitorObj
	
	self.TasksOnCleanup = {}
	self.IndexTasksOnCleanup = {}
	self.TasksOnDestroying = {}
	self.IndexTasksOnDestroying = {}
	self.WaitObj = WaitPerWorking.new(0.01)
	
	self.Destroyed = false	
	
	return self::JanitorObj
end

function module.GetJanitorOfInstance(ins:Instance):JanitorObj
	local self:JanitorObj = JanitorsOfInstances[ins] ::JanitorObj
	if not self then
		self = module.new() :: JanitorObj
		JanitorsOfInstances[ins] = self
		self:AddTask(function()
			JanitorsOfInstances[ins] = nil
		end,nil,{Destruir = true})
	end
	return self
end

--[[
	Pon en cleanup method "true" para no poner metodo (sirve para tasks y funciones)
	Destruir:boolean, -- si es true, se limpiara al destruir el objeto, si es false, en cleanup
]]
function JanitorObj.Add(self:JanitorObj, item:any, cleanupMethod:string | boolean?, Index:string?,Configs:AddConfigs)
	if not ValidateJanitor(self) then return end
	assert(item, "NoObject")
	assert(Configs, "Configs es obligatorio")

	local method
	local itemtoinsert = item
	if cleanupMethod == true then
		method = item
		itemtoinsert = nil
	elseif cleanupMethod then
		method = item[cleanupMethod]
	else
		method = item
	end

	assert(
		type(method) == "function",
		string.format(
			"Method %s not found", 
			tostring(cleanupMethod)
		)
	)

	local toadd = {
		Item = itemtoinsert,
		Method = method
	}

	if Configs.Destruir then
		if Index then
			self:Remove(Index,{
				Destruir = true,
				EjecutarTaskAlQuitar = true
			})
			self.IndexTasksOnDestroying[Index] = toadd
		else
			insert(self.TasksOnDestroying,toadd)
		end
	else
		if Index then
			self:Remove(Index,{
				Destruir = false,
				EjecutarTaskAlQuitar = true
			})
			self.IndexTasksOnCleanup[Index] = toadd
		else
			insert(self.TasksOnCleanup,toadd)
		end
	end


	return item
end

--[[
	Remueve un index de la data
	Destruir:boolean, -- si es true, busca en la base de datos de destroying
	EjecutarTaskAlQuitar:boolean --si es true, ejecuta la task
]]
function JanitorObj.Remove(self:JanitorObj,Index,Configs:RemoveConfigs)
	if not ValidateJanitor(self) then return end
	assert(Index,"Index es nil")
	assert(Configs,"Configs es nil")
	
	if Configs.Destruir then
		local Task = self.IndexTasksOnDestroying[Index]
		if Task then
			if Configs.EjecutarTaskAlQuitar then
				Execute(Task.Method,Task.Item)
			end
			self.IndexTasksOnDestroying[Index] = nil
		end
	else
		local Task = self.IndexTasksOnCleanup[Index]
		if Task then
			if Configs.EjecutarTaskAlQuitar then
				Execute(Task.Method,Task.Item)
			end
			self.IndexTasksOnCleanup[Index] = nil
		end
	end
	
end

local function Cleanup(self:JanitorObj)
	local TasksOnCleanup = self.TasksOnCleanup
	self.TasksOnCleanup = {}
	self.WaitObj:SetLastYield()
	for _, Task in ipairs(TasksOnCleanup) do
		Execute(Task.Method,Task.Item)
		self.WaitObj:Step()
	end
	table_clear(TasksOnCleanup)

	local IndexTasksOnCleanup = self.IndexTasksOnCleanup
	self.IndexTasksOnCleanup = {}
	for _, Task in pairs(IndexTasksOnCleanup) do
		Execute(Task.Method,Task.Item)
		self.WaitObj:Step()
	end
	table_clear(IndexTasksOnCleanup)
end

function JanitorObj.Cleanup(self:JanitorObj)
	if not ValidateJanitor(self) then return end
	Cleanup(self)
end

function JanitorObj.Destroy(self:JanitorObj)
	if not ValidateJanitor(self) then return end
	self.Destroyed = true

	Cleanup(self)
	self.TasksOnCleanup = nil
	self.IndexTasksOnCleanup = nil

	local TasksOnDestroying = self.TasksOnDestroying
	self.TasksOnDestroying = {}
	for _, Task in ipairs(TasksOnDestroying) do
		Execute(Task.Method,Task.Item)
		self.WaitObj:Step()
	end
	table_clear(TasksOnDestroying)
	
	local IndexTasksOnDestroying = self.IndexTasksOnDestroying
	self.IndexTasksOnDestroying = {}
	for _, Task in pairs(IndexTasksOnDestroying) do
		Execute(Task.Method,Task.Item)
		self.WaitObj:Step()
	end
	table_clear(IndexTasksOnDestroying)

	self.TasksOnDestroying = nil
	self.IndexTasksOnDestroying = nil
	self.WaitObj = nil
end

function JanitorObj.IsDestroyed(self:JanitorObj)
	return self.Destroyed
end

--[[
	esta funcion lo que hace es sincronizar el janitor con una instancia, configs para mas control
	DestroyInstance:boolean -- si es true, se destruye la instancia, si es false no se destruye
	Destruir:boolean -- si es trua, sera cuando el janitor se destruya, al contrario, cuando se limpie, y tambien para metodos, limpiara o destruira
]]
function JanitorObj.LinkToInstance(self:JanitorObj,instance,Index,Configs:LinkToInstanceConfigs)
	if not ValidateJanitor(self) then return end
	assert(typeof(instance) == "Instance", "instance debe ser una Instance")
	assert(Configs, "Configs obligatorias")
	Index = Index or UniqueIdCreator.GenerateID()
	local index2 = Index.."2"
			
	local AddConfigs = {
		Destruir = Configs.Destruir
	}
	if Configs.DestroyInstance then
		self:AddTask(function()
			self:Remove(index2,AddConfigs)
			instance:Destroy()
		end,Index,AddConfigs)
	end
	self:AddConnection(instance.Destroying:Once(function()
		if Configs.DestroyInstance then
			self:Remove(Index,AddConfigs)
		end

		if Configs.Destruir then
			self:Destroy()
		else
			self:Cleanup()
		end
	end),index2,AddConfigs)
end



------------------------------------

--[[
	--Añadir task (funcion)
	Destruir:boolean,
]]
function JanitorObj.AddTask(self:JanitorObj,Task:()->(),Index,Configs:AddConfigs)
	if not ValidateJanitor(self) then return end
	return self:Add(Task,true,Index,Configs)
end


------------------------------------

--[[
	--añadir instancia, cuando la instancia es destruida se quita automaticamente del janitor
	Destruir:boolean,
]]
function JanitorObj.AddInstance(self:JanitorObj,instance,Index,Configs:AddConfigs)
	if not ValidateJanitor(self) then return end
	
	Index = Index or UniqueIdCreator.GenerateID()
	local ConnectionIndex = Index .. "_Destroying"
	
	self:AddConnection(
		instance.Destroying:Once(function()
			self:Remove(ConnectionIndex,Configs)
			self:Remove(Index,Configs)
		end),ConnectionIndex,Configs
	)
	
	return self:Add(instance,"Destroy",Index,Configs)
end


------------------------------------

--[[
	--añadir Conexion
	Destruir:boolean,
]]
function JanitorObj.AddConnection(self:JanitorObj,Conn,Index,Configs:AddConfigs)
	if not ValidateJanitor(self) then return end
	return self:Add(Conn,"Disconnect",Index,Configs)
end


------------------------------------

--[[
	--Añadir thread
	Destruir:boolean,
]]
function JanitorObj.AddThread(self:JanitorObj,Thread,Index,Configs:AddConfigs)
	if not ValidateJanitor(self) then return end
	return self:AddTask(function()
		task.cancel(Thread)
	end,Index,Configs)
end


------------------------------------

--[[
	--Añadir task (funcion)
	Destruir:boolean,
]]
function JanitorObj.AddThreadTask(self:JanitorObj,Task:()->(),Index,Configs:AddConfigs)
	if not ValidateJanitor(self) then return end
	Index = Index or UniqueIdCreator.GenerateID()
	local Thread = task.spawn(function()
		Task()
		self:Remove(Index,Configs)
	end)
	return self:AddThread(Thread,Index,Configs)
end


------------------------------------

--[[
	--Añadir table para hacer una limpieza profunda de esa y todas sus tables
	Destruir:boolean,
]]
function JanitorObj.AddTable(self:JanitorObj,Table,Index,Configs:AddConfigs)
	if not ValidateJanitor(self) then return end
	return self:AddTask(function()
		TableModule.DeepClear(Table)
	end,Index,Configs)
end


------------------------------------


--[[
	Esto toma y sincroniza un janitor con otro janitor
	Destruir:boolean,
	DestruirTarget:boolean,
]]
function JanitorObj.AddJanitor(self:JanitorObj,TargetJanitor:JanitorObj,Index,Configs:AddJanitorConfigs)
	if not ValidateJanitor(self) then return end
	if TargetJanitor:IsDestroyed() then return end
	
	assert(Configs, "Configs obligatorias")
	Index = Index or UniqueIdCreator.GenerateID()
	
	local AddConfigs = {Destruir = Configs.Destruir}
	local AddConfigsTarget = {Destruir = true}
	
	TargetJanitor:AddTask(function()
		self:Remove(Index,AddConfigs)
	end,Index,AddConfigsTarget)

	return self:AddTask(function()
		TargetJanitor:Remove(Index, AddConfigsTarget)
		if Configs.DestruirTarget then
			TargetJanitor:Destroy()
		else
			TargetJanitor:Cleanup()
		end	
	end,Index,AddConfigs)
end

------------------------------------



 type AddJanitorConfigs = {
	Destruir:boolean,
	DestruirTarget:boolean,
}
 type AddConfigs = {
	Destruir:boolean,
}
 type RemoveConfigs = {
	Destruir:boolean,
	EjecutarTaskAlQuitar:boolean,
}
 type LinkToInstanceConfigs = {
	DestroyInstance:boolean,
	Destruir:boolean,
}


 type JanitorObj = typeof(JanitorObj) & {
	TasksOnCleanup:{},
	IndexTasksOnCleanup:{},
	TasksOnDestroying:{},
	IndexTasksOnDestroying:{},
	Destroyed:boolean,
	WaitObj:WaitPerWorking.WaitObject
}

return module
end
packed__.modules[224] = function(...)
local script = packed__.instances[224]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataSaver = require(packed__.instances[63])
local TableModule = require(packed__.instances[226])
local Janitor = require(packed__.instances[223])
local UIFuncs = require(packed__.instances[216])

local data = DataSaver.GetFunctionsWithID("FramesData")
local Cache = {}
local Updating = {}

local function Save(ID:string,Frame:GuiObject,PropertyToSave:{string})
	
	assert(ID, "No ID")
	assert(Frame, "No Frame")
	assert(PropertyToSave, "No PropertyToSave")
	
	local UpdatingData = Updating[Frame]
	if UpdatingData then
		UpdatingData.LastUpdate = os.clock()
		if UpdatingData.Work then
			return
		else
			UpdatingData.Work = true
			while os.clock() - UpdatingData.LastUpdate < 1 do
				task.wait(1)
			end
			UpdatingData.Work = nil
		end
	end
	Updating[Frame] = nil
	
	data.Update(function(OldData: {any}?): {any}? 
		OldData[ID] = OldData[ID] or {}
		local FrameData = OldData[ID]
		for i, child in ipairs(PropertyToSave) do
			if FrameData then
				FrameData[child] = Frame[child]
			end
		end
		return OldData
	end)
end

local function Load(ID:string,Frame:GuiObject,PropertyToSave:{string})

	assert(ID, "No ID")
	assert(Frame, "No Frame")
	assert(PropertyToSave, "No PropertyToSave")
	
	data.Update(function(OldData: {any}?): {any}? 
		local FrameData = OldData[ID]
		if FrameData then
			for i, child in ipairs(PropertyToSave) do
				if FrameData and FrameData[child] then
					Frame[child] = FrameData[child]
				end
			end
		else
			Save(ID,Frame,PropertyToSave)
		end
		Frame.Position = UIFuncs.ClampFrameToScreen(Frame)
		return OldData
	end)
end

local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor

local IdsUsed = {}

function module.RestoreFramePosition(Frame:GuiBase,ID:string,PropertyToSave:{string})

	assert(ID, "No ID")
	assert(Frame, "No Frame")
	assert(PropertyToSave, "No PropertyToSave")	

	Load(ID,Frame,PropertyToSave)

	if not Cache[Frame] and not IdsUsed[IdsUsed] then
		IdsUsed[ID] = true
		Cache[Frame] = {
			ID = ID,
			PropertyToSave = PropertyToSave,
		}
		local tempjanitor = Janitor.new()
		GlobalJanitor:AddJanitor(tempjanitor,nil,{Destruir = true, DestruirTarget = true})
		tempjanitor:LinkToInstance(Frame,nil,{Destruir = true})
		
		tempjanitor:AddTask(function()
			Cache[Frame] = nil
			IdsUsed[ID] = nil
		end,nil,{Destruir = true})
		tempjanitor:AddConnection(Frame.Changed:Connect(function(property: string) 
			if table.find(PropertyToSave,property) then
				Save(ID,Frame,PropertyToSave)
			end
		end),nil,{Destruir = true})
	end
	
end

return module

end
packed__.modules[225] = function(...)
local script = packed__.instances[225]


local module = {}

local UniqueID = 0

function module.GenerateID(InitialString:string?,FinalString:string?)
	InitialString = (InitialString or "ID") .. ": ["
	FinalString = (FinalString or "") .. "]"

	UniqueID += 1

	return InitialString .. UniqueID .. FinalString
end

return module


end
packed__.modules[226] = function(...)
local script = packed__.instances[226]

local module = {}

local table_clear = table.clear
local table_insert = table.insert

--copiar profundamente una tabla
function module.DeepCopy(Original)
	
	local seen = {}
	local function InternalFunction(table)
		local Copy = {}
		seen[table] = Copy
		for k, v in pairs(table) do
			if type(v) == "table" then
				if seen[v] then
					Copy[k] = seen[v]
				else
					Copy[k] = InternalFunction(v)
				end
			else
				Copy[k] = v
			end
		end
		return Copy
	end
	local copy = InternalFunction(Original)
	table_clear(seen)
	return copy
end

--contar diccionario
function module.CountAnyTable(Dictionary)
	local Count = 0
	for _,_ in pairs(Dictionary) do
		Count += 1
	end
	return Count
end

--limpiado profundo
function module.DeepClear(TableToClear)
	local seen = {}

	local function InternalFunction(tbl)
		if type(tbl) ~= "table" or seen[tbl] then
			return
		end

		seen[tbl] = true

		for _, value in pairs(tbl) do
			InternalFunction(value)
		end
	end

	InternalFunction(TableToClear)

	for tbl, _ in pairs(seen) do
		table_clear(tbl)
	end

	table_clear(seen)
end

--funcion para combinar multiples arrays en uno solo, no sirve para iteracion con keys
function module.MergeArrays(...)
	local NewArray = {}
	
	for i,Array in pairs({...}) do
		for _,v in pairs(Array) do
			table_insert(NewArray,v)
		end
	end
	
	return NewArray
end

return module

end
packed__.modules[227] = function(...)
local script = packed__.instances[227]
return function(self:Instance,Names:{string})
	
	local FinalElement = self
	
	for i, child in ipairs(Names) do
		
		FinalElement = FinalElement:FindFirstChild(child) or nil
		if not FinalElement then
			break
		end
		
	end
	
	return FinalElement
	
end	
end
packed__.modules[228] = function(...)
local script = packed__.instances[228]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GetExampleFunc = require(packed__.instances[221])
local Janitor = require(packed__.instances[223])
local SoundModule = require(packed__.instances[327])
local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor
local Bindables = require(packed__.instances[308])

local NotificationScreenGui = script.NotificationScreenGui
local NotificationContainer = NotificationScreenGui.NotificationContainer
local NotificationExample = GetExampleFunc(NotificationContainer.NotificationExample)
GlobalJanitor:AddInstance(NotificationScreenGui,nil,{Destruir = true})
NotificationScreenGui.Parent = AllDataShared.PlayerGui

local UniqueIdCreator = require(packed__.instances[225])

module.OnNotify = Bindables.GetBindableEvent("Notify")

local number = 0
function module.Notify(Text:string,Icon:number?,Time:number?,SoundId:number?,TextColor:Color3?,NotificationID:string)
	Icon = Icon or 11401835376
	SoundId = SoundId or 18595195017
	
	local sound = SoundModule.GetSound(SoundId)
	number += 1
	Time = Time or 10
	local clone = NotificationExample:Clone()
	clone.Parent = NotificationContainer
	clone.LayoutOrder = number

	clone.Frame.ImageLabel.Image = "rbxassetid://" .. Icon
	clone.Frame.TextLabel.Text = Text
	clone.Frame.TextLabel.TextColor3 = TextColor or clone.Frame.TextLabel.TextColor3

	
	local NotificationJanitor = Janitor.new()

	NotificationJanitor:LinkToInstance(clone,nil,{
		DestroyInstance = true,
		Destruir = true,
		DestroyJanitor = true,
	})
	NotificationJanitor:AddInstance(sound,nil,{Destruir = true})
	GlobalJanitor:AddJanitor(NotificationJanitor,NotificationID,{
		Destruir = true,
		DestruirTarget = true
	})

	sound.Parent = workspace
	sound:Play()

	NotificationJanitor:AddThread(
		task.spawn(function()
			task.wait(Time)
			NotificationJanitor:Remove("NotificationThread",{Destruir = true})
			NotificationJanitor:Destroy()
		end),"NotificationThread",{Destruir = true}
	)

	NotificationJanitor:AddConnection(
		clone.Close.MouseButton1Up:Connect(function()
			NotificationJanitor:Destroy()
		end),nil,{Destruir = true}
	)
	
	module.OnNotify:Fire(
		{
			Text = Text,
			Icon = Icon,
			Time = Time,
			SoundId = SoundId,
			TextColor = TextColor,
		}
	)
end

return module

end
packed__.modules[246] = function(...)
local script = packed__.instances[246]

local Scheduler = {}
Scheduler.__index = Scheduler

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[223])
local WaitForAll = require(packed__.instances[328])

-- ===========================
-- TYPE DEFINITIONS
-- ===========================

 type Funcs = {
	YieldFunction: () -> (),
	InitFunction: (() -> ()),
}

 type TaskFunction = (Funcs: Funcs, ...any) -> ...any

 type SchedulerConfig = {
	InitFunction: (() -> ())?,
	YieldFunction: (() -> ())?,
	OnLoopStart: (() -> ())?,
	OnLoopEnd: (() -> ())?,
	SequentialExecution: boolean?,
	WaitForAllTasksInNoSequentialExecution:boolean?,
	Debug: boolean?,
}

 type TaskConfig = {
	Args: {any}?,
	ID:string?,
}

 type PromiseResult = {
	Result: {any},
	Success: boolean,
}

 type Promise = {
	Await: (self: Promise) -> PromiseResult,
}

-- Internal types
type TaskData = {
	Id: number,
	Func: TaskFunction,
	Args: {any}?,

	-- Async data
	PromiseEvent: BindableEvent?,
	IsFinished: boolean?,
	Result: any?,
	Success: boolean?,
}

-- ===========================
-- CONSTRUCTOR
-- ===========================

--[[
	InitFunction: (() -> ())?,
	YieldFunction: (() -> ())?,
	OnLoopStart: (() -> ())?,
	OnLoopEnd: (() -> ())?,
	SequentialExecution: boolean?,
	WaitForAllTasksInNoSequentialExecution:boolean?,
	Debug: boolean?,
]]
function Scheduler.new(Configs: SchedulerConfig?):Scheduler
	local self = setmetatable({}, Scheduler)

	self.Tasks = {}

	self.Janitor = Janitor.new()

	self.Running = false
	self.TasksEnded = Instance.new("BindableEvent")
	
	self.Janitor:AddTask(function()
		self.TasksEnded:Destroy()
		self.TasksEnded = nil
		self.Running = nil
		table.clear(self.Tasks)
		self.Tasks = nil
	end,nil,{Destruir = true})

	-- Apply defaults
	self:UpdateConfigs(Configs)

	return self
end

-- ===========================
-- CORE METHODS
-- ===========================

local function Nothing() end

function Scheduler.UpdateConfigs(self: Scheduler, Configs: SchedulerConfig?)
	if self.Janitor:IsDestroyed() then return end
	Configs = Configs or {}

	self.YieldFunction = Configs.YieldFunction or self.YieldFunction or Nothing

	self.InitFunction = Configs.InitFunction or self.InitFunction or Nothing

	self.OnLoopStart = Configs.OnLoopStart or self.OnLoopStart or Nothing

	self.OnLoopEnd = Configs.OnLoopEnd or self.OnLoopEnd or Nothing

	self.SequentialExecution = Configs.SequentialExecution
	self.WaitForAllTasksInNoSequentialExecution = Configs.WaitForAllTasksInNoSequentialExecution
	self.Debug = Configs.Debug
	
end

function Scheduler._DebugMessage(self: Scheduler, message)
	if self.Debug then
		print("[Scheduler] ", message)
	end
end

function Scheduler._push(self: Scheduler, taskData: TaskData)
	if self.Janitor:IsDestroyed() then return end
	table.insert(self.Tasks, taskData)
end

function Scheduler._pop(self: Scheduler): TaskData?
	if self.Janitor:IsDestroyed() then return end
	local taskData = table.remove(self.Tasks, 1)
	if not taskData then
		return nil
	else
		return taskData
	end
	
end

local function ErrorHandler(err)
	warn(err)
	warn(debug.traceback())
end

function Scheduler._processTask(self: Scheduler, taskData: TaskData)
	if self.Janitor:IsDestroyed() then return end
	
	
	if taskData.IsCancelled then

		-- Handle Async/Promise resolution
		if taskData.PromiseEvent then
			taskData.IsFinished = true
			taskData.Result = {"Cancelled"}
			taskData.Success = false

			taskData.PromiseEvent:Fire()
			taskData.PromiseEvent:Destroy()
		end
	else
		local funcs: Funcs = {
			YieldFunction = function()
				self.YieldFunction()
				assert(not self.IsCancelled,"IsCancelled")
			end,
			InitFunction = function()
				self.InitFunction()
				assert(not self.IsCancelled,"IsCancelled")
			end,
		}

		local args = taskData.Args or {}

		-- Execute the task with error handling
		local success, result = xpcall(taskData.Func,ErrorHandler,funcs,table.unpack(args))

		-- Handle Async/Promise resolution
		if taskData.PromiseEvent then
			taskData.IsFinished = true
			taskData.Result = {result}
			taskData.Success = success

			taskData.PromiseEvent:Fire()
			taskData.PromiseEvent:Destroy()
		end
	end
	
end

function Scheduler._start(self: Scheduler)
	if self.Janitor:IsDestroyed() then return end
	if self.Running then
		return
	end

	self.Running = true

	-- Use task.spawn to prevent blocking the main thread if the scheduler is created inside a heavy script
	task.spawn(function()

		self.OnLoopStart()
		local WaitObj = WaitForAll.new()

		while not self.Janitor:IsDestroyed() do
			while self.Blocked do
				task.wait()
			end
			local taskData = self:_pop()
			self.ActualTask = taskData

			if not taskData then
				-- Queue is empty
				WaitObj:Wait()
				taskData = self:_pop()
				if not taskData then
					self.Running = false
					self.TasksEnded:Fire()
					self.OnLoopEnd()
					WaitObj:Destroy()
					self.ActualTask = nil
					return
				end
			end


			if taskData.IsCancelled then
				self:_processTask(taskData)
			else
				self.InitFunction()
				if self.SequentialExecution then
					-- Run synchronously on this thread
					self:_processTask(taskData)
				else
					-- Run concurrently in a new thread
					if self.WaitForAllTasksInNoSequentialExecution then
						local WaitTask = WaitObj:AddWait()
						task.spawn(function()
							self:_processTask(taskData)
							WaitTask:Done()
						end)
					else
						task.spawn(function()
							self:_processTask(taskData)
						end)
					end
				end
				-- Throttle/Wait before processing next item
				self.YieldFunction()
			end

		end
		
	end)
end

-- ===========================
-- PUBLIC API
-- ===========================

--[[
    Adds a task to the scheduler queue (Fire and Forget).
]]
function Scheduler.AddTask(self: Scheduler, func: TaskFunction, configs: TaskConfig?)
	if self.Janitor:IsDestroyed() then return end
	configs = configs or {}
	self:_push({
		Func = func,
		Args = configs.Args or {},
		ID = configs.ID or nil,
	})
	self:_start()
end

--[[
    Adds a task to the scheduler queue (Fire and Forget).
]]
function Scheduler.Cancel(self: Scheduler, ID: string,BreakBucleInFirst:boolean)
	if self.Janitor:IsDestroyed() then return end
	self.Blocked = true
	if self.ActualTask and self.ActualTask.ID == ID then
		self.ActualTask.IsCancelled = true
	end
	for _, taskData in ipairs(self.Tasks) do
		if taskData.ID == ID then
			taskData.IsCancelled = true
			if BreakBucleInFirst then
				break
			end
		end
	end
	self.Blocked = nil
end

--[[
   Añade una task y esa task retorna una promise, la promise una vez resuelta retornara Result y Success
]]
function Scheduler.AddTaskAsync(self: Scheduler, func: TaskFunction, configs: TaskConfig?):Promise
	if self.Janitor:IsDestroyed() then return end
	local event = Instance.new("BindableEvent")
	self.Janitor:AddInstance(event,nil,{Destruir = true})
	configs = configs or {}

	local taskData: TaskData = {
		Func = func,
		Args = configs.Args or {},
		PromiseEvent = event,
		IsFinished = false,
		Result = nil,
		Success = false,
		ID = configs.ID or nil,
	}

	self:_push(taskData)
	self:_start()

	local promise = {}

	function promise:Await():PromiseResult
		while not taskData.IsFinished do
			event.Event:Wait()
		end

		-- Return success status and unpacked results
		return {
			Result = (taskData.Result or {}),
			Success = taskData.Success
		} :: PromiseResult
	end

	return promise
end

--[[
    Si el scheduler esta ejecutando tareas esperara hasta que termine, en contrario caso continua al instante
]]
local variableToString = require(packed__.instances[329])
function Scheduler.WaitForFinish(self: Scheduler)
	if self.Janitor:IsDestroyed() then return end
	while self.Running do
		self.TasksEnded.Event:Wait()
	end
end

--[[
    Stops the scheduler, clears the queue, and cleans up resources.
]]
function Scheduler.Destroy(self: Scheduler)
	if self.Janitor:IsDestroyed() then return end
	self.Janitor:Destroy()
end

--[[
	funcion para saber si el scheduler esta ejecutando tareas
]]
function Scheduler.IsRunning(self: Scheduler): boolean
	return self.Running
end

--[[
	funcion para obtener la cantidad de tareas
]]
function Scheduler.GetCountTasks(self: Scheduler): boolean
	return #self.Tasks
end

 type Scheduler = typeof(Scheduler) & {
	Janitor: Janitor.JanitorObj
}

return Scheduler :: Scheduler
end
packed__.modules[247] = function(...)
local script = packed__.instances[247]
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Notification = require(packed__.instances[228])
local SchedulerSystem = require(packed__.instances[246])
local AllDataShared = require(packed__.instances[222])
local WaitPerWorking = require(packed__.instances[324])
local GlobalJanitor = AllDataShared.GlobalJanitor
local waitobj = WaitPerWorking.new(0.005)

local function NumberEncode(number)
	return math.round(number*1000)/1000
end

local SerializeFuncs = {}
local DeserializeFuncs = {}

-- Vector2
SerializeFuncs["Vector2"] = function(Value)
	return {NumberEncode(Value.X), NumberEncode(Value.Y)}
end

DeserializeFuncs["Vector2"] = function(Value)
	return Vector2.new((Value[1]), (Value[2]))
end

-- Vector3
SerializeFuncs["Vector3"] = function(Value)
	return {NumberEncode(Value.X), NumberEncode(Value.Y), NumberEncode(Value.Z)}
end

DeserializeFuncs["Vector3"] = function(Value)
	return Vector3.new((Value[1]), (Value[2]), (Value[3]))
end

-- CFrame
SerializeFuncs["CFrame"] = function(Value)
	local components = {Value:GetComponents()}
	local newcomponents = {}
	for i, child in ipairs(components) do
		table.insert(newcomponents, NumberEncode(child))
	end
	
	return newcomponents
end

DeserializeFuncs["CFrame"] = function(Value)
	local newvalues = {}
	for i, child in ipairs(Value) do
		table.insert(newvalues, (child))
	end
	return CFrame.new(unpack(newvalues))
end

-- Color3
SerializeFuncs["Color3"] = function(Value)
	return {NumberEncode(Value.R), NumberEncode(Value.G), NumberEncode(Value.B)}
end

DeserializeFuncs["Color3"] = function(Value)
	return Color3.new((Value[1]), (Value[2]), (Value[3]))
end

-- UDim
SerializeFuncs["UDim"] = function(Value)
	return {NumberEncode(Value.Scale), NumberEncode(Value.Offset)}
end

DeserializeFuncs["UDim"] = function(Value)
	return UDim.new((Value[1]), (Value[2]))
end

-- UDim2
SerializeFuncs["UDim2"] = function(Value)
	return {
		NumberEncode(Value.X.Scale),
		NumberEncode(Value.X.Offset),
		NumberEncode(Value.Y.Scale),
		NumberEncode(Value.Y.Offset)
	}
end

DeserializeFuncs["UDim2"] = function(Value)
	return UDim2.new(
		(Value[1]),
		(Value[2]),
		(Value[3]),
		(Value[4])
	)
end

-- BrickColor
SerializeFuncs["BrickColor"] = function(Value)
	return NumberEncode(Value.Number)
end

DeserializeFuncs["BrickColor"] = function(Value)
	return BrickColor.new(Value)
end

-- EnumItem
SerializeFuncs["EnumItem"] = function(Value)
	return {
		tostring(Value.EnumType),
		Value.Name
	}
end

DeserializeFuncs["EnumItem"] = function(Value)
	return Enum[Value[1]][Value[2]]
end

-- NumberRange
SerializeFuncs["NumberRange"] = function(Value)
	return {NumberEncode(Value.Min), NumberEncode(Value.Max)}
end

DeserializeFuncs["NumberRange"] = function(Value)
	return NumberRange.new((Value[1]), (Value[2]))
end

-- Rect
SerializeFuncs["Rect"] = function(Value)
	return {
		NumberEncode(Value.Min.X),
		NumberEncode(Value.Min.Y),
		NumberEncode(Value.Max.X),
		NumberEncode(Value.Max.Y)
	}
end

DeserializeFuncs["Rect"] = function(Value)
	return Rect.new(
		(Value[1]),
		(Value[2]),
		(Value[3]),
		(Value[4])
	)
end

-- PhysicalProperties
SerializeFuncs["PhysicalProperties"] = function(Value)
	return {
		NumberEncode(Value.Density),
		NumberEncode(Value.Friction),
		NumberEncode(Value.Elasticity),
		NumberEncode(Value.FrictionWeight),
		NumberEncode(Value.ElasticityWeight)
	}
end

DeserializeFuncs["PhysicalProperties"] = function(Value)
	return PhysicalProperties.new(
		(Value[1]),
		(Value[2]),
		(Value[3]),
		(Value[4]),
		(Value[5])
	)
end

local function IsNormalSerialize(Val)
	return Val
end

local function IsNormaldeserialize(Val)
	return Val
end

--Number
SerializeFuncs["number"] = function(Val)
	return NumberEncode(Val)
end
DeserializeFuncs["number"] = function(Val)
	return (Val)
end

--boolean
SerializeFuncs["boolean"] = IsNormalSerialize
DeserializeFuncs["boolean"] = IsNormaldeserialize

--string
SerializeFuncs["string"] = IsNormalSerialize
DeserializeFuncs["string"] = IsNormaldeserialize

local function ExecuteSerializeFunc(Val)
	if Val == nil then
		warn("val is nil",Val)
		return
	end
	local RealVar = Val
	local ValType = typeof(RealVar)
	local func = SerializeFuncs[ValType]
	if not func then
		warn("DataSaver: Serialize function not found for type:",ValType)
		return nil
	end
	local Success, NewVal = pcall(function()
		return func(RealVar)
	end)
	if Success then
		return {NewVal,ValType}
	else
		warn("DataSaver: Failed to serialize value:",RealVar,ValType)
		return nil
	end
end

local function ExecuteDeserializeFunc(Val)
	if Val == nil then
		warn("No val in datasaver",Val)
		return
	end
	local RealVar = Val[1]
	if RealVar == nil then
		warn("No RealVar in datasaver")
		return
	end
	local ValType = Val[2]
	if ValType == nil then
		warn("No ValType in datasaver")
		return
	end
	local func = DeserializeFuncs[ValType]
	if not func then
		warn("DataSaver: Deserialize function not found for type:",ValType)
		return nil
	end
	local Success, NewVal = pcall(function()
		return func(RealVar)
	end)
	if Success then
		return NewVal
	else
		warn("DataSaver: Failed to deserialize value:",Val,RealVar,ValType,NewVal)
		return nil
	end
end

-- table
SerializeFuncs["table"] = function(Value)
	local NewTable = {}
	for i,v in pairs(Value) do
		NewTable[i] = ExecuteSerializeFunc(v)
		waitobj:Step()
	end
	return NewTable
end

DeserializeFuncs["table"] = function(Value)
	local NewTable = {}
	for i,v in pairs(Value) do
		NewTable[i] = ExecuteDeserializeFunc(v)
		waitobj:Step()
	end
	return NewTable
end

local module = {}

local function SerializeValue(Val,SerializeFunc:((any)->any?)?):string?
	local Result
	if SerializeFunc then
		Result = SerializeFunc(Val)
	else
		waitobj:SetLastYield()
		Result = ExecuteSerializeFunc(Val)
	end

	if not Result then return end	
	
	return HttpService:JSONEncode(Result)
end
module.Serialize = SerializeValue

local function DeserializeValue(Val,DeserializeFunc:((any)->any?)?):any?
	if not Val then return end
	Val = HttpService:JSONDecode(Val)

	local Result
	if DeserializeFunc then
		Result = DeserializeFunc(Val)
	else
		waitobj:SetLastYield()
		Result = ExecuteDeserializeFunc(Val)
	end

	return Result
end
module.Deserialize = DeserializeValue

return module

end
packed__.modules[248] = function(...)
local script = packed__.instances[248]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local module = {}

local PiggyBuildModePlaceId = 5247067896

local OwnerValue = ReplicatedStorage:FindFirstChild("Owner")
local TeamBuilders = ReplicatedStorage:FindFirstChild("TeamBuilders")
local GameRunning = ReplicatedStorage:FindFirstChild("GameRunning")

function module.ThisGameIsPiggyBuildMode()
	return game.PlaceId == PiggyBuildModePlaceId
end

function module.ThisPlayerIsOwner(Player:Player)
	if not module.ThisGameIsPiggyBuildMode() then return false end
	local PlayerName = string.lower(tostring(Player.Name))
	local OwnerName = string.lower(tostring(OwnerValue.Value))
	return PlayerName == OwnerName
end

function module.ThisPlayerIsBuilder(Player:Player)
	if not module.ThisGameIsPiggyBuildMode() then return false end
	local PlayerName = string.lower(tostring(Player.Name))
	for i, child in ipairs(TeamBuilders:GetChildren()) do
		local BuilderName = string.lower(tostring(child.Name))
		if PlayerName == BuilderName then
			return true
		end
	end
	return false
end

function module.ThisGameHasBegun()
	if not module.ThisGameIsPiggyBuildMode() then return false end
	return GameRunning.Value == true
end

function module.ThisPlayerCanBuild(Player:Player)
	return RunService:IsStudio() or (not module.ThisGameHasBegun() and (module.ThisPlayerIsOwner(Player) or module.ThisPlayerIsBuilder(Player)))
end

return module

end
packed__.modules[249] = function(...)
local script = packed__.instances[249]
-- Description: Converts Piggy maps between Models/instances and serializable data.
-- Description: Client only; Export, Import and MapStealerPlugin use it and send remotes to server.
-- Description: Depends on ModelsInformation, PiggyRemotesSimplificados and global schedulers.
-- Description: Resizable blocks export Parts with relative CFrame and direct per-part Size.

local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Notification = require(packed__.instances[228])
local UniqueIdCreator = require(packed__.instances[225])
local ModelsInformation = require(packed__.instances[306])
local PiggyRemotesSimplificados = require(packed__.instances[255])
local AllDataShared = require(packed__.instances[222])
local GlobalSchedulerPerRemotes = AllDataShared.GlobalSchedulerPerRemotes
local GlobalSchedulerWaitPerWorking = AllDataShared.GlobalSchedulerWaitPerWorking
local TableModule = require(packed__.instances[226])
local WaitForAll = require(packed__.instances[328])
local GetBoundingBox = require(packed__.instances[251])
local Hash = require(packed__.instances[330])

local variableToString = require(packed__.instances[329])

-- Bounded wait and retry parameters
local CONFIG = {
	WaitForAllBaseTimeout = 60,
	WaitForAllPerItem = 1,
	BuildWaitTimeout = 30,
	BuildPollInterval = 0.1,
	PositionTolerance = 0.5,
	SizeTolerance = 0.5,
	SizeToleranceRelative = 0.05,
	SettingsMaxAttempts = 4,
	SettingsPollInterval = 0.1,
	SettingsPollTimeout = 2,
	SettingsRetryDelay = 1,
	Epsilon = 0.001,
	PivotTolerance = 0.5,
	MaxPartSize = 2048,
}

local WarnedOnce = {}

-- Logs a warning once per key so the console is not flooded
local function warnOnce(Key:string, Message:string)
	if WarnedOnce[Key] then return end
	WarnedOnce[Key] = true
	warn(Message)
end

-- Bounded wait on the WaitForAll internal counter; avoids hanging forever
local function WaitForAllWithTimeout(WaitObj:any, Timeout:number):boolean
	local Deadline = os.clock() + Timeout
	while (WaitObj._pending or 0) > 0 do
		if os.clock() >= Deadline then
			return false
		end
		task.wait(CONFIG.BuildPollInterval)
	end
	return true
end

-- Stable keys with full precision (%.17g) to deduplicate exported data
local function NumberKey(Value:number):string
	if Value == 0 then return "0" end
	return string.format("%.17g", Value)
end

local function ColorKey(Color:Color3):string
	return NumberKey(Color.R) .. "," .. NumberKey(Color.G) .. "," .. NumberKey(Color.B)
end

local function VectorKey(Vector:Vector3):string
	return NumberKey(Vector.X) .. "," .. NumberKey(Vector.Y) .. "," .. NumberKey(Vector.Z)
end

local function CFrameKey(CFrameValue:CFrame):string
	local x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22 = CFrameValue:components()
	return table.concat({
		NumberKey(x), NumberKey(y), NumberKey(z),
		NumberKey(r00), NumberKey(r01), NumberKey(r02),
		NumberKey(r10), NumberKey(r11), NumberKey(r12),
		NumberKey(r20), NumberKey(r21), NumberKey(r22),
	}, ",")
end

local function ValueKey(Value:any):string
	local ValueType = typeof(Value)
	if ValueType == "number" or ValueType == "double" or ValueType == "float" then
		return "n:" .. NumberKey(Value)
	elseif ValueType == "string" then
		return "s:" .. Value
	elseif ValueType == "boolean" or ValueType == "bool" then
		return "b:" .. tostring(Value)
	elseif ValueType == "Vector3" then
		return "v:" .. VectorKey(Value)
	elseif ValueType == "Color3" then
		return "c:" .. ColorKey(Value)
	elseif ValueType == "CFrame" then
		return "cf:" .. CFrameKey(Value)
	elseif ValueType == "EnumItem" then
		return "e:" .. tostring(Value.EnumType) .. "." .. Value.Name
	elseif ValueType == "BrickColor" then
		return "bc:" .. tostring(Value.Number)
	elseif ValueType == "Instance" then
		return "i:" .. Value.Name
	end
	return ValueType .. ":" .. tostring(Value)
end

local function ConfigurationsKey(Configurations:any):string
	if typeof(Configurations) ~= "table" then return "nil" end
	local Names = {}
	for ConfigurationName in pairs(Configurations) do
		Names[#Names+1] = tostring(ConfigurationName)
	end
	table.sort(Names)
	local Parts = {}
	for _, ConfigurationName in ipairs(Names) do
		local Entry = Configurations[ConfigurationName]
		if typeof(Entry) == "table" then
			Parts[#Parts+1] = ConfigurationName .. "=" .. tostring(Entry.Type) .. ":" .. ValueKey(Entry.Value)
		else
			Parts[#Parts+1] = ConfigurationName .. "=" .. ValueKey(Entry)
		end
	end
	return table.concat(Parts, ";")
end

local function BuildDataKey(ClassName:string, Name:string?, FriendlyName:string?, Color:any, Material:any, CFrameValue:CFrame, Size:Vector3?, Configurations:any):string
	local ColorPart = typeof(Color) == "BrickColor" and ("bc:" .. tostring(Color.Number)) or ValueKey(Color)
	local MaterialPart = typeof(Material) == "EnumItem" and ("e:" .. tostring(Material.EnumType) .. "." .. Material.Name) or ValueKey(Material)
	return table.concat({
		"class:" .. ClassName,
		"name:" .. tostring(Name),
		"friendly:" .. tostring(FriendlyName),
		"color:" .. ColorPart,
		"material:" .. MaterialPart,
		"cframe:" .. CFrameKey(CFrameValue),
		"size:" .. (Size and VectorKey(Size) or "nil"),
		"configs:" .. ConfigurationsKey(Configurations),
	}, "|")
end

-- Bounded equivalent of SetSettings: its Future never resolves, so the contract is
-- replicated with UpdateBlockSettings and limited retries checking GetConfigs
local function ApplyBlockSettings(Block:Model, FinalConfigurations:{[string]:any})
	if typeof(Block) ~= "Instance" or not Block.Parent then return end
	local Requested = {}
	for ConfigurationName, Value in pairs(FinalConfigurations) do
		if Value ~= nil then
			Requested[ConfigurationName] = Value
		end
	end
	if next(Requested) == nil then return end

	local FunctionsFolder = ReplicatedStorage:FindFirstChild("Functions")
	local UpdateBlockSettings = FunctionsFolder and FunctionsFolder:FindFirstChild("UpdateBlockSettings")
	if not UpdateBlockSettings then
		warnOnce("UpdateBlockSettingsMissing", "ModelsConverters: ReplicatedStorage.Functions.UpdateBlockSettings not found")
		return
	end

	local function ConfigurationsMatch():boolean
		if not Block.Parent or not Block:FindFirstChild("Configuration") then return false end
		local ok, Current = pcall(ModelsInformation.GetConfigs, Block)
		if not ok then
			warnOnce("SettingsReadError", "ModelsConverters: could not read block configuration: " .. tostring(Current))
			return false
		end
		if not Current then return false end
		for ConfigurationName, Value in pairs(Requested) do
			if Current[ConfigurationName] ~= Value then
				return false
			end
		end
		return true
	end

	for Attempt = 1, CONFIG.SettingsMaxAttempts do
		if not Block.Parent then return end
		if ConfigurationsMatch() then return end

		local ok, err = pcall(function()
			GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
				if not Block or not Block.Parent then return end
				return UpdateBlockSettings:InvokeServer(Block,Requested)
			end,{ID = "ConfigPetition"}):Await()
		end)
		if not ok then
			warnOnce("SettingsRequestError", "ModelsConverters: block configuration request failed: " .. tostring(err))
			return
		end

		local Deadline = os.clock() + CONFIG.SettingsPollTimeout
		while os.clock() < Deadline do
			if not Block.Parent then return end
			if ConfigurationsMatch() then return end
			task.wait(CONFIG.SettingsPollInterval)
		end
		if Attempt < CONFIG.SettingsMaxAttempts then
			task.wait(CONFIG.SettingsRetryDelay)
		end
	end

	warnOnce("SettingsNotConverged", "ModelsConverters: block configuration did not converge after " .. CONFIG.SettingsMaxAttempts .. " attempts (e.g. " .. Block.Name .. ")")
end

-- Build returns before Move/Resize completes; bounded wait until the block converges
local function WaitBuildSettled(Block:Model, TargetCFrame:CFrame, TargetSize:Vector3?, ID:string)
	local Deadline = os.clock() + CONFIG.BuildWaitTimeout
	local Resizeable = TargetSize ~= nil and ModelsInformation.IsResizeable(Block)
	while os.clock() < Deadline do
		if not Block.Parent then
			warnOnce("BuildLost", "ModelsConverters: a block disappeared before finishing placement (e.g. " .. tostring(ID) .. ")")
			return
		end
		local PositionOk = (Block:GetPivot().Position - TargetCFrame.Position).Magnitude <= CONFIG.PositionTolerance
		local SizeOk = true
		if Resizeable then
			local Extents = Block:GetExtentsSize()
			SizeOk = math.abs(Extents.X - TargetSize.X) <= math.max(CONFIG.SizeTolerance, math.abs(TargetSize.X) * CONFIG.SizeToleranceRelative)
				and math.abs(Extents.Y - TargetSize.Y) <= math.max(CONFIG.SizeTolerance, math.abs(TargetSize.Y) * CONFIG.SizeToleranceRelative)
				and math.abs(Extents.Z - TargetSize.Z) <= math.max(CONFIG.SizeTolerance, math.abs(TargetSize.Z) * CONFIG.SizeToleranceRelative)
		end
		if PositionOk and SizeOk then return end
		task.wait(CONFIG.BuildPollInterval)
	end
	warnOnce("BuildNotSettled", "ModelsConverters: a block did not finish placement after " .. CONFIG.BuildWaitTimeout .. "s (e.g. " .. tostring(ID) .. ")")
end

-- Direct child BaseParts of the model, same order the game uses when resizing
local function getDirectParts(Model:Model):{BasePart}
	local Parts = {}
	for _, Child in ipairs(Model:GetChildren()) do
		if Child:IsA("BasePart") then
			Parts[#Parts+1] = Child
		end
	end
	return Parts
end

local function vecClose(A:Vector3, B:Vector3, Epsilon:number?):boolean
	local Limit = Epsilon or CONFIG.Epsilon
	if math.abs(A.X - B.X) > Limit then return false end
	if math.abs(A.Y - B.Y) > Limit then return false end
	return math.abs(A.Z - B.Z) <= Limit
end

local function cframeClose(A:CFrame, B:CFrame, Epsilon:number?):boolean
	local Limit = Epsilon or CONFIG.Epsilon
	if not vecClose(A.Position, B.Position, Limit) then return false end
	if not vecClose(A.RightVector, B.RightVector, Limit) then return false end
	if not vecClose(A.UpVector, B.UpVector, Limit) then return false end
	return vecClose(A.LookVector, B.LookVector, Limit)
end

-- Exports direct parts with pivot-relative CFrame; nil if they match the template
local function buildPartsData(Model:Model, BlockType:Model):{any}?
	if not Model or not BlockType then return nil end
	local Parts = getDirectParts(Model)
	local TemplateParts = getDirectParts(BlockType)
	if #Parts == 0 or #TemplateParts == 0 then return nil end
	local StructureOk = #Parts == #TemplateParts
	if StructureOk then
		for i = 1, #Parts do
			if Parts[i].Name ~= TemplateParts[i].Name then
				StructureOk = false
				break
			end
		end
	end
	local ModelPivot = Model:GetPivot()
	local TemplatePivot = BlockType:GetPivot()
	local SameAsTemplate = StructureOk
	local Data = {}
	for i = 1, #Parts do
		local Part = Parts[i]
		local RelCFrame = ModelPivot:Inverse() * Part.CFrame
		Data[#Data+1] = {Name = Part.Name, CFrame = RelCFrame, Size = Part.Size}
		if SameAsTemplate then
			local TemplateRel = TemplatePivot:Inverse() * TemplateParts[i].CFrame
			if not cframeClose(RelCFrame, TemplateRel) or not vecClose(Part.Size, TemplateParts[i].Size) then
				SameAsTemplate = false
			end
		end
	end
	if #Data == 0 then return nil end
	if SameAsTemplate then return nil end
	return Data
end

-- Validates imported Parts: non-empty array with Name, finite CFrame, bounded positive Size
local function isValidPartsData(Parts:any):boolean
	if typeof(Parts) ~= "table" or #Parts == 0 then return false end
	local Count = 0
	for Key in pairs(Parts) do
		if typeof(Key) ~= "number" then return false end
		Count += 1
	end
	if Count ~= #Parts then return false end
	for _, Entry in ipairs(Parts) do
		if typeof(Entry) ~= "table" then return false end
		if typeof(Entry.Name) ~= "string" or Entry.Name == "" then return false end
		if typeof(Entry.CFrame) ~= "CFrame" then return false end
		if typeof(Entry.Size) ~= "Vector3" then return false end
		local CFrameValue = Entry.CFrame
		if CFrameValue.X ~= CFrameValue.X or CFrameValue.Y ~= CFrameValue.Y
			or CFrameValue.Z ~= CFrameValue.Z then
			return false
		end
		-- Rejects CFrame with non-finite position or rotation (infinite or NaN)
		local Components = {CFrameValue:GetComponents()}
		for i = 1, #Components do
			local Value = Components[i]
			if Value ~= Value or math.abs(Value) >= math.huge then
				return false
			end
		end
		local Size = Entry.Size
		if not (Size.X > 0 and Size.Y > 0 and Size.Z > 0) then return false end
		if Size.X >= CONFIG.MaxPartSize or Size.Y >= CONFIG.MaxPartSize or Size.Z >= CONFIG.MaxPartSize then
			return false
		end
	end
	return true
end

 type ModeToDataConfigs = {
	CopyDependencies:boolean
}
 type ExtraData = {
	CantidadExported:number
}
function module.ConvertModelsToData(Models:{Model},Configs:ModeToDataConfigs):{[string]:{any},ExtraData:ExtraData}
	Configs = Configs or {}
	local Data = {}
	local ProccessedModels = {}
	local ExtraData = {}
	local DefaultConfigs = {}
	local WaitForAllObj = WaitForAll.new()

	ExtraData.CantidadExported = 0

	local function ProcessModel(Model:Model)
		local taskasync = GlobalSchedulerWaitPerWorking:AddTaskAsync(function(Funcs, ...): ...any 
			local UnitWaitObj = WaitForAllObj:AddWait()
			local UnitReleased = false
			local LinkSpawned = false

			local function ReleaseUnit()
				if UnitReleased then return end
				UnitReleased = true
				UnitWaitObj:Done()
			end

			local Results = {}
			local ok, err = pcall(function()
				if Model.Parent ~= workspace:FindFirstChild("BuildModel") then return end
				if ProccessedModels[Model] then
					Results = {table.unpack(ProccessedModels[Model])}
					return
				end

				local ID = UniqueIdCreator.GenerateID(Model.Name)
				Funcs.YieldFunction()
				local DataToSave = {}
				ProccessedModels[Model] = {ID,DataToSave}

				DataToSave.Name = Model.Name
				DataToSave.FriendlyName = Model:GetAttribute("FriendlyName")
				DataToSave.Color = Model:GetAttribute("Color")
				DataToSave.Material = Model:GetAttribute("Material")
				DataToSave.CFrame = Model:GetPivot()

				local BlockType = ModelsInformation.GetBlockType(DataToSave.Name,DataToSave.FriendlyName)
				if not BlockType then
					warnOnce("ModelBlockType:" .. tostring(DataToSave.Name) .. ":" .. tostring(DataToSave.FriendlyName),
						"ModelsConverters: block type not found while exporting: " .. tostring(DataToSave.Name))
				end
				if BlockType and ModelsInformation.IsResizeable(Model) then
					DataToSave.Size = Model:GetExtentsSize()
					if DataToSave.Size == BlockType:GetExtentsSize() then
						DataToSave.Size = nil
					end
				end
				-- Exports per-part state when it does not match the template
				if BlockType and ModelsInformation.IsResizeable(Model) then
					local partsData = buildPartsData(Model, BlockType)
					if partsData then
						DataToSave.Parts = partsData
					end
				end
				if ModelsInformation.IsLink(Model) then
					local conns = {}
					DataToSave.ConnectionsIDs = conns

					local ParentConnections = PiggyRemotesSimplificados.GetParentConnections(Model)
					local ChildConnections = PiggyRemotesSimplificados.GetChildConnections(Model)
					LinkSpawned = true
					task.spawn(function()
						local linkOk, linkErr = pcall(function()
							local ParentList = ParentConnections.Await() or {}
							local ChildList = ChildConnections.Await() or {}
							if Configs.CopyDependencies then
								for i, child in ipairs(ParentList) do
									ProcessModel(child)
								end
								for i, child in ipairs(ChildList) do
									local ChildID = ProcessModel(child)()
									if ChildID and not table.find(conns,ChildID) then
										conns[#conns+1] = ChildID
									end
								end
							else
								for i, child in ipairs(ChildList) do
									if table.find(Models,child) then
										local ChildID = ProcessModel(child)()
										if ChildID and not table.find(conns,ChildID) then
											conns[#conns+1] = ChildID
										end
									end
								end
							end
						end)
						if not linkOk then
							warnOnce("LinkError:" .. Model.Name, "ModelsConverters: failed to process links of " .. Model.Name .. ": " .. tostring(linkErr))
						end

						ExtraData.CantidadExported += 1
						if ExtraData.CantidadExported % 250 == 0 then
							Notification.Notify("Exported "..ExtraData.CantidadExported.." models",nil,nil,nil,nil,"Informative")
						end
						ReleaseUnit()
					end)
				else
					ExtraData.CantidadExported += 1
					if ExtraData.CantidadExported % 250 == 0 then
						Notification.Notify("Exported "..ExtraData.CantidadExported.." models",nil,nil,nil,nil,"Informative")
					end
					ReleaseUnit()
				end
				if ModelsInformation.IsConfigurable(Model) and BlockType then
					local FinalConfigurations = {}
					local Default = DefaultConfigs[BlockType]
					if not Default then
						if BlockType:FindFirstChild("Configuration") then
							Default = ModelsInformation.GetConfigs(BlockType) or {}
						else
							Default = {}
						end
						DefaultConfigs[BlockType] = Default
					end

					local Configurations = ModelsInformation.GetConfigs(Model) or {}
					for ConfigurationName, ConfigutionValue in pairs(Configurations) do
						local DefaultValue = Default[ConfigurationName]
						local Value = {}
						local FinalType = typeof(ConfigutionValue)
						if FinalType == "Instance" then
							Value.Value = ConfigutionValue.Name
							if DefaultValue and Value.Value == DefaultValue.Name then
								continue
							end
						else
							Value.Value = ConfigutionValue
							if DefaultValue ~= nil and Value.Value == DefaultValue then
								continue
							end
						end
						Value.Type = FinalType
						FinalConfigurations[ConfigurationName] = Value
					end

					DataToSave.Configurations = FinalConfigurations
				end

				Data[ID] = DataToSave
				Results = {ID, DataToSave}
			end)

			if not ok then
				warnOnce("ModelExportError:" .. Model.Name, "ModelsConverters: failed to export model " .. Model:GetFullName() .. ": " .. tostring(err))
				if not LinkSpawned then
					ReleaseUnit()
				end
				return
			end
			if not LinkSpawned then
				ReleaseUnit()
			end
			return table.unpack(Results)
		end)
		
		return function()
			return table.unpack(taskasync:Await().Result)
		end
	end
	
	Notification.Notify("Starting to send out requests to gather information".. "[" .. #Models .. "]",nil,1000,nil,nil,"Informative2")
	
	for i, child in ipairs(Models) do
		ProcessModel(child)
	end
	
	Notification.Notify("All requests submitted, awaiting response",nil,1000,nil,nil,"Informative2")

	GlobalSchedulerWaitPerWorking:WaitForFinish()
	GlobalSchedulerPerRemotes:WaitForFinish()
	if not WaitForAllWithTimeout(WaitForAllObj, math.max(CONFIG.WaitForAllBaseTimeout, #Models * CONFIG.WaitForAllPerItem)) then
		warnOnce("ExportTimeout", "ModelsConverters: wait timed out while exporting models; export may be incomplete")
	end
	WaitForAllObj:Destroy()

	table.clear(DefaultConfigs)
	
	Notification.Notify("All requests answered, export completed" .. "[" .. ExtraData.CantidadExported .. "]",nil,1000,nil,nil,"Informative2")

	
	return Data, ExtraData
end

 type ConvertInstancesToDataConfigs = {
	CopyInvisibleBlocks:boolean?,
}
function module.ConvertInstancesToData(Instances:{Instances},ExtraConfigs:ConvertInstancesToDataConfigs):{inst:{any}}
	ExtraConfigs = ExtraConfigs or {}
	local Data = {}
	local ProccessedModels = {}
	local ExtraData = {}
	local Hashs = {}

	ExtraData.CantidadExported = 0

	local function ProcessModel(InstanceToConvert:Instance)
		local taskasync = GlobalSchedulerWaitPerWorking:AddTaskAsync(function(Funcs, ...): ...any 
			if ProccessedModels[InstanceToConvert] then return ProccessedModels[InstanceToConvert] end
			ProccessedModels[InstanceToConvert] = true

			for i, child in ipairs(InstanceToConvert:GetChildren()) do
				ProcessModel(child)
			end
			
			if not InstanceToConvert.Parent then return end
			local Character = InstanceToConvert
			while Character do
				if Character then
					local Humanoid = Character:FindFirstChildOfClass("Humanoid")
					if Humanoid then
						return
					end
				end
				Character = Character:FindFirstAncestorWhichIsA("Model")
			end

			local DataToSave
			local Name
			local FriendlyName
			local ColorFinal
			local MaterialFinal
			local CFrameFinal
			local SizeFinal
			local Configurations

			local function PartCheck(Part:BasePart)
				if Part.Transparency >= 1 and ExtraConfigs.CopyInvisibleBlocks then
					Name = "InvisibleBlock"
					FriendlyName = nil
				elseif Part.Transparency > 0 then
					Name = "TransparentBlock"
					FriendlyName = "transparent block"
				elseif not Part.CanCollide then
					Name = "NoclipBlock"
					FriendlyName = "block"
				elseif Part.CastShadow then
					Name = "ShadowBlock"
					FriendlyName = "block"
				else
					Name = "Block"
					FriendlyName = "block"
				end
			end

			local ok, err = pcall(function()
				if InstanceToConvert:IsA("BasePart") then
					if InstanceToConvert.Transparency >= 1 and not ExtraConfigs.CopyInvisibleBlocks then
						return
					elseif InstanceToConvert.ClassName == "Part" then
						if InstanceToConvert.Shape == Enum.PartType.Block then
							PartCheck(InstanceToConvert)
						elseif InstanceToConvert.Shape == Enum.PartType.Cylinder then
							Name = "Cylinder"
							FriendlyName = "cylinder"
						elseif InstanceToConvert.Shape == Enum.PartType.Ball then
							Name = "Sphere "
							FriendlyName = "block"
						elseif InstanceToConvert.Shape == Enum.PartType.Wedge then
							Name = "Wedge"
							FriendlyName = "wedge"
						elseif InstanceToConvert.Shape == Enum.PartType.CornerWedge then
							Name = "CornerWedge"
							FriendlyName = "corner wedge"
						end

					elseif InstanceToConvert:IsA("MeshPart") then
						PartCheck(InstanceToConvert)
					elseif InstanceToConvert:IsA("UnionOperation") then
						PartCheck(InstanceToConvert)
					elseif InstanceToConvert:IsA("TrussPart") then
						PartCheck(InstanceToConvert)
					elseif InstanceToConvert:IsA("WedgePart") then
						Name = "Wedge"
						FriendlyName = "wedge"
					elseif InstanceToConvert:IsA("CornerWedgePart") then
						Name = "CornerWedge"
						FriendlyName = "corner wedge"
					elseif InstanceToConvert:IsA("SpawnLocation") then
						PartCheck(InstanceToConvert)
					end

					ColorFinal = InstanceToConvert.BrickColor
					MaterialFinal = InstanceToConvert.Material
					CFrameFinal = InstanceToConvert.CFrame
					SizeFinal = InstanceToConvert.Size
				elseif InstanceToConvert:IsA("Highlight") then
					warnOnce("HighlightOmitido", "ModelsConverters: Highlight skipped, it has no Brightness or Range")
				elseif InstanceToConvert:IsA("PointLight") or InstanceToConvert:IsA("SpotLight") then
					local Parent = InstanceToConvert.Parent
					if not Parent or not Parent:IsA("BasePart") then
						warnOnce("LightOrfana", "ModelsConverters: light without parent BasePart skipped")
						return
					end
					local Brightness = InstanceToConvert.Brightness
					local Range = InstanceToConvert.Range
					local Color = InstanceToConvert.Color
					if typeof(Brightness) ~= "number" or typeof(Range) ~= "number" or typeof(Color) ~= "Color3"
						or Brightness ~= Brightness or Range ~= Range then
						warnOnce("LightInvalida", "ModelsConverters: light with invalid parameters skipped")
						return
					end
					Name = "CustomInvisibleLightBlock"
					FriendlyName = nil
					Configurations = {
						Brightness = {Value = Brightness,Type = "number"},
						Range = {Value = Range,Type = "number"},
						R = {Value = Color.R*255,Type = "number"},
						G = {Value = Color.G*255,Type = "number"},
						B = {Value = Color.B*255,Type = "number"},
					}
					ColorFinal = Parent.BrickColor
					MaterialFinal = Parent.Material
					CFrameFinal = Parent.CFrame
				else
					warnOnce("TipoNoSoportado:" .. InstanceToConvert.ClassName,
						"ModelsConverters: unsupported instance type skipped: " .. InstanceToConvert.ClassName)
				end
			end)

			if not ok then
				warnOnce("ConvertError:" .. InstanceToConvert.ClassName,
					"ModelsConverters: error converting " .. InstanceToConvert.ClassName .. " (" .. InstanceToConvert:GetFullName() .. "): " .. tostring(err))
				Name = nil
				Configurations = nil
			end

			local RequiredOk = Name ~= nil
				and ColorFinal ~= nil
				and MaterialFinal ~= nil
				and typeof(CFrameFinal) == "CFrame"
				and (SizeFinal == nil or typeof(SizeFinal) == "Vector3")
				and (Name ~= "CustomInvisibleLightBlock" or Configurations ~= nil)

			if RequiredOk then
				local Key = BuildDataKey(InstanceToConvert.ClassName,Name,FriendlyName,ColorFinal,MaterialFinal,CFrameFinal,SizeFinal,Configurations)
				local KeyHash = Hash.FromAny(Key)
				if Hashs[KeyHash] ~= nil and Hashs[KeyHash] ~= Key then
					-- 32-bit hash collision: use the full key as fallback
					KeyHash = Key
				end
				if not Hashs[KeyHash] then
					Hashs[KeyHash] = Key
					DataToSave = {
						Name = Name,
						FriendlyName = FriendlyName,
						Color = ColorFinal,
						Material = MaterialFinal,
						CFrame = CFrameFinal,
						Size = SizeFinal,
						Configurations = Configurations,
					}
					table.insert(Data,DataToSave)
					ExtraData.CantidadExported += 1
					if ExtraData.CantidadExported % 250 == 0 then
						Notification.Notify(ExtraData.CantidadExported .. " instances converted into piggy data",nil,nil,nil,nil,"Informative")
					end
				end
			end

			ProccessedModels[InstanceToConvert] = DataToSave or true
			return DataToSave
		end)
		
		return function()
			return table.unpack(taskasync:Await().Result)
		end
	end
	
	Notification.Notify("Converting instances into piggy data".. "[" .. #Instances .. "]",nil,1000,nil,nil,"Informative2")
	
	for _, child in ipairs(Instances) do
		ProcessModel(child)
	end
	GlobalSchedulerWaitPerWorking:WaitForFinish()
	
	Notification.Notify("Instances converted into piggy data",nil,1000,nil,nil,"Informative2")

	return Data, ExtraData
end

 type ExtraConfigsConvertDataToModels = {
	GetOffsetFunc: (BoxSize:Vector3,BoxCenter:Vector3)->(Vector3)
}
function module.ConvertDataToModels(Data:{[string]:{any}},ExtraConfigs): {[string]:{any}}
	ExtraConfigs = ExtraConfigs or {}
	local Links = {}
	local AllModels = {}
	
	local localmodels = module.ConvertDataToLocalModel(Data)
	local offset: Vector3 = Vector3.zero
	GlobalSchedulerWaitPerWorking:AddTaskAsync(function(Funcs, ...): ...any 
		local ok, err = pcall(function()
			local dat = GetBoundingBox.GetBoundingBox(localmodels)
			if ExtraConfigs.GetOffsetFunc and dat then
				local OffsetResult = ExtraConfigs.GetOffsetFunc(dat.TotalSize,dat.CenterPosition)
				if typeof(OffsetResult) == "Vector3" then
					offset = OffsetResult
				end
			end
		end)
		if not ok then
			warnOnce("ImportOffsetError", "ModelsConverters: failed to compute import offset: " .. tostring(err))
		end
		for i, child in pairs(localmodels) do
			Funcs.YieldFunction()
			child:Destroy()
		end
	end):Await()
	
	--[[
	]]

	local WaitForAllObj = WaitForAll.new()
	Notification.Notify("Start sending requests to create blocks, resize and position them, and configure them",nil,1000,nil,nil,"Informative2")
	local Cantidad = 0
	local ExpectedCount = 0
	GlobalSchedulerWaitPerWorking:AddTaskAsync(function(Funcs, ...): ...any 
		for ID, DataToImport in pairs(Data) do
			Funcs.YieldFunction()	

			if typeof(DataToImport) ~= "table" then
				warnOnce("ImportEntryInvalid", "ModelsConverters: invalid import entry: " .. tostring(ID))
				continue
			end

			local BlockType = ModelsInformation.GetBlockType(DataToImport.Name,DataToImport.FriendlyName)
			if not BlockType then
				Notification.Notify("[1]:Error importing block, not block type found:".. ID,nil,nil,nil,nil,"error")
				warn("NoImported",ID,variableToString(DataToImport))
				continue
			end

			local MissingFields = {}
			if typeof(DataToImport.CFrame) ~= "CFrame" then
				table.insert(MissingFields,"CFrame")
			end
			if DataToImport.Color == nil then
				table.insert(MissingFields,"Color")
			end
			if DataToImport.Material == nil then
				table.insert(MissingFields,"Material")
			end
			if #MissingFields > 0 then
				local Reason = "missing fields: " .. table.concat(MissingFields,", ")
				Notification.Notify("[1]:Error importing block, " .. Reason .. ": " .. ID,nil,nil,nil,nil,"error")
				warn("NoImported",ID,Reason,variableToString(DataToImport))
				continue
			end

			local unitwaitobj = WaitForAllObj:AddWait()
			ExpectedCount += 1

			task.spawn(function()
				local ok, err = pcall(function()
					local TargetCFrame = DataToImport.CFrame + offset
					local partsData = DataToImport.Parts
					local useParts = ModelsInformation.IsResizeable(BlockType) and isValidPartsData(partsData)
					-- With Parts the block is built without a prior uniform scale
					local BuildSize = useParts and nil or DataToImport.Size
					local Block = PiggyRemotesSimplificados.Build(
						BlockType,
						TargetCFrame,
						DataToImport.Color,
						DataToImport.Material,
						BuildSize
					).Await()
					if not Block then
						Notification.Notify("[2]:Error importing block, not server response: ".. ID,nil,nil,nil,nil,"error")
						warn("NoImported",ID,variableToString(DataToImport))
						return
					end

					Cantidad += 1
					if Cantidad % 250 == 0 then
						Notification.Notify(Cantidad .. " block creation requests sent",nil,nil,nil,nil,"Informative")
					end

					AllModels[ID] = Block
					if not useParts then
						WaitBuildSettled(Block,TargetCFrame,DataToImport.Size,ID)
					else
						WaitBuildSettled(Block,TargetCFrame,nil,ID)
						local DirectParts = getDirectParts(Block)
						local PartsMatch = #DirectParts == #partsData
						if PartsMatch then
							for i = 1, #partsData do
								if DirectParts[i].Name ~= partsData[i].Name then
									PartsMatch = false
									break
								end
							end
						end
						if not PartsMatch then
							warnOnce("PartsMismatch:" .. tostring(ID),
								"ModelsConverters: parts do not match the template (e.g. " .. tostring(ID) .. ")")
							if DataToImport.Size then
								-- Legacy fallback: uniform scale and notify the server
								ModelsInformation.ResizeBlock(Block, DataToImport.Size)
								local FallbackOk, FallbackErr = pcall(function()
									local Info = ModelsInformation.GetBlockSizeConverted(Block)
									return PiggyRemotesSimplificados.Resize(Block, Info).Await()
								end)
								if not FallbackOk or FallbackErr == false or not Block.Parent then
									warnOnce("ResizeFallbackError:" .. tostring(ID),
										"ModelsConverters: legacy resize failed (e.g. " .. tostring(ID) .. "): " .. tostring(FallbackErr))
								end
								WaitBuildSettled(Block, TargetCFrame, DataToImport.Size, ID)
							end
						else
							local ApplyOk, ApplyErr = pcall(function()
								for i = 1, #partsData do
									DirectParts[i].Size = partsData[i].Size
									DirectParts[i].CFrame = TargetCFrame * partsData[i].CFrame
								end
								Block:PivotTo(TargetCFrame)
							end)
							if not ApplyOk then
								warnOnce("PartsApplyError:" .. tostring(ID),
									"ModelsConverters: failed to apply parts (e.g. " .. tostring(ID) .. "): " .. tostring(ApplyErr))
							else
								local PivotDelta = (Block:GetPivot().Position - TargetCFrame.Position).Magnitude
								if PivotDelta > CONFIG.PivotTolerance then
									warnOnce("PivotDrift:" .. tostring(ID),
										"ModelsConverters: pivot ended far from target (e.g. " .. tostring(ID) .. ")")
								end
								-- Confirms the real part state to the server (CommitResize)
								local ResizeOk, ResizeErr = pcall(function()
									local Info = ModelsInformation.GetBlockSizeConverted(Block)
									return PiggyRemotesSimplificados.Resize(Block, Info).Await()
								end)
								if not ResizeOk or ResizeErr == false or not Block.Parent then
									warnOnce("ResizeCommitError:" .. tostring(ID),
										"ModelsConverters: resize not confirmed (e.g. " .. tostring(ID) .. "): " .. tostring(ResizeErr))
								end
							end
						end
					end

					local ConfigurationsFolder = ModelsInformation.IsConfigurable(Block)
					if ConfigurationsFolder and DataToImport.Configurations then
						local Configurations = DataToImport.Configurations
						local FinalConfigurations = {}
						for ConfigurationName, ConfigurationData in pairs(Configurations) do
							if typeof(ConfigurationData) == "table" then
								local value
								if ConfigurationData.Type == "Instance" then
									if typeof(ConfigurationData.Value) == "string" then
										value = ConfigurationsFolder:FindFirstChild(ConfigurationData.Value,true)
									end
								else
									value = ConfigurationData.Value
								end
								if value ~= nil then
									FinalConfigurations[ConfigurationName] = value
								end
							end
						end
						ApplyBlockSettings(Block,FinalConfigurations)
					end

					if ModelsInformation.IsLink(Block) and DataToImport.ConnectionsIDs then
						Links[ID] = {
							Block = Block,
							DataToImport = DataToImport
						}
					end
				end)
				if not ok then
					warn("NoImported",ID,"Unexpected error while importing: " .. tostring(err))
				end
				unitwaitobj:Done()
			end)
		end
	end):Await()

	Notification.Notify("Waiting for a response to requests",nil,1000,nil,nil,"Informative2")
	GlobalSchedulerPerRemotes:WaitForFinish()
	if not WaitForAllWithTimeout(WaitForAllObj, math.max(CONFIG.WaitForAllBaseTimeout, ExpectedCount * CONFIG.WaitForAllPerItem)) then
		warnOnce("ImportTimeout", "ModelsConverters: wait timed out while creating blocks; import may be incomplete")
	end
	WaitForAllObj:Destroy()

	Notification.Notify("All previous requests answered, starting to send requests to set connections",nil,1000,nil,nil,"Informative2")
	GlobalSchedulerWaitPerWorking:AddTaskAsync(function(Funcs, ...): ...any 
		for LinkID, LinkData in pairs(Links) do
			Funcs.YieldFunction()
			local Block = LinkData.Block
			local DataToImport = LinkData.DataToImport
			if not Block or not Block.Parent then
				warnOnce("ConnectionBlockGone", "ModelsConverters: connections not assigned, block missing (e.g. " .. tostring(LinkID) .. ")")
				continue
			end

			local ConnectionsIDs = DataToImport.ConnectionsIDs
			local Connections = {}

			for i = 1, #ConnectionsIDs do
				local dat = Links[ConnectionsIDs[i]]
				if dat then
					local block = dat.Block
					if block then
						Connections[#Connections+1] = block
					end
				end
			end

			local ok, err = pcall(function()
				local Result = PiggyRemotesSimplificados.SetConnections(Block,Connections).Await()
				if Result == nil then
					warnOnce("ConnectionNotConfirmed", "ModelsConverters: server did not confirm connections for a block (e.g. " .. tostring(LinkID) .. ")")
				end
			end)
			if not ok then
				warnOnce("ConnectionError", "ModelsConverters: error assigning connections (e.g. " .. tostring(LinkID) .. "): " .. tostring(err))
			end
			Funcs.YieldFunction()
		end
	end):Await()
	Notification.Notify("All requests to assign connections have been submitted",nil,1000,nil,nil,"Informative2")
	
	GlobalSchedulerPerRemotes:WaitForFinish()

	Notification.Notify("All requests have been answered, import complete",nil,1000,nil,nil,"Informative2")
	
	return AllModels
end

function module.ConvertDataToLocalModel(Data:{[string]:{any}}): {[string]:{any}}
	local AllModels = {}	
	--[[
	]]

	Notification.Notify("Start sending requests to create blocks, resize and position them, and configure them",nil,1000,nil,nil,"Informative2")
	local Cantidad = 0
	GlobalSchedulerWaitPerWorking:AddTaskAsync(function(Funcs, ...): ...any 
		for ID, DataToImport in pairs(Data) do
			
			Funcs.YieldFunction()

			if typeof(DataToImport) ~= "table" then continue end
			if DataToImport.CFrame == nil or DataToImport.Color == nil or DataToImport.Material == nil then continue end

			local Name = DataToImport.Name
			local FriendlyName = DataToImport.FriendlyName

			local BlockType = ModelsInformation.GetBlockType(Name,FriendlyName)
			if not BlockType then continue end

			local Block = BlockType:Clone()

			Block:PivotTo(DataToImport.CFrame)
			local partsData = DataToImport.Parts
			local useParts = ModelsInformation.IsResizeable(BlockType) and isValidPartsData(partsData)
			local PartsApplied = false
			if useParts then
				local DirectParts = getDirectParts(Block)
				local PartsMatch = #DirectParts == #partsData
				if PartsMatch then
					for i = 1, #partsData do
						if DirectParts[i].Name ~= partsData[i].Name then
							PartsMatch = false
							break
						end
					end
				end
				if PartsMatch then
					-- Local copy of per-part state, without uniform scale
					local ApplyOk, ApplyErr = pcall(function()
						for i = 1, #partsData do
							DirectParts[i].Size = partsData[i].Size
							DirectParts[i].CFrame = DataToImport.CFrame * partsData[i].CFrame
						end
						Block:PivotTo(DataToImport.CFrame)
					end)
					PartsApplied = ApplyOk
					if not ApplyOk then
						warnOnce("PartsLocalApplyError:" .. tostring(ID),
							"ModelsConverters: failed to apply local parts (e.g. " .. tostring(ID) .. "): " .. tostring(ApplyErr))
					end
				end
			end
			if not PartsApplied then
				ModelsInformation.ResizeBlock(Block,DataToImport.Size)
			end
			ModelsInformation.SetColorBlock(Block,DataToImport.Color)
			ModelsInformation.SetMaterialBlock(Block,DataToImport.Material)

			AllModels[ID] = Block
		end
	end):Await()
	
	return AllModels
end

function module.ConvertDataToInstances(Data:{[string]:{any}}): {[string]:{Instance}}
	local AllModels = {}	
	
	local function ConfigurePart(part:Part)
		part.Anchored = true
		part.CanCollide = true
		part.CanQuery = true
		part.CanTouch = true
		part.Transparency = 0
		part.CastShadow = false
		part.Shape = Enum.PartType.Block
	end
	
	local types = {
		InvisibleBlock = function(data)
			local ins = Instance.new("Part")
			ConfigurePart(ins)
			ins.Transparency = 1
			
			return ins
		end,
		TransparentBlock = function(data)
			local ins = Instance.new("Part")
			ConfigurePart(ins)
			ins.Transparency = 0.5
			
			return ins
		end,
		ShadowBlock = function(data)
			local ins = Instance.new("Part")
			ConfigurePart(ins)
			ins.CastShadow = true
			
			return ins
		end,
		Block = function(data)
			local ins = Instance.new("Part")
			ConfigurePart(ins)
			
			return ins
		end,
		NoclipBlock = function(data)
			local ins = Instance.new("Part")
			ConfigurePart(ins)
			ins.CanCollide = false
			
			return ins
		end,
		Cylinder = function(data)
			local ins = Instance.new("Part")
			ConfigurePart(ins)
			ins.Shape = Enum.PartType.Cylinder
			
			return ins
		end,
		["Sphere "] = function(data)
			local ins = Instance.new("Part")
			ConfigurePart(ins)
			ins.Shape = Enum.PartType.Ball
			
			return ins
		end,
		Wedge = function(data)
			local ins = Instance.new("Part")
			ConfigurePart(ins)
			ins.Shape = Enum.PartType.Wedge
			
			return ins
		end,
		CornerWedge = function(data)
			local ins = Instance.new("Part")
			ConfigurePart(ins)
			ins.Shape = Enum.PartType.CornerWedge
			
			return ins
		end,
		CustomInvisibleLightBlock = function(data)
			local ins = Instance.new("Part")
			ConfigurePart(ins)
			ins.Transparency = 1
			ins.Size = Vector3.one
			ins.CanCollide = false
			local light = Instance.new("PointLight")
			light.Parent = ins
			local configs = data.Configurations
			light.Brightness = configs.Brightness and configs.Brightness.Value or 1
			light.Range = configs.Range and configs.Range.Value or 16
			light.Color = configs.R and Color3.fromRGB(configs.R.Value,configs.G.Value,configs.B.Value) or Color3.fromRGB(255,255,255)
			
			return ins
		end,
	}	
	
	GlobalSchedulerWaitPerWorking:AddTaskAsync(function(Funcs, ...): ...any 
		for ID,DataToImport in Data do
			Funcs.YieldFunction()
			local ins = types[DataToImport.Name] :: Part
			if ins then
				ins = ins(DataToImport)
			else
				warn("block type not found: " .. DataToImport.Name)
				continue
			end
			ins.CFrame = DataToImport.CFrame or CFrame.new()
			ins.Size = DataToImport.Size or Vector3.one * 4.5
			ins.Name = ID
			ins.BrickColor = DataToImport.Color or BrickColor.Red()
			ins.Material = DataToImport.Material or Enum.Material.SmoothPlastic
			AllModels[ID] = ins
			
		end	
	end):Await()

	return AllModels
end

return module

end
packed__.modules[250] = function(...)
local script = packed__.instances[250]
local module = {}

function module.ToGrid(Number:number,Grid:number)
	if Grid <= 0 then
		Grid = 0.0001
	end
	return math.floor(Number/Grid)*Grid
end

return module

end
packed__.modules[251] = function(...)
local script = packed__.instances[251]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WaitPerWorking = require(packed__.instances[324])
local waitobj = WaitPerWorking.new(0.01)

--retorna la posicion y size, de la seleccion actual
function module.GetBoundingBox(Models:Model | BasePart): {CenterPosition:Vector3,TotalSize:Vector3}
	local min = Vector3.new(math.huge, math.huge, math.huge)
	local max = Vector3.new(-math.huge, -math.huge, -math.huge)

	waitobj:SetLastYield()
	for _, child in pairs(Models) do
		waitobj:Step()
		
		local cf, size 
		if child:IsA("Model") then
			cf, size = child:GetBoundingBox()
		else
			cf, size = child.CFrame, child.Size
		end

		local half = size / 2

		-- 8 esquinas del bounding box
		local corners = {
			cf * Vector3.new( half.X,  half.Y,  half.Z),
			cf * Vector3.new(-half.X,  half.Y,  half.Z),
			cf * Vector3.new( half.X, -half.Y,  half.Z),
			cf * Vector3.new(-half.X, -half.Y,  half.Z),
			cf * Vector3.new( half.X,  half.Y, -half.Z),
			cf * Vector3.new(-half.X,  half.Y, -half.Z),
			cf * Vector3.new( half.X, -half.Y, -half.Z),
			cf * Vector3.new(-half.X, -half.Y, -half.Z),
		}

		for _, corner in ipairs(corners) do
			min = Vector3.new(
				math.min(min.X, corner.X),
				math.min(min.Y, corner.Y),
				math.min(min.Z, corner.Z)
			)

			max = Vector3.new(
				math.max(max.X, corner.X),
				math.max(max.Y, corner.Y),
				math.max(max.Z, corner.Z)
			)
		end
	end

	--pos,size
	return {
		CenterPosition = (min + max) / 2,
		TotalSize = max-min
	}
end

return module

end
packed__.modules[252] = function(...)
local script = packed__.instances[252]



local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AllDataShared = require(packed__.instances[222])
local Janitor = require(packed__.instances[223])
local globalJanitor = AllDataShared.GlobalJanitor
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Bindables = require(packed__.instances[308])
local Device = require(packed__.instances[256])
local CreateApplicationUI = require(packed__.instances[4])
local DataSaver = require(packed__.instances[63])

local ConfigurationsBuilder = require(packed__.instances[257])
local camerasettings = DataSaver.GetFunctionsWithID("camerasettings",{
	CameraSpeed = 1,
	CameraSensibilidad = 1,
	CameraFOV = 70,
})
local CameraDataTable = camerasettings.Get()

local mouse = AllDataShared.Mouse

local Camera = AllDataShared.Camera
local Player = AllDataShared.Player
local DefaultFieldOfView = Camera.FieldOfView
local DefaultCameraType = Camera.CameraType
local DefaultCameraSubject = Camera.CameraSubject


local CameraConfigurationsApp = CreateApplicationUI.new({
	Title = "Camera Configurations",
	Icon = 9266631404,
})
local ConfigurationsUI = script.Configurations
do
	local AnteriorSize = CameraConfigurationsApp.UI.Size
	local StateMinimize = false
	local ConnMinimizeButton = CameraConfigurationsApp:AddTopbarButton({
		Icon = CreateApplicationUI.Images.Minimize,
		ExtraText = "Minimize UI"
	})
	CameraConfigurationsApp.Janitor:AddConnection(ConnMinimizeButton.Button.Activated:Connect(function()
		StateMinimize = not StateMinimize
		if StateMinimize then
			AnteriorSize = CameraConfigurationsApp.UI.Size
			CameraConfigurationsApp.UI.Size = UDim2.new(CameraConfigurationsApp.UI.Size.X.Scale, CameraConfigurationsApp.UI.Size.X.Offset, 0, 35)
			CameraConfigurationsApp.UI.Frame.TabsFrame.Visible = false
		else
			CameraConfigurationsApp.UI.Size = AnteriorSize
			CameraConfigurationsApp.UI.Frame.TabsFrame.Visible = true
		end
	end),nil,{Destruir = true})

	local ConfigurationsTab = CameraConfigurationsApp:AddTab({
		TabName = "",
	})

	CameraConfigurationsApp.UI.Size = UDim2.new(0, 250,0, 250)
	CameraConfigurationsApp.UI.Position = UDim2.new(1,-10,0,10)
	CameraConfigurationsApp.UI.AnchorPoint = Vector2.new(1,0)

	CameraConfigurationsApp.UI.Visible = false

	CameraConfigurationsApp:SavePosition("CameraConfigurationsApp")
	
	ConfigurationsTab:PutUI(ConfigurationsUI)
end

local TempJanitor = Janitor.new()
globalJanitor:AddJanitor(TempJanitor,nil,{Destruir = true,DestruirTarget = true})
TempJanitor:AddTask(function()
	module.SetFreeCameraState(false)
end,nil,{Destruir = true})

CameraDataTable.CameraSpeed = 1
local ActualKeyCode = {}

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local moveVector = Vector3.zero

local CameraMovementBlocked = false
function module.SetCameraMovementBlocked(State)
	CameraMovementBlocked = State
end

local StateFreeCamera = false
function module.SetFreeCameraState(State:boolean)
	StateFreeCamera = State
	TempJanitor:Cleanup()
	if CameraConfigurationsApp and CameraConfigurationsApp.UI then
		CameraConfigurationsApp.UI.Visible = State
	end
	if State then
		local RotatingCamera = false
		local x,y,z = Camera.CFrame:ToOrientation()
		local yaw = math.deg(y)
		local pitch = math.deg(x)
		local CameraPosition = Camera.CFrame.Position
		local sensitivity = UserGameSettings.MouseSensitivity
		local MovimientoY = 0
		local LentitudEnabled = false

		TempJanitor:AddConnection(
			UserGameSettings:GetPropertyChangedSignal("MouseSensitivity"):Connect(function()
				sensitivity = UserGameSettings.MouseSensitivity
			end),nil,{}
		)
		
		local Character = AllDataShared.GetCharacter()
		if Character then
			local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
			HumanoidRootPart.Anchored = true
			TempJanitor:AddTask(function()
				HumanoidRootPart.Anchored = false
			end,nil,{})
			TempJanitor:AddConnection(
				Player.CharacterAdded:Connect(function(Character)
					Camera.CameraSubject = nil
				end),nil,{}
			)		
		end

		DefaultFieldOfView = Camera.FieldOfView
		DefaultCameraType = Camera.CameraType
		DefaultCameraSubject = Camera.CameraSubject
		Camera.FieldOfView = CameraDataTable.CameraFOV
		Camera.CameraType = Enum.CameraType.Scriptable
		Camera.CameraSubject = nil

		local AConfig = ConfigurationsBuilder.GetButton(nil,"Up")
		AConfig.Instance.Parent = ConfigurationsUI
		TempJanitor:AddInstance(AConfig.Instance,nil,{})
		TempJanitor:AddJanitor(AConfig.Janitor,nil,{DestruirTarget = true})
		AConfig.Janitor:AddConnection(AConfig.ClickStart.Event:Connect(function()
			MovimientoY += 1
		end),nil,{Destruir = true})
		AConfig.Janitor:AddConnection(AConfig.ClickRecordar.Event:Connect(function()
			MovimientoY -= 1
		end),nil,{Destruir = true})

		local AConfig = ConfigurationsBuilder.GetButton(nil,"Down")
		AConfig.Instance.Parent = ConfigurationsUI
		TempJanitor:AddInstance(AConfig.Instance,nil,{})
		TempJanitor:AddJanitor(AConfig.Janitor,nil,{DestruirTarget = true})
		AConfig.Janitor:AddConnection(AConfig.ClickStart.Event:Connect(function()
			MovimientoY -= 1
		end),nil,{Destruir = true})
		AConfig.Janitor:AddConnection(AConfig.ClickRecordar.Event:Connect(function()
			MovimientoY += 1
		end),nil,{Destruir = true})

		local AConfig = ConfigurationsBuilder.GetTextBoxNumerico(nil,"Camera Sensibility")
		AConfig.Instance.Parent = ConfigurationsUI
		TempJanitor:AddInstance(AConfig.Instance,nil,{})
		TempJanitor:AddJanitor(AConfig.Janitor,nil,{DestruirTarget = true})
		AConfig.SetNumber(CameraDataTable.CameraSensibilidad)
		AConfig.UpdateTextBox()
		AConfig.Janitor:AddConnection(AConfig.OnFocusLost.Event:Connect(function(Number)
			camerasettings.Update(function(old)
				old.CameraSensibilidad = Number
				return old
			end)
		end),nil,{Destruir = true})

		local AConfig = ConfigurationsBuilder.GetTextBoxNumerico(nil,"Camera Speed")
		AConfig.Instance.Parent = ConfigurationsUI
		TempJanitor:AddInstance(AConfig.Instance,nil,{})
		TempJanitor:AddJanitor(AConfig.Janitor,nil,{DestruirTarget = true})
		AConfig.SetNumber(CameraDataTable.CameraSpeed)
		AConfig.UpdateTextBox()
		AConfig.Janitor:AddConnection(AConfig.OnFocusLost.Event:Connect(function(Number)
			camerasettings.Update(function(old)
				old.CameraSpeed = Number
				return old
			end)
		end),nil,{Destruir = true})

		local AConfig = ConfigurationsBuilder.GetTextBoxNumerico(nil,"Camera Fov")
		AConfig.Instance.Parent = ConfigurationsUI
		TempJanitor:AddInstance(AConfig.Instance,nil,{})
		TempJanitor:AddJanitor(AConfig.Janitor,nil,{DestruirTarget = true})
		AConfig.SetNumber(CameraDataTable.CameraFOV)
		AConfig.UpdateTextBox()
		AConfig.Janitor:AddConnection(AConfig.OnFocusLost.Event:Connect(function(Number)
			camerasettings.Update(function(old)
				old.CameraFOV = Number
				Camera.FieldOfView = Number
				return old
			end)
		end),nil,{Destruir = true})

		local AConfig = ConfigurationsBuilder.GetButton(nil,"Deactivate")
		AConfig.Instance.Parent = ConfigurationsUI
		TempJanitor:AddInstance(AConfig.Instance,nil,{})
		TempJanitor:AddJanitor(AConfig.Janitor,nil,{DestruirTarget = true})
		AConfig.Janitor:AddConnection(AConfig.Clicked.Event:Connect(function()
			module.SetFreeCameraState(false)
		end),nil,{Destruir = true})

		Camera.CameraSubject = nil
		TempJanitor:AddConnection(
			UserInputService.InputChanged:Connect(function(input)
				if CameraMovementBlocked then return end
				if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and RotatingCamera then
					yaw -= (input.Delta.X) * sensitivity * CameraDataTable.CameraSensibilidad
					pitch -= (input.Delta.Y) * sensitivity * CameraDataTable.CameraSensibilidad

					-- Limitar visión vertical
					pitch = math.clamp(pitch, -89, 89)
				elseif input.UserInputType == Enum.UserInputType.MouseWheel then
					CameraDataTable.CameraSpeed = math.max(CameraDataTable.CameraSpeed + (CameraDataTable.CameraSpeed*0.05) * input.Position.Z, 0.01)
				end
			end),nil,{}
		)

		local pressed = {}
		local EndedConn
		TempJanitor:AddConnection(
			UserInputService.InputBegan:Connect(function(input,gameprocs)
				if CameraMovementBlocked then return end
				if Device.IsMobile() then
					if input.UserInputType == Enum.UserInputType.Touch and not gameprocs then
						if input.Position.X < mouse.ViewSizeX/2 then return end
						RotatingCamera = true
					end
				else
					if input.UserInputType == Enum.UserInputType.MouseButton2 and not gameprocs then
						RotatingCamera = true

						UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
					else
						if input.KeyCode == Enum.KeyCode.E then
							MovimientoY += 1
						elseif input.KeyCode == Enum.KeyCode.Q then
							MovimientoY -= 1
						elseif input.KeyCode == Enum.KeyCode.LeftShift then
							LentitudEnabled = true
						end
						pressed[input.KeyCode] = true
					end
				end
			end),nil,{}
		)
		TempJanitor:AddConnection(
			UserInputService.InputEnded:Connect(function(input,gameprocs)
				if Device.IsMobile() then
					if input.UserInputType == Enum.UserInputType.Touch and not gameprocs then
						RotatingCamera = false
					end
				else
					if input.UserInputType == Enum.UserInputType.MouseButton2 and not gameprocs then
						RotatingCamera = false

						UserInputService.MouseBehavior = Enum.MouseBehavior.Default
					else
						if not pressed[input.KeyCode] then return end
						if input.KeyCode == Enum.KeyCode.E then
							MovimientoY += -1
						elseif input.KeyCode == Enum.KeyCode.Q then
							MovimientoY -= -1
						elseif input.KeyCode == Enum.KeyCode.LeftShift then
							LentitudEnabled = false
						end
						pressed[input.KeyCode] = true
					end
				end
			end),nil,{}
		)
		
		TempJanitor:AddConnection(
			RunService.RenderStepped:Connect(function(DeltaTime)
				if CameraMovementBlocked then return end
				
				local Multiplier = CameraDataTable.CameraSpeed * DeltaTime * 60
				if LentitudEnabled then
					Multiplier *= 0.1
				end
				local player = game.Players.LocalPlayer
				local UIS = game:GetService("UserInputService")
				
				local Character = player.Character
				if not Character then return end
				local Humanoid = Character:FindFirstChildOfClass("Humanoid")
				if not Humanoid then return end
				local moveVector = Humanoid.MoveDirection

				local VectorDePosicionamiento = Vector3.new(
					math.clamp(moveVector.X,-1,1),
					math.clamp(MovimientoY,-1,1),
					math.clamp(moveVector.Z,-1,1)
				)
				CameraPosition = CameraPosition + (VectorDePosicionamiento * Multiplier)
				Camera.CFrame = CFrame.new(CameraPosition) * CFrame.fromOrientation(
					math.rad(pitch),
					math.rad(yaw),
					0
				)
					
			end),nil,{}
		)
		TempJanitor:AddTask(
			function()
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
				UserInputService.MouseIconEnabled = true
			end,nil,{}
		)
		TempJanitor:AddTask(function()
			table.clear(ActualKeyCode)
		end,nil,{})
	else
		local Humanoid = AllDataShared.GetHumanoid()
		Camera.CameraType = DefaultCameraType
		Camera.CameraSubject = DefaultCameraSubject or Humanoid
		Camera.FieldOfView = DefaultFieldOfView
	end
end

function module.GetState()
	return StateFreeCamera
end

return module
end
packed__.modules[255] = function(...)
local script = packed__.instances[255]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPlayer = game:GetService("StarterPlayer")
local PiggyInformation = require(packed__.instances[248])
local AllDataShared = require(packed__.instances[222])
local Notification = require(packed__.instances[228])

local AllDataShared = require(packed__.instances[222])
local GlobalSchedulerPerRemotes = AllDataShared.GlobalSchedulerPerRemotes

local Player = AllDataShared.Player

--basic build functions
local Functions = {}

local Folder = ReplicatedStorage:FindFirstChild("Functions")
if not Folder then
	return Functions
end

local BuildRemote = Folder:FindFirstChild("PlaceBlock")
local DestroyRemote = Folder:FindFirstChild("DestroyBlock")
local ResizeRemote = Folder:FindFirstChild("CommitResize")
local MoveRemote = Folder:FindFirstChild("CommitMove")
local FillRemote = Folder:FindFirstChild("FillBlock")
local UpdateBlockSettings = Folder:FindFirstChild("UpdateBlockSettings")
local UpdateBlockLink = Folder:FindFirstChild("UpdateBlockLink")
local GetParentLinks = Folder:FindFirstChild("GetParentLinks")
local GetChildLinks = Folder:FindFirstChild("GetChildLinks")
local Kick = Folder:FindFirstChild("Kick")
local ModelsInformation = require(packed__.instances[306])
local Future = require(packed__.instances[331])

 type Promise = {
	Await: ()->(any)
}

function Functions.WaitForAll()
	GlobalSchedulerPerRemotes:WaitForFinish()
end

function Functions.CancelBuildPetitions()
	GlobalSchedulerPerRemotes:Cancel("BuildPetition")
end

function Functions.CancelConfigurePetitions()
	GlobalSchedulerPerRemotes:Cancel("ConfigPetition")
end

function Functions.CancelConnectionsPetitions()
	GlobalSchedulerPerRemotes:Cancel("ConnectionPetition")
end

function Functions.Build(
	block:Model,
	Position:CFrame,
	Color:BrickColor,
	Material:Enum.Material,
	Size:Vector3
):Promise
	assert(block, "No block")
	assert(Position, "No Position")
	assert(Color, "No Color")
	assert(Material, "No Material")

	local blocksize = block:GetExtentsSize()
	local randomCFrame = ModelsInformation.GetRandomCFrame()
	while ModelsInformation.SpaceIsOccupied(randomCFrame,blocksize) do
		randomCFrame = ModelsInformation.GetRandomCFrame()
	end
	local promise = GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
		
		local FinalBlock = BuildRemote:InvokeServer(
			block,
			randomCFrame,
			Color,
			Material
		)
				
		if FinalBlock then
			task.spawn(function()
				Functions.Move(FinalBlock,Position).Await()
				if Size and ModelsInformation.IsResizeable(FinalBlock) then
					ModelsInformation.ResizeBlock(FinalBlock,Size)
					Functions.Resize(FinalBlock,ModelsInformation.GetBlockSizeConverted(FinalBlock))
				end
			end)
		end

		
		return FinalBlock
	end,{ID = "BuildPetition"})
	
	local conn = {}
	
	function conn.Await()
		local data = promise:Await()
		if data.Success then
			return table.unpack(data.Result)
		end
	end
	
	return conn
	
end

function Functions.Fill(
	block:Model,
	Color:BrickColor,
	Material:Enum.Material
):Promise		
	assert(block, "No block")
	assert(Color, "No Color")
	assert(Material, "No Material")

	local promise = GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
		if not block or not block.Parent then return end
		return FillRemote:InvokeServer(
			block,
			Color,
			Material
		)
	end,{ID = "BuildPetition"})
	
	local conn = {}
	
	function conn.Await()
		local data = promise:Await()
		if data.Success then
			return table.unpack(data.Result)
		end
	end
	
	return conn
end

function Functions.Destroy(
	block:Model
):Promise
	assert(block, "No block")

	local promise = GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
		if not block or not block.Parent then return end
		return DestroyRemote:InvokeServer(
			block
		)
	end,{ID = "BuildPetition"})

	local conn = {}

	function conn.Await()
		local data = promise:Await()
		if data.Success then
			return table.unpack(data.Result)
		end
	end

	return conn
end

--retorna oooleano
function Functions.Resize(
	block:Model,
	ResizeInformation:{
		Child:Instance,
		ChildCframe:CFrame,
		ChidlSize:Vector3,
	}
):Promise
	assert(block, "No block")
	assert(ResizeInformation, "No ResizeInformation")
	
	local promise = GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
		if not block or not block.Parent then return end
		return ResizeRemote:InvokeServer(
			block,
			ResizeInformation
		)
	end,{ID = "BuildPetition"})
	
	local conn = {}
	
	function conn.Await()
		local data = promise:Await()
		if data.Success then
			return table.unpack(data.Result)
		end
	end
	
	return conn

end

function Functions.Move(
	block:Model,
	Position:CFrame
):Promise
	assert(block,"No block")
	assert(Position,"No Position")
	local promise = GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
		if not block or not block.Parent then return end
		return MoveRemote:InvokeServer(
			block,
			Position
		)
	end,{ID = "BuildPetition"})

	
	local conn = {}
	
	function conn.Await()
		local data = promise:Await()
		if data.Success then
			return table.unpack(data.Result)
		end
	end
	
	return conn
end

function Functions.SetSettings(
	block:Model,
	TableOfConfigurations:{
		[string]:any
	}
):Promise
	assert(block,"No block")
	
	local promise = Future.new(function(resolve: (any) -> (), reject: (any) -> ()) 
		while true do
			GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
				if not block or not block.Parent then return end
				return UpdateBlockSettings:InvokeServer(block,TableOfConfigurations)
			end,{ID = "ConfigPetition"}):Await()
			if not block or not block.Parent then break end
			local configs = ModelsInformation.GetConfigs(block)
			local IsEqual = true
			for i, child in pairs(TableOfConfigurations) do
				if configs[i] ~= child then
					IsEqual = false
					break
				end
			end
			if IsEqual then
				break
			end
			task.wait(5)
		end
	end)
	
	
	local conn = {}
	
	function conn.Await()
		local data = promise:Await()
		if data.Success then
			return table.unpack(data.Result)
		end
	end
	
	return conn
end

function Functions.SetConnections(
	block:Model,
	TableOfConnections:{
		[number]:Model
	}
):Promise
	assert(block,"No block")
	local promise = GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
		if not block or not block.Parent then return end
		return UpdateBlockLink:InvokeServer(block,TableOfConnections)
	end,{ID = "ConnectionPetition"})
	
	local conn = {}
	
	function conn.Await()
		local data = promise:Await()
		if data.Success then
			return table.unpack(data.Result)
		end
	end
	
	return conn
	
end

function Functions.GetParentConnections(
	block:Model
):Promise
	assert(block,"No block")
	local promise = GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
		if not block or not block.Parent then return end
		return GetParentLinks:InvokeServer(block)
	end,{ID = "ConnectionPetition"})
	
	local conn = {}
	
	function conn.Await()
		local data = promise:Await()
		if data.Success then
			return table.unpack(data.Result)
		end
	end
	
	return conn
end

function Functions.GetChildConnections(
	block:Model
):Promise
	assert(block,"No block")
	local promise = GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
		if not block or not block.Parent then return end
		return GetChildLinks:InvokeServer(block)
	end,{ID = "ConnectionPetition"})
	
	local conn = {}
	
	function conn.Await()
		local data = promise:Await()
		if data.Success then
			return table.unpack(data.Result)
		end
	end
	
	return conn
end

function Functions.KickPlayer(
	PlayerToKick:Player
):Promise
	if not PiggyInformation.ThisPlayerIsOwner(Player) then return end
	assert(PlayerToKick,"No Player")
	
	local promise = GlobalSchedulerPerRemotes:AddTaskAsync(function(Funcs, ...): ...any 
		return Kick:InvokeServer(PlayerToKick.Name)
	end)
	
	local conn = {}
	
	function conn.Await()
		local data = promise:Await()
		if data.Success then
			return table.unpack(data.Result)
		end
	end
	
	return conn
end

return Functions
end
packed__.modules[256] = function(...)
local script = packed__.instances[256]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[223])
local UserInputService = game:GetService("UserInputService")
local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor
local PlayerCamera = AllDataShared.Camera

function module.IsMobile ()
	return not module.IsPC() and UserInputService.TouchEnabled
end

function module.IsPC ()
	return UserInputService.KeyboardEnabled and UserInputService.MouseEnabled
end

function module.IsConsole ()
	return not module.IsPC() and not module.IsMobile() and UserInputService.GamepadEnabled
end

function module.IsVR ()
	return not module.IsPC() and not module.IsMobile() and not module.IsConsole() and UserInputService.VREnabled
end

function module.GetTouchUI(): ScreenGui?
	if module.IsMobile() then
		return AllDataShared.PlayerGui:WaitForChild("TouchGui",1)
	end
end

local tempjanitor = Janitor.new()
GlobalJanitor:AddJanitor(tempjanitor,nil,{Destruir = true, DestruirTarget = true})
function module.CanDrag(state)
	tempjanitor:Cleanup()
	if not state then
		PlayerCamera.CameraType = Enum.CameraType.Scriptable
		tempjanitor:AddTask(function()
			PlayerCamera.CameraType = Enum.CameraType.Custom
		end,nil,{})
	else
		PlayerCamera.CameraType = Enum.CameraType.Custom
	end
end

return module

end
packed__.modules[257] = function(...)
local script = packed__.instances[257]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[223])
local Bindables = require(packed__.instances[308])
local TweenService = game:GetService("TweenService")
local UIFuncs = require(packed__.instances[216])
local AllDataShared = require(packed__.instances[222])
local globalJanitor = AllDataShared.GlobalJanitor
local UserInputService = game:GetService("UserInputService")

local GetExampleFunc = require(packed__.instances[221])

local function GetBindableEvent(Janitor:Janitor.JanitorObj)
	local bindable = Bindables.GetBindableEvent()
	Janitor:AddInstance(bindable,nil,{Destruir = true})
	return bindable
end

local function GetUI(UI,Example,ThisJanitor:Janitor.JanitorObj)
	if not UI then
		UI = Example:Clone()
	end
	ThisJanitor:LinkToInstance(UI,nil,{Destruir = true})
	return UI
end

local ExampleToggle = GetExampleFunc(script.Toggle)
function module.GetToggle(UI:GuiObject?,Name,Description)
	local ThisJanitor = Janitor.new()
	local Clone = GetUI(UI,ExampleToggle,ThisJanitor)

	UIFuncs.SetExtraInformationMessage(Clone,Description)
	local TextLabel = Clone:FindFirstChild("Information",true)
	TextLabel.Text = Name
	
	local Conn = {}
	
	Conn.Instance = Clone
	Conn.Janitor = ThisJanitor
	Conn.OnChanged = GetBindableEvent(ThisJanitor)
	
	local Frame = Clone:FindFirstChild("ToggleCirculo",true)
	local InfoTween = TweenInfo.new(0.1,Enum.EasingStyle.Cubic,Enum.EasingDirection.InOut)
	
	ThisJanitor:AddConnection(
		Conn.OnChanged.Event:Connect(function(NewValue)
			if NewValue then
				
				local Animation = TweenService:Create(
					Frame,
					InfoTween,
					{
						AnchorPoint = Vector2.new(1,0.5),
						Position = UDim2.new(1,0,0.5,0)
					}
				)
				Animation:Play()
				
			else

				local Animation = TweenService:Create(
					Frame,
					InfoTween,
					{
						AnchorPoint = Vector2.new(0,0.5),
						Position = UDim2.new(0,0,0.5,0)
					}
				)
				Animation:Play()
				
			end
		end),nil,{Destruir = true}
	)

	local ActualState
	function Conn.SetState(NewValue)
		ActualState = NewValue
		Conn.OnChanged:Fire(ActualState)
	end

	function Conn.GetState()
		return ActualState
	end

	ThisJanitor:AddConnection(
		Clone:FindFirstChild("ToggleButton",true).MouseButton1Up:Connect(function()
			Conn.SetState(not ActualState)
		end),nil,{Destruir = true}
	)
	
	return Conn
end

local ExampleTextLabel = GetExampleFunc(script.TextLabel)
function module.GetTextLabel(UI:GuiObject?,Name,Description)
	local ThisJanitor = Janitor.new()
	local Clone = GetUI(UI,ExampleTextLabel,ThisJanitor)

	UIFuncs.SetExtraInformationMessage(Clone,Description)
	local TextLabel = Clone:FindFirstChild("Information",true)
	TextLabel.Text = Name
	
	local Conn = {}
	
	Conn.Instance = Clone
	Conn.Janitor = ThisJanitor
	Conn.OnChanged = GetBindableEvent(ThisJanitor)
		
	local ActualText

	function Conn.GetText()
		return ActualText
	end

	function Conn.SetText(NewText)
		ActualText = NewText
		Conn.OnChanged:Fire(ActualText)
		TextLabel.Text = tostring(ActualText)
	end
	
	return Conn
end

local ExampleButton = GetExampleFunc(script.Button)
function module.GetButton(UI:GuiObject?,Name,Description)
	local ThisJanitor = Janitor.new()
	local Clone = GetUI(UI,ExampleButton,ThisJanitor)

	UIFuncs.SetExtraInformationMessage(Clone,Description)

	local TextLabel = Clone:FindFirstChild("Information",true)
	TextLabel.Text = Name
	
	local Conn = {}
	
	Conn.Instance = Clone
	Conn.Janitor = ThisJanitor
	Conn.Clicked = GetBindableEvent(ThisJanitor)
	Conn.ClickStart = GetBindableEvent(ThisJanitor)
	Conn.ClickRecordar = GetBindableEvent(ThisJanitor)
		
	local ActualNumber

	function Conn.SetText(Text)
		TextLabel.Text = Text
	end
	
	function Conn.StartClick()
		Conn.ClickStart:Fire()
	end
	
	function Conn.Click()
		Conn.Clicked:Fire()
	end
	
	function Conn.RecordarClick()
		Conn.ClickRecordar:Fire()
	end
	
	local clicked = false
	ThisJanitor:AddConnection(
		Clone.MouseButton1Down:Connect(function()
			clicked = true
			Conn.StartClick()
		end),nil,{Destruir = true}
	)
	
	ThisJanitor:AddConnection(
		Clone.MouseButton1Up:Connect(function(input)
			Conn.Click()
		end),nil,{Destruir = true}
	)
	
	ThisJanitor:AddConnection(
		UserInputService.InputEnded:Connect(function(input)
			if clicked and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
				clicked = false
				Conn.RecordarClick()
			end
		end),nil,{Destruir = true}
	)
	
	return Conn
end

local ExampleTextBoxNumerico = GetExampleFunc(script.TextBoxNumerico)
function module.GetTextBoxNumerico(UI:GuiObject?,Name,Description)
	local ThisJanitor = Janitor.new()
	local Clone = GetUI(UI,ExampleTextBoxNumerico,ThisJanitor)

	UIFuncs.SetExtraInformationMessage(Clone,Description)
	local TextLabel = Clone:FindFirstChild("Information",true)
	TextLabel.Text = Name
	
	local Conn = {}
	
	Conn.Instance = Clone
	Conn.Janitor = ThisJanitor
	Conn.OnChanged = GetBindableEvent(ThisJanitor)
	Conn.OnFocusLost = GetBindableEvent(ThisJanitor)

	local TextBox = Clone:FindFirstChild("TextBoxNumerico",true)
		
	local ActualNumber

	function Conn.GetNumber()
		return ActualNumber
	end

	function Conn.SetNumber(NewNumber)
		NewNumber = tonumber(NewNumber)
		if not NewNumber or math.isnan(NewNumber) or math.isinf(NewNumber) then return end
		if NewNumber == ActualNumber then return end
		ActualNumber = NewNumber
		Conn.OnChanged:Fire(ActualNumber)
	end
	
	function Conn.UpdateTextBox()
		TextBox.Text = tostring(ActualNumber)
	end
	
	Conn.UpdateTextBox()
	
	ThisJanitor:AddConnection(
		TextBox.FocusLost:Connect(function()
			local NewNumber = tonumber(TextBox.Text)
			if NewNumber then
				Conn.SetNumber(NewNumber)
				Conn.OnFocusLost:Fire(ActualNumber)
			end
			Conn.UpdateTextBox()
		end),nil,{Destruir = true}
	)
	
	ThisJanitor:AddConnection(
		TextBox.Changed:Connect(function(prop)
			if prop ~= "Text" then return end
			Conn.SetNumber(TextBox.Text)
		end),nil,{Destruir = true}
	)
	
	return Conn
end

local ExampleTextBoxNormal = GetExampleFunc(script.TextBoxNormal)
function module.GetTextBoxNormal(UI:GuiObject?,Name,Description)
	local ThisJanitor = Janitor.new()
	local Clone = GetUI(UI,ExampleTextBoxNormal,ThisJanitor)

	UIFuncs.SetExtraInformationMessage(Clone,Description)
	local TextLabel = Clone:FindFirstChild("Information",true)
	TextLabel.Text = Name
	
	local Conn = {}
	
	Conn.Instance = Clone
	Conn.Janitor = ThisJanitor
	Conn.OnChanged = GetBindableEvent(ThisJanitor)
	Conn.OnFocusLost = GetBindableEvent(ThisJanitor)

	local TextBox = Clone:FindFirstChild("TextBoxNormal",true)
		
	local ActualText = TextBox.Text

	function Conn.GetText():string
		return ActualText
	end

	function Conn.SetText(NewText)
		if not (NewText and tostring(NewText) and NewText ~= ActualText) then return end
		ActualText = NewText
		TextBox.Text = ActualText
		Conn.OnChanged:Fire(ActualText)
	end
	
	ThisJanitor:AddConnection(
		TextBox.FocusLost:Connect(function(EnterPressed)
			Conn.SetText(TextBox.Text)
			Conn.OnFocusLost:Fire(ActualText,EnterPressed)
		end),nil,{Destruir = true}
	)
	
	ThisJanitor:AddConnection(
		TextBox.Changed:Connect(function(prop)
			if prop ~= "Text" then return end
			Conn.SetText(TextBox.Text)
		end),nil,{Destruir = true}
	)
	
	return Conn
end

return module

end
packed__.modules[304] = function(...)
local script = packed__.instances[304]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local pressKey = require(packed__.instances[332])

return (getfenv().toclipboard or getfenv().setclipboard or function(text)
	local ui = Instance.new("ScreenGui", game:GetService("CoreGui"))
	task.delay(1, ui.Destroy, ui)

	local tb = Instance.new("TextBox", ui)
	tb.Size = UDim2.fromOffset(1, 1)
	tb.BackgroundTransparency = 1
	tb.TextTransparency = 1
	tb.Text = text

	tb:CaptureFocus()

	for i=1, 2 do game:GetService("RunService").RenderStepped:Wait() end
	pressKey(true, "LeftControl")
	pressKey(true, "A")
	pressKey(false, "A")
	pressKey(true, "C")
	pressKey(false, "C")
	pressKey(false, "LeftControl")

	tb:ReleaseFocus()
end) :: (text: string) -> ()
end
packed__.modules[305] = function(...)
local script = packed__.instances[305]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor

local PaintsBlocks = {}
local BordersBlocks = {}
local connsblocks = {}

local ParentFolder = Instance.new("Folder")
ParentFolder.Name = "SelectionsFolders"
ParentFolder.Parent = workspace
GlobalJanitor:AddInstance(ParentFolder,nil,{Destruir = true})

local function PutConn(Model:Model | BasePart)
	if typeof(Model) ~= "Instance" or (not Model:IsA("BasePart") and not Model:IsA("Model")) then return end
	if not connsblocks[Model] then
		connsblocks[Model] = Model.Destroying:Once(function()
			if connsblocks[Model] then
				connsblocks[Model]:Disconnect()
				connsblocks[Model] = nil
			end
			module.RemoveBorder(Model)
			module.RemoveSelectionColor(Model)
		end)
	end
end
local function RemoveConn(Model:Model | BasePart)
	if typeof(Model) ~= "Instance" or (not Model:IsA("BasePart") and not Model:IsA("Model")) then return end
	if connsblocks[Model] then
		connsblocks[Model]:Disconnect()
		connsblocks[Model] = nil
	end
end

local function UpdateColorPart(Part,Model)
	if typeof(Model) ~= "Instance" or (not Model:IsA("BasePart") and not Model:IsA("Model")) then return end
	if typeof(Part) ~= "Instance" or (not Part:IsA("BasePart") and not Part:IsA("Model")) then return end
	if Model:IsA("BasePart") then
		Part.Size = Model.Size + Vector3.new(0.25,0.25,0.25)
		Part.CFrame = Model.CFrame
	else
		Part.Size = Model:GetExtentsSize() + Vector3.new(0.25,0.25,0.25)
		Part.CFrame = Model:GetPivot()
	end
end

function module.SelectionColor(Model:Model | BasePart,Color:Color3?,Transparency:number?)
	if typeof(Model) ~= "Instance" or (not Model:IsA("BasePart") and not Model:IsA("Model")) then return end
	if PaintsBlocks[Model] then
		local Part = PaintsBlocks[Model].Part
		Part.Color = Color or Part.Color
		Part.Transparency = Transparency or Part.Transparency
		return Part
	end
	
	local ModelTable = {}
	PaintsBlocks[Model] = ModelTable
	
	local Part = Instance.new("Part")
	Part.Parent = ParentFolder
	
	Part.Transparency = Transparency or 0.8
	Part.Color = Color or Color3.fromRGB(255, 255, 255)
	Part.Material = Enum.Material.Neon
	Part.CastShadow = false
	
	Part.Anchored = true
	
	Part.CanCollide = false
	Part.CanQuery = false
	Part.CanTouch = false
	Part.AudioCanCollide = false
	
	UpdateColorPart(Part,Model)
	
	ModelTable.Part = Part

	GlobalJanitor:AddInstance(Part,nil,{Destruir = true})
	
	PutConn(Model)
	
	return Part
end

function module.RemoveSelectionColor(Model:Model | BasePart)
	if typeof(Model) ~= "Instance" or (not Model:IsA("BasePart") and not Model:IsA("Model")) then return end
	if not PaintsBlocks[Model] then return end
	PaintsBlocks[Model].Part:Destroy()
	PaintsBlocks[Model] = nil
	
	RemoveConn(Model)
end

function module.Border(Model:Model | BasePart,Color:Color3?,Transparency:number?)
	if typeof(Model) ~= "Instance" or (not Model:IsA("BasePart") and not Model:IsA("Model")) then return end
	if BordersBlocks[Model] then 
		local border = BordersBlocks[Model].Border
		border.Color3 = Color or border.Color3
		border.Transparency = Transparency or border.Transparency
		return border
	end
	local ModelTable = {}
	BordersBlocks[Model] = ModelTable
	
	local BorderInstance = Instance.new("SelectionBox")
	BorderInstance.LineThickness = 0.05
	BorderInstance.Color3 = Color or Color3.fromRGB(255, 255, 255)
	BorderInstance.Parent = ParentFolder
	BorderInstance.Adornee = Model
	BorderInstance.Transparency = Transparency or 0.5
	ModelTable.Border = BorderInstance
	
	GlobalJanitor:AddInstance(BorderInstance,nil,{Destruir = true})
	
	PutConn(Model)
	
	return BorderInstance
end

function module.UpdateBlockColor(Block)
	if typeof(Block) ~= "Instance" and not Block:IsA("BasePart") and not Block:IsA("Model") then return end
	if PaintsBlocks[Block] then
		UpdateColorPart(PaintsBlocks[Block].Part,Block)
	end
end

function module.RemoveBorder(Model:Model | BasePart)
	if typeof(Model) ~= "Instance" or (not Model:IsA("BasePart") and not Model:IsA("Model")) then return end
	if not BordersBlocks[Model] then return end
	BordersBlocks[Model].Border:Destroy()
	BordersBlocks[Model] = nil

	RemoveConn(Model)
end



return module

end
packed__.modules[306] = function(...)
local script = packed__.instances[306]
-- Descripcion: Utilidades de Models de bloques: consultas, snapshot original y escalado
-- que respeta partes rotadas. Uso: require en el cliente; opera sobre Instances.
-- ResizeBlock usa ejes alineados al pivote (como GetExtentsSize y GetScale);
-- ResizeModelInFrame escala en los ejes de FrameRotation (mundo si es nil).
-- Depende de Blocks/BuildModel y atributos InitialSizeForFunction/InitialRelCFrameForFunction/
-- InitialPartCountForFunction. Efectos: ambos guardan snapshot y redimensionan Partes.

-- Snapshot completo se captura una vez; si falta, esta parcial (legacy) o cambia el numero
-- de BaseParts, se re-baselina con el estado actual. El escalado anisotropico en partes con
-- rotacion no multiplo de 90 grados es aproximado por ejes.
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local BlocksFolder = ReplicatedStorage:FindFirstChild("Blocks")
local SecretBlocksFolder = ReplicatedStorage:FindFirstChild("SecretBlocks") or BlocksFolder
local SpecialBlocksFolder = ReplicatedStorage:FindFirstChild("SpecialBlocks") or BlocksFolder
local BuildModel = workspace:FindFirstChild("BuildModel")


function module.IsLink(Link:Model)
	if not Link or typeof(Link) ~= "Instance" or not Link:IsA("Model") then return end
	return (Link:HasTag("Powerable") or Link:HasTag("Linkable") or Link:HasTag("Linked"))
end

function module.IsResizeable(model:Model)
	if not model or typeof(model) ~= "Instance" or not model:IsA("Model") then return end
	return model:HasTag("Resizable")
end

function module.IsConfigurable(model:Model)
	if not model or typeof(model) ~= "Instance" or not model:IsA("Model") then return end
	return model:FindFirstChild("Configuration")
end

function module.GetBrickColor(model:Model)
	if not model or typeof(model) ~= "Instance" or not model:IsA("Model") then return end
	return model:GetAttribute("Color")
end

function module.GetMaterial(model:Model)
	if not model or typeof(model) ~= "Instance" or not model:IsA("Model") then return end
	return model:GetAttribute("Material")
end

function module.SetColorBlock(model:Model,Color:BrickColor)
	if not model or typeof(model) ~= "Instance" or not model:IsA("Model") then return end
	for i, child in ipairs(model:GetDescendants()) do
		if child:IsA("BasePart") and child:HasTag("Colorable") then
			child.BrickColor = Color
		end
	end
end

function module.SetMaterialBlock(model:Model,Material:Enum.Material)
	if not model or typeof(model) ~= "Instance" or not model:IsA("Model") then return end
	for i, child in ipairs(model:GetDescendants()) do
		if child:IsA("BasePart") and child:HasTag("Colorable") then
			child.Material = Material
		end
	end
end

function module.GetConfigs(model:Model):{[string]:any}
	if not model or typeof(model) ~= "Instance" or not model:IsA("Model") then return end
	local Configurations = {}

	for i, child in ipairs(model:FindFirstChild("Configuration"):GetChildren()) do
		Configurations[child.Name] = child.Value
	end
	
	return Configurations
end

local cache = {}
function module.GetBlockType(name:string,FriendlyName:string):Model?
	if not name then return end
	local cached = cache[tostring(name) .. tostring(FriendlyName)]
	if cached then
		return cached[1], cached[2]
	end
	
	local Folder = SecretBlocksFolder:FindFirstChild(name,true) or
		SpecialBlocksFolder:FindFirstChild(name,true) or
		BlocksFolder:FindFirstChild(name,true) or
		ReplicatedStorage:FindFirstChild(name,true)
	
	if not Folder then
		warn("Error: ".. "No se encontro el modelo: " .. name,FriendlyName)
		return
	end

	if FriendlyName then
		if not Folder:IsA("Folder") or Folder:GetAttribute("FriendlyName") ~= FriendlyName then
			local Model = Folder:FindFirstChildOfClass("Model")
			if not Model or Model:GetAttribute("FriendlyName") ~= FriendlyName then
				Folder.Name = Folder.Parent.Name .. "123"
				return module.GetBlockType(name,FriendlyName)
			end
		end
	else
		if not Folder:IsA("Folder") then
			Folder.Name = Folder.Parent.Name .. "123"
			return module.GetBlockType(name)
		end
	end

	local TypeBlock
	if Folder then
		TypeBlock = Folder:FindFirstChildOfClass("Model")
	else
		Folder.Name = Folder.Parent.Name .. "123"
		return module.GetBlockType(name)
	end
	
	cache[tostring(name) .. tostring(FriendlyName)] = {TypeBlock,Folder}

	return TypeBlock,Folder
end

function module.GetBlockSizeConverted(Model:Model)
	if not Model or typeof(Model) ~= "Instance" or not Model:IsA("Model") then return end
	local Table = {}
	for i, part in ipairs(Model:GetDescendants()) do
		if part:IsA("BasePart") then
			table.insert(Table, part)
			table.insert(Table, part.CFrame)
			table.insert(Table, part.Size)
		end
	end
	return Table
end

function module.GetModelOfPart(part:BasePart)
	if not part then return end
	local model = part
	while true do
		if not model then return end
		if model.Parent == BuildModel then
			return model
		else
			model = model:FindFirstAncestorOfClass("Model")
		end
	end
end

function module.SpaceIsOccupied(CFrame:CFrame,Size:Vector3)
	return #workspace:GetPartBoundsInBox(CFrame,Size+Vector3.new(0.1,0.1,0.1)) > 0
end

function module.GetRandomCFrame()
	local X = math.random(-100000000,100000000)
	local Z = math.random(-100000000,100000000)
	return CFrame.new(X,math.random(-100,100),Z)
end


local function safeDiv(a, b)
	return b ~= 0 and a / b or 0
end

-- True solo si el Model y todos sus BaseParts tienen tamano y CFrame relativos.
local function snapshotComplete(Model: Model): boolean
	local expectedPartCount = Model:GetAttribute("InitialPartCountForFunction")
	if Model:GetAttribute("InitialSizeForFunction") == nil or type(expectedPartCount) ~= "number" then
		return false
	end
	local partCount = 0
	for _, child in ipairs(Model:GetDescendants()) do
		if not child:IsA("BasePart") then continue end
		partCount += 1
		if child:GetAttribute("InitialSizeForFunction") == nil then return false end
		if child:GetAttribute("InitialRelCFrameForFunction") == nil then return false end
	end
	return partCount == expectedPartCount
end

-- Captura el estado actual como snapshot (tamano del Model, tamano y CFrame por parte).
local function captureSnapshot(Model: Model)
	local pivot = Model:GetPivot()
	Model:SetAttribute("InitialSizeForFunction", Model:GetExtentsSize())
	local partCount = 0
	for _, child in ipairs(Model:GetDescendants()) do
		if not child:IsA("BasePart") then continue end
		partCount += 1
		child:SetAttribute("InitialSizeForFunction", child.Size)
		child:SetAttribute("InitialRelCFrameForFunction", pivot:ToObjectSpace(child.CFrame))
	end
	Model:SetAttribute("InitialPartCountForFunction", partCount)
end

-- Captura snapshot una vez; si falta o esta parcial (legacy) re-baselina con el estado actual.
local function ensureSnapshot(Model: Model)
	if not Model or typeof(Model) ~= "Instance" or not Model:IsA("Model") then return end
	if snapshotComplete(Model) then return end
	captureSnapshot(Model)
end

-- Transforma un vector con Scale expresado en los ejes de FrameRot.
local function frameScaleVector(v: Vector3, Scale: Vector3, FrameRot: CFrame): Vector3
	local localV = FrameRot:VectorToObjectSpace(v)
	return FrameRot:VectorToWorldSpace(Vector3.new(Scale.X * localV.X, Scale.Y * localV.Y, Scale.Z * localV.Z))
end

-- Factor de longitud que aplica Scale (ejes de FrameRot) a una direccion unitaria en mundo.
local function frameFactor(axis: Vector3, Scale: Vector3, FrameRot: CFrame): number
	local localAxis = FrameRot:VectorToObjectSpace(axis)
	return Vector3.new(Scale.X * localAxis.X, Scale.Y * localAxis.Y, Scale.Z * localAxis.Z).Magnitude
end

-- Devuelve abs(Scale) o nil si contiene NaN o infinito.
local function sanitizeScale(Scale: Vector3): Vector3?
	local s = Vector3.new(math.abs(Scale.X), math.abs(Scale.Y), math.abs(Scale.Z))
	if s.X ~= s.X or s.Y ~= s.Y or s.Z ~= s.Z then return nil end
	if s.X == math.huge or s.Y == math.huge or s.Z == math.huge then return nil end
	return s
end

-- Extension (max-min) de las 8 esquinas de cada BasePart vistas desde FrameRotation.
local function computeExtents(Model: Model, FrameRotation: CFrame?, UseSnapshot: boolean): Vector3
	local pivot = Model:GetPivot()
	local pivotRot = pivot.Rotation
	local frameRot = CFrame.identity
	if FrameRotation then frameRot = FrameRotation.Rotation end
	local minPoint = Vector3.new(math.huge, math.huge, math.huge)
	local maxPoint = Vector3.new(-math.huge, -math.huge, -math.huge)
	local found = false

	for _, child in ipairs(Model:GetDescendants()) do
		if not child:IsA("BasePart") then continue end
		local size = child.Size
		local rel = pivot:ToObjectSpace(child.CFrame)
		if UseSnapshot then
			size = child:GetAttribute("InitialSizeForFunction") or size
			rel = child:GetAttribute("InitialRelCFrameForFunction") or rel
		end
		local half = size * 0.5

		for sx = -1, 1, 2 do
			for sy = -1, 1, 2 do
				for sz = -1, 1, 2 do
					local corner = rel * Vector3.new(half.X * sx, half.Y * sy, half.Z * sz)
					local point = frameRot:VectorToObjectSpace(pivotRot:VectorToWorldSpace(corner))
					minPoint = minPoint:Min(point)
					maxPoint = maxPoint:Max(point)
					found = true
				end
			end
		end
	end

	if not found then return Vector3.zero end
	return maxPoint - minPoint
end

function module.GetScale(Model: Model,Size:Vector3?)
	if not Model or typeof(Model) ~= "Instance" or not Model:IsA("Model") then return Vector3.new(1,1,1) end
	ensureSnapshot(Model)
	local initialSize = Model:GetAttribute("InitialSizeForFunction")
	local ActualSize = Model:GetExtentsSize()
	if not initialSize then return Vector3.new(1,1,1) end

	local NewScale = Vector3.new(
		math.abs(safeDiv((Size or ActualSize).X, initialSize.X)),
		math.abs(safeDiv((Size or ActualSize).Y, initialSize.Y)),
		math.abs(safeDiv((Size or ActualSize).Z, initialSize.Z))
	)
	Model:SetAttribute("ActualScaleForFunction", NewScale)

	return NewScale, initialSize, ActualSize
end

-- Redimensiona el Model a Size (extension objetivo en ejes del pivote) o factores de ese marco.
function module.ResizeBlock(Model: Model, Size:Vector3, IsScale:boolean?)
	if not Model or typeof(Model) ~= "Instance" or not Model:IsA("Model") or not Size then return end
	ensureSnapshot(Model)

	local scaleLocal = Size
	if not IsScale then
		scaleLocal = module.GetScale(Model, Size)
	end
	module.ResizeModelInFrame(Model, scaleLocal, Model:GetPivot())
end

-- Escala el Model desde su snapshot en los ejes de FrameRotation (por defecto, ejes mundo).
function module.ResizeModelInFrame(Model: Model, Scale:Vector3, FrameRotation:CFrame?)
	if not Model or typeof(Model) ~= "Instance" or not Model:IsA("Model") then return end
	local absScale = sanitizeScale(Scale)
	if not absScale then return end
	ensureSnapshot(Model)

	local frameRot = CFrame.identity
	if FrameRotation then frameRot = FrameRotation.Rotation end
	local pivot = Model:GetPivot()
	local pivotRot = pivot.Rotation

	for _, child in ipairs(Model:GetDescendants()) do
		if not child:IsA("BasePart") then continue end
		local origSize = child:GetAttribute("InitialSizeForFunction")
		local rel = child:GetAttribute("InitialRelCFrameForFunction")
		if not origSize or not rel then continue end

		local partRot = rel.Rotation
		local axisX = pivotRot:VectorToWorldSpace(partRot:VectorToWorldSpace(Vector3.new(1, 0, 0)))
		local axisY = pivotRot:VectorToWorldSpace(partRot:VectorToWorldSpace(Vector3.new(0, 1, 0)))
		local axisZ = pivotRot:VectorToWorldSpace(partRot:VectorToWorldSpace(Vector3.new(0, 0, 1)))
		local fx = frameFactor(axisX, absScale, frameRot)
		local fy = frameFactor(axisY, absScale, frameRot)
		local fz = frameFactor(axisZ, absScale, frameRot)
		child.Size = Vector3.new(
			math.abs(origSize.X * fx),
			math.abs(origSize.Y * fy),
			math.abs(origSize.Z * fz)
		)

		local newOffset = frameScaleVector(pivotRot:VectorToWorldSpace(rel.Position), absScale, frameRot)
		child.CFrame = pivot * CFrame.new(pivotRot:VectorToObjectSpace(newOffset)) * partRot
	end
end

-- Extension actual del Model en los ejes de FrameRotation (por defecto, mundo).
function module.GetExtentsInFrame(Model: Model, FrameRotation:CFrame?):Vector3
	if not Model or typeof(Model) ~= "Instance" or not Model:IsA("Model") then return Vector3.zero end
	return computeExtents(Model, FrameRotation, false)
end

-- Extension original del snapshot del Model en los ejes de FrameRotation (por defecto, mundo).
function module.GetSnapshotExtents(Model: Model, FrameRotation:CFrame?):Vector3
	if not Model or typeof(Model) ~= "Instance" or not Model:IsA("Model") then return Vector3.zero end
	return computeExtents(Model, FrameRotation, true)
end

-- Extension actual del Model en los ejes del pivote del Model.
function module.GetLocalExtents(Model: Model):Vector3
	if not Model or typeof(Model) ~= "Instance" or not Model:IsA("Model") then return Vector3.zero end
	return computeExtents(Model, Model:GetPivot(), false)
end

return module

end
packed__.modules[307] = function(...)
local script = packed__.instances[307]
return {
	ConfigurationsIcon = 13300915301
}
end
packed__.modules[308] = function(...)
local script = packed__.instances[308]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[223])
local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor

local EventsContainers = script.Events
local FunctionsContainers = script.Functions

--Crea un nuevo bindable event
function module.GetBindableEvent(Name:string):BindableEvent
	local result = Instance.new("BindableEvent")
	result.Name = Name or result.Name
	result.Parent = EventsContainers
	GlobalJanitor:AddInstance(result,nil,{Destruir = true})
	return result
end

--Crea un nuevo bindable Function
function module.GetBindableFunction(Name:string):BindableFunction
	local result = Instance.new("BindableFunction")
	result.Name = Name or result.Name
	result.Parent = EventsContainers
	GlobalJanitor:AddInstance(result,nil,{Destruir = true})
	return result
end

--Crea un nuevo bindable event si no lo encuentra, en caso de que si, lo retorna
function module.CreateAndGetEvent(Name:string)
	if not Name then return end
	local Find = EventsContainers:FindFirstChild(Name)
	if not Find then
		Find = module.GetBindableEvent(Name)
		GlobalJanitor:AddInstance(Find,nil,{Destruir = true})
	end
	return Find
end

--Crea un nuevo bindable Function si no lo encuentra, en caso de que si, lo retorna
function module.CreateAndGetFunction(Name:string)
	if not Name then return end
	local Find = FunctionsContainers:FindFirstChild(Name)
	if not Find then
		Find = module.GetBindableFunction(Name)
		GlobalJanitor:AddInstance(Find,nil,{Destruir = true})
	end
	return Find
end

function module.GetAllBindablesEvents()
	return EventsContainers:GetChildren()
end

function module.GetAllBindablesFunctions()
	return FunctionsContainers:GetChildren()
end	

return module

end
packed__.modules[313] = function(...)
local script = packed__.instances[313]
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Stats = game:GetService("Stats")
local LogService = game:GetService("LogService")
local Janitor = require(packed__.instances[223])
local variableToString = require(packed__.instances[329])
local CreateApplicationUI = require(packed__.instances[4])
local ConfigurationsBuilder = require(packed__.instances[257])
local AllDataShared = require(packed__.instances[222])
local ScriptJanitor = AllDataShared.GlobalJanitor
local Bindables = require(packed__.instances[308])

local Bindable = Bindables.CreateAndGetEvent("CustomConsoleFuncs")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UIFuncs = require(packed__.instances[216])

local ConsoleUI = script.ConsoleUI
local Scroll = ConsoleUI.Scroll

local ExampleConsoleMessage = Scroll.ExampleConsoleMessage
ExampleConsoleMessage.Parent = nil
ScriptJanitor:Add(ExampleConsoleMessage,"Destroy")

local app = CreateApplicationUI.CreateApplicationUI(
	"TerminalApp",
	116592854241448,
	ConsoleUI,
	"Terminal",
	nil,
	UDim2.new(0.5,0,0.5,0),
	UDim2.new(0.5,0,0.5,0)
)
app:SetButtonInToolBar()

local ConfigurationAppConn = app:CreateConfigurationForApp(
	"ConfigurationsTerminal app",
	nil,
	"Configurations - Terminal app"
)

---------------------

local Toggle = ConfigurationsBuilder.GetToggle(
	true,
	"CustomConsoleAutomaticScroll",
	"Auto scroll?",
	"The console will automatically position itself to display the latest printed messages."
)
local AutoScroll = Toggle.GetState()
Toggle.Janitor:Add(
	Toggle.OnChanged.Event:Connect(function(NewValue)
		AutoScroll = NewValue
	end)
)
Toggle.Instance.Parent = ConfigurationAppConn.Scroll

---------------------

local TextBoxNumerico = ConfigurationsBuilder.GetTextBoxNumerico(
	250,
	"ConsoleMaxLimitOfMessages",
	"Max output",
	"This will be the maximum number of messages that can be displayed."
)
Toggle.Instance.Size = UDim2.new(1,0,0,35)

local AllMessages = {}
local Limit = TextBoxNumerico.GetNumber()

local function CheckLimit()
	if #AllMessages > Limit then
		for i = 1,#AllMessages-Limit do
			AllMessages[1]:Destroy()
			table.remove(AllMessages,1)
		end

	end
end

TextBoxNumerico.Janitor:Add(
	TextBoxNumerico.OnFocusLost.Event:Connect(function(NewValue)
		Limit = NewValue
		CheckLimit()
	end)
)

TextBoxNumerico.Instance.Parent = ConfigurationAppConn.Scroll
TextBoxNumerico.Instance.Size = UDim2.new(1,0,0,35)

-------------

local ClearButton = ConfigurationsBuilder.GetButton(
	"Clear log",
	""
)
ClearButton.Janitor:Add(
	ClearButton.Clicked.Event:Connect(function()
		local AnteriorLimite = Limit
		Limit = 0
		CheckLimit()
		Limit = AnteriorLimite
	end)
)
ClearButton.Instance.Parent = ConfigurationAppConn.Scroll
ClearButton.Instance.Size = UDim2.new(1,0,0,35)

---------------------

local MemoryTextLabel = ConfigurationsBuilder.GetTextLabel(
	"Memory: 0 MB",
	"MemoryTextLabel",
	"Memory used",
	""
)
MemoryTextLabel.Janitor:Add(
	task.spawn(function()
		while true do
			MemoryTextLabel.SetText("Memory: ".. tostring(math.floor(Stats:GetTotalMemoryUsageMb()*1000)/1000) .." MB")
			task.wait(15)	
		end
	end)
)
MemoryTextLabel.Instance.Parent = ConfigurationAppConn.Scroll
MemoryTextLabel.Instance.Size = UDim2.new(1,0,0,35)

---------------------

local SaltoDeLinea = "\n"
local Tab = "\t"
local function AddConsoleMessage(GetPath:boolean?,Color:Color3,DataToConvert)
	local function GetPathfunc()
		local FinalString = ""
		local Data = {}
		
		local offset = 3
		for Index = 1+offset, 1000 do
			local source = debug.info(Index, "s")
			local line = debug.info(Index, "l")
			local msg = debug.info(Index, "n")

			if msg and #msg == 0 then
				msg = "Unknown"
			end

			if not source or not line or not msg then break end

			Data[Index-offset] = {
				line = line,
				msg = msg,
				source = source,
			}
		end
		for i, v in Data do
			FinalString = FinalString .. string.format("%d -> %s",
				v.line,
				v.msg
			) .. "\n"
		end
		
		FinalString = FinalString .. "\n"

		return FinalString
	end
	local NewConsoleMessage = ExampleConsoleMessage:Clone()
	local String = ""
	if GetPath then
		if typeof(GetPath) == "string" then
			String ..= GetPath
		else
			String ..= GetPathfunc()
		end
	else
		String ..= ""
	end
	String ..= SaltoDeLinea
	String ..= variableToString(DataToConvert) .. SaltoDeLinea
	NewConsoleMessage.TextLabel.Text = String
	NewConsoleMessage.TextLabel.TextColor3 = Color
	NewConsoleMessage.Parent = Scroll
	NewConsoleMessage.Visible = true
	local ConsoleJanitor = Janitor.new()
	ConsoleJanitor:Add(NewConsoleMessage,"Destroy","Instance")
	ConsoleJanitor:AddJanitorParent(ScriptJanitor)
	ConsoleJanitor:ConnectToEvent(NewConsoleMessage.Destroying,function()
		ConsoleJanitor:Remove("Instance")
	end)
	AllMessages[#AllMessages+1] = NewConsoleMessage
	CheckLimit()
	if AutoScroll then
		Scroll.CanvasPosition = Vector2.new(0,Scroll.AbsoluteCanvasSize.Y)
	end
end

Bindable.Event:Connect(AddConsoleMessage)

return require(script.CustomConsoleFuncs)
end
packed__.modules[323] = function(...)
local script = packed__.instances[323]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Bindables = require(packed__.instances[308])

local Bindable = Bindables.CreateAndGetEvent("CustomConsoleFuncs")

local function AddConsoleMessage(GetPath:boolean?,Color:Color3,DataToConvert)
	local function GetPathfunc()
		local FinalString = ""
		local Data = {}

		local offset = 3
		for Index = 1+offset, 1000 do
			local source = debug.info(Index, "s")
			local line = debug.info(Index, "l")
			local msg = debug.info(Index, "n")

			if msg and #msg == 0 then
				msg = "Unknown"
			end

			if not source or not line or not msg then break end

			Data[Index-offset] = {
				line = line,
				msg = msg,
				source = source,
			}
		end
		for i, v in Data do
			FinalString = FinalString .. string.format("%d -> %s",
				v.line,
				v.msg
			) .. "\n"
		end

		FinalString = FinalString .. "\n"

		return FinalString
	end
	if GetPath then
		GetPath = GetPathfunc()
	end
	Bindable:Fire(GetPath,Color,DataToConvert)
end

local module = {}

module.Print = function(GetPath:boolean?,...)
	local t = {...}
	local String
	if #t > 1 then
		String = t
	elseif #t > 0 then
		String = t[1]
	end
	AddConsoleMessage(GetPath,Color3.fromRGB(255,255,255),String)
end

module.Info = function(GetPath:boolean?,...)
	local t = {...}
	local String
	if #t > 1 then
		String = t
	elseif #t > 0 then
		String = t[1]
	end
	AddConsoleMessage(GetPath,Color3.fromRGB(15, 243, 255),String)
end

module.Warn = function(GetPath:boolean?,...)
	local t = {...}
	local String
	if #t > 1 then
		String = t
	elseif #t > 0 then
		String = t[1]
	end
	AddConsoleMessage(GetPath,Color3.fromRGB(255, 162, 0),String)
end

module.Error = function(GetPath:boolean?,...)
	local t = {...}
	local String
	if #t > 1 then
		String = t
	elseif #t > 0 then
		String = t[1]
	end
	AddConsoleMessage(GetPath,Color3.fromRGB(255, 0, 0),String)
end

module.Custom = function(GetPath:boolean?,Color,...)
	local t = {...}
	local String
	if #t > 1 then
		String = t
	elseif #t > 0 then
		String = t[1]
	end
	AddConsoleMessage(GetPath,Color,String)
end

module.Print(false,"All messages will be printed in the console!")

return module
end
packed__.modules[324] = function(...)
local script = packed__.instances[324]
local RunService = game:GetService("RunService")

local CyclicWait = {}
CyclicWait.__index = CyclicWait

--funcion wait que tendra un maximo tiempo de ejecucion, default 0.002
-- en promedi ocada frame tiene aproximadamente 0.016666 segundos, se recomienda usar 2 tercios o menor
function CyclicWait.new(budget)
	local self = setmetatable({}, CyclicWait)

	-- Tiempo máximo permitido antes de esperar
	-- default: ~2ms
	self:SetBudget(budget or 0.002)

	self.LastYield = os.clock()
	self.Waiting = false

	return self
end

function CyclicWait:SetBudget(budget)
	assert(type(budget) == "number", "Budget must be a number")
	assert(budget > 0, "Budget must be greater than 0")

	self.Budget = budget
end

function CyclicWait:WaitFrame()
	if self.Waiting then
		RunService.Heartbeat:Wait()
	else
		self.Waiting = true
		RunService.Heartbeat:Wait()
		self:SetLastYield()
		self.Waiting = false
	end
end

function CyclicWait:SetLastYield()
	self.LastYield = os.clock()
end

function CyclicWait:Step()
		
	-- Si excedimos el tiempo permitido esperamos un frame
	if os.clock() - self.LastYield >= self.Budget then
		self:WaitFrame()
	end
end

function CyclicWait:ForceWait(times)
	times = times or 1

	for _ = 1, times do
		self:WaitFrame()
	end
end

 type WaitObject = typeof(CyclicWait) & {
	
}

return CyclicWait :: WaitObject
end
packed__.modules[325] = function(...)
local script = packed__.instances[325]
local CyclicWait = {}
CyclicWait.__index = CyclicWait

function CyclicWait.new(Seconds)
	local self = setmetatable({}, CyclicWait)

	self.TiempoSobrante = 0
	self.Waiting = false
	self:SetSeconds(Seconds or 0.1)

	return setmetatable(self, {__index = CyclicWait})
end

function CyclicWait:SetSeconds(Seconds:number)
	assert(type(Seconds) == "number")
	assert(Seconds > 0)

	self.Seconds = Seconds
end

function CyclicWait:Step()
	if self.TiempoSobrante < self.Seconds then
		local val = task.wait(self.Seconds) - self.Seconds
		self.TiempoSobrante += val
	else
		self.TiempoSobrante -= self.Seconds
	end
end

return CyclicWait
end
packed__.modules[326] = function(...)
local script = packed__.instances[326]
-- Description: Client-side remote controller with queue, bounded concurrency and adaptive pacing.
--[[
	NetworkController (client only; drop-in replacement for SchedulerSystem on remotes)
	Problem: SchedulerSystem neither limits real concurrency nor adapts pacing to latency/errors.
	Use: local NC = require(ReplicatedStorage.Modules.NetworkController)
	     local ctrl = NC.new({ InitialRate = 100 }) -- optional: overrides DEFAULT_CONFIG
	     local promise = ctrl:AddTaskAsync(function(Funcs, ...) return remote:InvokeServer() end,
	         {ID = "BuildPetition"})
	     local data = promise:Await() -- {Success: boolean, Result: {any}}
	API: AddTaskAsync, AddTask, Cancel, WaitForFinish, GetCountTasks, GetActiveCount, IsRunning,
	     Pause, Resume, GetStats, Destroy.
	Dependencies: internal BindableEvent (_wake) to wake pump, promises and waiters; no services.
	Effects: spawns threads (task.spawn/task.delay) and one BindableEvent per controller; Destroy() cleans up.
	Not authoritative: the server must validate everything these tasks send.
]]
local NetworkController = {}
NetworkController.__index = NetworkController

local DEFAULT_CONFIG = {
	InitialRate = 100,
	MinRate = 20,
	MaxRate = 450, -- margin below Roblox's approximate ~500 req/s limit
	BurstCapacity = 32, -- maximum burst, independent of the rate
	InitialInFlight = 8,
	MinInFlight = 4,
	MaxInFlight = 64,
	DecisionInterval = 0.25,
	LatencyTolerance = 1.5,
	DecreaseFactor = 0.85,
	IncreaseStep = 1,
	RateIncreaseFactor = 0.05,
	Cooldown = 1,
	MaxConsecutiveFailures = 3,
	ErrorPause = 2,
	MaxErrorPause = 5,
	MaxRetries = 0,
	RetryBase = 0.5,
	RetryMax = 8,
	TaskTimeout = 15,
	WindowSize = 64, -- maximum latency samples per window (p95)
}
NetworkController.DEFAULT_CONFIG = DEFAULT_CONFIG

 type PromiseResult = { Result: { any }, Success: boolean }
 type Promise = { Await: (self: Promise) -> PromiseResult }
local function ErrorHandler(err)
	warn(err)
	warn(debug.traceback())
	return err
end

local function isFiniteNumber(value): boolean
	return type(value) == "number" and value == value and value ~= math.huge and value ~= -math.huge
end

function NetworkController.new(config)
	local self = setmetatable({}, NetworkController)

	local configCopy = {}
	for key, value in pairs(DEFAULT_CONFIG) do
		configCopy[key] = value
	end
	if type(config) == "table" then
		for key, value in pairs(config) do
			if DEFAULT_CONFIG[key] ~= nil and isFiniteNumber(value) then
				configCopy[key] = value
			end
		end
	end

	if configCopy.MinRate > configCopy.MaxRate then
		configCopy.MinRate = configCopy.MaxRate
	end
	if configCopy.MinInFlight < 1 then
		configCopy.MinInFlight = 1
	end
	if configCopy.MinInFlight > configCopy.MaxInFlight then
		configCopy.MinInFlight = configCopy.MaxInFlight
	end
	if configCopy.BurstCapacity < 1 then
		configCopy.BurstCapacity = 1
	end
	if configCopy.DecisionInterval < 0.01 then
		configCopy.DecisionInterval = 0.01
	end
	configCopy.InitialRate = math.clamp(configCopy.InitialRate, configCopy.MinRate, configCopy.MaxRate)
	configCopy.InitialInFlight = math.clamp(
		math.floor(configCopy.InitialInFlight),
		configCopy.MinInFlight,
		configCopy.MaxInFlight
	)
	self.Config = configCopy

	self.Queue = {}
	self.Active = {}
	self.RetryWaiting = {}
	self.ActiveCount = 0
	self.ZombieCount = 0
	self.PendingRetries = 0
	self.Running = false
	self.PumpRunning = false
	self.DecisionRunning = false
	self.Destroyed = false

	self.Rate = configCopy.InitialRate
	self.MaxInFlight = configCopy.InitialInFlight
	self.Tokens = configCopy.BurstCapacity
	self.LastRefill = os.clock()

	self.PausedUntil = 0
	self.PauseToken = 0
	self.AutoPauseLevel = 0

	self.Completed = 0
	self.Errors = 0
	self.Timeouts = 0
	self.Retries = 0
	self.ConsecutiveFailures = 0
	self.AvgRTT = 0
	self.BaselineRTT = 0
	self.P95 = 0

	self.WindowCompleted = 0
	self.WindowErrors = 0
	self.WindowTimeouts = 0
	self.WindowLatencies = {}
	self.LastQueueSize = 0

	-- Internal clocks use os.clock(); pausedUntil is exposed in time()
	self.LastIncreaseClock = 0
	self.LastDecreaseClock = 0

	self._wake = Instance.new("BindableEvent")
	self._wake.Name = "NetworkControllerWake"

	return self
end
function NetworkController._notify(self)
	local wake = self._wake
	if wake then
		wake:Fire()
	end
end

function NetworkController._hasPending(self)
	return #self.Queue > 0 or self.ActiveCount > 0 or self.PendingRetries > 0
end

function NetworkController._checkIdle(self)
	if self.Destroyed then return end
	if self:_hasPending() then return end
	if self.Running then
		self.Running = false
		self:_notify()
	end
end

function NetworkController._push(self, taskEntry)
	local queue = self.Queue
	local index = #queue + 1
	for i, other in ipairs(queue) do
		if taskEntry.Priority > other.Priority then
			index = i
			break
		end
	end
	table.insert(queue, index, taskEntry)
end

function NetworkController._ensureActive(self)
	if self.Destroyed then return end
	self.Running = true
	self:_ensurePump()
	self:_ensureDecisionLoop()
end

function NetworkController._ensurePump(self)
	if self.Destroyed or self.PumpRunning then return end
	self.PumpRunning = true
	task.spawn(function()
		self:_pump()
	end)
end

function NetworkController._ensureDecisionLoop(self)
	if self.Destroyed or self.DecisionRunning then return end
	self.DecisionRunning = true
	task.spawn(function()
		while self.Running and not self.Destroyed do
			task.wait(self.Config.DecisionInterval)
			if self.Destroyed then break end
			self:_decide()
		end
		self.DecisionRunning = false
	end)
end

function NetworkController._pump(self)
	while not self.Destroyed do
		if self.PausedUntil > time() then
			local wake = self._wake
			if not wake then break end
			wake.Event:Wait()
			continue
		end
		self:_refillTokens()
		self:_dispatch()
		if #self.Queue == 0 then break end
		if self.ActiveCount >= self.MaxInFlight then
			-- No free slots: wait until some task finishes or is cancelled
			local wake = self._wake
			if not wake then break end
			wake.Event:Wait()
		else
			-- Token limited: sleep just until the next token
			local waitTime = (1 - self.Tokens) / math.max(self.Rate, 1)
			task.wait(math.clamp(waitTime, 0.001, 0.05))
		end
	end
	self.PumpRunning = false
	self:_checkIdle()
end
function NetworkController._refillTokens(self)
	local now = os.clock()
	local dt = now - self.LastRefill
	self.LastRefill = now
	if dt <= 0 then return end
	self.Tokens = math.min(self.Config.BurstCapacity, self.Tokens + self.Rate * dt)
end

function NetworkController._dispatch(self)
	while #self.Queue > 0 and self.ActiveCount < self.MaxInFlight do
		if self.Destroyed or self.PausedUntil > time() then break end
		self:_refillTokens()
		if self.Tokens < 1 then break end
		local taskEntry = table.remove(self.Queue, 1)
		if taskEntry.Cancelled then
			self:_resolve(taskEntry, false, {"Cancelled"})
		else
			self.Tokens -= 1
			self:_startTask(taskEntry)
		end
	end
end

function NetworkController._createFuncs(self, taskEntry)
	local funcs = {}
	function funcs.YieldFunction()
		if taskEntry.Cancelled then
			error("Cancelled", 2)
		end
		task.wait()
	end
	function funcs.InitFunction()
		if taskEntry.Cancelled then
			error("Cancelled", 2)
		end
	end
	return funcs
end

function NetworkController._startTask(self, taskEntry)
	taskEntry.Started = true
	taskEntry.Attempt = (taskEntry.Attempt or 0) + 1
	local attempt = taskEntry.Attempt
	taskEntry.AttemptDone = false
	taskEntry.TimedOut = false
	taskEntry.StartClock = os.clock()
	self.Active[taskEntry] = true
	self.ActiveCount += 1

	if self.Config.TaskTimeout > 0 then
		local timeout = self.Config.TaskTimeout
		task.delay(timeout, function()
			if self.Destroyed then return end
			if taskEntry.Attempt ~= attempt or taskEntry.AttemptDone or taskEntry.TimedOut then
				return
			end
			if taskEntry.Finished then return end
			-- Timeout: the caller is resolved, but the slot stays busy until the thread returns
			taskEntry.TimedOut = true
			self.ZombieCount += 1
			self:_recordMetrics(false, 0, true)
			self:_resolve(taskEntry, false, {"Timeout"})
			self:_notify()
		end)
	end

	local startClock = taskEntry.StartClock
	task.spawn(function()
		local funcs = self:_createFuncs(taskEntry)
		local ok, result = xpcall(taskEntry.Func, ErrorHandler, funcs, table.unpack(taskEntry.Args))
		self:_completeActive(taskEntry, ok, result, startClock)
	end)
end

function NetworkController._resolve(self, taskEntry, success, result)
	if taskEntry.Finished then return end
	taskEntry.Finished = true
	taskEntry.Success = success
	taskEntry.Result = result
end
function NetworkController._completeActive(self, taskEntry, ok, result, startClock)
	taskEntry.AttemptDone = true
	taskEntry.Started = false
	self.Active[taskEntry] = nil
	self.ActiveCount = math.max(0, self.ActiveCount - 1)

	if taskEntry.TimedOut then
		-- Thread ended after timeout: only frees the zombie slot, no double resolve
		self.ZombieCount = math.max(0, self.ZombieCount - 1)
		self:_notify()
		self:_checkIdle()
		return
	end

	local duration = os.clock() - startClock
	if taskEntry.Cancelled then
		self:_resolve(taskEntry, false, {"Cancelled"})
		self:_notify()
		self:_checkIdle()
		return
	end

	if ok then
		self:_recordMetrics(true, duration, false)
		self:_resolve(taskEntry, true, {result})
	else
		self:_recordMetrics(false, duration, false)
		if self:_scheduleRetry(taskEntry) then
			self:_notify()
			self:_checkIdle()
			return
		end
		self:_resolve(taskEntry, false, {result})
	end

	self:_notify()
	self:_checkIdle()
end

function NetworkController._recordMetrics(self, success, duration, isTimeout)
	if isTimeout then
		self.Timeouts += 1
		self.WindowTimeouts += 1
		self.ConsecutiveFailures += 1
		return
	end

	if success then
		self.Completed += 1
		self.WindowCompleted += 1
		self.ConsecutiveFailures = 0
	else
		self.Errors += 1
		self.WindowErrors += 1
		self.ConsecutiveFailures += 1
	end

	if isFiniteNumber(duration) and duration >= 0 then
		self:_recordLatency(duration)
	end
end

function NetworkController._recordLatency(self, duration)
	if self.AvgRTT <= 0 then
		self.AvgRTT = duration
	else
		self.AvgRTT = self.AvgRTT + (duration - self.AvgRTT) * 0.2
	end
	if self.BaselineRTT <= 0 then
		self.BaselineRTT = duration
	else
		-- Smoothed minimum: drops fast on new lows, rises slowly with EMA
		self.BaselineRTT = math.min(duration, self.BaselineRTT + (duration - self.BaselineRTT) * 0.05)
	end
	local samples = self.WindowLatencies
	samples[#samples + 1] = duration
	if #samples > self.Config.WindowSize then
		table.remove(samples, 1)
	end
end

function NetworkController._scheduleRetry(self, taskEntry)
	if self.Destroyed or not taskEntry.Retry then return false end
	if taskEntry.RetryCount >= self.Config.MaxRetries then return false end

	local attempt = taskEntry.RetryCount
	taskEntry.RetryCount += 1
	self.Retries += 1
	local cap = math.min(self.Config.RetryMax, self.Config.RetryBase * (2 ^ attempt))
	local delay = math.random() * cap
	taskEntry.RetryToken = (taskEntry.RetryToken or 0) + 1
	local retryToken = taskEntry.RetryToken
	self.RetryWaiting[taskEntry] = true
	self.PendingRetries += 1

	task.delay(delay, function()
		if taskEntry.RetryToken ~= retryToken then return end
		self.RetryWaiting[taskEntry] = nil
		self.PendingRetries = math.max(0, self.PendingRetries - 1)
		if self.Destroyed or taskEntry.Cancelled then
			self:_resolve(taskEntry, false, {"Cancelled"})
		else
			self:_push(taskEntry)
			self:_ensureActive()
		end
		self:_notify()
		self:_checkIdle()
	end)
	return true
end
function NetworkController._computeP95(self)
	local samples = self.WindowLatencies
	local count = #samples
	if count == 0 then return 0 end
	local sorted = table.clone(samples)
	table.sort(sorted)
	local index = math.clamp(math.ceil(count * 0.95), 1, count)
	return sorted[index]
end

function NetworkController._resetWindow(self, queued)
	self.WindowCompleted = 0
	self.WindowErrors = 0
	self.WindowTimeouts = 0
	table.clear(self.WindowLatencies)
	self.LastQueueSize = queued
end

function NetworkController._decide(self)
	if self.Destroyed then return end
	local now = os.clock()
	local queued = #self.Queue
	local p95 = self:_computeP95()
	self.P95 = p95

	if self.PausedUntil > time() then
		self:_resetWindow(queued)
		return
	end

	local failures = self.WindowErrors + self.WindowTimeouts
	local finished = self.WindowCompleted + failures
	local errorRate = if finished > 0 then failures / finished else 0

	if self.ConsecutiveFailures >= self.Config.MaxConsecutiveFailures
		or (finished >= 4 and errorRate >= 0.5) then
		local pauseSeconds = math.min(
			self.Config.MaxErrorPause,
			self.Config.ErrorPause * (2 ^ self.AutoPauseLevel)
		)
		self.AutoPauseLevel += 1
		self:Pause(pauseSeconds)
	end

	local latencyBad = self.BaselineRTT > 0
		and p95 > self.BaselineRTT * self.Config.LatencyTolerance
	local queueGrowing = queued > self.LastQueueSize
	local unhealthy = failures > 0 or latencyBad or (queueGrowing and queued > self.MaxInFlight)

	if unhealthy then
		self.MaxInFlight = math.max(
			self.Config.MinInFlight,
			math.floor(self.MaxInFlight * self.Config.DecreaseFactor)
		)
		self.Rate = math.clamp(
			self.Rate * self.Config.DecreaseFactor,
			self.Config.MinRate,
			self.Config.MaxRate
		)
		self.LastDecreaseClock = now
		self.LastIncreaseClock = now
	elseif self.PausedUntil <= time() and self:_hasPending() then
		local cooledDown = (now - self.LastDecreaseClock) >= self.Config.Cooldown
			and (now - self.LastIncreaseClock) >= self.Config.Cooldown
		if cooledDown then
			self.MaxInFlight = math.min(
				self.Config.MaxInFlight,
				self.MaxInFlight + self.Config.IncreaseStep
			)
			self.Rate = math.clamp(
				self.Rate * (1 + self.Config.RateIncreaseFactor),
				self.Config.MinRate,
				self.Config.MaxRate
			)
			self.LastIncreaseClock = now
			self.AutoPauseLevel = 0
		end
	end

	self:_resetWindow(queued)
end

function NetworkController.Pause(self, seconds)
	if self.Destroyed then return end
	if not isFiniteNumber(seconds) or seconds <= 0 then
		seconds = self.Config.ErrorPause
	end
	self.PausedUntil = math.max(self.PausedUntil, time() + seconds)
	self.PauseToken += 1
	local pauseToken = self.PauseToken
	task.delay(seconds, function()
		if self.Destroyed or self.PauseToken ~= pauseToken then return end
		self.PausedUntil = 0
		self:_notify()
	end)
	self:_notify()
end

function NetworkController.Resume(self)
	if self.Destroyed then return end
	self.PausedUntil = 0
	self.PauseToken += 1
	self.AutoPauseLevel = 0
	self:_notify()
	if self:_hasPending() then
		self:_ensureActive()
	end
end

function NetworkController.GetStats(self)
	local pausedUntil = 0
	if self.PausedUntil > time() then
		pausedUntil = self.PausedUntil
	end
	local p95 = self.P95
	if #self.WindowLatencies > 0 then
		p95 = self:_computeP95()
	end
	return {
		rate = self.Rate,
		maxInFlight = self.MaxInFlight,
		inFlight = self.ActiveCount, -- busy slots, including zombie threads after timeout
		active = self.ActiveCount - self.ZombieCount, -- tasks still running normally
		queued = #self.Queue,
		completed = self.Completed,
		errors = self.Errors,
		timeouts = self.Timeouts,
		retries = self.Retries,
		avgLatency = self.AvgRTT,
		p95 = p95,
		pausedUntil = pausedUntil,
		consecutiveFailures = self.ConsecutiveFailures,
	}
end
function NetworkController._add(self, func, configs)
	if self.Destroyed then return nil end
	assert(type(func) == "function", "NetworkController: func must be a function")
	configs = if type(configs) == "table" then configs else {}
	local args = if type(configs.Args) == "table" then configs.Args else {}
	local priority = 0
	if isFiniteNumber(configs.Priority) then
		priority = configs.Priority
	end

	local taskEntry = {
		Func = func,
		Args = args,
		ID = configs.ID,
		Priority = priority, -- higher value runs first; ties are FIFO
		Retry = configs.Retry == true or configs.Idempotent == true,
		RetryCount = 0,
		Cancelled = false,
		Finished = false,
		Success = false,
		Result = nil,
		Started = false,
		Attempt = 0,
		AttemptDone = false,
		TimedOut = false,
		StartClock = nil,
	}
	self:_push(taskEntry)
	self:_ensureActive()
	self:_notify()
	return taskEntry
end

function NetworkController.AddTask(self, func, configs)
	return self:_add(func, configs)
end

function NetworkController.AddTaskAsync(self, func, configs): Promise
	if self.Destroyed then
		return {
			Await = function()
				return { Success = false, Result = {"Destroyed"} }
			end,
		}
	end
	local taskEntry = self:_add(func, configs)
	if not taskEntry then
		return {
			Await = function()
				return { Success = false, Result = {"Destroyed"} }
			end,
		}
	end

	local controller = self
	local promise = {}
	function promise:Await(): PromiseResult
		while not taskEntry.Finished do
			local wake = controller._wake
			if not wake then break end
			-- One shared event only: on wake the state is checked again
			wake.Event:Wait()
		end
		return {
			Success = taskEntry.Success,
			Result = taskEntry.Result or {},
		}
	end
	return promise
end
function NetworkController.Cancel(self, ID, BreakFirst)
	if self.Destroyed or ID == nil then return end

	-- Active tasks: Luau threads cannot be aborted; mark them and resolve on return
	for taskEntry in pairs(self.Active) do
		if taskEntry.ID == ID then
			taskEntry.Cancelled = true
		end
	end

	-- Waiting retries: cancel them and resolve immediately
	local retryEntries = {}
	for taskEntry in pairs(self.RetryWaiting) do
		if taskEntry.ID == ID then
			retryEntries[#retryEntries + 1] = taskEntry
			if BreakFirst then break end
		end
	end
	for _, taskEntry in ipairs(retryEntries) do
		taskEntry.Cancelled = true
		taskEntry.RetryToken = (taskEntry.RetryToken or 0) + 1
		self.RetryWaiting[taskEntry] = nil
		self.PendingRetries = math.max(0, self.PendingRetries - 1)
		self:_resolve(taskEntry, false, {"Cancelled"})
	end

	-- Queue: cancel and resolve immediately
	local index = 1
	while index <= #self.Queue do
		local taskEntry = self.Queue[index]
		if taskEntry.ID == ID then
			table.remove(self.Queue, index)
			taskEntry.Cancelled = true
			self:_resolve(taskEntry, false, {"Cancelled"})
			if BreakFirst then break end
		else
			index += 1
		end
	end

	self:_notify()
	self:_checkIdle()
end

function NetworkController.WaitForFinish(self)
	while (not self.Destroyed) and (self:_hasPending() or self.Running) do
		local wake = self._wake
		if not wake then break end
		-- Re-checks after waking: supports nested tasks added while waiting
		wake.Event:Wait()
	end
end

function NetworkController.GetCountTasks(self)
	return #self.Queue
end

function NetworkController.GetActiveCount(self)
	return self.ActiveCount
end

function NetworkController.IsRunning(self)
	return self.Running == true
end

function NetworkController.Destroy(self)
	if self.Destroyed then return end

	for _, taskEntry in ipairs(self.Queue) do
		self:_resolve(taskEntry, false, {"Cancelled"})
	end
	table.clear(self.Queue)

	for taskEntry in pairs(self.Active) do
		self:_resolve(taskEntry, false, {"Destroyed"})
	end
	for taskEntry in pairs(self.RetryWaiting) do
		taskEntry.RetryToken = (taskEntry.RetryToken or 0) + 1
		self:_resolve(taskEntry, false, {"Cancelled"})
	end
	table.clear(self.RetryWaiting)
	self.PendingRetries = 0

	self.Destroyed = true
	self.Running = false
	local wake = self._wake
	self:_notify()
	self._wake = nil
	if wake then
		task.defer(function()
			wake:Destroy()
		end)
	end
end

return NetworkController
end
packed__.modules[327] = function(...)
local script = packed__.instances[327]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[223])
local AllDataShared = require(packed__.instances[222])
local GlobalJanitor = AllDataShared.GlobalJanitor
local UniqueIdCreator = require(packed__.instances[225])

function module.GetSound(ID)
	local Sound = Instance.new("Sound")
	Sound.SoundId = "rbxassetid://"..(ID or 0)	

	local soundjanitor = Janitor.new()
	
	soundjanitor:LinkToInstance(Sound,"Instance",{
		DestroyInstance = true,
		Destruir = true,
		DestroyJanitor = true
	})
	GlobalJanitor:AddJanitor(soundjanitor,"SoundJanitor",{
		DestruirTarget = true,
		Destruir = true,
	})
	
	return Sound
end

return module

end
packed__.modules[328] = function(...)
local script = packed__.instances[328]
local WaitForAll = {}
WaitForAll.__index = WaitForAll

local WaitUnit = {}
WaitUnit.__index = WaitUnit

--crea un objeto nuevo
function WaitForAll.new()
	local self = setmetatable({}, WaitForAll)

	self._pending = 0
	self._event = Instance.new("BindableEvent")

	return self
end

--crear un objeto waittask
function WaitForAll:AddWait()
	self._pending += 1

	local unit = setmetatable({}, WaitUnit)

	unit._parent = self
	unit._done = false

	return unit
end

--esperar a que el obejto waitobj termine
function WaitForAll:Wait()
	if not self._event then return end
	while self._pending > 0 do
		self._event.Event:Wait()
	end
end

function WaitForAll:_markDone()
	if not self._event then return end
	self._pending -= 1
	if self._pending <= 0 then
		self._event:Fire()
	end
end

--destruir el objeto waitobj
function WaitForAll:Destroy()
	if self._event then
		self._event:Destroy()
		self._event = nil
	end
end

--marcar el waittask como completado
function WaitUnit:Done()
	if self._done then
		return
	end

	self._done = true
	self._parent:_markDone()
end

--ejecutar la funcion en un hilo separado con todo los procesos ya hechos
function WaitForAll:Spawn(callback)
	local unit = self:AddWait()

	task.spawn(function()
		local ok, err = pcall(callback)

		unit:Done()

		if not ok then
			warn(err)
		end
	end)
end

return WaitForAll
end
packed__.modules[329] = function(...)
local script = packed__.instances[329]

local function NumberToString(Number)
	if Number == math.huge then return "math.huge" end
	if Number == -math.huge then return "-math.huge" end
	if math.isnan(Number) then return "0/0" end
	return string.format("%.6g", Number)
end

local Tab = "\t"
local EndOfLine = "\n"

local function PropertyValueToString(value,PropertyName:string?,Instn:Instance?)
	if value == nil then return "nil" end
	local TypeOfValue = typeof(value)

	-- Booleanos
	if TypeOfValue == "bool" then
		return value and "true" or "false"

	elseif TypeOfValue == "boolean" then
		return value and "true" or "false"

	elseif TypeOfValue == "function" then
		return "function"

	elseif TypeOfValue == "nil" then
		return "nil"

	elseif TypeOfValue == "RBXScriptConnection" then
		return "RBXScriptConnection"

	-- instance
	elseif TypeOfValue == "Instance" then
		local fullName = string.split(value:GetFullName(),".")
		local stringFullName = ""
		for i, child in ipairs(fullName) do
			if i == 1 then
				stringFullName ..= "game:GetService('" .. child .. "')"
			else
				stringFullName ..= "." .. child
			end
		end
		return stringFullName

	-- Números
	elseif TypeOfValue == "number" or TypeOfValue == "double" or TypeOfValue == "float" then
		return NumberToString(value)
	elseif TypeOfValue == "int" or TypeOfValue == "int64" then
		return tostring(value)

	-- Strings
	elseif TypeOfValue == "string" then
		return string.format("%q", (value or ""))
	elseif TypeOfValue == "Content" or TypeOfValue == "BinaryString" then
		return string.format("%q", tostring(value))

	-- Enum
	elseif TypeOfValue == "EnumItem" then
		return string.format("Enum.%s.%s", tostring(value.EnumType), tostring(value.Name))

	-- Colores
	elseif TypeOfValue == "Color3" then
		return string.format("Color3.fromRGB(%d, %d, %d)",
			math.floor(value.R * 255 + 0.5),
			math.floor(value.G * 255 + 0.5),
			math.floor(value.B * 255 + 0.5))
	elseif TypeOfValue == "BrickColor" then
		return string.format("BrickColor.new(%d)", value.Number)

	-- Vectores
	elseif TypeOfValue == "Vector3" then
		return string.format("Vector3.new(%s, %s, %s)", NumberToString(value.X), NumberToString(value.Y), NumberToString(value.Z))
	elseif TypeOfValue == "Vector2" then
		return string.format("Vector2.new(%s, %s)", NumberToString(value.X), NumberToString(value.Y))
	elseif TypeOfValue == "Vector3int16" then
		return string.format("Vector3int16.new(%d, %d, %d)", value.X, value.Y, value.Z)
	elseif TypeOfValue == "Vector2int16" then
		return string.format("Vector2int16.new(%d, %d)", value.X, value.Y)

	elseif TypeOfValue == "CFrame" then
		local x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22 = value:components()

		if value == CFrame.new(value.Position) then
			return string.format("CFrame.new(%.6g, %.6g, %.6g)", x, y, z)
		end

		return string.format(
			"CFrame.new(%.6g, %.6g, %.6g, %.6g, %.6g, %.6g, %.6g, %.6g, %.6g, %.6g, %.6g, %.6g)",
			x, y, z, r00, r01, r02, r10, r11, r12, r20, r21, r22
		)

	-- UDim / UDim2
	elseif TypeOfValue == "UDim" then
		return string.format("UDim.new(%.6g, %.6g)", value.Scale, value.Offset)
	elseif TypeOfValue == "UDim2" then
		return string.format("UDim2.new(%.6g, %.6g, %.6g, %.6g)",
			value.X.Scale, value.X.Offset, value.Y.Scale, value.Y.Offset)

	-- NumberRange
	elseif TypeOfValue == "NumberRange" then
		return string.format("NumberRange.new(%.6g, %.6g)", value.Min, value.Max)

	-- Rect
	elseif TypeOfValue == "Rect" then
		return string.format("Rect.new(%.6g, %.6g, %.6g, %.6g)",
			value.Min.X, value.Min.Y, value.Max.X, value.Max.Y)

	-- PhysicalProperties
	elseif TypeOfValue == "PhysicalProperties" then
		return string.format("PhysicalProperties.new(%.6g, %.6g, %.6g, %.6g, %.6g)",
			value.Density, value.Friction, value.Elasticity,
			value.FrictionWeight, value.ElasticityWeight)

	-- Font
	elseif TypeOfValue == "Font" then
		return string.format("Font.new(%q, %s, %s)",
			value.Family, tostring(value.Weight), tostring(value.Style))
	elseif TypeOfValue == "FontFace" then
		return string.format("Font.new(%q, %s, %s)",
			value.Family, tostring(value.Weight), tostring(value.Style))

	-- TweenInfo
	elseif TypeOfValue == "TweenInfo" then
		return string.format("TweenInfo.new(%.6g, Enum.EasingStyle.%s, Enum.EasingDirection.%s, %d, %s, %.6g)",
			value.Time, tostring(value.EasingStyle), tostring(value.EasingDirection),
			value.RepeatCount, value.Reverses and "true" or "false", value.Delay)

	-- Ray
	elseif TypeOfValue == "Ray" then
		return string.format("Ray.new(%s, %s)", PropertyValueToString(value.Origin), PropertyValueToString(value.Direction))

	-- NumberSequence
	elseif TypeOfValue == "NumberSequence" then
		local kps = {}
		for _, kp in ipairs(value.Keypoints) do
			table.insert(kps, string.format(
				"NumberSequenceKeypoint.new(%.6g, %.6g, %.6g)",
				kp.Time, kp.Value, kp.Envelope))
		end
		return string.format("NumberSequence.new({%s})", table.concat(kps, ", "))

	-- ColorSequence
	elseif TypeOfValue == "ColorSequence" then
		local kps = {}
		for _, kp in ipairs(value.Keypoints) do
			table.insert(kps, string.format(
				"ColorSequenceKeypoint.new(%.6g, %s)",
				kp.Time, PropertyValueToString(kp.Value)))
		end
		return string.format("ColorSequence.new({%s})", table.concat(kps, ", "))
	
	elseif TypeOfValue == "table" then
		local args = ""
		local function loop(ElementIndex,Element,actual)
			ElementIndex = PropertyValueToString(ElementIndex)
			if actual == 0 then
				ElementIndex = ""
			else
				ElementIndex = "[" .. ElementIndex .. "] = "
			end
			if typeof(Element) == "table" then
				args ..= string.rep(Tab,actual) .. ElementIndex .. "{" .. EndOfLine
				for i,v in pairs(Element) do
					loop(i,v,actual+1)
				end
				args ..= string.rep(Tab,actual) .. "}, " .. EndOfLine
			else
				args ..= string.rep(Tab,actual).. tostring(ElementIndex) .. tostring(PropertyValueToString(Element)) .. ", " .. EndOfLine
			end
		end

		loop(nil,value,0)
		args = args:sub(1,-4)
		return args
	end

	warn("Unknown type for string conversion: ", TypeOfValue,PropertyName,Instn)

	return TypeOfValue
end

return PropertyValueToString
end
packed__.modules[330] = function(...)
local script = packed__.instances[330]
local Hash = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local variableToString = require(packed__.instances[329])

-- FNV-1a de 32 bits
local function fnv1a(str)
	local hash = 2166136261

	for i = 1, #str do
		hash = bit32.bxor(hash, string.byte(str, i))
		hash = (hash * 16777619) % 2^32
	end

	return string.format("%08X", hash)
end

function Hash.FromAny(...:any):string
	local data = variableToString({...})
	return fnv1a(data)
end

return Hash
end
packed__.modules[331] = function(...)
local script = packed__.instances[331]

local States = {
	PENDING = "Pending",
	FULFILLED = "Fulfilled",
	REJECTED = "Rejected",
}

local module = {}
local Promise = {}

--crea uina nueva promise
function module.new(executor:Executor):Promise
	local self = setmetatable({}, {__index = Promise})::Promise
	
	self.Status = States.PENDING
	self.Value = {}
	self.SuccessCallbacks = {}
	self.FailureCallbacks = {}
	self.FinallyCallbacks = {}

	local function resolve(...)
		if self.Status ~= States.PENDING then
			return
		end

		self.Status = States.FULFILLED
		self.Value = {...}

		for _, callback in ipairs(self.SuccessCallbacks) do
			task.spawn(callback, ...)
		end

		for _, callback in ipairs(self.FinallyCallbacks) do
			task.spawn(callback)
		end
	end

	local function reject(...)
		if self.Status ~= States.PENDING then
			return
		end

		self.Status = States.REJECTED
		self.Value = {...}

		for _, callback in ipairs(self.FailureCallbacks) do
			task.spawn(callback, ...)
		end

		for _, callback in ipairs(self.FinallyCallbacks) do
			task.spawn(callback)
		end
	end
	self.reject = reject
	self.resolve = resolve

	task.spawn(function()
		local success, err = pcall(function()
			executor(resolve, reject)
		end)

		if not success then
			reject(err)
		end
	end)

	return self
end

--sucede cuando la promise acaba exitosamente, devuelve el valor retornado
--si la promise ya termino exitosamente, se ejecuta inmediatamente
function Promise.andThen(self:Promise,callback:callbackandThen):Promise
	if self.Status == States.PENDING then
		table.insert(self.SuccessCallbacks, callback)
	elseif self.Status == States.FULFILLED then
		task.spawn(callback,table.unpack(self.Value))
	end
	
	return self
end

--sucede cuando la promise falla, devuelve el error
--si la promise ya termino y fallo se ejecuta inmediatamente
function Promise.catch(self:Promise,callback:callbackcatch):Promise
	if self.Status == States.PENDING then
		table.insert(self.FailureCallbacks, callback)
	elseif self.Status == States.REJECTED then
		task.spawn(callback,table.unpack(self.Value))
	end

	return self
end

--no importa como termine la promise, siempre se ejecutara, no recibe parametros
--si la promise ya termino, se ejecuta instantaneamente
function Promise.finally(self:Promise,callback:callbackfinally):Promise
	if self.Status == States.PENDING then
		table.insert(self.FinallyCallbacks, callback)
	else
		task.spawn(callback)
	end

	return self
end

--espera hasta que la promise sea resuelta de cualquier forma, retorna como fue resuelta y los valores 
--retornados en forma de tabla
function Promise.Await(self:Promise): {Status:States,Result:{any}}
	local thisthread = coroutine.running()
	self:finally(function()
		coroutine.resume(thisthread)
	end)
	coroutine.yield()
	return {
		Status = self.Status, 
		Result = self.Value
	}
end

 type Promise = typeof(Promise) & {
	Status:States,
	Value:boolean,
	SuccessCallbacks:{AnyCallback},
	FailureCallbacks:{AnyCallback},
	FinallyCallbacks:{AnyCallback},
	resolve: (...any) -> (),
	reject: (...any) -> (),
}

 type Executor = (resolve: (any) -> (), reject: (any) -> ()) -> (any)
 type callbackcatch = (...any) -> ()
 type callbackandThen = (...any) -> ()
 type callbackfinally = () -> ()
 type AnyCallback = callbackcatch | callbackandThen | callbackfinally
 type States = "Pending" | "Fulfilled" | "Rejected"

return module
end
packed__.modules[332] = function(...)
local script = packed__.instances[332]
local VirtualInputManager = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")

return function(isDown:boolean, key:Enum.KeyCode)
	local keykode
	if typeof(key) == "string" then
		keykode = Enum.KeyCode[key]
	else
		keykode = key
	end
	VirtualInputManager:SendKeyEvent(isDown, keykode, false, game)
	for i = 1, 2 do
		RunService.RenderStepped:Wait()
	end
end
end
for _, child in packed__.scripts do
	if child.client == game:GetService("RunService"):IsClient() then
		task.defer(child.run)
	end
end
print("Iniciando script principal...")
while time() < 1 do
	task.wait(0.1)
end
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SafeModeConfig = require(packed__.instances[3])
SafeModeConfig.Deferred = true
SafeModeConfig.Enabled = false

local CreateApplicationUI = require(packed__.instances[4])
local TempApps = require(packed__.instances[47])

local UseSafeMode = true
TempApps.CreateWarningYesOrNo(
	"Safe data saving mode",
	CreateApplicationUI.Images.Warn,
	"Do you want to use safe data saving mode?\n\nYes: no files will be saved; you can copy and paste your data manually in another session.\nNo: normal saving to local files.",
	function()
		UseSafeMode = false
	end,
	function()
		UseSafeMode = true
	end,
	{
		AcceptButtonText = "Yes, safe mode",
		CloseButtonText = "No, normal saving",
	}
):Wait()

SafeModeConfig.Enabled = UseSafeMode
-- Deferred stays active until LoadDeferredStorage() clears it and loads the data
local DataSaver = require(packed__.instances[63])
DataSaver.LoadDeferredStorage()
DataSaver.Init()

local PrincipalUIMapStealer = require(packed__.instances[65])
PrincipalUIMapStealer.Init()

local Import = require(packed__.instances[72])
Import.Init()
local Export = require(packed__.instances[117])
Export.Init()
local MapStealerConfigs = require(packed__.instances[140])
MapStealerConfigs.Init()

if SafeModeConfig.Enabled then
	local SafeModeUI = require(packed__.instances[195])
	SafeModeUI.Init()
end
