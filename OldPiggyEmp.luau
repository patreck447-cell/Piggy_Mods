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
packed__.instances[2] = Instance.new("ScreenGui")
packed__.instances[3] = Instance.new("TextLabel")
packed__.instances[4] = Instance.new("UIStroke")
packed__.instances[5] = Instance.new("Folder")
packed__.instances[6] = Instance.new("Frame")
packed__.instances[7] = Instance.new("TextBox")
packed__.instances[8] = Instance.new("UIStroke")
packed__.instances[9] = Instance.new("UICorner")
packed__.instances[10] = Instance.new("UIPadding")
packed__.instances[11] = Instance.new("TextButton")
packed__.instances[12] = Instance.new("ImageLabel")
packed__.instances[13] = Instance.new("UIAspectRatioConstraint")
packed__.instances[14] = Instance.new("UICorner")
packed__.instances[15] = Instance.new("TextButton")
packed__.instances[16] = Instance.new("ImageLabel")
packed__.instances[17] = Instance.new("UIAspectRatioConstraint")
packed__.instances[18] = Instance.new("UICorner")
packed__.instances[19] = Instance.new("TextButton")
packed__.instances[20] = Instance.new("ImageLabel")
packed__.instances[21] = Instance.new("UIAspectRatioConstraint")
packed__.instances[22] = Instance.new("UICorner")
packed__.instances[23] = Instance.new("TextButton")
packed__.instances[24] = Instance.new("ImageLabel")
packed__.instances[25] = Instance.new("UIAspectRatioConstraint")
packed__.instances[26] = Instance.new("UICorner")
packed__.instances[27] = Instance.new("TextButton")
packed__.instances[28] = Instance.new("ImageLabel")
packed__.instances[29] = Instance.new("UIAspectRatioConstraint")
packed__.instances[30] = Instance.new("UICorner")
packed__.instances[31] = Instance.new("ScrollingFrame")
packed__.instances[32] = Instance.new("UISizeConstraint")
packed__.instances[33] = Instance.new("UIListLayout")
task.wait()
packed__.instances[34] = Instance.new("UIPadding")
packed__.instances[35] = Instance.new("Frame")
packed__.instances[36] = Instance.new("Frame")
packed__.instances[37] = Instance.new("Frame")
packed__.instances[38] = Instance.new("TextButton")
packed__.instances[39] = Instance.new("UIStroke")
packed__.instances[40] = Instance.new("UIAspectRatioConstraint")
packed__.instances[41] = Instance.new("UICorner")
packed__.instances[42] = Instance.new("UIListLayout")
packed__.instances[43] = Instance.new("ImageButton")
packed__.instances[44] = Instance.new("TextButton")
packed__.instances[45] = Instance.new("UIStroke")
packed__.instances[46] = Instance.new("UIAspectRatioConstraint")
packed__.instances[47] = Instance.new("UICorner")
packed__.instances[48] = Instance.new("UIStroke")
packed__.instances[49] = Instance.new("UIAspectRatioConstraint")
packed__.instances[50] = Instance.new("UICorner")
packed__.instances[51] = Instance.new("ImageButton")
packed__.instances[52] = Instance.new("TextButton")
packed__.instances[53] = Instance.new("UIStroke")
packed__.instances[54] = Instance.new("UICorner")
packed__.instances[55] = Instance.new("UICorner")
packed__.instances[56] = Instance.new("UIStroke")
packed__.instances[57] = Instance.new("UIGradient")
packed__.instances[58] = Instance.new("Frame")
packed__.instances[59] = Instance.new("UICorner")
packed__.instances[60] = Instance.new("UIStroke")
packed__.instances[61] = Instance.new("UIListLayout")
packed__.instances[62] = Instance.new("UIPadding")
packed__.instances[63] = Instance.new("Frame")
packed__.instances[64] = Instance.new("UIPadding")
packed__.instances[65] = Instance.new("UIListLayout")
task.wait()
packed__.instances[66] = Instance.new("TextButton")
packed__.instances[67] = Instance.new("UICorner")
packed__.instances[68] = Instance.new("TextButton")
packed__.instances[69] = Instance.new("UICorner")
packed__.instances[70] = Instance.new("UIListLayout")
packed__.instances[71] = Instance.new("Frame")
packed__.instances[72] = Instance.new("UIPadding")
packed__.instances[73] = Instance.new("UICorner")
packed__.instances[74] = Instance.new("TextLabel")
packed__.instances[75] = Instance.new("UITextSizeConstraint")
packed__.instances[76] = Instance.new("Frame")
packed__.instances[77] = Instance.new("UIPadding")
packed__.instances[78] = Instance.new("TextLabel")
packed__.instances[79] = Instance.new("UIPadding")
packed__.instances[80] = Instance.new("UICorner")
packed__.instances[81] = Instance.new("TextBox")
packed__.instances[82] = Instance.new("UICorner")
packed__.instances[83] = Instance.new("UIPadding")
packed__.instances[84] = Instance.new("UICorner")
packed__.instances[85] = Instance.new("TextButton")
packed__.instances[86] = Instance.new("ScrollingFrame")
packed__.instances[87] = Instance.new("UIListLayout")
packed__.instances[88] = Instance.new("Frame")
packed__.instances[89] = Instance.new("UIPadding")
packed__.instances[90] = Instance.new("UICorner")
packed__.instances[91] = Instance.new("TextLabel")
packed__.instances[92] = Instance.new("UITextSizeConstraint")
packed__.instances[93] = Instance.new("UIPadding")
packed__.instances[94] = Instance.new("UICorner")
packed__.instances[95] = Instance.new("Frame")
packed__.instances[96] = Instance.new("UIPadding")
packed__.instances[97] = Instance.new("UIListLayout")
task.wait()
packed__.instances[98] = Instance.new("TextButton")
packed__.instances[99] = Instance.new("ScrollingFrame")
packed__.instances[100] = Instance.new("UIPadding")
packed__.instances[101] = Instance.new("Frame")
packed__.instances[102] = Instance.new("UIAspectRatioConstraint")
packed__.instances[103] = Instance.new("TextButton")
packed__.instances[104] = Instance.new("Frame")
packed__.instances[105] = Instance.new("UICorner")
packed__.instances[106] = Instance.new("TextLabel")
packed__.instances[107] = Instance.new("UICorner")
packed__.instances[108] = Instance.new("Frame")
packed__.instances[109] = Instance.new("UIAspectRatioConstraint")
packed__.instances[110] = Instance.new("Frame")
packed__.instances[111] = Instance.new("UICorner")
packed__.instances[112] = Instance.new("TextLabel")
packed__.instances[113] = Instance.new("TextBox")
packed__.instances[114] = Instance.new("UICorner")
packed__.instances[115] = Instance.new("TextButton")
packed__.instances[116] = Instance.new("UIAspectRatioConstraint")
packed__.instances[117] = Instance.new("UICorner")
packed__.instances[118] = Instance.new("UIListLayout")
packed__.instances[119] = Instance.new("UICorner")
packed__.instances[120] = Instance.new("TextButton")
packed__.instances[121] = Instance.new("UICorner")
packed__.instances[122] = Instance.new("ScrollingFrame")
packed__.instances[123] = Instance.new("TextButton")
packed__.instances[124] = Instance.new("UIAspectRatioConstraint")
packed__.instances[125] = Instance.new("ImageLabel")
packed__.instances[126] = Instance.new("UICorner")
packed__.instances[127] = Instance.new("UIPadding")
packed__.instances[128] = Instance.new("TextButton")
packed__.instances[129] = Instance.new("UIAspectRatioConstraint")
task.wait()
packed__.instances[130] = Instance.new("ViewportFrame")
packed__.instances[131] = Instance.new("UICorner")
packed__.instances[132] = Instance.new("UICorner")
packed__.instances[133] = Instance.new("TextButton")
packed__.instances[134] = Instance.new("UIAspectRatioConstraint")
packed__.instances[135] = Instance.new("ImageLabel")
packed__.instances[136] = Instance.new("UICorner")
packed__.instances[137] = Instance.new("TextButton")
packed__.instances[138] = Instance.new("UIAspectRatioConstraint")
packed__.instances[139] = Instance.new("ViewportFrame")
packed__.instances[140] = Instance.new("Model")
packed__.instances[141] = Instance.new("Part")
packed__.instances[142] = Instance.new("UICorner")
packed__.instances[143] = Instance.new("UICorner")
packed__.instances[144] = Instance.new("TextButton")
packed__.instances[145] = Instance.new("UIAspectRatioConstraint")
packed__.instances[146] = Instance.new("Frame")
packed__.instances[147] = Instance.new("UICorner")
packed__.instances[148] = Instance.new("UICorner")
packed__.instances[149] = Instance.new("TextButton")
packed__.instances[150] = Instance.new("ImageLabel")
packed__.instances[151] = Instance.new("ImageLabel")
packed__.instances[152] = Instance.new("UIAspectRatioConstraint")
packed__.instances[153] = Instance.new("ImageLabel")
packed__.instances[154] = Instance.new("ImageLabel")
packed__.instances[155] = Instance.new("ImageLabel")
packed__.instances[156] = Instance.new("ImageLabel")
packed__.instances[157] = Instance.new("ImageLabel")
packed__.instances[158] = Instance.new("ImageLabel")
packed__.instances[159] = Instance.new("ImageLabel")
packed__.instances[160] = Instance.new("UICorner")
packed__.instances[161] = Instance.new("UIListLayout")
task.wait()
packed__.instances[162] = Instance.new("TextButton")
packed__.instances[163] = Instance.new("Frame")
packed__.instances[164] = Instance.new("ImageLabel")
packed__.instances[165] = Instance.new("UIAspectRatioConstraint")
packed__.instances[166] = Instance.new("UITextSizeConstraint")
packed__.instances[167] = Instance.new("UIPadding")
packed__.instances[168] = Instance.new("TextBox")
packed__.instances[169] = Instance.new("UITextSizeConstraint")
packed__.instances[170] = Instance.new("UIPadding")
packed__.instances[171] = Instance.new("UICorner")
packed__.instances[172] = Instance.new("UIPadding")
packed__.instances[173] = Instance.new("TextButton")
packed__.instances[174] = Instance.new("UIStroke")
packed__.instances[175] = Instance.new("UIAspectRatioConstraint")
packed__.instances[176] = Instance.new("UICorner")
packed__.instances[177] = Instance.new("ScrollingFrame")
packed__.instances[178] = Instance.new("TextButton")
packed__.instances[179] = Instance.new("TextLabel")
packed__.instances[180] = Instance.new("UIStroke")
packed__.instances[181] = Instance.new("UICorner")
packed__.instances[182] = Instance.new("UIAspectRatioConstraint")
packed__.instances[183] = Instance.new("ViewportFrame")
packed__.instances[184] = Instance.new("Model")
packed__.instances[185] = Instance.new("Part")
packed__.instances[186] = Instance.new("UICorner")
packed__.instances[187] = Instance.new("UICorner")
packed__.instances[188] = Instance.new("UIListLayout")
packed__.instances[189] = Instance.new("UICorner")
packed__.instances[190] = Instance.new("UIPadding")
packed__.instances[191] = Instance.new("TextButton")
packed__.instances[192] = Instance.new("Frame")
packed__.instances[193] = Instance.new("ImageLabel")
task.wait()
packed__.instances[194] = Instance.new("UIAspectRatioConstraint")
packed__.instances[195] = Instance.new("UITextSizeConstraint")
packed__.instances[196] = Instance.new("UIPadding")
packed__.instances[197] = Instance.new("TextBox")
packed__.instances[198] = Instance.new("UITextSizeConstraint")
packed__.instances[199] = Instance.new("UIPadding")
packed__.instances[200] = Instance.new("UICorner")
packed__.instances[201] = Instance.new("UIPadding")
packed__.instances[202] = Instance.new("ScrollingFrame")
packed__.instances[203] = Instance.new("TextButton")
packed__.instances[204] = Instance.new("TextLabel")
packed__.instances[205] = Instance.new("UIStroke")
packed__.instances[206] = Instance.new("UICorner")
packed__.instances[207] = Instance.new("UIAspectRatioConstraint")
packed__.instances[208] = Instance.new("ViewportFrame")
packed__.instances[209] = Instance.new("Model")
packed__.instances[210] = Instance.new("Part")
packed__.instances[211] = Instance.new("UICorner")
packed__.instances[212] = Instance.new("UICorner")
packed__.instances[213] = Instance.new("UIListLayout")
packed__.instances[214] = Instance.new("UICorner")
packed__.instances[215] = Instance.new("UIPadding")
packed__.instances[216] = Instance.new("TextButton")
packed__.instances[217] = Instance.new("Frame")
packed__.instances[218] = Instance.new("ImageLabel")
packed__.instances[219] = Instance.new("UIAspectRatioConstraint")
packed__.instances[220] = Instance.new("UITextSizeConstraint")
packed__.instances[221] = Instance.new("UIPadding")
packed__.instances[222] = Instance.new("TextBox")
packed__.instances[223] = Instance.new("UITextSizeConstraint")
packed__.instances[224] = Instance.new("UIPadding")
packed__.instances[225] = Instance.new("UICorner")
task.wait()
packed__.instances[226] = Instance.new("UIPadding")
packed__.instances[227] = Instance.new("ScrollingFrame")
packed__.instances[228] = Instance.new("UIPadding")
packed__.instances[229] = Instance.new("TextButton")
packed__.instances[230] = Instance.new("TextLabel")
packed__.instances[231] = Instance.new("UIStroke")
packed__.instances[232] = Instance.new("UICorner")
packed__.instances[233] = Instance.new("UIAspectRatioConstraint")
packed__.instances[234] = Instance.new("ViewportFrame")
packed__.instances[235] = Instance.new("UICorner")
packed__.instances[236] = Instance.new("UICorner")
packed__.instances[237] = Instance.new("UIListLayout")
packed__.instances[238] = Instance.new("Folder")
packed__.instances[239] = Instance.new("Frame")
packed__.instances[240] = Instance.new("ScrollingFrame")
packed__.instances[241] = Instance.new("UIPadding")
packed__.instances[242] = Instance.new("TextButton")
packed__.instances[243] = Instance.new("TextLabel")
packed__.instances[244] = Instance.new("UIStroke")
packed__.instances[245] = Instance.new("UICorner")
packed__.instances[246] = Instance.new("UIAspectRatioConstraint")
packed__.instances[247] = Instance.new("ViewportFrame")
packed__.instances[248] = Instance.new("UICorner")
packed__.instances[249] = Instance.new("UICorner")
packed__.instances[250] = Instance.new("UIListLayout")
packed__.instances[251] = Instance.new("UICorner")
packed__.instances[252] = Instance.new("UIPadding")
packed__.instances[253] = Instance.new("TextButton")
packed__.instances[254] = Instance.new("Frame")
packed__.instances[255] = Instance.new("UIPadding")
packed__.instances[256] = Instance.new("ScrollingFrame")
packed__.instances[257] = Instance.new("Frame")
task.wait()
packed__.instances[258] = Instance.new("UIPadding")
packed__.instances[259] = Instance.new("Folder")
packed__.instances[260] = Instance.new("UIListLayout")
packed__.instances[261] = Instance.new("ImageButton")
packed__.instances[262] = Instance.new("UICorner")
packed__.instances[263] = Instance.new("TextLabel")
packed__.instances[264] = Instance.new("UIPadding")
packed__.instances[265] = Instance.new("UITextSizeConstraint")
packed__.instances[266] = Instance.new("UICorner")
packed__.instances[267] = Instance.new("TextLabel")
packed__.instances[268] = Instance.new("UIPadding")
packed__.instances[269] = Instance.new("UITextSizeConstraint")
packed__.instances[270] = Instance.new("Frame")
packed__.instances[271] = Instance.new("UIPadding")
packed__.instances[272] = Instance.new("TextLabel")
packed__.instances[273] = Instance.new("UITextSizeConstraint")
packed__.instances[274] = Instance.new("UICorner")
packed__.instances[275] = Instance.new("UIPadding")
packed__.instances[276] = Instance.new("UICorner")
packed__.instances[277] = Instance.new("Frame")
packed__.instances[278] = Instance.new("UIPadding")
packed__.instances[279] = Instance.new("Folder")
packed__.instances[280] = Instance.new("TextButton")
packed__.instances[281] = Instance.new("TextButton")
packed__.instances[282] = Instance.new("TextBox")
packed__.instances[283] = Instance.new("UICorner")
packed__.instances[284] = Instance.new("UITextSizeConstraint")
packed__.instances[285] = Instance.new("UIListLayout")
packed__.instances[286] = Instance.new("UICorner")
packed__.instances[287] = Instance.new("TextLabel")
packed__.instances[288] = Instance.new("UITextSizeConstraint")
packed__.instances[289] = Instance.new("UIPadding")
task.wait()
packed__.instances[290] = Instance.new("Frame")
packed__.instances[291] = Instance.new("UIPadding")
packed__.instances[292] = Instance.new("Folder")
packed__.instances[293] = Instance.new("TextButton")
packed__.instances[294] = Instance.new("UIAspectRatioConstraint")
packed__.instances[295] = Instance.new("UICorner")
packed__.instances[296] = Instance.new("UITextSizeConstraint")
packed__.instances[297] = Instance.new("TextButton")
packed__.instances[298] = Instance.new("UIAspectRatioConstraint")
packed__.instances[299] = Instance.new("UICorner")
packed__.instances[300] = Instance.new("UITextSizeConstraint")
packed__.instances[301] = Instance.new("TextButton")
packed__.instances[302] = Instance.new("UIAspectRatioConstraint")
packed__.instances[303] = Instance.new("UICorner")
packed__.instances[304] = Instance.new("UITextSizeConstraint")
packed__.instances[305] = Instance.new("UIListLayout")
packed__.instances[306] = Instance.new("UICorner")
packed__.instances[307] = Instance.new("TextLabel")
packed__.instances[308] = Instance.new("UITextSizeConstraint")
packed__.instances[309] = Instance.new("UIPadding")
packed__.instances[310] = Instance.new("Frame")
packed__.instances[311] = Instance.new("UIPadding")
packed__.instances[312] = Instance.new("Folder")
packed__.instances[313] = Instance.new("TextButton")
packed__.instances[314] = Instance.new("UIStroke")
packed__.instances[315] = Instance.new("UIAspectRatioConstraint")
packed__.instances[316] = Instance.new("UICorner")
packed__.instances[317] = Instance.new("UIListLayout")
packed__.instances[318] = Instance.new("UICorner")
packed__.instances[319] = Instance.new("TextLabel")
packed__.instances[320] = Instance.new("UITextSizeConstraint")
packed__.instances[321] = Instance.new("UIPadding")
task.wait()
packed__.instances[322] = Instance.new("Frame")
packed__.instances[323] = Instance.new("Folder")
packed__.instances[324] = Instance.new("TextButton")
packed__.instances[325] = Instance.new("UICorner")
packed__.instances[326] = Instance.new("TextLabel")
packed__.instances[327] = Instance.new("UITextSizeConstraint")
packed__.instances[328] = Instance.new("UIPadding")
packed__.instances[329] = Instance.new("UIListLayout")
packed__.instances[330] = Instance.new("UICorner")
packed__.instances[331] = Instance.new("TextLabel")
packed__.instances[332] = Instance.new("UIPadding")
packed__.instances[333] = Instance.new("UITextSizeConstraint")
packed__.instances[334] = Instance.new("UIPadding")
packed__.instances[335] = Instance.new("Frame")
packed__.instances[336] = Instance.new("UIPadding")
packed__.instances[337] = Instance.new("Folder")
packed__.instances[338] = Instance.new("TextBox")
packed__.instances[339] = Instance.new("UICorner")
packed__.instances[340] = Instance.new("UIListLayout")
packed__.instances[341] = Instance.new("UICorner")
packed__.instances[342] = Instance.new("TextLabel")
packed__.instances[343] = Instance.new("UIPadding")
packed__.instances[344] = Instance.new("UITextSizeConstraint")
packed__.instances[345] = Instance.new("Frame")
packed__.instances[346] = Instance.new("Frame")
packed__.instances[347] = Instance.new("UIPadding")
packed__.instances[348] = Instance.new("UICorner")
packed__.instances[349] = Instance.new("TextLabel")
packed__.instances[350] = Instance.new("UITextSizeConstraint")
packed__.instances[351] = Instance.new("UICorner")
packed__.instances[352] = Instance.new("UIPadding")
packed__.instances[353] = Instance.new("Frame")
task.wait()
packed__.instances[354] = Instance.new("UIPadding")
packed__.instances[355] = Instance.new("Folder")
packed__.instances[356] = Instance.new("UIListLayout")
packed__.instances[357] = Instance.new("ImageButton")
packed__.instances[358] = Instance.new("UICorner")
packed__.instances[359] = Instance.new("TextLabel")
packed__.instances[360] = Instance.new("UITextSizeConstraint")
packed__.instances[361] = Instance.new("UIPadding")
packed__.instances[362] = Instance.new("ImageButton")
packed__.instances[363] = Instance.new("UICorner")
packed__.instances[364] = Instance.new("TextLabel")
packed__.instances[365] = Instance.new("UIPadding")
packed__.instances[366] = Instance.new("UITextSizeConstraint")
packed__.instances[367] = Instance.new("UICorner")
packed__.instances[368] = Instance.new("TextLabel")
packed__.instances[369] = Instance.new("UIPadding")
packed__.instances[370] = Instance.new("UITextSizeConstraint")
packed__.instances[371] = Instance.new("Frame")
packed__.instances[372] = Instance.new("UIPadding")
packed__.instances[373] = Instance.new("Folder")
packed__.instances[374] = Instance.new("TextBox")
packed__.instances[375] = Instance.new("UIAspectRatioConstraint")
packed__.instances[376] = Instance.new("UICorner")
packed__.instances[377] = Instance.new("UITextSizeConstraint")
packed__.instances[378] = Instance.new("TextBox")
packed__.instances[379] = Instance.new("UIAspectRatioConstraint")
packed__.instances[380] = Instance.new("UICorner")
packed__.instances[381] = Instance.new("UITextSizeConstraint")
packed__.instances[382] = Instance.new("TextBox")
packed__.instances[383] = Instance.new("UIAspectRatioConstraint")
packed__.instances[384] = Instance.new("UICorner")
packed__.instances[385] = Instance.new("UITextSizeConstraint")
task.wait()
packed__.instances[386] = Instance.new("UIListLayout")
packed__.instances[387] = Instance.new("UICorner")
packed__.instances[388] = Instance.new("TextLabel")
packed__.instances[389] = Instance.new("UITextSizeConstraint")
packed__.instances[390] = Instance.new("UIPadding")
packed__.instances[391] = Instance.new("UIPadding")
packed__.instances[392] = Instance.new("UIListLayout")
packed__.instances[393] = Instance.new("UIGradient")
packed__.instances[394] = Instance.new("ScrollingFrame")
packed__.instances[395] = Instance.new("TextButton")
packed__.instances[396] = Instance.new("UICorner")
packed__.instances[397] = Instance.new("UIPadding")
packed__.instances[398] = Instance.new("UIListLayout")
packed__.instances[399] = Instance.new("UICorner")
packed__.instances[400] = Instance.new("UIPadding")
packed__.instances[401] = Instance.new("TextButton")
packed__.instances[402] = Instance.new("ScrollingFrame")
packed__.instances[403] = Instance.new("UIPadding")
packed__.instances[404] = Instance.new("ImageButton")
packed__.instances[405] = Instance.new("UIAspectRatioConstraint")
packed__.instances[406] = Instance.new("UICorner")
packed__.instances[407] = Instance.new("ImageButton")
packed__.instances[408] = Instance.new("UIAspectRatioConstraint")
packed__.instances[409] = Instance.new("UICorner")
packed__.instances[410] = Instance.new("ImageButton")
packed__.instances[411] = Instance.new("UIAspectRatioConstraint")
packed__.instances[412] = Instance.new("UICorner")
packed__.instances[413] = Instance.new("ImageButton")
packed__.instances[414] = Instance.new("UIAspectRatioConstraint")
packed__.instances[415] = Instance.new("UICorner")
packed__.instances[416] = Instance.new("ImageButton")
packed__.instances[417] = Instance.new("UIAspectRatioConstraint")
task.wait()
packed__.instances[418] = Instance.new("UICorner")
packed__.instances[419] = Instance.new("ImageButton")
packed__.instances[420] = Instance.new("UIAspectRatioConstraint")
packed__.instances[421] = Instance.new("UICorner")
packed__.instances[422] = Instance.new("ImageButton")
packed__.instances[423] = Instance.new("UIAspectRatioConstraint")
packed__.instances[424] = Instance.new("UICorner")
packed__.instances[425] = Instance.new("ImageButton")
packed__.instances[426] = Instance.new("UIAspectRatioConstraint")
packed__.instances[427] = Instance.new("UICorner")
packed__.instances[428] = Instance.new("ImageButton")
packed__.instances[429] = Instance.new("UIAspectRatioConstraint")
packed__.instances[430] = Instance.new("UICorner")
packed__.instances[431] = Instance.new("UICorner")
packed__.instances[432] = Instance.new("UIListLayout")
packed__.instances[433] = Instance.new("UICorner")
packed__.instances[434] = Instance.new("Folder")
packed__.instances[435] = Instance.new("ModuleScript")
packed__.instances[436] = Instance.new("StringValue")
packed__.instances[437] = Instance.new("ModuleScript")
packed__.instances[438] = Instance.new("ModuleScript")
packed__.instances[439] = Instance.new("ModuleScript")
packed__.instances[440] = Instance.new("ModuleScript")
packed__.instances[441] = Instance.new("ModuleScript")
packed__.instances[442] = Instance.new("ModuleScript")
packed__.instances[443] = Instance.new("ModuleScript")
packed__.instances[444] = Instance.new("ModuleScript")
packed__.instances[445] = Instance.new("ModuleScript")
packed__.instances[446] = Instance.new("ModuleScript")
packed__.instances[447] = Instance.new("ModuleScript")
packed__.instances[448] = Instance.new("ModuleScript")
packed__.instances[449] = Instance.new("ScreenGui")
task.wait()
packed__.instances[450] = Instance.new("TextLabel")
packed__.instances[451] = Instance.new("UIStroke")
packed__.instances[452] = Instance.new("ImageButton")
packed__.instances[453] = Instance.new("ModuleScript")
packed__.instances[454] = Instance.new("ScreenGui")
packed__.instances[455] = Instance.new("ScrollingFrame")
packed__.instances[456] = Instance.new("UIPadding")
packed__.instances[457] = Instance.new("Frame")
packed__.instances[458] = Instance.new("Frame")
packed__.instances[459] = Instance.new("UIListLayout")
packed__.instances[460] = Instance.new("ImageButton")
packed__.instances[461] = Instance.new("UIPadding")
packed__.instances[462] = Instance.new("UICorner")
packed__.instances[463] = Instance.new("Folder")
packed__.instances[464] = Instance.new("ImageLabel")
packed__.instances[465] = Instance.new("UIAspectRatioConstraint")
packed__.instances[466] = Instance.new("Frame")
packed__.instances[467] = Instance.new("Frame")
packed__.instances[468] = Instance.new("UIListLayout")
packed__.instances[469] = Instance.new("ImageLabel")
packed__.instances[470] = Instance.new("UICorner")
packed__.instances[471] = Instance.new("UIAspectRatioConstraint")
packed__.instances[472] = Instance.new("UIListLayout")
packed__.instances[473] = Instance.new("TextLabel")
packed__.instances[474] = Instance.new("UIStroke")
packed__.instances[475] = Instance.new("UIListLayout")
packed__.instances[476] = Instance.new("ImageButton")
packed__.instances[477] = Instance.new("UICorner")
packed__.instances[478] = Instance.new("TextLabel")
packed__.instances[479] = Instance.new("UIStroke")
packed__.instances[480] = Instance.new("UIStroke")
packed__.instances[481] = Instance.new("UICorner")
task.wait()
packed__.instances[482] = Instance.new("UIPadding")
packed__.instances[483] = Instance.new("UIListLayout")
packed__.instances[484] = Instance.new("TextLabel")
packed__.instances[485] = Instance.new("UIStroke")
packed__.instances[486] = Instance.new("UIListLayout")
packed__.instances[487] = Instance.new("UIListLayout")
packed__.instances[488] = Instance.new("Frame")
packed__.instances[489] = Instance.new("Frame")
packed__.instances[490] = Instance.new("ImageButton")
packed__.instances[491] = Instance.new("UIPadding")
packed__.instances[492] = Instance.new("Frame")
packed__.instances[493] = Instance.new("UIAspectRatioConstraint")
packed__.instances[494] = Instance.new("UICorner")
packed__.instances[495] = Instance.new("UIAspectRatioConstraint")
packed__.instances[496] = Instance.new("UICorner")
packed__.instances[497] = Instance.new("TextLabel")
packed__.instances[498] = Instance.new("UIStroke")
packed__.instances[499] = Instance.new("UIPadding")
packed__.instances[500] = Instance.new("UIListLayout")
packed__.instances[501] = Instance.new("ImageLabel")
packed__.instances[502] = Instance.new("UICorner")
packed__.instances[503] = Instance.new("UIAspectRatioConstraint")
packed__.instances[504] = Instance.new("UICorner")
packed__.instances[505] = Instance.new("ImageButton")
packed__.instances[506] = Instance.new("TextLabel")
packed__.instances[507] = Instance.new("UIStroke")
packed__.instances[508] = Instance.new("UIPadding")
packed__.instances[509] = Instance.new("UIListLayout")
packed__.instances[510] = Instance.new("ImageLabel")
packed__.instances[511] = Instance.new("UICorner")
packed__.instances[512] = Instance.new("UIAspectRatioConstraint")
packed__.instances[513] = Instance.new("UICorner")
task.wait()
packed__.instances[514] = Instance.new("Frame")
packed__.instances[515] = Instance.new("UICorner")
packed__.instances[516] = Instance.new("UIPadding")
packed__.instances[517] = Instance.new("UIListLayout")
packed__.instances[518] = Instance.new("Frame")
packed__.instances[519] = Instance.new("TextLabel")
packed__.instances[520] = Instance.new("UIStroke")
packed__.instances[521] = Instance.new("ImageLabel")
packed__.instances[522] = Instance.new("UIAspectRatioConstraint")
packed__.instances[523] = Instance.new("UIListLayout")
packed__.instances[524] = Instance.new("UICorner")
packed__.instances[525] = Instance.new("ModuleScript")
packed__.instances[526] = Instance.new("ModuleScript")
packed__.instances[527] = Instance.new("ModuleScript")
packed__.instances[528] = Instance.new("ModuleScript")
packed__.instances[529] = Instance.new("ScreenGui")
packed__.instances[530] = Instance.new("Frame")
packed__.instances[531] = Instance.new("UIListLayout")
packed__.instances[532] = Instance.new("UIPadding")
packed__.instances[533] = Instance.new("Frame")
packed__.instances[534] = Instance.new("Frame")
packed__.instances[535] = Instance.new("UIPadding")
packed__.instances[536] = Instance.new("ImageLabel")
packed__.instances[537] = Instance.new("UIAspectRatioConstraint")
packed__.instances[538] = Instance.new("UICorner")
packed__.instances[539] = Instance.new("TextLabel")
packed__.instances[540] = Instance.new("UICorner")
packed__.instances[541] = Instance.new("UIListLayout")
packed__.instances[542] = Instance.new("UICorner")
packed__.instances[543] = Instance.new("ImageButton")
packed__.instances[544] = Instance.new("UICorner")
packed__.instances[545] = Instance.new("UIShadow")
task.wait()
packed__.instances[546] = Instance.new("ModuleScript")
packed__.instances[547] = Instance.new("ModuleScript")
packed__.instances[548] = Instance.new("ModuleScript")
packed__.instances[549] = Instance.new("ModuleScript")
packed__.instances[550] = Instance.new("ModuleScript")
packed__.instances[551] = Instance.new("ModuleScript")
packed__.instances[552] = Instance.new("ModuleScript")
packed__.instances[553] = Instance.new("ModuleScript")
packed__.instances[554] = Instance.new("ModuleScript")
packed__.instances[555] = Instance.new("ModuleScript")
packed__.instances[556] = Instance.new("ModuleScript")
packed__.instances[557] = Instance.new("Folder")
packed__.instances[558] = Instance.new("BindableEvent")
packed__.instances[559] = Instance.new("BindableEvent")
packed__.instances[560] = Instance.new("Folder")
packed__.instances[561] = Instance.new("ModuleScript")
packed__.instances[562] = Instance.new("Frame")
packed__.instances[563] = Instance.new("UIPadding")
packed__.instances[564] = Instance.new("ScrollingFrame")
packed__.instances[565] = Instance.new("UIListLayout")
packed__.instances[566] = Instance.new("Frame")
packed__.instances[567] = Instance.new("UICorner")
packed__.instances[568] = Instance.new("TextBox")
packed__.instances[569] = Instance.new("UICorner")
packed__.instances[570] = Instance.new("UIPadding")
packed__.instances[571] = Instance.new("ModuleScript")
packed__.instances[572] = Instance.new("ModuleScript")
packed__.instances[573] = Instance.new("ModuleScript")
packed__.instances[574] = Instance.new("ModuleScript")
packed__.instances[575] = Instance.new("ModuleScript")
packed__.instances[576] = Instance.new("ModuleScript")
packed__.instances[577] = Instance.new("ScreenGui")
task.wait()
packed__.instances[578] = Instance.new("ImageButton")
packed__.instances[579] = Instance.new("UICorner")
packed__.instances[580] = Instance.new("Frame")
packed__.instances[581] = Instance.new("UIPadding")
packed__.instances[582] = Instance.new("ImageButton")
packed__.instances[583] = Instance.new("UICorner")
packed__.instances[584] = Instance.new("UIListLayout")
packed__.instances[585] = Instance.new("Frame")
packed__.instances[586] = Instance.new("UIListLayout")
packed__.instances[587] = Instance.new("TextLabel")
packed__.instances[588] = Instance.new("UICorner")
packed__.instances[589] = Instance.new("ImageLabel")
packed__.instances[590] = Instance.new("UIAspectRatioConstraint")
packed__.instances[591] = Instance.new("Frame")
packed__.instances[592] = Instance.new("UIListLayout")
packed__.instances[593] = Instance.new("ImageButton")
packed__.instances[594] = Instance.new("UICorner")
packed__.instances[595] = Instance.new("ImageLabel")
packed__.instances[596] = Instance.new("UIAspectRatioConstraint")
packed__.instances[597] = Instance.new("UIPadding")
packed__.instances[598] = Instance.new("Frame")
packed__.instances[599] = Instance.new("UICorner")
packed__.instances[600] = Instance.new("ScrollingFrame")
packed__.instances[601] = Instance.new("UIListLayout")
packed__.instances[602] = Instance.new("ImageButton")
packed__.instances[603] = Instance.new("UIAspectRatioConstraint")
packed__.instances[604] = Instance.new("UICorner")
packed__.instances[605] = Instance.new("ImageLabel")
packed__.instances[606] = Instance.new("TextButton")
packed__.instances[607] = Instance.new("TextBox")
packed__.instances[608] = Instance.new("UICorner")
packed__.instances[609] = Instance.new("UIListLayout")
task.wait()
packed__.instances[610] = Instance.new("UIPadding")
packed__.instances[611] = Instance.new("ImageButton")
packed__.instances[612] = Instance.new("ImageLabel")
packed__.instances[613] = Instance.new("UIAspectRatioConstraint")
packed__.instances[614] = Instance.new("UIPadding")
packed__.instances[615] = Instance.new("UIListLayout")
packed__.instances[616] = Instance.new("Frame")
packed__.instances[617] = Instance.new("UIListLayout")
packed__.instances[618] = Instance.new("UIShadow")
packed__.instances[619] = Instance.new("ModuleScript")
packed__.instances[620] = Instance.new("Frame")
packed__.instances[621] = Instance.new("UICorner")
packed__.instances[622] = Instance.new("UIPadding")
packed__.instances[623] = Instance.new("TextLabel")
packed__.instances[624] = Instance.new("UIListLayout")
packed__.instances[625] = Instance.new("UIStroke")
packed__.instances[626] = Instance.new("TextBox")
packed__.instances[627] = Instance.new("UIPadding")
packed__.instances[628] = Instance.new("UIStroke")
packed__.instances[629] = Instance.new("UICorner")
packed__.instances[630] = Instance.new("UITextSizeConstraint")
packed__.instances[631] = Instance.new("Frame")
packed__.instances[632] = Instance.new("UICorner")
packed__.instances[633] = Instance.new("UIPadding")
packed__.instances[634] = Instance.new("TextLabel")
packed__.instances[635] = Instance.new("UIListLayout")
packed__.instances[636] = Instance.new("UIStroke")
packed__.instances[637] = Instance.new("TextBox")
packed__.instances[638] = Instance.new("UIPadding")
packed__.instances[639] = Instance.new("UIStroke")
packed__.instances[640] = Instance.new("UICorner")
packed__.instances[641] = Instance.new("UITextSizeConstraint")
task.wait()
packed__.instances[642] = Instance.new("ImageButton")
packed__.instances[643] = Instance.new("UICorner")
packed__.instances[644] = Instance.new("UIStroke")
packed__.instances[645] = Instance.new("UIPadding")
packed__.instances[646] = Instance.new("TextLabel")
packed__.instances[647] = Instance.new("Frame")
packed__.instances[648] = Instance.new("UICorner")
packed__.instances[649] = Instance.new("UIPadding")
packed__.instances[650] = Instance.new("TextLabel")
packed__.instances[651] = Instance.new("UIStroke")
packed__.instances[652] = Instance.new("Frame")
packed__.instances[653] = Instance.new("ImageButton")
packed__.instances[654] = Instance.new("UICorner")
packed__.instances[655] = Instance.new("UIPadding")
packed__.instances[656] = Instance.new("Frame")
packed__.instances[657] = Instance.new("UICorner")
packed__.instances[658] = Instance.new("UIAspectRatioConstraint")
packed__.instances[659] = Instance.new("UIStroke")
packed__.instances[660] = Instance.new("UIAspectRatioConstraint")
packed__.instances[661] = Instance.new("UICorner")
packed__.instances[662] = Instance.new("UIPadding")
packed__.instances[663] = Instance.new("TextLabel")
packed__.instances[664] = Instance.new("UIListLayout")
packed__.instances[665] = Instance.new("UIStroke")
packed__.instances[666] = Instance.new("ModuleScript")
for id, instance in packed__.instances do packed__.ids[instance] = id end
print("Iniciando propiedades...")
task.wait()
packed__.set(2, "Name", "ScreenGui")
packed__.set(2, "ClipToDeviceSafeArea", false)
packed__.set(2, "ResetOnSpawn", false)
packed__.set(2, "ZIndexBehavior", Enum.ZIndexBehavior.Sibling)
packed__.set(3, "Name", "ExtraInformation")
packed__.set(3, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(3, "RichText", true)
task.wait()
packed__.set(3, "Text", "adadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfja")
packed__.set(3, "TextColor", BrickColor.new(1001))
packed__.set(3, "TextColor3", Color3.new(1, 1, 1))
packed__.set(3, "TextSize", 25)
packed__.set(3, "TextWrapped", true)
packed__.set(3, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(3, "TextYAlignment", Enum.TextYAlignment.Top)
packed__.set(3, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(3, "BackgroundColor", BrickColor.new(1001))
packed__.set(3, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(3, "BackgroundTransparency", 1)
packed__.set(3, "BorderColor", BrickColor.new(1003))
packed__.set(3, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(3, "BorderSizePixel", 0)
packed__.set(3, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(3, "Transparency", 1)
packed__.set(3, "Visible", false)
packed__.set(3, "ZIndex", 100000000)
packed__.set(4, "Name", "UIStroke")
packed__.set(5, "Name", "Examples")
packed__.set(6, "Name", "NotificationExample")
packed__.set(6, "Active", true)
packed__.set(6, "AnchorPoint", Vector2.new(0, 1))
packed__.set(6, "BackgroundColor", BrickColor.new(337))
packed__.set(6, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(6, "BorderColor", BrickColor.new(1003))
packed__.set(6, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(6, "BorderSizePixel", 0)
packed__.set(6, "Position", UDim2.new(0.28167998790740967, 10, 0.087962999939918518, -10))
packed__.set(6, "Size", UDim2.new(0.40000000596046448, 0, 0, 40))
packed__.set(6, "Visible", false)
packed__.set(6, "ZIndex", 3)
task.wait()
packed__.instances[6]:AddTag("NotificationColor")
packed__.instances[6]:AddTag("NotificationTransparency")
packed__.set(7, "Name", "TextLabel")
packed__.set(7, "ClearTextOnFocus", false)
packed__.set(7, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(7, "PlaceholderColor3", Color3.new(0.69803923368453979, 0.69803923368453979, 0.69803923368453979))
packed__.set(7, "TextColor", BrickColor.new(1003))
packed__.set(7, "TextColor3", Color3.new(0, 0, 0))
packed__.set(7, "TextScaled", true)
packed__.set(7, "TextSize", 14)
packed__.set(7, "TextWrapped", true)
packed__.set(7, "BackgroundColor", BrickColor.new(1001))
packed__.set(7, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(7, "BackgroundTransparency", 1)
packed__.set(7, "BorderColor", BrickColor.new(1003))
packed__.set(7, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(7, "BorderSizePixel", 0)
packed__.set(7, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(7, "Transparency", 1)
packed__.set(7, "ZIndex", 4)
packed__.set(8, "Name", "UIStroke")
packed__.set(8, "Thickness", 2.5)
packed__.set(9, "Name", "UICorner")
packed__.set(10, "Name", "UIPadding")
packed__.set(10, "PaddingBottom", UDim.new(0, 6))
packed__.set(10, "PaddingLeft", UDim.new(0, 6))
packed__.set(10, "PaddingRight", UDim.new(0, 6))
packed__.set(10, "PaddingTop", UDim.new(0, 6))
packed__.set(11, "Name", "MaximixeExample")
packed__.set(11, "FontFace", Font.new("rbxasset://fonts/families/LuckiestGuy.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(11, "Text", "Basic")
packed__.set(11, "TextColor", BrickColor.new(1001))
task.wait()
packed__.set(11, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(11, "TextScaled", true)
packed__.set(11, "TextTransparency", 1)
packed__.set(11, "TextWrapped", true)
packed__.set(11, "BackgroundColor", BrickColor.new(1001))
packed__.set(11, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(11, "BorderColor", BrickColor.new(1003))
packed__.set(11, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(11, "BorderSizePixel", 0)
packed__.set(11, "LayoutOrder", 3)
packed__.set(11, "Position", UDim2.new(0, 10, 0, 754))
packed__.set(11, "Size", UDim2.new(0, 30, 0, 30))
packed__.set(11, "Visible", false)
packed__.set(11, "ZIndex", 2)
packed__.set(12, "Name", "ImageLabel")
packed__.set(12, "Image", "rbxassetid://103443388207105")
packed__.set(12, "ImageContent", Content.fromUri("rbxassetid://103443388207105"))
packed__.set(12, "Active", true)
packed__.set(12, "AnchorPoint", Vector2.new(0, 1))
packed__.set(12, "BackgroundColor", BrickColor.new(1001))
packed__.set(12, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(12, "BackgroundTransparency", 1)
packed__.set(12, "BorderColor", BrickColor.new(1003))
packed__.set(12, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(12, "BorderSizePixel", 0)
packed__.set(12, "Position", UDim2.new(0, 0, 1, 0))
packed__.set(12, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(12, "Transparency", 1)
packed__.set(12, "ZIndex", 3)
packed__.set(13, "Name", "UIAspectRatioConstraint")
packed__.set(14, "Name", "UICorner")
packed__.set(15, "Name", "MenuDraggerExample")
task.wait()
packed__.set(15, "FontFace", Font.new("rbxasset://fonts/families/LuckiestGuy.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(15, "Text", "Basic")
packed__.set(15, "TextColor", BrickColor.new(1001))
packed__.set(15, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(15, "TextScaled", true)
packed__.set(15, "TextTransparency", 1)
packed__.set(15, "TextWrapped", true)
packed__.set(15, "AnchorPoint", Vector2.new(0, 1))
packed__.set(15, "BackgroundColor", BrickColor.new(315))
packed__.set(15, "BackgroundColor3", Color3.new(0, 0.52941179275512695, 0.72156864404678345))
packed__.set(15, "BorderColor", BrickColor.new(1003))
packed__.set(15, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(15, "BorderSizePixel", 0)
packed__.set(15, "LayoutOrder", 3)
packed__.set(15, "Position", UDim2.new(1, 16, 1, -30))
packed__.set(15, "Size", UDim2.new(0, 30, 0, 30))
packed__.set(15, "Visible", false)
packed__.set(15, "ZIndex", 2)
packed__.set(16, "Name", "ImageLabel")
packed__.set(16, "Image", "rbxassetid://94225529221725")
packed__.set(16, "ImageContent", Content.fromUri("rbxassetid://94225529221725"))
packed__.set(16, "Active", true)
packed__.set(16, "BackgroundColor", BrickColor.new(1001))
packed__.set(16, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(16, "BackgroundTransparency", 1)
packed__.set(16, "BorderColor", BrickColor.new(1003))
packed__.set(16, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(16, "BorderSizePixel", 0)
packed__.set(16, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(16, "Transparency", 1)
packed__.set(16, "ZIndex", 3)
packed__.set(17, "Name", "UIAspectRatioConstraint")
task.wait()
packed__.set(18, "Name", "UICorner")
packed__.set(19, "Name", "MenuRemoverExample")
packed__.set(19, "FontFace", Font.new("rbxasset://fonts/families/LuckiestGuy.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(19, "Text", "Basic")
packed__.set(19, "TextColor", BrickColor.new(1001))
packed__.set(19, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(19, "TextScaled", true)
packed__.set(19, "TextTransparency", 1)
packed__.set(19, "TextWrapped", true)
packed__.set(19, "BackgroundColor", BrickColor.new(331))
packed__.set(19, "BackgroundColor3", Color3.new(1, 0.3490196168422699, 0.3490196168422699))
packed__.set(19, "BorderColor", BrickColor.new(1003))
packed__.set(19, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(19, "BorderSizePixel", 0)
packed__.set(19, "LayoutOrder", 3)
packed__.set(19, "Position", UDim2.new(1, 16, 1, 6))
packed__.set(19, "Size", UDim2.new(0, 30, 0, 30))
packed__.set(19, "Visible", false)
packed__.set(19, "ZIndex", 2)
packed__.set(20, "Name", "ImageLabel")
packed__.set(20, "Image", "rbxassetid://6939204594")
packed__.set(20, "ImageContent", Content.fromUri("rbxassetid://6939204594"))
packed__.set(20, "Active", true)
packed__.set(20, "BackgroundColor", BrickColor.new(1001))
packed__.set(20, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(20, "BackgroundTransparency", 1)
packed__.set(20, "BorderColor", BrickColor.new(1003))
packed__.set(20, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(20, "BorderSizePixel", 0)
packed__.set(20, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(20, "Transparency", 1)
packed__.set(20, "ZIndex", 3)
task.wait()
packed__.set(21, "Name", "UIAspectRatioConstraint")
packed__.set(22, "Name", "UICorner")
packed__.set(23, "Name", "MenuResizerExample")
packed__.set(23, "FontFace", Font.new("rbxasset://fonts/families/LuckiestGuy.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(23, "Text", "Basic")
packed__.set(23, "TextColor", BrickColor.new(1001))
packed__.set(23, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(23, "TextScaled", true)
packed__.set(23, "TextTransparency", 1)
packed__.set(23, "TextWrapped", true)
packed__.set(23, "AnchorPoint", Vector2.new(0, 1))
packed__.set(23, "BackgroundColor", BrickColor.new(1014))
packed__.set(23, "BackgroundColor3", Color3.new(0.72156864404678345, 0.41960784792900085, 0))
packed__.set(23, "BorderColor", BrickColor.new(1003))
packed__.set(23, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(23, "BorderSizePixel", 0)
packed__.set(23, "LayoutOrder", 3)
packed__.set(23, "Position", UDim2.new(1, 16, 1, -30))
packed__.set(23, "Size", UDim2.new(0, 30, 0, 30))
packed__.set(23, "Visible", false)
packed__.set(23, "ZIndex", 2)
packed__.set(24, "Name", "ImageLabel")
packed__.set(24, "Image", "rbxassetid://6153965696")
packed__.set(24, "ImageContent", Content.fromUri("rbxassetid://6153965696"))
packed__.set(24, "Active", true)
packed__.set(24, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(24, "BackgroundColor", BrickColor.new(1001))
packed__.set(24, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(24, "BackgroundTransparency", 1)
packed__.set(24, "BorderColor", BrickColor.new(1003))
packed__.set(24, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(24, "BorderSizePixel", 0)
task.wait()
packed__.set(24, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(24, "Size", UDim2.new(0.63999998569488525, 0, 0.63999998569488525, 0))
packed__.set(24, "Transparency", 1)
packed__.set(24, "ZIndex", 3)
packed__.set(25, "Name", "UIAspectRatioConstraint")
packed__.set(26, "Name", "UICorner")
packed__.set(27, "Name", "MinimizeExample")
packed__.set(27, "FontFace", Font.new("rbxasset://fonts/families/LuckiestGuy.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(27, "Text", "Basic")
packed__.set(27, "TextColor", BrickColor.new(1001))
packed__.set(27, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(27, "TextScaled", true)
packed__.set(27, "TextTransparency", 1)
packed__.set(27, "TextWrapped", true)
packed__.set(27, "AnchorPoint", Vector2.new(0, 1))
packed__.set(27, "BackgroundColor", BrickColor.new(1001))
packed__.set(27, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(27, "BorderColor", BrickColor.new(1003))
packed__.set(27, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(27, "BorderSizePixel", 0)
packed__.set(27, "LayoutOrder", 3)
packed__.set(27, "Position", UDim2.new(1, 16, 1, -30))
packed__.set(27, "Size", UDim2.new(0, 30, 0, 30))
packed__.set(27, "Visible", false)
packed__.set(27, "ZIndex", 2)
packed__.set(28, "Name", "ImageLabel")
packed__.set(28, "Image", "rbxassetid://103443388207105")
packed__.set(28, "ImageContent", Content.fromUri("rbxassetid://103443388207105"))
packed__.set(28, "Active", true)
packed__.set(28, "BackgroundColor", BrickColor.new(1001))
packed__.set(28, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(28, "BackgroundTransparency", 1)
task.wait()
packed__.set(28, "BorderColor", BrickColor.new(1003))
packed__.set(28, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(28, "BorderSizePixel", 0)
packed__.set(28, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(28, "Transparency", 1)
packed__.set(28, "ZIndex", 3)
packed__.set(29, "Name", "UIAspectRatioConstraint")
packed__.set(30, "Name", "UICorner")
packed__.set(31, "Name", "ScrollingFrameExampleToFuncs")
packed__.set(31, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(31, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(31, "ScrollBarImageColor3", Color3.new(0, 0, 0))
packed__.set(31, "ScrollBarThickness", 6)
packed__.set(31, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(31, "Active", true)
packed__.set(31, "BackgroundColor", BrickColor.new(1001))
packed__.set(31, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(31, "BackgroundTransparency", 1)
packed__.set(31, "BorderColor", BrickColor.new(1003))
packed__.set(31, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(31, "BorderSizePixel", 0)
packed__.set(31, "Position", UDim2.new(1, 10, 0, 0))
packed__.set(31, "Size", UDim2.new(0, 50, 1, 0))
packed__.set(31, "Transparency", 1)
packed__.set(31, "Visible", false)
packed__.set(31, "ZIndex", 2)
packed__.instances[31]:AddTag("BarColor")
packed__.instances[31]:AddTag("BarTransparency")
packed__.set(32, "Name", "UISizeConstraint")
packed__.set(32, "MinSize", Vector2.new(0, 100))
packed__.set(33, "Name", "UIListLayout")
packed__.set(33, "Padding", UDim.new(0, 5))
task.wait()
packed__.set(33, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(34, "Name", "UIPadding")
packed__.set(34, "PaddingBottom", UDim.new(0, 5))
packed__.set(34, "PaddingLeft", UDim.new(0, 5))
packed__.set(34, "PaddingRight", UDim.new(0, 5))
packed__.set(34, "PaddingTop", UDim.new(0, 5))
packed__.set(35, "Name", "ColorSelector")
packed__.set(35, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(35, "BackgroundColor", BrickColor.new(337))
packed__.set(35, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(35, "BorderColor", BrickColor.new(1003))
packed__.set(35, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(35, "BorderSizePixel", 0)
packed__.set(35, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(35, "Size", UDim2.new(0, 360, 0, 296))
packed__.set(35, "Visible", false)
packed__.set(35, "ZIndex", 1000000)
packed__.instances[35]:AddTag("UIColor1")
packed__.instances[35]:AddTag("UITransparency1")
packed__.set(36, "Name", "ColorSelectorContainer")
packed__.set(36, "BackgroundColor", BrickColor.new(1001))
packed__.set(36, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(36, "BackgroundTransparency", 1)
packed__.set(36, "BorderColor", BrickColor.new(1003))
packed__.set(36, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(36, "BorderSizePixel", 0)
packed__.set(36, "LayoutOrder", 9)
packed__.set(36, "Position", UDim2.new(0, 0, 0.24693700671195984, 0))
packed__.set(36, "Size", UDim2.new(1, 0, 0.12346900254487991, 126))
packed__.set(36, "Transparency", 1)
packed__.set(36, "ZIndex", 1000000)
packed__.set(37, "Name", "RecentColors")
task.wait()
packed__.set(37, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(37, "BackgroundColor", BrickColor.new(1001))
packed__.set(37, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(37, "BackgroundTransparency", 1)
packed__.set(37, "BorderColor", BrickColor.new(1003))
packed__.set(37, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(37, "BorderSizePixel", 0)
packed__.set(37, "LayoutOrder", 3)
packed__.set(37, "Position", UDim2.new(0.74994802474975586, 0, 0.65536099672317505, 0))
packed__.set(37, "Size", UDim2.new(0.50479000806808472, 0, 0.62009501457214355, 0))
packed__.set(37, "Transparency", 1)
packed__.set(37, "ZIndex", 1000000)
packed__.set(38, "Name", "RecentColorTemplate")
packed__.set(38, "Text", "")
packed__.set(38, "TextTransparency", 1)
packed__.set(38, "Active", false)
packed__.set(38, "BackgroundColor", BrickColor.new(1001))
packed__.set(38, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(38, "BorderColor", BrickColor.new(1003))
packed__.set(38, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(38, "BorderSizePixel", 0)
packed__.set(38, "Position", UDim2.new(0.044445101171731949, 0, 0, 0))
packed__.set(38, "Size", UDim2.new(0, 18, 0, 18))
packed__.set(38, "ZIndex", 1000000)
packed__.set(39, "Name", "UIStroke")
packed__.set(39, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(39, "Thickness", 3)
packed__.set(39, "Transparency", 0.75)
packed__.set(39, "ZIndex", 104)
packed__.set(40, "Name", "UIAspectRatioConstraint")
packed__.set(41, "Name", "UICorner")
packed__.set(42, "Name", "UIListLayout")
task.wait()
packed__.set(42, "Padding", UDim.new(0, 7))
packed__.set(42, "Wraps", true)
packed__.set(42, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(42, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(42, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(43, "Name", "PaletaColorImagen")
packed__.set(43, "Image", "http://www.roblox.com/asset/?id=6020299385")
packed__.set(43, "ImageContent", Content.fromUri("http://www.roblox.com/asset/?id=6020299385"))
packed__.set(43, "AutoButtonColor", false)
packed__.set(43, "Active", false)
packed__.set(43, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(43, "BackgroundColor", BrickColor.new(1001))
packed__.set(43, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(43, "BackgroundTransparency", 1)
packed__.set(43, "BorderSizePixel", 0)
packed__.set(43, "LayoutOrder", 1)
packed__.set(43, "Position", UDim2.new(0.23373199999332428, 0, 0.5, 0))
packed__.set(43, "Selectable", false)
packed__.set(43, "Size", UDim2.new(0.45538899302482605, 0, 1.346250057220459, 0))
packed__.set(43, "Transparency", 1)
packed__.set(43, "ZIndex", 1000000)
packed__.set(44, "Name", "PaletaColorImagenSelect")
packed__.set(44, "Text", "")
packed__.set(44, "TextTransparency", 1)
packed__.set(44, "Active", false)
packed__.set(44, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(44, "BackgroundColor", BrickColor.new(1003))
packed__.set(44, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(44, "BackgroundTransparency", 0.89999997615814209)
packed__.set(44, "BorderColor", BrickColor.new(1003))
packed__.set(44, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(44, "BorderSizePixel", 0)
task.wait()
packed__.set(44, "Position", UDim2.new(0.5, 0, 0.53257900476455688, 0))
packed__.set(44, "Size", UDim2.new(0, 5, 0, 5))
packed__.set(44, "Transparency", 0.89999997615814209)
packed__.set(44, "ZIndex", 1000000)
packed__.set(45, "Name", "UIStroke")
packed__.set(45, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(45, "Thickness", 2)
packed__.set(45, "Transparency", 0.5)
packed__.set(45, "ZIndex", 104)
packed__.set(46, "Name", "UIAspectRatioConstraint")
packed__.set(47, "Name", "UICorner")
packed__.set(48, "Name", "UIStroke")
packed__.set(48, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(48, "Thickness", 4)
packed__.set(48, "Transparency", 0.75)
packed__.set(49, "Name", "UIAspectRatioConstraint")
packed__.set(50, "Name", "UICorner")
packed__.set(50, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(50, "BottomRightRadius", UDim.new(1, 0))
packed__.set(50, "CornerRadius", UDim.new(1, 0))
packed__.set(50, "TopLeftRadius", UDim.new(1, 0))
packed__.set(50, "TopRightRadius", UDim.new(1, 0))
packed__.set(51, "Name", "OscuridadBar")
packed__.set(51, "Image", "rbxassetid://3570695787")
packed__.set(51, "ImageContent", Content.fromUri("rbxassetid://3570695787"))
packed__.set(51, "ImageTransparency", 1)
packed__.set(51, "ScaleType", Enum.ScaleType.Slice)
packed__.set(51, "SliceCenter", Rect.new(100, 100, 100, 100))
packed__.set(51, "AutoButtonColor", false)
packed__.set(51, "Active", false)
packed__.set(51, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(51, "BackgroundColor", BrickColor.new(1001))
task.wait()
packed__.set(51, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(51, "BorderSizePixel", 0)
packed__.set(51, "LayoutOrder", 2)
packed__.set(51, "Position", UDim2.new(0.74994802474975586, 0, 0.084763303399085999, 0))
packed__.set(51, "Selectable", false)
packed__.set(51, "Size", UDim2.new(0.4946410059928894, 0, 0.061447300016880035, 0))
packed__.set(51, "ZIndex", 1000000)
packed__.set(52, "Name", "OscuridadBarSelect")
packed__.set(52, "Text", "")
packed__.set(52, "TextTransparency", 1)
packed__.set(52, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(52, "BackgroundColor", BrickColor.new(1001))
packed__.set(52, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(52, "BorderColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(52, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(52, "Size", UDim2.new(0, 9, 0.5, 18))
packed__.set(52, "ZIndex", 1000000)
packed__.set(53, "Name", "UIStroke")
packed__.set(53, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(53, "Thickness", 2)
packed__.set(53, "Transparency", 0.75)
packed__.set(53, "ZIndex", 104)
packed__.set(54, "Name", "UICorner")
packed__.set(55, "Name", "UICorner")
packed__.set(56, "Name", "UIStroke")
packed__.set(56, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(56, "Thickness", 3)
packed__.set(56, "Transparency", 0.75)
packed__.set(57, "Name", "UIGradient")
packed__.set(57, "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))}))
packed__.set(58, "Name", "ResultFrame")
packed__.set(58, "AnchorPoint", Vector2.new(0.5, 0.5))
task.wait()
packed__.set(58, "BackgroundColor", BrickColor.new(1001))
packed__.set(58, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(58, "BorderColor", BrickColor.new(1003))
packed__.set(58, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(58, "BorderSizePixel", 0)
packed__.set(58, "LayoutOrder", 3)
packed__.set(58, "Position", UDim2.new(0.74994802474975586, 0, 0.2280610054731369, 0))
packed__.set(58, "Size", UDim2.new(0.4946410059928894, 0, 0.061447300016880035, 0))
packed__.set(58, "ZIndex", 1000000)
packed__.set(59, "Name", "UICorner")
packed__.set(60, "Name", "UIStroke")
packed__.set(60, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(60, "Thickness", 3)
packed__.set(60, "Transparency", 0.75)
packed__.set(61, "Name", "UIListLayout")
packed__.set(61, "Padding", UDim.new(0, 15))
packed__.set(61, "Wraps", true)
packed__.set(61, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(61, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(61, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(62, "Name", "UIPadding")
packed__.set(62, "PaddingBottom", UDim.new(0, 6))
packed__.set(62, "PaddingLeft", UDim.new(0, 6))
packed__.set(62, "PaddingRight", UDim.new(0, 6))
packed__.set(62, "PaddingTop", UDim.new(0, 6))
packed__.set(63, "Name", "Buttons")
packed__.set(63, "BackgroundColor", BrickColor.new(1001))
packed__.set(63, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(63, "BackgroundTransparency", 1)
packed__.set(63, "BorderColor", BrickColor.new(1003))
packed__.set(63, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(63, "BorderSizePixel", 0)
task.wait()
packed__.set(63, "LayoutOrder", 10)
packed__.set(63, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(63, "Transparency", 1)
packed__.set(63, "ZIndex", 1000000)
packed__.set(64, "Name", "UIPadding")
packed__.set(64, "PaddingBottom", UDim.new(0, 3))
packed__.set(64, "PaddingLeft", UDim.new(0, 3))
packed__.set(64, "PaddingRight", UDim.new(0, 3))
packed__.set(64, "PaddingTop", UDim.new(0, 3))
packed__.set(65, "Name", "UIListLayout")
packed__.set(65, "Padding", UDim.new(0, 5))
packed__.set(65, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(65, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(65, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(65, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(66, "Name", "Cancel")
packed__.set(66, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(66, "Text", "Cancel")
packed__.set(66, "TextColor", BrickColor.new(1003))
packed__.set(66, "TextColor3", Color3.new(0, 0, 0))
packed__.set(66, "TextScaled", true)
packed__.set(66, "TextSize", 14)
packed__.set(66, "TextWrapped", true)
packed__.set(66, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(66, "BackgroundColor", BrickColor.new(1007))
packed__.set(66, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(66, "BackgroundTransparency", 0.80000001192092896)
packed__.set(66, "BorderColor", BrickColor.new(1003))
packed__.set(66, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(66, "BorderSizePixel", 0)
packed__.set(66, "LayoutOrder", 1)
packed__.set(66, "Position", UDim2.new(0.28326201438903809, 0, 0.8963959813117981, 0))
task.wait()
packed__.set(66, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(66, "Transparency", 0.80000001192092896)
packed__.set(66, "ZIndex", 1000000)
packed__.instances[66]:AddTag("UIColor2")
packed__.instances[66]:AddTag("UITransparency2")
packed__.set(67, "Name", "UICorner")
packed__.set(68, "Name", "Confirm")
packed__.set(68, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(68, "Text", "Confirm")
packed__.set(68, "TextColor", BrickColor.new(1003))
packed__.set(68, "TextColor3", Color3.new(0, 0, 0))
packed__.set(68, "TextScaled", true)
packed__.set(68, "TextSize", 14)
packed__.set(68, "TextWrapped", true)
packed__.set(68, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(68, "BackgroundColor", BrickColor.new(1007))
packed__.set(68, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(68, "BackgroundTransparency", 0.80000001192092896)
packed__.set(68, "BorderColor", BrickColor.new(1003))
packed__.set(68, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(68, "BorderSizePixel", 0)
packed__.set(68, "LayoutOrder", 2)
packed__.set(68, "Position", UDim2.new(0.72102999687194824, 0, 0.8963959813117981, 0))
packed__.set(68, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(68, "Transparency", 0.80000001192092896)
packed__.set(68, "ZIndex", 1000000)
packed__.instances[68]:AddTag("UIColor2")
packed__.instances[68]:AddTag("UITransparency2")
packed__.set(69, "Name", "UICorner")
packed__.set(70, "Name", "UIListLayout")
packed__.set(70, "Padding", UDim.new(0, 5))
packed__.set(70, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
task.wait()
packed__.set(70, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(71, "Name", "Information")
packed__.set(71, "BackgroundColor", BrickColor.new(1007))
packed__.set(71, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(71, "BackgroundTransparency", 0.80000001192092896)
packed__.set(71, "BorderColor", BrickColor.new(1003))
packed__.set(71, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(71, "BorderSizePixel", 0)
packed__.set(71, "LayoutOrder", 1)
packed__.set(71, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(71, "Transparency", 0.80000001192092896)
packed__.set(71, "ZIndex", 1000000)
packed__.instances[71]:AddTag("UIColor2")
packed__.instances[71]:AddTag("UITransparency2")
packed__.set(72, "Name", "UIPadding")
packed__.set(72, "PaddingBottom", UDim.new(0, 6))
packed__.set(72, "PaddingLeft", UDim.new(0, 6))
packed__.set(72, "PaddingRight", UDim.new(0, 6))
packed__.set(72, "PaddingTop", UDim.new(0, 6))
packed__.set(73, "Name", "UICorner")
packed__.set(74, "Name", "TextLabel")
packed__.set(74, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(74, "Text", "Color selector")
packed__.set(74, "TextColor", BrickColor.new(1003))
packed__.set(74, "TextColor3", Color3.new(0, 0, 0))
packed__.set(74, "TextScaled", true)
packed__.set(74, "TextSize", 14)
packed__.set(74, "TextWrapped", true)
packed__.set(74, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(74, "BackgroundColor", BrickColor.new(1001))
packed__.set(74, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(74, "BackgroundTransparency", 1)
task.wait()
packed__.set(74, "BorderColor", BrickColor.new(1003))
packed__.set(74, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(74, "BorderSizePixel", 0)
packed__.set(74, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(74, "Transparency", 1)
packed__.set(74, "ZIndex", 1000000)
packed__.set(75, "Name", "UITextSizeConstraint")
packed__.set(75, "MaxTextSize", 20)
packed__.set(76, "Name", "Hex")
packed__.set(76, "BackgroundColor", BrickColor.new(1007))
packed__.set(76, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(76, "BackgroundTransparency", 0.80000001192092896)
packed__.set(76, "BorderColor", BrickColor.new(1003))
packed__.set(76, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(76, "BorderSizePixel", 0)
packed__.set(76, "LayoutOrder", 2)
packed__.set(76, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(76, "Transparency", 0.80000001192092896)
packed__.set(76, "ZIndex", 1000000)
packed__.instances[76]:AddTag("UIColor2")
packed__.instances[76]:AddTag("UITransparency2")
packed__.set(77, "Name", "UIPadding")
packed__.set(77, "PaddingBottom", UDim.new(0, 5))
packed__.set(77, "PaddingLeft", UDim.new(0, 5))
packed__.set(77, "PaddingRight", UDim.new(0, 5))
packed__.set(77, "PaddingTop", UDim.new(0, 5))
packed__.set(78, "Name", "Label")
packed__.set(78, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(78, "Text", "Hex")
packed__.set(78, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(78, "TextScaled", true)
packed__.set(78, "TextSize", 24)
task.wait()
packed__.set(78, "TextWrapped", true)
packed__.set(78, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(78, "Active", true)
packed__.set(78, "BackgroundColor", BrickColor.new(1001))
packed__.set(78, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(78, "BackgroundTransparency", 1)
packed__.set(78, "Size", UDim2.new(0, 150, 1, 0))
packed__.set(78, "Transparency", 1)
packed__.set(78, "ZIndex", 1000000)
packed__.set(79, "Name", "UIPadding")
packed__.set(79, "PaddingBottom", UDim.new(0, 2))
packed__.set(79, "PaddingLeft", UDim.new(0, 8))
packed__.set(79, "PaddingRight", UDim.new(0, 2))
packed__.set(79, "PaddingTop", UDim.new(0, 2))
packed__.set(80, "Name", "UICorner")
packed__.set(81, "Name", "TextBox")
packed__.set(81, "ClearTextOnFocus", false)
packed__.set(81, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(81, "PlaceholderColor3", Color3.new(0, 0, 0))
packed__.set(81, "Text", "#ffffff")
packed__.set(81, "TextColor", BrickColor.new(1003))
packed__.set(81, "TextColor3", Color3.new(0, 0, 0))
packed__.set(81, "TextScaled", true)
packed__.set(81, "TextSize", 14)
packed__.set(81, "TextWrapped", true)
packed__.set(81, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(81, "BackgroundColor", BrickColor.new(1007))
packed__.set(81, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(81, "BackgroundTransparency", 0.80000001192092896)
packed__.set(81, "BorderColor", BrickColor.new(1003))
packed__.set(81, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(81, "BorderSizePixel", 0)
task.wait()
packed__.set(81, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(81, "Size", UDim2.new(0, 150, 1, 0))
packed__.set(81, "Transparency", 0.80000001192092896)
packed__.set(81, "ZIndex", 1000000)
packed__.instances[81]:AddTag("UIColor2")
packed__.instances[81]:AddTag("UITransparency2")
packed__.set(82, "Name", "UICorner")
packed__.set(83, "Name", "UIPadding")
packed__.set(83, "PaddingBottom", UDim.new(0, 6))
packed__.set(83, "PaddingLeft", UDim.new(0, 6))
packed__.set(83, "PaddingRight", UDim.new(0, 6))
packed__.set(83, "PaddingTop", UDim.new(0, 6))
packed__.set(84, "Name", "UICorner")
packed__.set(85, "Name", "MenuExample")
packed__.set(85, "Text", "")
packed__.set(85, "TextTransparency", 1)
packed__.set(85, "AutoButtonColor", false)
packed__.set(85, "BackgroundColor", BrickColor.new(337))
packed__.set(85, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(85, "BorderColor", BrickColor.new(1003))
packed__.set(85, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(85, "BorderSizePixel", 0)
packed__.set(85, "LayoutOrder", 2)
packed__.set(85, "Position", UDim2.new(0.74043101072311401, 0, 0.041184201836585999, 0))
packed__.set(85, "Size", UDim2.new(0, 300, 0, 300))
packed__.set(85, "Visible", false)
packed__.set(85, "ZIndex", 1000000)
packed__.instances[85]:AddTag("UIColor1")
packed__.instances[85]:AddTag("UITransparency1")
packed__.set(86, "Name", "ScrollingFrame")
packed__.set(86, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(86, "HorizontalScrollBarInset", Enum.ScrollBarInset.Always)
task.wait()
packed__.set(86, "ScrollBarImageColor3", Color3.new(0, 0, 0))
packed__.set(86, "ScrollBarImageTransparency", 0.5)
packed__.set(86, "VerticalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(86, "Active", true)
packed__.set(86, "BackgroundColor", BrickColor.new(1001))
packed__.set(86, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(86, "BackgroundTransparency", 1)
packed__.set(86, "BorderColor", BrickColor.new(1003))
packed__.set(86, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(86, "BorderSizePixel", 0)
packed__.set(86, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(86, "Transparency", 1)
packed__.set(86, "ZIndex", 10000000)
packed__.instances[86]:AddTag("BarColor")
packed__.set(87, "Name", "UIListLayout")
packed__.set(87, "Padding", UDim.new(0, 5))
packed__.set(87, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(87, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(88, "Name", "Information")
packed__.set(88, "BackgroundColor", BrickColor.new(1007))
packed__.set(88, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(88, "BackgroundTransparency", 0.80000001192092896)
packed__.set(88, "BorderColor", BrickColor.new(1003))
packed__.set(88, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(88, "BorderSizePixel", 0)
packed__.set(88, "LayoutOrder", 1)
packed__.set(88, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(88, "Transparency", 0.80000001192092896)
packed__.set(88, "ZIndex", 10000000)
packed__.instances[88]:AddTag("UIColor2")
packed__.instances[88]:AddTag("UITransparency2")
packed__.set(89, "Name", "UIPadding")
task.wait()
packed__.set(89, "PaddingBottom", UDim.new(0, 6))
packed__.set(89, "PaddingLeft", UDim.new(0, 6))
packed__.set(89, "PaddingRight", UDim.new(0, 6))
packed__.set(89, "PaddingTop", UDim.new(0, 6))
packed__.set(90, "Name", "UICorner")
packed__.set(91, "Name", "TextLabel")
packed__.set(91, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(91, "Text", "Color selector")
packed__.set(91, "TextColor", BrickColor.new(1003))
packed__.set(91, "TextColor3", Color3.new(0, 0, 0))
packed__.set(91, "TextScaled", true)
packed__.set(91, "TextSize", 14)
packed__.set(91, "TextWrapped", true)
packed__.set(91, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(91, "BackgroundColor", BrickColor.new(1001))
packed__.set(91, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(91, "BackgroundTransparency", 1)
packed__.set(91, "BorderColor", BrickColor.new(1003))
packed__.set(91, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(91, "BorderSizePixel", 0)
packed__.set(91, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(91, "Transparency", 1)
packed__.set(91, "ZIndex", 10000000)
packed__.set(92, "Name", "UITextSizeConstraint")
packed__.set(92, "MaxTextSize", 20)
packed__.set(93, "Name", "UIPadding")
packed__.set(93, "PaddingBottom", UDim.new(0, 6))
packed__.set(93, "PaddingLeft", UDim.new(0, 6))
packed__.set(93, "PaddingRight", UDim.new(0, 6))
packed__.set(93, "PaddingTop", UDim.new(0, 6))
packed__.set(94, "Name", "UICorner")
packed__.set(95, "Name", "NotificationFrame")
task.wait()
packed__.set(95, "BackgroundColor", BrickColor.new(1001))
packed__.set(95, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(95, "BackgroundTransparency", 1)
packed__.set(95, "BorderColor", BrickColor.new(1003))
packed__.set(95, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(95, "BorderSizePixel", 0)
packed__.set(95, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(95, "Transparency", 1)
packed__.set(95, "ZIndex", 3)
packed__.set(96, "Name", "UIPadding")
packed__.set(96, "PaddingBottom", UDim.new(0, 20))
packed__.set(96, "PaddingLeft", UDim.new(0, 20))
packed__.set(96, "PaddingRight", UDim.new(0, 20))
packed__.set(96, "PaddingTop", UDim.new(0, 20))
packed__.set(97, "Name", "UIListLayout")
packed__.set(97, "Padding", UDim.new(0, 5))
packed__.set(97, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(97, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(98, "Name", "FastAccess")
packed__.set(98, "Text", "")
packed__.set(98, "TextTransparency", 1)
packed__.set(98, "AutoButtonColor", false)
packed__.set(98, "BackgroundColor", BrickColor.new(337))
packed__.set(98, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(98, "BorderColor", BrickColor.new(1003))
packed__.set(98, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(98, "BorderSizePixel", 0)
packed__.set(98, "Position", UDim2.new(0, 10, 0, 10))
packed__.set(98, "Size", UDim2.new(0, 370, 0, 100))
packed__.set(98, "Visible", false)
packed__.instances[98]:AddTag("UIColor1")
packed__.instances[98]:AddTag("UITransparency1")
task.wait()
packed__.set(99, "Name", "Buttons")
packed__.set(99, "AutomaticCanvasSize", Enum.AutomaticSize.X)
packed__.set(99, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(99, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(99, "ScrollBarImageColor3", Color3.new(0.64705884456634521, 0.30980393290519714, 0.30980393290519714))
packed__.set(99, "ScrollBarImageTransparency", 0.5)
packed__.set(99, "ScrollBarThickness", 10)
packed__.set(99, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(99, "Active", true)
packed__.set(99, "BackgroundColor", BrickColor.new(1001))
packed__.set(99, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(99, "BackgroundTransparency", 1)
packed__.set(99, "BorderColor", BrickColor.new(1003))
packed__.set(99, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(99, "BorderSizePixel", 0)
packed__.set(99, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(99, "Transparency", 1)
packed__.instances[99]:AddTag("BarColor")
packed__.instances[99]:AddTag("BarTransparency")
packed__.set(100, "Name", "UIPadding")
packed__.set(100, "PaddingBottom", UDim.new(0, 6))
packed__.set(100, "PaddingLeft", UDim.new(0, 6))
packed__.set(100, "PaddingRight", UDim.new(0, 6))
packed__.set(100, "PaddingTop", UDim.new(0, 6))
packed__.set(101, "Name", "ExampleBoolean")
packed__.set(101, "BackgroundColor", BrickColor.new(1007))
packed__.set(101, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(101, "BackgroundTransparency", 0.80000001192092896)
packed__.set(101, "BorderColor", BrickColor.new(1003))
packed__.set(101, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(101, "BorderSizePixel", 0)
packed__.set(101, "LayoutOrder", 3)
task.wait()
packed__.set(101, "Position", UDim2.new(0.17808699607849121, 0, 0.071620598435401917, 0))
packed__.set(101, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(101, "Transparency", 0.80000001192092896)
packed__.instances[101]:AddTag("UIColor2")
packed__.instances[101]:AddTag("UITransparency2")
packed__.set(102, "Name", "UIAspectRatioConstraint")
packed__.set(102, "AspectRatio", 2)
packed__.set(103, "Name", "TextButton")
packed__.set(103, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(103, "Text", "on")
packed__.set(103, "TextColor", BrickColor.new(1003))
packed__.set(103, "TextColor3", Color3.new(0, 0, 0))
packed__.set(103, "TextScaled", true)
packed__.set(103, "TextSize", 14)
packed__.set(103, "TextWrapped", true)
packed__.set(103, "AnchorPoint", Vector2.new(1, 0))
packed__.set(103, "BackgroundColor", BrickColor.new(1001))
packed__.set(103, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(103, "BackgroundTransparency", 1)
packed__.set(103, "BorderColor", BrickColor.new(1003))
packed__.set(103, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(103, "BorderSizePixel", 0)
packed__.set(103, "Position", UDim2.new(1, 0, 0, 0))
packed__.set(103, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(103, "Transparency", 1)
packed__.set(104, "Name", "ExampleTextBox")
packed__.set(104, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(104, "BackgroundColor", BrickColor.new(1007))
packed__.set(104, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(104, "BackgroundTransparency", 0.80000001192092896)
packed__.set(104, "BorderColor", BrickColor.new(1003))
packed__.set(104, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
task.wait()
packed__.set(104, "BorderSizePixel", 0)
packed__.set(104, "LayoutOrder", 3)
packed__.set(104, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(104, "Size", UDim2.new(0, 5, 1, 0))
packed__.set(104, "Transparency", 0.80000001192092896)
packed__.instances[104]:AddTag("UIColor2")
packed__.instances[104]:AddTag("UITransparency2")
packed__.set(105, "Name", "UICorner")
packed__.set(106, "Name", "TextLabel")
packed__.set(106, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(106, "TextColor", BrickColor.new(1003))
packed__.set(106, "TextColor3", Color3.new(0, 0, 0))
packed__.set(106, "TextScaled", true)
packed__.set(106, "TextSize", 14)
packed__.set(106, "TextWrapped", true)
packed__.set(106, "BackgroundColor", BrickColor.new(1001))
packed__.set(106, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(106, "BackgroundTransparency", 1)
packed__.set(106, "BorderColor", BrickColor.new(1003))
packed__.set(106, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(106, "BorderSizePixel", 0)
packed__.set(106, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(106, "Transparency", 1)
packed__.set(107, "Name", "UICorner")
packed__.set(108, "Name", "ExampleTextBox")
packed__.set(108, "BackgroundColor", BrickColor.new(1007))
packed__.set(108, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(108, "BackgroundTransparency", 0.80000001192092896)
packed__.set(108, "BorderColor", BrickColor.new(1003))
packed__.set(108, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(108, "BorderSizePixel", 0)
packed__.set(108, "LayoutOrder", 3)
task.wait()
packed__.set(108, "Position", UDim2.new(0.17808699607849121, 0, 0.071620598435401917, 0))
packed__.set(108, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(108, "Transparency", 0.80000001192092896)
packed__.instances[108]:AddTag("UIColor2")
packed__.instances[108]:AddTag("UITransparency2")
packed__.set(109, "Name", "UIAspectRatioConstraint")
packed__.set(109, "AspectRatio", 2)
packed__.set(110, "Name", "ExampleTextBox")
packed__.set(110, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(110, "BackgroundColor", BrickColor.new(1007))
packed__.set(110, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(110, "BackgroundTransparency", 0.80000001192092896)
packed__.set(110, "BorderColor", BrickColor.new(1003))
packed__.set(110, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(110, "BorderSizePixel", 0)
packed__.set(110, "LayoutOrder", 3)
packed__.set(110, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(110, "Size", UDim2.new(0, 5, 1, 0))
packed__.set(110, "Transparency", 0.80000001192092896)
packed__.instances[110]:AddTag("UIColor2")
packed__.instances[110]:AddTag("UITransparency2")
packed__.set(111, "Name", "UICorner")
packed__.set(112, "Name", "TextLabel")
packed__.set(112, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(112, "TextColor", BrickColor.new(1003))
packed__.set(112, "TextColor3", Color3.new(0, 0, 0))
packed__.set(112, "TextScaled", true)
packed__.set(112, "TextSize", 14)
packed__.set(112, "TextWrapped", true)
packed__.set(112, "BackgroundColor", BrickColor.new(1001))
packed__.set(112, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(112, "BackgroundTransparency", 1)
task.wait()
packed__.set(112, "BorderColor", BrickColor.new(1003))
packed__.set(112, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(112, "BorderSizePixel", 0)
packed__.set(112, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(112, "Transparency", 1)
packed__.set(113, "Name", "TextBox")
packed__.set(113, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(113, "Text", "Text box")
packed__.set(113, "TextColor", BrickColor.new(1003))
packed__.set(113, "TextColor3", Color3.new(0, 0, 0))
packed__.set(113, "TextScaled", true)
packed__.set(113, "TextSize", 14)
packed__.set(113, "TextWrapped", true)
packed__.set(113, "AnchorPoint", Vector2.new(1, 0))
packed__.set(113, "BackgroundColor", BrickColor.new(1001))
packed__.set(113, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(113, "BackgroundTransparency", 1)
packed__.set(113, "BorderColor", BrickColor.new(1003))
packed__.set(113, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(113, "BorderSizePixel", 0)
packed__.set(113, "Position", UDim2.new(1, 0, 0, 0))
packed__.set(113, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(113, "Transparency", 1)
packed__.set(114, "Name", "UICorner")
packed__.set(115, "Name", "ExampleButton")
packed__.set(115, "TextScaled", true)
packed__.set(115, "TextWrapped", true)
packed__.set(115, "BackgroundColor", BrickColor.new(1007))
packed__.set(115, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(115, "BackgroundTransparency", 0.80000001192092896)
packed__.set(115, "BorderColor", BrickColor.new(1003))
packed__.set(115, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
task.wait()
packed__.set(115, "BorderSizePixel", 0)
packed__.set(115, "LayoutOrder", 3)
packed__.set(115, "Position", UDim2.new(-0.031145399436354637, 0, 0.071620598435401917, 0))
packed__.set(115, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(115, "Transparency", 0.80000001192092896)
packed__.instances[115]:AddTag("UIColor2")
packed__.instances[115]:AddTag("UITransparency2")
packed__.set(116, "Name", "UIAspectRatioConstraint")
packed__.set(117, "Name", "UICorner")
packed__.set(118, "Name", "UIListLayout")
packed__.set(118, "Padding", UDim.new(0, 6))
packed__.set(118, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(118, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(119, "Name", "UICorner")
packed__.set(120, "Name", "ToolBar")
packed__.set(120, "Text", "")
packed__.set(120, "TextTransparency", 1)
packed__.set(120, "AutoButtonColor", false)
packed__.set(120, "AnchorPoint", Vector2.new(0, 1))
packed__.set(120, "BackgroundColor", BrickColor.new(337))
packed__.set(120, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(120, "BorderColor", BrickColor.new(1003))
packed__.set(120, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(120, "BorderSizePixel", 0)
packed__.set(120, "Position", UDim2.new(0, 10, 1, -10))
packed__.set(120, "Size", UDim2.new(0, 350, 0, 100))
packed__.instances[120]:AddTag("UIColor1")
packed__.instances[120]:AddTag("UITransparency1")
packed__.set(121, "Name", "UICorner")
packed__.set(122, "Name", "ScrollingFrame")
packed__.set(122, "AutomaticCanvasSize", Enum.AutomaticSize.X)
packed__.set(122, "CanvasSize", UDim2.new(0, 0, 0, 0))
task.wait()
packed__.set(122, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(122, "ScrollBarImageColor3", Color3.new(0.64705884456634521, 0.30980393290519714, 0.30980393290519714))
packed__.set(122, "ScrollBarImageTransparency", 0.5)
packed__.set(122, "ScrollBarThickness", 10)
packed__.set(122, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(122, "Active", true)
packed__.set(122, "BackgroundColor", BrickColor.new(1001))
packed__.set(122, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(122, "BackgroundTransparency", 1)
packed__.set(122, "BorderColor", BrickColor.new(1003))
packed__.set(122, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(122, "BorderSizePixel", 0)
packed__.set(122, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(122, "Transparency", 1)
packed__.instances[122]:AddTag("BarColor")
packed__.instances[122]:AddTag("BarTransparency")
packed__.set(123, "Name", "nativesettings")
packed__.set(123, "TextTransparency", 0.80000001192092896)
packed__.set(123, "BackgroundColor", BrickColor.new(1007))
packed__.set(123, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(123, "BackgroundTransparency", 0.80000001192092896)
packed__.set(123, "BorderColor", BrickColor.new(1003))
packed__.set(123, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(123, "BorderSizePixel", 0)
packed__.set(123, "LayoutOrder", 6)
packed__.set(123, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(123, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(123, "Transparency", 0.80000001192092896)
packed__.instances[123]:AddTag("UIColor2")
packed__.instances[123]:AddTag("UITransparency2")
packed__.set(124, "Name", "UIAspectRatioConstraint")
packed__.set(125, "Name", "add")
task.wait()
packed__.set(125, "Image", "rbxassetid://12365668909")
packed__.set(125, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(125, "ImageRectOffset", Vector2.new(0, 72))
packed__.set(125, "ImageRectSize", Vector2.new(72, 72))
packed__.set(125, "Active", true)
packed__.set(125, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(125, "BackgroundColor", BrickColor.new(1007))
packed__.set(125, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(125, "BackgroundTransparency", 1)
packed__.set(125, "BorderColor", BrickColor.new(1003))
packed__.set(125, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(125, "BorderSizePixel", 0)
packed__.set(125, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(125, "Size", UDim2.new(0.75, 0, 0.75, 0))
packed__.set(125, "Transparency", 1)
packed__.set(126, "Name", "UICorner")
packed__.set(127, "Name", "UIPadding")
packed__.set(127, "PaddingBottom", UDim.new(0, 6))
packed__.set(127, "PaddingLeft", UDim.new(0, 6))
packed__.set(127, "PaddingRight", UDim.new(0, 6))
packed__.set(127, "PaddingTop", UDim.new(0, 6))
packed__.set(128, "Name", "models")
packed__.set(128, "TextTransparency", 1)
packed__.set(128, "BackgroundColor", BrickColor.new(1007))
packed__.set(128, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(128, "BackgroundTransparency", 0.80000001192092896)
packed__.set(128, "BorderColor", BrickColor.new(1003))
packed__.set(128, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(128, "BorderSizePixel", 0)
packed__.set(128, "LayoutOrder", 1)
packed__.set(128, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(128, "Size", UDim2.new(0, 1000, 1, 0))
task.wait()
packed__.set(128, "Transparency", 0.80000001192092896)
packed__.instances[128]:AddTag("UIColor2")
packed__.instances[128]:AddTag("UITransparency2")
packed__.set(129, "Name", "UIAspectRatioConstraint")
packed__.set(130, "Name", "Frame")
packed__.set(130, "Active", true)
packed__.set(130, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(130, "BackgroundColor", BrickColor.new(1001))
packed__.set(130, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(130, "BackgroundTransparency", 1)
packed__.set(130, "BorderColor", BrickColor.new(1003))
packed__.set(130, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(130, "BorderSizePixel", 0)
packed__.set(130, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(130, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(130, "Transparency", 1)
packed__.set(131, "Name", "UICorner")
packed__.set(131, "BottomLeftRadius", UDim.new(0, 12))
packed__.set(131, "BottomRightRadius", UDim.new(0, 12))
packed__.set(131, "CornerRadius", UDim.new(0, 12))
packed__.set(131, "TopLeftRadius", UDim.new(0, 12))
packed__.set(131, "TopRightRadius", UDim.new(0, 12))
packed__.set(132, "Name", "UICorner")
packed__.set(133, "Name", "settings")
packed__.set(133, "TextTransparency", 0.80000001192092896)
packed__.set(133, "BackgroundColor", BrickColor.new(1007))
packed__.set(133, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(133, "BackgroundTransparency", 0.80000001192092896)
packed__.set(133, "BorderColor", BrickColor.new(1003))
packed__.set(133, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(133, "BorderSizePixel", 0)
packed__.set(133, "LayoutOrder", 5)
task.wait()
packed__.set(133, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(133, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(133, "Transparency", 0.80000001192092896)
packed__.instances[133]:AddTag("UIColor2")
packed__.instances[133]:AddTag("UITransparency2")
packed__.set(134, "Name", "UIAspectRatioConstraint")
packed__.set(135, "Name", "add")
packed__.set(135, "Image", "rbxassetid://12365668909")
packed__.set(135, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(135, "ImageRectOffset", Vector2.new(0, 72))
packed__.set(135, "ImageRectSize", Vector2.new(72, 72))
packed__.set(135, "Active", true)
packed__.set(135, "BackgroundColor", BrickColor.new(1007))
packed__.set(135, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(135, "BackgroundTransparency", 1)
packed__.set(135, "BorderColor", BrickColor.new(1003))
packed__.set(135, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(135, "BorderSizePixel", 0)
packed__.set(135, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(135, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(135, "Transparency", 1)
packed__.set(136, "Name", "UICorner")
packed__.set(137, "Name", "material")
packed__.set(137, "Text", "")
packed__.set(137, "TextTransparency", 1)
packed__.set(137, "BackgroundColor", BrickColor.new(1007))
packed__.set(137, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(137, "BackgroundTransparency", 0.80000001192092896)
packed__.set(137, "BorderColor", BrickColor.new(1003))
packed__.set(137, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(137, "BorderSizePixel", 0)
packed__.set(137, "LayoutOrder", 4)
task.wait()
packed__.set(137, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(137, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(137, "Transparency", 0.80000001192092896)
packed__.instances[137]:AddTag("UIColor2")
packed__.instances[137]:AddTag("UITransparency2")
packed__.set(138, "Name", "UIAspectRatioConstraint")
packed__.set(139, "Name", "Frame")
packed__.set(139, "Active", true)
packed__.set(139, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(139, "BackgroundColor", BrickColor.new(1001))
packed__.set(139, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(139, "BackgroundTransparency", 1)
packed__.set(139, "BorderColor", BrickColor.new(1003))
packed__.set(139, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(139, "BorderSizePixel", 0)
packed__.set(139, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(139, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(139, "Transparency", 1)
packed__.set(140, "Name", "Model")
packed__.set(140, "WorldPivot", CFrame.new(0, 0, -0.99223202466964722, 1, 0, 0, 0, 1, 0, 0, 0, 1))
packed__.set(141, "Name", "Part")
packed__.set(141, "BottomSurface", Enum.SurfaceType.Smooth)
packed__.set(141, "CFrame", CFrame.new(0, 0, -0.99223202466964722, 1, 0, 0, 0, 1, 0, 0, 0, 1))
packed__.set(141, "Color", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(141, "Size", Vector3.new(1, 1, 1))
packed__.set(141, "TopSurface", Enum.SurfaceType.Smooth)
packed__.set(142, "Name", "UICorner")
packed__.set(142, "BottomLeftRadius", UDim.new(0, 12))
packed__.set(142, "BottomRightRadius", UDim.new(0, 12))
packed__.set(142, "CornerRadius", UDim.new(0, 12))
packed__.set(142, "TopLeftRadius", UDim.new(0, 12))
packed__.set(142, "TopRightRadius", UDim.new(0, 12))
task.wait()
packed__.set(143, "Name", "UICorner")
packed__.set(144, "Name", "color")
packed__.set(144, "TextTransparency", 0.80000001192092896)
packed__.set(144, "BackgroundColor", BrickColor.new(1007))
packed__.set(144, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(144, "BackgroundTransparency", 0.80000001192092896)
packed__.set(144, "BorderColor", BrickColor.new(1003))
packed__.set(144, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(144, "BorderSizePixel", 0)
packed__.set(144, "LayoutOrder", 3)
packed__.set(144, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(144, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(144, "Transparency", 0.80000001192092896)
packed__.instances[144]:AddTag("UIColor2")
packed__.instances[144]:AddTag("UITransparency2")
packed__.set(145, "Name", "UIAspectRatioConstraint")
packed__.set(146, "Name", "Frame")
packed__.set(146, "Active", true)
packed__.set(146, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(146, "BackgroundColor", BrickColor.new(1001))
packed__.set(146, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(146, "BorderColor", BrickColor.new(1003))
packed__.set(146, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(146, "BorderSizePixel", 0)
packed__.set(146, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(146, "Size", UDim2.new(0.80000001192092896, 0, 0.80000001192092896, 0))
packed__.set(147, "Name", "UICorner")
packed__.set(147, "BottomLeftRadius", UDim.new(0, 12))
packed__.set(147, "BottomRightRadius", UDim.new(0, 12))
packed__.set(147, "CornerRadius", UDim.new(0, 12))
packed__.set(147, "TopLeftRadius", UDim.new(0, 12))
packed__.set(147, "TopRightRadius", UDim.new(0, 12))
task.wait()
packed__.set(148, "Name", "UICorner")
packed__.set(149, "Name", "tools")
packed__.set(149, "TextTransparency", 1)
packed__.set(149, "BackgroundColor", BrickColor.new(1007))
packed__.set(149, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(149, "BackgroundTransparency", 0.80000001192092896)
packed__.set(149, "BorderColor", BrickColor.new(1003))
packed__.set(149, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(149, "BorderSizePixel", 0)
packed__.set(149, "LayoutOrder", 2)
packed__.set(149, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(149, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(149, "Transparency", 0.80000001192092896)
packed__.instances[149]:AddTag("UIColor2")
packed__.instances[149]:AddTag("UITransparency2")
packed__.set(150, "Name", "selection")
packed__.set(150, "Image", "rbxassetid://99463159552749")
packed__.set(150, "ImageContent", Content.fromUri("rbxassetid://99463159552749"))
packed__.set(150, "Active", true)
packed__.set(150, "BackgroundColor", BrickColor.new(1007))
packed__.set(150, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(150, "BackgroundTransparency", 1)
packed__.set(150, "BorderColor", BrickColor.new(1003))
packed__.set(150, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(150, "BorderSizePixel", 0)
packed__.set(150, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(150, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(150, "Transparency", 1)
packed__.set(150, "Visible", false)
packed__.set(151, "Name", "rote")
packed__.set(151, "Image", "rbxassetid://71067308785463")
packed__.set(151, "ImageContent", Content.fromUri("rbxassetid://71067308785463"))
task.wait()
packed__.set(151, "ImageRectSize", Vector2.new(72, 72))
packed__.set(151, "ResampleMode", Enum.ResamplerMode.Pixelated)
packed__.set(151, "Active", true)
packed__.set(151, "BackgroundColor", BrickColor.new(1007))
packed__.set(151, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(151, "BackgroundTransparency", 1)
packed__.set(151, "BorderColor", BrickColor.new(1003))
packed__.set(151, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(151, "BorderSizePixel", 0)
packed__.set(151, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(151, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(151, "Transparency", 1)
packed__.set(151, "Visible", false)
packed__.set(152, "Name", "UIAspectRatioConstraint")
packed__.set(153, "Name", "copycolor")
packed__.set(153, "Image", "rbxassetid://12365668909")
packed__.set(153, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(153, "ImageRectOffset", Vector2.new(216, 0))
packed__.set(153, "ImageRectSize", Vector2.new(72, 72))
packed__.set(153, "Active", true)
packed__.set(153, "BackgroundColor", BrickColor.new(1007))
packed__.set(153, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(153, "BackgroundTransparency", 1)
packed__.set(153, "BorderColor", BrickColor.new(1003))
packed__.set(153, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(153, "BorderSizePixel", 0)
packed__.set(153, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(153, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(153, "Transparency", 1)
packed__.set(153, "Visible", false)
packed__.set(154, "Name", "recolor")
packed__.set(154, "Image", "rbxassetid://12365668909")
task.wait()
packed__.set(154, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(154, "ImageRectOffset", Vector2.new(144, 0))
packed__.set(154, "ImageRectSize", Vector2.new(72, 72))
packed__.set(154, "Active", true)
packed__.set(154, "BackgroundColor", BrickColor.new(1007))
packed__.set(154, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(154, "BackgroundTransparency", 1)
packed__.set(154, "BorderColor", BrickColor.new(1003))
packed__.set(154, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(154, "BorderSizePixel", 0)
packed__.set(154, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(154, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(154, "Transparency", 1)
packed__.set(154, "Visible", false)
packed__.set(155, "Name", "position")
packed__.set(155, "Image", "rbxassetid://12365668909")
packed__.set(155, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(155, "ImageRectOffset", Vector2.new(360, 144))
packed__.set(155, "ImageRectSize", Vector2.new(72, 72))
packed__.set(155, "Active", true)
packed__.set(155, "BackgroundColor", BrickColor.new(1007))
packed__.set(155, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(155, "BackgroundTransparency", 1)
packed__.set(155, "BorderColor", BrickColor.new(1003))
packed__.set(155, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(155, "BorderSizePixel", 0)
packed__.set(155, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(155, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(155, "Transparency", 1)
packed__.set(155, "Visible", false)
packed__.set(156, "Name", "resize")
packed__.set(156, "Image", "rbxassetid://12365668909")
task.wait()
packed__.set(156, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(156, "ImageRectOffset", Vector2.new(288, 144))
packed__.set(156, "ImageRectSize", Vector2.new(72, 72))
packed__.set(156, "Active", true)
packed__.set(156, "BackgroundColor", BrickColor.new(1007))
packed__.set(156, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(156, "BackgroundTransparency", 1)
packed__.set(156, "BorderColor", BrickColor.new(1003))
packed__.set(156, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(156, "BorderSizePixel", 0)
packed__.set(156, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(156, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(156, "Transparency", 1)
packed__.set(156, "Visible", false)
packed__.set(157, "Name", "destroy")
packed__.set(157, "Image", "rbxassetid://12365668909")
packed__.set(157, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(157, "ImageRectOffset", Vector2.new(288, 0))
packed__.set(157, "ImageRectSize", Vector2.new(72, 72))
packed__.set(157, "Active", true)
packed__.set(157, "BackgroundColor", BrickColor.new(1007))
packed__.set(157, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(157, "BackgroundTransparency", 1)
packed__.set(157, "BorderColor", BrickColor.new(1003))
packed__.set(157, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(157, "BorderSizePixel", 0)
packed__.set(157, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(157, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(157, "Transparency", 1)
packed__.set(157, "Visible", false)
packed__.set(158, "Name", "add")
packed__.set(158, "Image", "rbxassetid://12365668909")
task.wait()
packed__.set(158, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(158, "ImageRectOffset", Vector2.new(72, 72))
packed__.set(158, "ImageRectSize", Vector2.new(72, 72))
packed__.set(158, "Active", true)
packed__.set(158, "BackgroundColor", BrickColor.new(1007))
packed__.set(158, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(158, "BackgroundTransparency", 1)
packed__.set(158, "BorderColor", BrickColor.new(1003))
packed__.set(158, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(158, "BorderSizePixel", 0)
packed__.set(158, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(158, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(158, "Transparency", 1)
packed__.set(158, "Visible", false)
packed__.set(159, "Name", "none")
packed__.set(159, "Image", "rbxassetid://12365668909")
packed__.set(159, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(159, "ImageRectOffset", Vector2.new(360, 72))
packed__.set(159, "ImageRectSize", Vector2.new(72, 72))
packed__.set(159, "Active", true)
packed__.set(159, "BackgroundColor", BrickColor.new(1007))
packed__.set(159, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(159, "BackgroundTransparency", 1)
packed__.set(159, "BorderColor", BrickColor.new(1003))
packed__.set(159, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(159, "BorderSizePixel", 0)
packed__.set(159, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(159, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(159, "Transparency", 1)
packed__.set(160, "Name", "UICorner")
packed__.set(161, "Name", "UIListLayout")
packed__.set(161, "Padding", UDim.new(0, 6))
task.wait()
packed__.set(161, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(161, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(162, "Name", "colormenu")
packed__.set(162, "Text", "")
packed__.set(162, "TextTransparency", 1)
packed__.set(162, "AutoButtonColor", false)
packed__.set(162, "AnchorPoint", Vector2.new(0, 1))
packed__.set(162, "BackgroundColor", BrickColor.new(337))
packed__.set(162, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(162, "BorderColor", BrickColor.new(1003))
packed__.set(162, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(162, "BorderSizePixel", 0)
packed__.set(162, "Position", UDim2.new(0, 10, 1, -120))
packed__.set(162, "Size", UDim2.new(0, 350, 0, 350))
packed__.set(162, "Visible", false)
packed__.instances[162]:AddTag("UIColor1")
packed__.instances[162]:AddTag("UITransparency1")
packed__.set(163, "Name", "Searcher")
packed__.set(163, "Active", true)
packed__.set(163, "BackgroundColor", BrickColor.new(337))
packed__.set(163, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(163, "BorderColor", BrickColor.new(1003))
packed__.set(163, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(163, "BorderSizePixel", 0)
packed__.set(163, "Position", UDim2.new(0, -6, 0, -60))
packed__.set(163, "Size", UDim2.new(0, 207, 0, 46))
packed__.instances[163]:AddTag("UIColor1")
packed__.instances[163]:AddTag("UITransparency1")
packed__.set(164, "Name", "ImageLabel")
packed__.set(164, "Image", "rbxassetid://93748616033191")
packed__.set(164, "ImageContent", Content.fromUri("rbxassetid://93748616033191"))
packed__.set(164, "Active", true)
task.wait()
packed__.set(164, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(164, "BackgroundColor", BrickColor.new(1001))
packed__.set(164, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(164, "BackgroundTransparency", 1)
packed__.set(164, "BorderColor", BrickColor.new(1003))
packed__.set(164, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(164, "BorderSizePixel", 0)
packed__.set(164, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(164, "Size", UDim2.new(1, -150, 1, 0))
packed__.set(164, "Transparency", 1)
packed__.set(165, "Name", "UIAspectRatioConstraint")
packed__.set(166, "Name", "UITextSizeConstraint")
packed__.set(166, "MaxTextSize", 14)
packed__.set(167, "Name", "UIPadding")
packed__.set(167, "PaddingBottom", UDim.new(0, 2))
packed__.set(167, "PaddingLeft", UDim.new(0, 8))
packed__.set(167, "PaddingRight", UDim.new(0, 2))
packed__.set(167, "PaddingTop", UDim.new(0, 2))
packed__.set(168, "Name", "TextBox")
packed__.set(168, "ClearTextOnFocus", false)
packed__.set(168, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(168, "PlaceholderColor3", Color3.new(0.22352941334247589, 0.22352941334247589, 0.22352941334247589))
packed__.set(168, "PlaceholderText", "Search")
packed__.set(168, "Text", "")
packed__.set(168, "TextColor", BrickColor.new(1003))
packed__.set(168, "TextColor3", Color3.new(0, 0, 0))
packed__.set(168, "TextSize", 14)
packed__.set(168, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(168, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(168, "BackgroundColor", BrickColor.new(1001))
packed__.set(168, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(168, "BackgroundTransparency", 1)
task.wait()
packed__.set(168, "BorderColor", BrickColor.new(1003))
packed__.set(168, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(168, "BorderSizePixel", 0)
packed__.set(168, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(168, "Size", UDim2.new(0, 150, 1, 0))
packed__.set(168, "Transparency", 1)
packed__.set(169, "Name", "UITextSizeConstraint")
packed__.set(169, "MaxTextSize", 14)
packed__.set(170, "Name", "UIPadding")
packed__.set(170, "PaddingBottom", UDim.new(0, 2))
packed__.set(170, "PaddingLeft", UDim.new(0, 8))
packed__.set(170, "PaddingRight", UDim.new(0, 2))
packed__.set(170, "PaddingTop", UDim.new(0, 2))
packed__.set(171, "Name", "UICorner")
packed__.set(172, "Name", "UIPadding")
packed__.set(172, "PaddingBottom", UDim.new(0, 6))
packed__.set(172, "PaddingLeft", UDim.new(0, 6))
packed__.set(172, "PaddingRight", UDim.new(0, 6))
packed__.set(172, "PaddingTop", UDim.new(0, 6))
packed__.set(173, "Name", "ColorSelector")
packed__.set(173, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(173, "Text", "")
packed__.set(173, "TextColor", BrickColor.new(1003))
packed__.set(173, "TextColor3", Color3.new(0, 0, 0))
packed__.set(173, "TextSize", 14)
packed__.set(173, "TextTransparency", 1)
packed__.set(173, "BackgroundColor", BrickColor.new(1001))
packed__.set(173, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(173, "BorderColor", BrickColor.new(1003))
packed__.set(173, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(173, "BorderSizePixel", 0)
packed__.set(173, "Position", UDim2.new(0, 210, 0, -60))
task.wait()
packed__.set(173, "Size", UDim2.new(0, 46, 0, 46))
packed__.set(174, "Name", "UIStroke")
packed__.set(174, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(174, "Thickness", 5)
packed__.set(174, "Transparency", 0.75)
packed__.set(175, "Name", "UIAspectRatioConstraint")
packed__.set(176, "Name", "UICorner")
packed__.set(177, "Name", "ScrollingFrame")
packed__.set(177, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(177, "HorizontalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(177, "ScrollBarImageColor3", Color3.new(0.64705884456634521, 0.30980393290519714, 0.30980393290519714))
packed__.set(177, "ScrollBarImageTransparency", 0.5)
packed__.set(177, "ScrollBarThickness", 10)
packed__.set(177, "VerticalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(177, "Active", true)
packed__.set(177, "BackgroundColor", BrickColor.new(1001))
packed__.set(177, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(177, "BackgroundTransparency", 1)
packed__.set(177, "BorderColor", BrickColor.new(1003))
packed__.set(177, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(177, "BorderSizePixel", 0)
packed__.set(177, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(177, "Transparency", 1)
packed__.instances[177]:AddTag("BarColor")
packed__.instances[177]:AddTag("BarTransparency")
packed__.set(178, "Name", "ExampleMaterialButton")
packed__.set(178, "FontFace", Font.new("rbxasset://fonts/families/LuckiestGuy.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(178, "Text", "")
packed__.set(178, "TextColor", BrickColor.new(1001))
packed__.set(178, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(178, "TextScaled", true)
packed__.set(178, "TextTransparency", 1)
task.wait()
packed__.set(178, "TextWrapped", true)
packed__.set(178, "BackgroundColor", BrickColor.new(1007))
packed__.set(178, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(178, "BackgroundTransparency", 0.80000001192092896)
packed__.set(178, "BorderColor", BrickColor.new(1003))
packed__.set(178, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(178, "BorderSizePixel", 0)
packed__.set(178, "LayoutOrder", 3)
packed__.set(178, "Position", UDim2.new(-0.0005829039728268981, 0, 0, 0))
packed__.set(178, "Size", UDim2.new(0, 77, 0, 77))
packed__.set(178, "Transparency", 0.80000001192092896)
packed__.instances[178]:AddTag("UIColor2")
packed__.instances[178]:AddTag("UITransparency2")
packed__.set(179, "Name", "TextLabel")
packed__.set(179, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(179, "Text", "Block")
packed__.set(179, "TextColor", BrickColor.new(1001))
packed__.set(179, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(179, "TextSize", 18)
packed__.set(179, "TextTransparency", 0.34999999403953552)
packed__.set(179, "TextTruncate", Enum.TextTruncate.AtEnd)
packed__.set(179, "TextYAlignment", Enum.TextYAlignment.Bottom)
packed__.set(179, "Active", true)
packed__.set(179, "AnchorPoint", Vector2.new(0.5, 1))
packed__.set(179, "BackgroundColor", BrickColor.new(1007))
packed__.set(179, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(179, "BackgroundTransparency", 1)
packed__.set(179, "BorderColor", BrickColor.new(1003))
packed__.set(179, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(179, "BorderSizePixel", 0)
packed__.set(179, "LayoutOrder", 3)
packed__.set(179, "Position", UDim2.new(0.5, 0, 1, -3))
task.wait()
packed__.set(179, "Size", UDim2.new(0.89999997615814209, 0, 0.34999999403953552, 0))
packed__.set(179, "Transparency", 1)
packed__.set(180, "Name", "UIStroke")
packed__.set(180, "Transparency", 0.34999999403953552)
packed__.set(181, "Name", "UICorner")
packed__.set(182, "Name", "UIAspectRatioConstraint")
packed__.set(183, "Name", "Frame")
packed__.set(183, "Active", true)
packed__.set(183, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(183, "BackgroundColor", BrickColor.new(1001))
packed__.set(183, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(183, "BackgroundTransparency", 1)
packed__.set(183, "BorderColor", BrickColor.new(1003))
packed__.set(183, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(183, "BorderSizePixel", 0)
packed__.set(183, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(183, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(183, "Transparency", 1)
packed__.set(184, "Name", "Part")
packed__.set(185, "Name", "Part")
packed__.set(185, "BottomSurface", Enum.SurfaceType.Smooth)
packed__.set(185, "Color", Color3.new(0.92941176891326904, 0.91764706373214722, 0.91764706373214722))
packed__.set(185, "Size", Vector3.new(4.5, 4.5, 4.5))
packed__.set(185, "TopSurface", Enum.SurfaceType.Smooth)
packed__.set(186, "Name", "UICorner")
packed__.set(186, "BottomLeftRadius", UDim.new(0, 12))
packed__.set(186, "BottomRightRadius", UDim.new(0, 12))
packed__.set(186, "CornerRadius", UDim.new(0, 12))
packed__.set(186, "TopLeftRadius", UDim.new(0, 12))
packed__.set(186, "TopRightRadius", UDim.new(0, 12))
packed__.set(187, "Name", "UICorner")
packed__.set(188, "Name", "UIListLayout")
task.wait()
packed__.set(188, "Padding", UDim.new(0, 6))
packed__.set(188, "Wraps", true)
packed__.set(188, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(188, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(188, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(189, "Name", "UICorner")
packed__.set(190, "Name", "UIPadding")
packed__.set(190, "PaddingBottom", UDim.new(0, 6))
packed__.set(190, "PaddingLeft", UDim.new(0, 6))
packed__.set(190, "PaddingRight", UDim.new(0, 6))
packed__.set(190, "PaddingTop", UDim.new(0, 6))
packed__.set(191, "Name", "materialmenu")
packed__.set(191, "Text", "")
packed__.set(191, "TextTransparency", 1)
packed__.set(191, "AutoButtonColor", false)
packed__.set(191, "AnchorPoint", Vector2.new(0, 1))
packed__.set(191, "BackgroundColor", BrickColor.new(337))
packed__.set(191, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(191, "BorderColor", BrickColor.new(1003))
packed__.set(191, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(191, "BorderSizePixel", 0)
packed__.set(191, "Position", UDim2.new(0, 10, 1, -120))
packed__.set(191, "Size", UDim2.new(0, 350, 0, 350))
packed__.set(191, "Visible", false)
packed__.instances[191]:AddTag("UIColor1")
packed__.instances[191]:AddTag("UITransparency1")
packed__.set(192, "Name", "Searcher")
packed__.set(192, "Active", true)
packed__.set(192, "BackgroundColor", BrickColor.new(337))
packed__.set(192, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(192, "BorderColor", BrickColor.new(1003))
packed__.set(192, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
task.wait()
packed__.set(192, "BorderSizePixel", 0)
packed__.set(192, "Position", UDim2.new(0, -6, 0, -60))
packed__.set(192, "Size", UDim2.new(0, 207, 0, 46))
packed__.instances[192]:AddTag("UIColor1")
packed__.instances[192]:AddTag("UITransparency1")
packed__.set(193, "Name", "ImageLabel")
packed__.set(193, "Image", "rbxassetid://93748616033191")
packed__.set(193, "ImageContent", Content.fromUri("rbxassetid://93748616033191"))
packed__.set(193, "Active", true)
packed__.set(193, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(193, "BackgroundColor", BrickColor.new(1001))
packed__.set(193, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(193, "BackgroundTransparency", 1)
packed__.set(193, "BorderColor", BrickColor.new(1003))
packed__.set(193, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(193, "BorderSizePixel", 0)
packed__.set(193, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(193, "Size", UDim2.new(1, -150, 1, 0))
packed__.set(193, "Transparency", 1)
packed__.set(194, "Name", "UIAspectRatioConstraint")
packed__.set(195, "Name", "UITextSizeConstraint")
packed__.set(195, "MaxTextSize", 14)
packed__.set(196, "Name", "UIPadding")
packed__.set(196, "PaddingBottom", UDim.new(0, 2))
packed__.set(196, "PaddingLeft", UDim.new(0, 8))
packed__.set(196, "PaddingRight", UDim.new(0, 2))
packed__.set(196, "PaddingTop", UDim.new(0, 2))
packed__.set(197, "Name", "TextBox")
packed__.set(197, "ClearTextOnFocus", false)
packed__.set(197, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(197, "PlaceholderColor3", Color3.new(0.22352941334247589, 0.22352941334247589, 0.22352941334247589))
packed__.set(197, "PlaceholderText", "Search")
task.wait()
packed__.set(197, "Text", "")
packed__.set(197, "TextColor", BrickColor.new(1003))
packed__.set(197, "TextColor3", Color3.new(0, 0, 0))
packed__.set(197, "TextSize", 14)
packed__.set(197, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(197, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(197, "BackgroundColor", BrickColor.new(1001))
packed__.set(197, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(197, "BackgroundTransparency", 1)
packed__.set(197, "BorderColor", BrickColor.new(1003))
packed__.set(197, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(197, "BorderSizePixel", 0)
packed__.set(197, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(197, "Size", UDim2.new(0, 150, 1, 0))
packed__.set(197, "Transparency", 1)
packed__.set(198, "Name", "UITextSizeConstraint")
packed__.set(198, "MaxTextSize", 14)
packed__.set(199, "Name", "UIPadding")
packed__.set(199, "PaddingBottom", UDim.new(0, 2))
packed__.set(199, "PaddingLeft", UDim.new(0, 8))
packed__.set(199, "PaddingRight", UDim.new(0, 2))
packed__.set(199, "PaddingTop", UDim.new(0, 2))
packed__.set(200, "Name", "UICorner")
packed__.set(201, "Name", "UIPadding")
packed__.set(201, "PaddingBottom", UDim.new(0, 6))
packed__.set(201, "PaddingLeft", UDim.new(0, 6))
packed__.set(201, "PaddingRight", UDim.new(0, 6))
packed__.set(201, "PaddingTop", UDim.new(0, 6))
packed__.set(202, "Name", "ScrollingFrame")
packed__.set(202, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(202, "HorizontalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(202, "ScrollBarImageColor3", Color3.new(0.64705884456634521, 0.30980393290519714, 0.30980393290519714))
task.wait()
packed__.set(202, "ScrollBarImageTransparency", 0.5)
packed__.set(202, "ScrollBarThickness", 10)
packed__.set(202, "VerticalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(202, "Active", true)
packed__.set(202, "BackgroundColor", BrickColor.new(1001))
packed__.set(202, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(202, "BackgroundTransparency", 1)
packed__.set(202, "BorderColor", BrickColor.new(1003))
packed__.set(202, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(202, "BorderSizePixel", 0)
packed__.set(202, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(202, "Transparency", 1)
packed__.instances[202]:AddTag("BarColor")
packed__.instances[202]:AddTag("BarTransparency")
packed__.set(203, "Name", "ExampleMaterialButton")
packed__.set(203, "FontFace", Font.new("rbxasset://fonts/families/LuckiestGuy.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(203, "Text", "")
packed__.set(203, "TextColor", BrickColor.new(1001))
packed__.set(203, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(203, "TextScaled", true)
packed__.set(203, "TextTransparency", 1)
packed__.set(203, "TextWrapped", true)
packed__.set(203, "BackgroundColor", BrickColor.new(1007))
packed__.set(203, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(203, "BackgroundTransparency", 0.80000001192092896)
packed__.set(203, "BorderColor", BrickColor.new(1003))
packed__.set(203, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(203, "BorderSizePixel", 0)
packed__.set(203, "LayoutOrder", 3)
packed__.set(203, "Position", UDim2.new(-0.0005829039728268981, 0, 0, 0))
packed__.set(203, "Size", UDim2.new(0, 77, 0, 77))
packed__.set(203, "Transparency", 0.80000001192092896)
task.wait()
packed__.instances[203]:AddTag("UIColor2")
packed__.instances[203]:AddTag("UITransparency2")
packed__.set(204, "Name", "TextLabel")
packed__.set(204, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(204, "Text", "Block")
packed__.set(204, "TextColor", BrickColor.new(1001))
packed__.set(204, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(204, "TextSize", 18)
packed__.set(204, "TextTransparency", 0.34999999403953552)
packed__.set(204, "TextTruncate", Enum.TextTruncate.AtEnd)
packed__.set(204, "TextYAlignment", Enum.TextYAlignment.Bottom)
packed__.set(204, "Active", true)
packed__.set(204, "AnchorPoint", Vector2.new(0.5, 1))
packed__.set(204, "BackgroundColor", BrickColor.new(1007))
packed__.set(204, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(204, "BackgroundTransparency", 1)
packed__.set(204, "BorderColor", BrickColor.new(1003))
packed__.set(204, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(204, "BorderSizePixel", 0)
packed__.set(204, "LayoutOrder", 3)
packed__.set(204, "Position", UDim2.new(0.5, 0, 1, -3))
packed__.set(204, "Size", UDim2.new(0.89999997615814209, 0, 0.34999999403953552, 0))
packed__.set(204, "Transparency", 1)
packed__.set(205, "Name", "UIStroke")
packed__.set(205, "Transparency", 0.34999999403953552)
packed__.set(206, "Name", "UICorner")
packed__.set(207, "Name", "UIAspectRatioConstraint")
packed__.set(208, "Name", "Frame")
packed__.set(208, "Active", true)
packed__.set(208, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(208, "BackgroundColor", BrickColor.new(1001))
packed__.set(208, "BackgroundColor3", Color3.new(1, 1, 1))
task.wait()
packed__.set(208, "BackgroundTransparency", 1)
packed__.set(208, "BorderColor", BrickColor.new(1003))
packed__.set(208, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(208, "BorderSizePixel", 0)
packed__.set(208, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(208, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(208, "Transparency", 1)
packed__.set(209, "Name", "Part")
packed__.set(210, "Name", "Part")
packed__.set(210, "BottomSurface", Enum.SurfaceType.Smooth)
packed__.set(210, "Color", Color3.new(0.92941176891326904, 0.91764706373214722, 0.91764706373214722))
packed__.set(210, "Size", Vector3.new(1, 1, 1))
packed__.set(210, "TopSurface", Enum.SurfaceType.Smooth)
packed__.set(211, "Name", "UICorner")
packed__.set(211, "BottomLeftRadius", UDim.new(0, 12))
packed__.set(211, "BottomRightRadius", UDim.new(0, 12))
packed__.set(211, "CornerRadius", UDim.new(0, 12))
packed__.set(211, "TopLeftRadius", UDim.new(0, 12))
packed__.set(211, "TopRightRadius", UDim.new(0, 12))
packed__.set(212, "Name", "UICorner")
packed__.set(213, "Name", "UIListLayout")
packed__.set(213, "Padding", UDim.new(0, 6))
packed__.set(213, "Wraps", true)
packed__.set(213, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(213, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(213, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(214, "Name", "UICorner")
packed__.set(215, "Name", "UIPadding")
packed__.set(215, "PaddingBottom", UDim.new(0, 6))
packed__.set(215, "PaddingLeft", UDim.new(0, 6))
packed__.set(215, "PaddingRight", UDim.new(0, 6))
packed__.set(215, "PaddingTop", UDim.new(0, 6))
task.wait()
packed__.set(216, "Name", "objectsmenu")
packed__.set(216, "Text", "")
packed__.set(216, "TextTransparency", 1)
packed__.set(216, "AutoButtonColor", false)
packed__.set(216, "AnchorPoint", Vector2.new(0, 1))
packed__.set(216, "BackgroundColor", BrickColor.new(337))
packed__.set(216, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(216, "BorderColor", BrickColor.new(1003))
packed__.set(216, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(216, "BorderSizePixel", 0)
packed__.set(216, "Position", UDim2.new(0, 10, 1, -120))
packed__.set(216, "Size", UDim2.new(0, 468, 0, 383))
packed__.set(216, "Visible", false)
packed__.instances[216]:AddTag("UIColor1")
packed__.instances[216]:AddTag("UITransparency1")
packed__.set(217, "Name", "Searcher")
packed__.set(217, "Active", true)
packed__.set(217, "BackgroundColor", BrickColor.new(337))
packed__.set(217, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(217, "BorderColor", BrickColor.new(1003))
packed__.set(217, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(217, "BorderSizePixel", 0)
packed__.set(217, "Position", UDim2.new(0, -6, 0, -60))
packed__.set(217, "Size", UDim2.new(0, 207, 0, 46))
packed__.instances[217]:AddTag("UIColor1")
packed__.instances[217]:AddTag("UITransparency1")
packed__.set(218, "Name", "ImageLabel")
packed__.set(218, "Image", "rbxassetid://93748616033191")
packed__.set(218, "ImageContent", Content.fromUri("rbxassetid://93748616033191"))
packed__.set(218, "Active", true)
packed__.set(218, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(218, "BackgroundColor", BrickColor.new(1001))
task.wait()
packed__.set(218, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(218, "BackgroundTransparency", 1)
packed__.set(218, "BorderColor", BrickColor.new(1003))
packed__.set(218, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(218, "BorderSizePixel", 0)
packed__.set(218, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(218, "Size", UDim2.new(1, -150, 1, 0))
packed__.set(218, "Transparency", 1)
packed__.set(219, "Name", "UIAspectRatioConstraint")
packed__.set(220, "Name", "UITextSizeConstraint")
packed__.set(220, "MaxTextSize", 14)
packed__.set(221, "Name", "UIPadding")
packed__.set(221, "PaddingBottom", UDim.new(0, 2))
packed__.set(221, "PaddingLeft", UDim.new(0, 8))
packed__.set(221, "PaddingRight", UDim.new(0, 2))
packed__.set(221, "PaddingTop", UDim.new(0, 2))
packed__.set(222, "Name", "TextBox")
packed__.set(222, "ClearTextOnFocus", false)
packed__.set(222, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(222, "PlaceholderColor3", Color3.new(0.22352941334247589, 0.22352941334247589, 0.22352941334247589))
packed__.set(222, "PlaceholderText", "Search")
packed__.set(222, "Text", "")
packed__.set(222, "TextColor", BrickColor.new(1003))
packed__.set(222, "TextColor3", Color3.new(0, 0, 0))
packed__.set(222, "TextSize", 14)
packed__.set(222, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(222, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(222, "BackgroundColor", BrickColor.new(1001))
packed__.set(222, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(222, "BackgroundTransparency", 1)
packed__.set(222, "BorderColor", BrickColor.new(1003))
packed__.set(222, "BorderColor3", Color3.new(0, 0, 0))
task.wait()
packed__.set(222, "BorderSizePixel", 0)
packed__.set(222, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(222, "Size", UDim2.new(0, 150, 1, 0))
packed__.set(222, "Transparency", 1)
packed__.set(223, "Name", "UITextSizeConstraint")
packed__.set(223, "MaxTextSize", 14)
packed__.set(224, "Name", "UIPadding")
packed__.set(224, "PaddingBottom", UDim.new(0, 2))
packed__.set(224, "PaddingLeft", UDim.new(0, 8))
packed__.set(224, "PaddingRight", UDim.new(0, 2))
packed__.set(224, "PaddingTop", UDim.new(0, 2))
packed__.set(225, "Name", "UICorner")
packed__.set(226, "Name", "UIPadding")
packed__.set(226, "PaddingBottom", UDim.new(0, 6))
packed__.set(226, "PaddingLeft", UDim.new(0, 6))
packed__.set(226, "PaddingRight", UDim.new(0, 6))
packed__.set(226, "PaddingTop", UDim.new(0, 6))
packed__.set(227, "Name", "ScrollingFrame")
packed__.set(227, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(227, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(227, "ScrollBarImageColor3", Color3.new(0.64705884456634521, 0.30980393290519714, 0.30980393290519714))
packed__.set(227, "ScrollBarImageTransparency", 0.5)
packed__.set(227, "ScrollBarThickness", 10)
packed__.set(227, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(227, "Active", true)
packed__.set(227, "BackgroundColor", BrickColor.new(1001))
packed__.set(227, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(227, "BackgroundTransparency", 1)
packed__.set(227, "BorderColor", BrickColor.new(1003))
packed__.set(227, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(227, "BorderSizePixel", 0)
packed__.set(227, "Size", UDim2.new(0, 100, 1, 0))
task.wait()
packed__.set(227, "Transparency", 1)
packed__.instances[227]:AddTag("BarColor")
packed__.instances[227]:AddTag("BarTransparency")
packed__.set(228, "Name", "UIPadding")
packed__.set(228, "PaddingBottom", UDim.new(0, 6))
packed__.set(228, "PaddingLeft", UDim.new(0, 6))
packed__.set(228, "PaddingRight", UDim.new(0, 6))
packed__.set(228, "PaddingTop", UDim.new(0, 6))
packed__.set(229, "Name", "ExampleMenuButton")
packed__.set(229, "FontFace", Font.new("rbxasset://fonts/families/LuckiestGuy.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(229, "Text", "")
packed__.set(229, "TextColor", BrickColor.new(1001))
packed__.set(229, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(229, "TextScaled", true)
packed__.set(229, "TextTransparency", 1)
packed__.set(229, "TextWrapped", true)
packed__.set(229, "BackgroundColor", BrickColor.new(1007))
packed__.set(229, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(229, "BackgroundTransparency", 0.80000001192092896)
packed__.set(229, "BorderColor", BrickColor.new(1003))
packed__.set(229, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(229, "BorderSizePixel", 0)
packed__.set(229, "LayoutOrder", 3)
packed__.set(229, "Position", UDim2.new(-0.0005829039728268981, 0, 0, 0))
packed__.set(229, "Size", UDim2.new(0, 77, 0, 77))
packed__.set(229, "Transparency", 0.80000001192092896)
packed__.instances[229]:AddTag("UIColor2")
packed__.instances[229]:AddTag("UITransparency2")
packed__.set(230, "Name", "TextLabel")
packed__.set(230, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(230, "Text", "Block")
packed__.set(230, "TextColor", BrickColor.new(1001))
task.wait()
packed__.set(230, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(230, "TextSize", 18)
packed__.set(230, "TextTransparency", 0.34999999403953552)
packed__.set(230, "TextTruncate", Enum.TextTruncate.AtEnd)
packed__.set(230, "TextYAlignment", Enum.TextYAlignment.Bottom)
packed__.set(230, "Active", true)
packed__.set(230, "AnchorPoint", Vector2.new(0.5, 1))
packed__.set(230, "BackgroundColor", BrickColor.new(1007))
packed__.set(230, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(230, "BackgroundTransparency", 1)
packed__.set(230, "BorderColor", BrickColor.new(1003))
packed__.set(230, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(230, "BorderSizePixel", 0)
packed__.set(230, "LayoutOrder", 3)
packed__.set(230, "Position", UDim2.new(0.5, 0, 1, -3))
packed__.set(230, "Size", UDim2.new(0.89999997615814209, 0, 0.34999999403953552, 0))
packed__.set(230, "Transparency", 1)
packed__.set(231, "Name", "UIStroke")
packed__.set(231, "Transparency", 0.34999999403953552)
packed__.set(232, "Name", "UICorner")
packed__.set(233, "Name", "UIAspectRatioConstraint")
packed__.set(234, "Name", "Frame")
packed__.set(234, "Active", true)
packed__.set(234, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(234, "BackgroundColor", BrickColor.new(1001))
packed__.set(234, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(234, "BackgroundTransparency", 1)
packed__.set(234, "BorderColor", BrickColor.new(1003))
packed__.set(234, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(234, "BorderSizePixel", 0)
packed__.set(234, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(234, "Size", UDim2.new(1, 0, 1, 0))
task.wait()
packed__.set(234, "Transparency", 1)
packed__.set(235, "Name", "UICorner")
packed__.set(235, "BottomLeftRadius", UDim.new(0, 12))
packed__.set(235, "BottomRightRadius", UDim.new(0, 12))
packed__.set(235, "CornerRadius", UDim.new(0, 12))
packed__.set(235, "TopLeftRadius", UDim.new(0, 12))
packed__.set(235, "TopRightRadius", UDim.new(0, 12))
packed__.set(236, "Name", "UICorner")
packed__.set(237, "Name", "UIListLayout")
packed__.set(237, "Padding", UDim.new(0, 6))
packed__.set(237, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(237, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(238, "Name", "Menus")
packed__.set(239, "Name", "ExampleMenuFrame")
packed__.set(239, "Active", true)
packed__.set(239, "AnchorPoint", Vector2.new(1, 0))
packed__.set(239, "BackgroundColor", BrickColor.new(1001))
packed__.set(239, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(239, "BackgroundTransparency", 1)
packed__.set(239, "BorderColor", BrickColor.new(1003))
packed__.set(239, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(239, "BorderSizePixel", 0)
packed__.set(239, "Position", UDim2.new(1, 0, 0, 0))
packed__.set(239, "Size", UDim2.new(1, -106, 1, 0))
packed__.set(239, "Transparency", 1)
packed__.set(240, "Name", "ScrollingFrame")
packed__.set(240, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(240, "CanvasSize", UDim2.new(0, 0, 5, 0))
packed__.set(240, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(240, "ScrollBarImageColor3", Color3.new(0.64705884456634521, 0.30980393290519714, 0.30980393290519714))
packed__.set(240, "ScrollBarImageTransparency", 0.5)
packed__.set(240, "ScrollBarThickness", 10)
task.wait()
packed__.set(240, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(240, "Active", true)
packed__.set(240, "BackgroundColor", BrickColor.new(1001))
packed__.set(240, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(240, "BackgroundTransparency", 1)
packed__.set(240, "BorderColor", BrickColor.new(1003))
packed__.set(240, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(240, "BorderSizePixel", 0)
packed__.set(240, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(240, "Transparency", 1)
packed__.instances[240]:AddTag("BarColor")
packed__.instances[240]:AddTag("BarTransparency")
packed__.set(241, "Name", "UIPadding")
packed__.set(241, "PaddingBottom", UDim.new(0, 6))
packed__.set(241, "PaddingLeft", UDim.new(0, 6))
packed__.set(241, "PaddingRight", UDim.new(0, 6))
packed__.set(241, "PaddingTop", UDim.new(0, 6))
packed__.set(242, "Name", "ExampleModelButton")
packed__.set(242, "FontFace", Font.new("rbxasset://fonts/families/LuckiestGuy.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(242, "Text", "")
packed__.set(242, "TextColor", BrickColor.new(1001))
packed__.set(242, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(242, "TextScaled", true)
packed__.set(242, "TextTransparency", 1)
packed__.set(242, "TextWrapped", true)
packed__.set(242, "BackgroundColor", BrickColor.new(1007))
packed__.set(242, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(242, "BackgroundTransparency", 0.80000001192092896)
packed__.set(242, "BorderColor", BrickColor.new(1003))
packed__.set(242, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(242, "BorderSizePixel", 0)
packed__.set(242, "LayoutOrder", 3)
task.wait()
packed__.set(242, "Position", UDim2.new(-0.0005829039728268981, 0, 0, 0))
packed__.set(242, "Size", UDim2.new(0, 77, 0, 77))
packed__.set(242, "Transparency", 0.80000001192092896)
packed__.instances[242]:AddTag("UIColor2")
packed__.instances[242]:AddTag("UITransparency2")
packed__.set(243, "Name", "TextLabel")
packed__.set(243, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(243, "Text", "Block")
packed__.set(243, "TextColor", BrickColor.new(1001))
packed__.set(243, "TextColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(243, "TextSize", 18)
packed__.set(243, "TextTransparency", 0.34999999403953552)
packed__.set(243, "TextTruncate", Enum.TextTruncate.AtEnd)
packed__.set(243, "TextYAlignment", Enum.TextYAlignment.Bottom)
packed__.set(243, "Active", true)
packed__.set(243, "AnchorPoint", Vector2.new(0.5, 1))
packed__.set(243, "BackgroundColor", BrickColor.new(1007))
packed__.set(243, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(243, "BackgroundTransparency", 1)
packed__.set(243, "BorderColor", BrickColor.new(1003))
packed__.set(243, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(243, "BorderSizePixel", 0)
packed__.set(243, "LayoutOrder", 3)
packed__.set(243, "Position", UDim2.new(0.5, 0, 1, -3))
packed__.set(243, "Size", UDim2.new(0.89999997615814209, 0, 0.34999999403953552, 0))
packed__.set(243, "Transparency", 1)
packed__.set(244, "Name", "UIStroke")
packed__.set(244, "Transparency", 0.34999999403953552)
packed__.set(245, "Name", "UICorner")
packed__.set(246, "Name", "UIAspectRatioConstraint")
packed__.set(247, "Name", "Frame")
packed__.set(247, "Active", true)
task.wait()
packed__.set(247, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(247, "BackgroundColor", BrickColor.new(1001))
packed__.set(247, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(247, "BackgroundTransparency", 1)
packed__.set(247, "BorderColor", BrickColor.new(1003))
packed__.set(247, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(247, "BorderSizePixel", 0)
packed__.set(247, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(247, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(247, "Transparency", 1)
packed__.set(248, "Name", "UICorner")
packed__.set(248, "BottomLeftRadius", UDim.new(0, 12))
packed__.set(248, "BottomRightRadius", UDim.new(0, 12))
packed__.set(248, "CornerRadius", UDim.new(0, 12))
packed__.set(248, "TopLeftRadius", UDim.new(0, 12))
packed__.set(248, "TopRightRadius", UDim.new(0, 12))
packed__.set(249, "Name", "UICorner")
packed__.set(250, "Name", "UIListLayout")
packed__.set(250, "Padding", UDim.new(0, 6))
packed__.set(250, "Wraps", true)
packed__.set(250, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(250, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(250, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(251, "Name", "UICorner")
packed__.set(252, "Name", "UIPadding")
packed__.set(252, "PaddingBottom", UDim.new(0, 6))
packed__.set(252, "PaddingLeft", UDim.new(0, 6))
packed__.set(252, "PaddingRight", UDim.new(0, 6))
packed__.set(252, "PaddingTop", UDim.new(0, 6))
packed__.set(253, "Name", "settingsmenu")
packed__.set(253, "Text", "")
packed__.set(253, "TextTransparency", 1)
task.wait()
packed__.set(253, "AutoButtonColor", false)
packed__.set(253, "AnchorPoint", Vector2.new(0, 1))
packed__.set(253, "BackgroundColor", BrickColor.new(337))
packed__.set(253, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(253, "BorderColor", BrickColor.new(1003))
packed__.set(253, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(253, "BorderSizePixel", 2)
packed__.set(253, "Position", UDim2.new(0, 10, 1, -120))
packed__.set(253, "Size", UDim2.new(0, 350, 0, 350))
packed__.instances[253]:AddTag("UIColor1")
packed__.instances[253]:AddTag("UITransparency1")
packed__.set(254, "Name", "SettingsPages")
packed__.set(254, "Active", true)
packed__.set(254, "AnchorPoint", Vector2.new(0.5, 1))
packed__.set(254, "BackgroundColor", BrickColor.new(337))
packed__.set(254, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(254, "BackgroundTransparency", 1)
packed__.set(254, "BorderSizePixel", 0)
packed__.set(254, "Position", UDim2.new(0.5, 0, 1, 0))
packed__.set(254, "Size", UDim2.new(1, 0, 1, -25))
packed__.set(254, "Transparency", 1)
packed__.set(254, "ZIndex", 2)
packed__.set(255, "Name", "UIPadding")
packed__.set(255, "PaddingRight", UDim.new(0, 5))
packed__.set(256, "Name", "ExampleConfigurationPage")
packed__.set(256, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(256, "CanvasSize", UDim2.new(0, 0, 0, 282))
packed__.set(256, "ElasticBehavior", Enum.ElasticBehavior.Never)
packed__.set(256, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(256, "ScrollBarImageColor3", Color3.new(1, 0.55686277151107788, 0.55686277151107788))
packed__.set(256, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(256, "Active", true)
task.wait()
packed__.set(256, "BackgroundColor", BrickColor.new(1001))
packed__.set(256, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(256, "BackgroundTransparency", 1)
packed__.set(256, "BorderSizePixel", 0)
packed__.set(256, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(256, "Transparency", 1)
packed__.set(256, "ZIndex", 3)
packed__.instances[256]:AddTag("BarColor")
packed__.instances[256]:AddTag("BarTransparency")
packed__.set(257, "Name", "SelectionExample")
packed__.set(257, "Active", true)
packed__.set(257, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(257, "BackgroundColor", BrickColor.new(1007))
packed__.set(257, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(257, "BackgroundTransparency", 0.80000001192092896)
packed__.set(257, "LayoutOrder", 1)
packed__.set(257, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(257, "Transparency", 0.80000001192092896)
packed__.set(257, "ZIndex", 10000000)
packed__.instances[257]:AddTag("UIColor2")
packed__.instances[257]:AddTag("UITransparency2")
packed__.set(258, "Name", "UIPadding")
packed__.set(258, "PaddingLeft", UDim.new(0, 6))
packed__.set(258, "PaddingRight", UDim.new(0, 6))
packed__.set(259, "Name", "Folder")
packed__.set(260, "Name", "UIListLayout")
packed__.set(260, "Padding", UDim.new(0, 10))
packed__.set(260, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(260, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(260, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(260, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(261, "Name", "SelectionButton")
task.wait()
packed__.set(261, "HoverImage", "rbxassetid://5275290705")
packed__.set(261, "HoverImageContent", Content.fromUri("rbxassetid://5275290705"))
packed__.set(261, "Image", "rbxassetid://5275291385")
packed__.set(261, "ImageColor3", Color3.new(0.77254903316497803, 0.3490196168422699, 0.3490196168422699))
packed__.set(261, "ImageContent", Content.fromUri("rbxassetid://5275291385"))
packed__.set(261, "ImageTransparency", 1)
packed__.set(261, "PressedImage", "rbxassetid://5275290141")
packed__.set(261, "PressedImageContent", Content.fromUri("rbxassetid://5275290141"))
packed__.set(261, "ScaleType", Enum.ScaleType.Slice)
packed__.set(261, "SliceCenter", Rect.new(6, 6, 30, 30))
packed__.set(261, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(261, "BackgroundColor", BrickColor.new(1007))
packed__.set(261, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(261, "BackgroundTransparency", 0.80000001192092896)
packed__.set(261, "Position", UDim2.new(0.97538501024246216, -45, 0.5, 0))
packed__.set(261, "Size", UDim2.new(0, 135, 0, 32))
packed__.set(261, "Transparency", 0.80000001192092896)
packed__.set(261, "ZIndex", 10000000)
packed__.instances[261]:AddTag("UIColor2")
packed__.set(262, "Name", "UICorner")
packed__.set(262, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(262, "BottomRightRadius", UDim.new(0, 4))
packed__.set(262, "CornerRadius", UDim.new(0, 4))
packed__.set(262, "TopLeftRadius", UDim.new(0, 4))
packed__.set(262, "TopRightRadius", UDim.new(0, 4))
packed__.set(263, "Name", "Value")
packed__.set(263, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(263, "Text", "Off")
packed__.set(263, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(263, "TextScaled", true)
packed__.set(263, "TextSize", 12)
packed__.set(263, "TextWrapped", true)
task.wait()
packed__.set(263, "Active", true)
packed__.set(263, "BackgroundColor", BrickColor.new(1001))
packed__.set(263, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(263, "BackgroundTransparency", 1)
packed__.set(263, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(263, "Transparency", 1)
packed__.set(263, "ZIndex", 10000000)
packed__.set(264, "Name", "UIPadding")
packed__.set(264, "PaddingBottom", UDim.new(0, 2))
packed__.set(264, "PaddingLeft", UDim.new(0, 4))
packed__.set(264, "PaddingRight", UDim.new(0, 4))
packed__.set(264, "PaddingTop", UDim.new(0, 2))
packed__.set(265, "Name", "UITextSizeConstraint")
packed__.set(265, "MaxTextSize", 14)
packed__.set(266, "Name", "UICorner")
packed__.set(267, "Name", "Label")
packed__.set(267, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(267, "RichText", true)
packed__.set(267, "Text", "ExampleText")
packed__.set(267, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(267, "TextSize", 15)
packed__.set(267, "TextWrapped", true)
packed__.set(267, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(267, "Active", true)
packed__.set(267, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(267, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(267, "BackgroundColor", BrickColor.new(1001))
packed__.set(267, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(267, "BackgroundTransparency", 1)
packed__.set(267, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(267, "Size", UDim2.new(1, -140, 0, 32))
packed__.set(267, "Transparency", 1)
task.wait()
packed__.set(267, "ZIndex", 10000000)
packed__.set(268, "Name", "UIPadding")
packed__.set(268, "PaddingBottom", UDim.new(0, 2))
packed__.set(268, "PaddingLeft", UDim.new(0, 8))
packed__.set(268, "PaddingRight", UDim.new(0, 2))
packed__.set(268, "PaddingTop", UDim.new(0, 2))
packed__.set(269, "Name", "UITextSizeConstraint")
packed__.set(269, "MaxTextSize", 14)
packed__.set(270, "Name", "TextExample")
packed__.set(270, "Active", true)
packed__.set(270, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(270, "BackgroundColor", BrickColor.new(1007))
packed__.set(270, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(270, "BackgroundTransparency", 0.80000001192092896)
packed__.set(270, "LayoutOrder", 1)
packed__.set(270, "Position", UDim2.new(0, 5, 0, 5))
packed__.set(270, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(270, "Transparency", 0.80000001192092896)
packed__.set(270, "ZIndex", 10000000)
packed__.instances[270]:AddTag("GuiConstructor")
packed__.instances[270]:AddTag("UIColor2")
packed__.instances[270]:AddTag("UITransparency2")
packed__.set(271, "Name", "UIPadding")
packed__.set(271, "PaddingLeft", UDim.new(0, 6))
packed__.set(271, "PaddingRight", UDim.new(0, 6))
packed__.set(272, "Name", "Label")
packed__.set(272, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(272, "RichText", true)
packed__.set(272, "Text", "ExampleText")
packed__.set(272, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(272, "TextSize", 15)
packed__.set(272, "TextWrapped", true)
task.wait()
packed__.set(272, "Active", true)
packed__.set(272, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(272, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(272, "BackgroundColor", BrickColor.new(1007))
packed__.set(272, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(272, "BackgroundTransparency", 1)
packed__.set(272, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(272, "Size", UDim2.new(1, 0, 0, 32))
packed__.set(272, "Transparency", 1)
packed__.set(272, "ZIndex", 10000000)
packed__.set(273, "Name", "UITextSizeConstraint")
packed__.set(273, "MaxTextSize", 18)
packed__.set(274, "Name", "UICorner")
packed__.set(275, "Name", "UIPadding")
packed__.set(275, "PaddingBottom", UDim.new(0, 2))
packed__.set(275, "PaddingLeft", UDim.new(0, 2))
packed__.set(275, "PaddingTop", UDim.new(0, 2))
packed__.set(276, "Name", "UICorner")
packed__.set(277, "Name", "SliderExample")
packed__.set(277, "Active", true)
packed__.set(277, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(277, "BackgroundColor", BrickColor.new(1007))
packed__.set(277, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(277, "BackgroundTransparency", 0.80000001192092896)
packed__.set(277, "LayoutOrder", 1)
packed__.set(277, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(277, "Transparency", 0.80000001192092896)
packed__.set(277, "ZIndex", 10000000)
packed__.instances[277]:AddTag("UIColor2")
packed__.instances[277]:AddTag("UITransparency2")
packed__.set(278, "Name", "UIPadding")
packed__.set(278, "PaddingLeft", UDim.new(0, 6))
task.wait()
packed__.set(278, "PaddingRight", UDim.new(0, 6))
packed__.set(279, "Name", "Folder")
packed__.set(280, "Name", "Slider")
packed__.set(280, "Text", "")
packed__.set(280, "TextTransparency", 1)
packed__.set(280, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(280, "BackgroundColor", BrickColor.new(26))
packed__.set(280, "BackgroundColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(280, "BorderSizePixel", 0)
packed__.set(280, "LayoutOrder", 1)
packed__.set(280, "Position", UDim2.new(1, -8, 0.5, 0))
packed__.set(280, "Size", UDim2.new(0, 130, 0, 2))
packed__.set(280, "ZIndex", 10000000)
packed__.set(281, "Name", "Select")
packed__.set(281, "Text", "")
packed__.set(281, "TextTransparency", 1)
packed__.set(281, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(281, "BackgroundColor", BrickColor.new(1001))
packed__.set(281, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(281, "BorderColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(281, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(281, "Size", UDim2.new(0, 9, 0.5, 18))
packed__.set(281, "ZIndex", 10000000)
packed__.set(282, "Name", "Count")
packed__.set(282, "ClearTextOnFocus", false)
packed__.set(282, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(282, "PlaceholderColor3", Color3.new(0.28235295414924622, 0.23921568691730499, 0.26666668057441711))
packed__.set(282, "RichText", true)
packed__.set(282, "Text", "4.5")
packed__.set(282, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(282, "TextSize", 14)
packed__.set(282, "TextWrapped", true)
task.wait()
packed__.set(282, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(282, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(282, "BackgroundColor", BrickColor.new(1007))
packed__.set(282, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(282, "BackgroundTransparency", 0.80000001192092896)
packed__.set(282, "Position", UDim2.new(0, 110, 0.5, 0))
packed__.set(282, "Size", UDim2.new(0, 45, 0, 32))
packed__.set(282, "Transparency", 0.80000001192092896)
packed__.set(282, "ZIndex", 10000000)
packed__.instances[282]:AddTag("UIColor2")
packed__.instances[282]:AddTag("UITransparency2")
packed__.set(283, "Name", "UICorner")
packed__.set(283, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(283, "BottomRightRadius", UDim.new(0, 4))
packed__.set(283, "CornerRadius", UDim.new(0, 4))
packed__.set(283, "TopLeftRadius", UDim.new(0, 4))
packed__.set(283, "TopRightRadius", UDim.new(0, 4))
packed__.set(284, "Name", "UITextSizeConstraint")
packed__.set(284, "MaxTextSize", 14)
packed__.set(285, "Name", "UIListLayout")
packed__.set(285, "Padding", UDim.new(0, 10))
packed__.set(285, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(285, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(285, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(285, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(286, "Name", "UICorner")
packed__.set(287, "Name", "Label")
packed__.set(287, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(287, "RichText", true)
packed__.set(287, "Text", "ExampleText")
packed__.set(287, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(287, "TextSize", 15)
task.wait()
packed__.set(287, "TextWrapped", true)
packed__.set(287, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(287, "Active", true)
packed__.set(287, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(287, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(287, "BackgroundColor", BrickColor.new(1001))
packed__.set(287, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(287, "BackgroundTransparency", 1)
packed__.set(287, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(287, "Size", UDim2.new(1, -191, 0, 32))
packed__.set(287, "Transparency", 1)
packed__.set(287, "ZIndex", 10000000)
packed__.set(288, "Name", "UITextSizeConstraint")
packed__.set(288, "MaxTextSize", 14)
packed__.set(289, "Name", "UIPadding")
packed__.set(289, "PaddingBottom", UDim.new(0, 2))
packed__.set(289, "PaddingLeft", UDim.new(0, 8))
packed__.set(289, "PaddingRight", UDim.new(0, 2))
packed__.set(289, "PaddingTop", UDim.new(0, 2))
packed__.set(290, "Name", "ControlExample")
packed__.set(290, "Active", true)
packed__.set(290, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(290, "BackgroundColor", BrickColor.new(1007))
packed__.set(290, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(290, "BackgroundTransparency", 0.80000001192092896)
packed__.set(290, "LayoutOrder", 1)
packed__.set(290, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(290, "Transparency", 0.80000001192092896)
packed__.set(290, "ZIndex", 10000000)
packed__.instances[290]:AddTag("UIColor2")
packed__.instances[290]:AddTag("UITransparency2")
packed__.set(291, "Name", "UIPadding")
task.wait()
packed__.set(291, "PaddingLeft", UDim.new(0, 6))
packed__.set(291, "PaddingRight", UDim.new(0, 6))
packed__.set(292, "Name", "Folder")
packed__.set(293, "Name", "FirstControl")
packed__.set(293, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(293, "RichText", true)
packed__.set(293, "Text", "")
packed__.set(293, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(293, "TextSize", 14)
packed__.set(293, "TextWrapped", true)
packed__.set(293, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(293, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(293, "BackgroundColor", BrickColor.new(1007))
packed__.set(293, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(293, "BackgroundTransparency", 0.80000001192092896)
packed__.set(293, "Position", UDim2.new(0, 110, 0.5, 0))
packed__.set(293, "Size", UDim2.new(0, 40, 0, 32))
packed__.set(293, "Transparency", 0.80000001192092896)
packed__.set(293, "ZIndex", 10000000)
packed__.instances[293]:AddTag("UIColor2")
packed__.instances[293]:AddTag("UITransparency2")
packed__.set(294, "Name", "UIAspectRatioConstraint")
packed__.set(295, "Name", "UICorner")
packed__.set(295, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(295, "BottomRightRadius", UDim.new(0, 4))
packed__.set(295, "CornerRadius", UDim.new(0, 4))
packed__.set(295, "TopLeftRadius", UDim.new(0, 4))
packed__.set(295, "TopRightRadius", UDim.new(0, 4))
packed__.set(296, "Name", "UITextSizeConstraint")
packed__.set(296, "MaxTextSize", 14)
packed__.set(297, "Name", "SecondControl")
packed__.set(297, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
task.wait()
packed__.set(297, "RichText", true)
packed__.set(297, "Text", "")
packed__.set(297, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(297, "TextSize", 14)
packed__.set(297, "TextWrapped", true)
packed__.set(297, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(297, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(297, "BackgroundColor", BrickColor.new(1007))
packed__.set(297, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(297, "BackgroundTransparency", 0.80000001192092896)
packed__.set(297, "LayoutOrder", 1)
packed__.set(297, "Position", UDim2.new(0, 110, 0.5, 0))
packed__.set(297, "Size", UDim2.new(0, 40, 0, 32))
packed__.set(297, "Transparency", 0.80000001192092896)
packed__.set(297, "ZIndex", 10000000)
packed__.instances[297]:AddTag("UIColor2")
packed__.instances[297]:AddTag("UITransparency2")
packed__.set(298, "Name", "UIAspectRatioConstraint")
packed__.set(299, "Name", "UICorner")
packed__.set(299, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(299, "BottomRightRadius", UDim.new(0, 4))
packed__.set(299, "CornerRadius", UDim.new(0, 4))
packed__.set(299, "TopLeftRadius", UDim.new(0, 4))
packed__.set(299, "TopRightRadius", UDim.new(0, 4))
packed__.set(300, "Name", "UITextSizeConstraint")
packed__.set(300, "MaxTextSize", 14)
packed__.set(301, "Name", "ThirdControl")
packed__.set(301, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(301, "RichText", true)
packed__.set(301, "Text", "")
packed__.set(301, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(301, "TextSize", 14)
task.wait()
packed__.set(301, "TextWrapped", true)
packed__.set(301, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(301, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(301, "BackgroundColor", BrickColor.new(1007))
packed__.set(301, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(301, "BackgroundTransparency", 0.80000001192092896)
packed__.set(301, "LayoutOrder", 2)
packed__.set(301, "Position", UDim2.new(0, 110, 0.5, 0))
packed__.set(301, "Size", UDim2.new(0, 40, 0, 32))
packed__.set(301, "Transparency", 0.80000001192092896)
packed__.set(301, "ZIndex", 10000000)
packed__.instances[301]:AddTag("UIColor2")
packed__.instances[301]:AddTag("UITransparency2")
packed__.set(302, "Name", "UIAspectRatioConstraint")
packed__.set(303, "Name", "UICorner")
packed__.set(303, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(303, "BottomRightRadius", UDim.new(0, 4))
packed__.set(303, "CornerRadius", UDim.new(0, 4))
packed__.set(303, "TopLeftRadius", UDim.new(0, 4))
packed__.set(303, "TopRightRadius", UDim.new(0, 4))
packed__.set(304, "Name", "UITextSizeConstraint")
packed__.set(304, "MaxTextSize", 14)
packed__.set(305, "Name", "UIListLayout")
packed__.set(305, "Padding", UDim.new(0, 10))
packed__.set(305, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(305, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(305, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(305, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(306, "Name", "UICorner")
packed__.set(307, "Name", "Label")
packed__.set(307, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(307, "RichText", true)
task.wait()
packed__.set(307, "Text", "ExampleText")
packed__.set(307, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(307, "TextSize", 15)
packed__.set(307, "TextWrapped", true)
packed__.set(307, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(307, "Active", true)
packed__.set(307, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(307, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(307, "BackgroundColor", BrickColor.new(1001))
packed__.set(307, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(307, "BackgroundTransparency", 1)
packed__.set(307, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(307, "Size", UDim2.new(1, -130, 0, 32))
packed__.set(307, "Transparency", 1)
packed__.set(307, "ZIndex", 10000000)
packed__.set(308, "Name", "UITextSizeConstraint")
packed__.set(308, "MaxTextSize", 14)
packed__.set(309, "Name", "UIPadding")
packed__.set(309, "PaddingBottom", UDim.new(0, 2))
packed__.set(309, "PaddingLeft", UDim.new(0, 8))
packed__.set(309, "PaddingRight", UDim.new(0, 2))
packed__.set(309, "PaddingTop", UDim.new(0, 2))
packed__.set(310, "Name", "Color3Example")
packed__.set(310, "Active", true)
packed__.set(310, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(310, "BackgroundColor", BrickColor.new(1007))
packed__.set(310, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(310, "BackgroundTransparency", 0.80000001192092896)
packed__.set(310, "LayoutOrder", 1)
packed__.set(310, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(310, "Transparency", 0.80000001192092896)
packed__.set(310, "ZIndex", 10000000)
task.wait()
packed__.instances[310]:AddTag("UIColor2")
packed__.instances[310]:AddTag("UITransparency2")
packed__.set(311, "Name", "UIPadding")
packed__.set(311, "PaddingLeft", UDim.new(0, 6))
packed__.set(311, "PaddingRight", UDim.new(0, 6))
packed__.set(312, "Name", "Folder")
packed__.set(313, "Name", "Color")
packed__.set(313, "Text", "")
packed__.set(313, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(313, "BackgroundColor", BrickColor.new(1001))
packed__.set(313, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(313, "LayoutOrder", 1)
packed__.set(313, "Position", UDim2.new(1, -5, 0.5, 0))
packed__.set(313, "Size", UDim2.new(0, 100, 0, 32))
packed__.set(313, "ZIndex", 10000000)
packed__.set(314, "Name", "UIStroke")
packed__.set(314, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(314, "Thickness", 2)
packed__.set(314, "Transparency", 0.75)
packed__.set(315, "Name", "UIAspectRatioConstraint")
packed__.set(316, "Name", "UICorner")
packed__.set(316, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(316, "BottomRightRadius", UDim.new(0, 4))
packed__.set(316, "CornerRadius", UDim.new(0, 4))
packed__.set(316, "TopLeftRadius", UDim.new(0, 4))
packed__.set(316, "TopRightRadius", UDim.new(0, 4))
packed__.set(317, "Name", "UIListLayout")
packed__.set(317, "Padding", UDim.new(0, 10))
packed__.set(317, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(317, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(317, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(317, "VerticalAlignment", Enum.VerticalAlignment.Center)
task.wait()
packed__.set(318, "Name", "UICorner")
packed__.set(319, "Name", "Label")
packed__.set(319, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(319, "RichText", true)
packed__.set(319, "Text", "ExampleText")
packed__.set(319, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(319, "TextSize", 15)
packed__.set(319, "TextWrapped", true)
packed__.set(319, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(319, "Active", true)
packed__.set(319, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(319, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(319, "BackgroundColor", BrickColor.new(1001))
packed__.set(319, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(319, "BackgroundTransparency", 1)
packed__.set(319, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(319, "Size", UDim2.new(1, -40, 0, 32))
packed__.set(319, "Transparency", 1)
packed__.set(319, "ZIndex", 10000000)
packed__.set(320, "Name", "UITextSizeConstraint")
packed__.set(320, "MaxTextSize", 14)
packed__.set(321, "Name", "UIPadding")
packed__.set(321, "PaddingBottom", UDim.new(0, 2))
packed__.set(321, "PaddingLeft", UDim.new(0, 8))
packed__.set(321, "PaddingRight", UDim.new(0, 2))
packed__.set(321, "PaddingTop", UDim.new(0, 2))
packed__.set(322, "Name", "ButtonExample")
packed__.set(322, "Active", true)
packed__.set(322, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(322, "BackgroundColor", BrickColor.new(1007))
packed__.set(322, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(322, "BackgroundTransparency", 0.80000001192092896)
task.wait()
packed__.set(322, "LayoutOrder", 1)
packed__.set(322, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(322, "Transparency", 0.80000001192092896)
packed__.set(322, "ZIndex", 10000000)
packed__.instances[322]:AddTag("UIColor2")
packed__.instances[322]:AddTag("UITransparency2")
packed__.set(323, "Name", "Folder")
packed__.set(324, "Name", "Button")
packed__.set(324, "Text", "")
packed__.set(324, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(324, "BackgroundColor", BrickColor.new(1007))
packed__.set(324, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(324, "BackgroundTransparency", 0.80000001192092896)
packed__.set(324, "LayoutOrder", 1)
packed__.set(324, "Position", UDim2.new(1, -5, 0.5, 0))
packed__.set(324, "Size", UDim2.new(0, 45, 0, 32))
packed__.set(324, "Transparency", 0.80000001192092896)
packed__.set(324, "ZIndex", 10000000)
packed__.instances[324]:AddTag("UIColor2")
packed__.set(325, "Name", "UICorner")
packed__.set(325, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(325, "BottomRightRadius", UDim.new(0, 4))
packed__.set(325, "CornerRadius", UDim.new(0, 4))
packed__.set(325, "TopLeftRadius", UDim.new(0, 4))
packed__.set(325, "TopRightRadius", UDim.new(0, 4))
packed__.set(326, "Name", "Value")
packed__.set(326, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(326, "Text", "Press!")
packed__.set(326, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(326, "TextScaled", true)
packed__.set(326, "TextSize", 12)
packed__.set(326, "TextWrapped", true)
task.wait()
packed__.set(326, "Active", true)
packed__.set(326, "BackgroundColor", BrickColor.new(1001))
packed__.set(326, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(326, "BackgroundTransparency", 1)
packed__.set(326, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(326, "Transparency", 1)
packed__.set(326, "ZIndex", 10000000)
packed__.set(327, "Name", "UITextSizeConstraint")
packed__.set(327, "MaxTextSize", 14)
packed__.set(328, "Name", "UIPadding")
packed__.set(328, "PaddingBottom", UDim.new(0, 2))
packed__.set(328, "PaddingLeft", UDim.new(0, 4))
packed__.set(328, "PaddingRight", UDim.new(0, 4))
packed__.set(328, "PaddingTop", UDim.new(0, 2))
packed__.set(329, "Name", "UIListLayout")
packed__.set(329, "Padding", UDim.new(0, 10))
packed__.set(329, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(329, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(329, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(329, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(330, "Name", "UICorner")
packed__.set(331, "Name", "Label")
packed__.set(331, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(331, "RichText", true)
packed__.set(331, "Text", "ExampleText")
packed__.set(331, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(331, "TextSize", 15)
packed__.set(331, "TextWrapped", true)
packed__.set(331, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(331, "Active", true)
packed__.set(331, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(331, "AutomaticSize", Enum.AutomaticSize.Y)
task.wait()
packed__.set(331, "BackgroundColor", BrickColor.new(1001))
packed__.set(331, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(331, "BackgroundTransparency", 1)
packed__.set(331, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(331, "Size", UDim2.new(1, -60, 0, 32))
packed__.set(331, "Transparency", 1)
packed__.set(331, "ZIndex", 10000000)
packed__.set(332, "Name", "UIPadding")
packed__.set(332, "PaddingBottom", UDim.new(0, 2))
packed__.set(332, "PaddingLeft", UDim.new(0, 8))
packed__.set(332, "PaddingRight", UDim.new(0, 2))
packed__.set(332, "PaddingTop", UDim.new(0, 2))
packed__.set(333, "Name", "UITextSizeConstraint")
packed__.set(333, "MaxTextSize", 14)
packed__.set(334, "Name", "UIPadding")
packed__.set(334, "PaddingLeft", UDim.new(0, 6))
packed__.set(334, "PaddingRight", UDim.new(0, 6))
packed__.set(335, "Name", "TextBoxExample")
packed__.set(335, "Active", true)
packed__.set(335, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(335, "BackgroundColor", BrickColor.new(1007))
packed__.set(335, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(335, "BackgroundTransparency", 0.80000001192092896)
packed__.set(335, "LayoutOrder", 1)
packed__.set(335, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(335, "Transparency", 0.80000001192092896)
packed__.set(335, "ZIndex", 10000000)
packed__.instances[335]:AddTag("UIColor2")
packed__.instances[335]:AddTag("UITransparency2")
packed__.set(336, "Name", "UIPadding")
packed__.set(336, "PaddingLeft", UDim.new(0, 6))
packed__.set(336, "PaddingRight", UDim.new(0, 6))
task.wait()
packed__.set(337, "Name", "Folder")
packed__.set(338, "Name", "TextBox")
packed__.set(338, "ClearTextOnFocus", false)
packed__.set(338, "RichText", true)
packed__.set(338, "Text", "")
packed__.set(338, "TextWrapped", true)
packed__.set(338, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(338, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(338, "BackgroundColor", BrickColor.new(1007))
packed__.set(338, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(338, "BackgroundTransparency", 0.80000001192092896)
packed__.set(338, "LayoutOrder", 1)
packed__.set(338, "Position", UDim2.new(1, -5, 0.5, 0))
packed__.set(338, "Size", UDim2.new(1, -150, 0, 32))
packed__.set(338, "Transparency", 0.80000001192092896)
packed__.set(338, "ZIndex", 10000000)
packed__.set(339, "Name", "UICorner")
packed__.set(339, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(339, "BottomRightRadius", UDim.new(0, 4))
packed__.set(339, "CornerRadius", UDim.new(0, 4))
packed__.set(339, "TopLeftRadius", UDim.new(0, 4))
packed__.set(339, "TopRightRadius", UDim.new(0, 4))
packed__.set(340, "Name", "UIListLayout")
packed__.set(340, "Padding", UDim.new(0, 10))
packed__.set(340, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(340, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(340, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(340, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(341, "Name", "UICorner")
packed__.set(342, "Name", "Label")
packed__.set(342, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(342, "RichText", true)
task.wait()
packed__.set(342, "Text", "ExampleText")
packed__.set(342, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(342, "TextSize", 15)
packed__.set(342, "TextWrapped", true)
packed__.set(342, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(342, "Active", true)
packed__.set(342, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(342, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(342, "BackgroundColor", BrickColor.new(1001))
packed__.set(342, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(342, "BackgroundTransparency", 1)
packed__.set(342, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(342, "Size", UDim2.new(1, -150, 0, 32))
packed__.set(342, "Transparency", 1)
packed__.set(342, "ZIndex", 10000000)
packed__.set(343, "Name", "UIPadding")
packed__.set(343, "PaddingBottom", UDim.new(0, 2))
packed__.set(343, "PaddingLeft", UDim.new(0, 8))
packed__.set(343, "PaddingRight", UDim.new(0, 2))
packed__.set(343, "PaddingTop", UDim.new(0, 2))
packed__.set(344, "Name", "UITextSizeConstraint")
packed__.set(344, "MaxTextSize", 14)
packed__.set(345, "Name", "SeparatorExample")
packed__.set(345, "Active", true)
packed__.set(345, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(345, "BackgroundColor", BrickColor.new(1007))
packed__.set(345, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(345, "BackgroundTransparency", 1)
packed__.set(345, "LayoutOrder", 1)
packed__.set(345, "Position", UDim2.new(0, 5, 0, 5))
packed__.set(345, "Size", UDim2.new(1, 0, 0, 52))
packed__.set(345, "Transparency", 1)
task.wait()
packed__.set(345, "ZIndex", 10000000)
packed__.instances[345]:AddTag("GuiConstructor")
packed__.set(346, "Name", "VisibleUI")
packed__.set(346, "Active", true)
packed__.set(346, "AnchorPoint", Vector2.new(0.5, 1))
packed__.set(346, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(346, "BackgroundColor", BrickColor.new(1007))
packed__.set(346, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(346, "BackgroundTransparency", 0.80000001192092896)
packed__.set(346, "LayoutOrder", 8)
packed__.set(346, "Position", UDim2.new(0.5, 0, 1, 0))
packed__.set(346, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(346, "Transparency", 0.80000001192092896)
packed__.set(346, "ZIndex", 10000000)
packed__.instances[346]:AddTag("UIColor2")
packed__.instances[346]:AddTag("UITransparency2")
packed__.set(347, "Name", "UIPadding")
packed__.set(347, "PaddingLeft", UDim.new(0, 6))
packed__.set(347, "PaddingRight", UDim.new(0, 6))
packed__.set(348, "Name", "UICorner")
packed__.set(349, "Name", "Label")
packed__.set(349, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(349, "RichText", true)
packed__.set(349, "Text", "ExampleText")
packed__.set(349, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(349, "TextSize", 15)
packed__.set(349, "TextWrapped", true)
packed__.set(349, "Active", true)
packed__.set(349, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(349, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(349, "BackgroundColor", BrickColor.new(1007))
packed__.set(349, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
task.wait()
packed__.set(349, "BackgroundTransparency", 1)
packed__.set(349, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(349, "Size", UDim2.new(1, 0, 0, 32))
packed__.set(349, "Transparency", 1)
packed__.set(349, "ZIndex", 10000000)
packed__.set(350, "Name", "UITextSizeConstraint")
packed__.set(350, "MaxTextSize", 18)
packed__.set(351, "Name", "UICorner")
packed__.set(352, "Name", "UIPadding")
packed__.set(352, "PaddingBottom", UDim.new(0, 2))
packed__.set(352, "PaddingLeft", UDim.new(0, 2))
packed__.set(352, "PaddingTop", UDim.new(0, 2))
packed__.set(353, "Name", "BooleanExample")
packed__.set(353, "Active", true)
packed__.set(353, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(353, "BackgroundColor", BrickColor.new(1007))
packed__.set(353, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(353, "BackgroundTransparency", 0.80000001192092896)
packed__.set(353, "LayoutOrder", 1)
packed__.set(353, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(353, "Transparency", 0.80000001192092896)
packed__.set(353, "ZIndex", 10000000)
packed__.instances[353]:AddTag("UIColor2")
packed__.instances[353]:AddTag("UITransparency2")
packed__.set(354, "Name", "UIPadding")
packed__.set(354, "PaddingLeft", UDim.new(0, 6))
packed__.set(354, "PaddingRight", UDim.new(0, 6))
packed__.set(355, "Name", "Folder")
packed__.set(356, "Name", "UIListLayout")
packed__.set(356, "Padding", UDim.new(0, 10))
packed__.set(356, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(356, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
task.wait()
packed__.set(356, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(356, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(357, "Name", "On")
packed__.set(357, "HoverImage", "rbxassetid://5275288838")
packed__.set(357, "HoverImageContent", Content.fromUri("rbxassetid://5275288838"))
packed__.set(357, "Image", "rbxassetid://5275289471")
packed__.set(357, "ImageColor3", Color3.new(1, 0.38823530077934265, 0.38823530077934265))
packed__.set(357, "ImageContent", Content.fromUri("rbxassetid://5275289471"))
packed__.set(357, "ImageTransparency", 1)
packed__.set(357, "PressedImage", "rbxassetid://5275288308")
packed__.set(357, "PressedImageContent", Content.fromUri("rbxassetid://5275288308"))
packed__.set(357, "ScaleType", Enum.ScaleType.Slice)
packed__.set(357, "SliceCenter", Rect.new(6, 6, 30, 30))
packed__.set(357, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(357, "BackgroundColor", BrickColor.new(1007))
packed__.set(357, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(357, "BackgroundTransparency", 0.80000001192092896)
packed__.set(357, "LayoutOrder", 1)
packed__.set(357, "Position", UDim2.new(1, -5, 0.5, 0))
packed__.set(357, "Size", UDim2.new(0, 45, 0, 32))
packed__.set(357, "Transparency", 0.80000001192092896)
packed__.set(357, "ZIndex", 10000000)
packed__.instances[357]:AddTag("UIColor2")
packed__.set(358, "Name", "UICorner")
packed__.set(358, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(358, "BottomRightRadius", UDim.new(0, 4))
packed__.set(358, "CornerRadius", UDim.new(0, 4))
packed__.set(358, "TopLeftRadius", UDim.new(0, 4))
packed__.set(358, "TopRightRadius", UDim.new(0, 4))
packed__.set(359, "Name", "Value")
packed__.set(359, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(359, "Text", "On")
task.wait()
packed__.set(359, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(359, "TextScaled", true)
packed__.set(359, "TextSize", 12)
packed__.set(359, "TextWrapped", true)
packed__.set(359, "Active", true)
packed__.set(359, "BackgroundColor", BrickColor.new(1001))
packed__.set(359, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(359, "BackgroundTransparency", 1)
packed__.set(359, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(359, "Transparency", 1)
packed__.set(359, "ZIndex", 10000000)
packed__.set(360, "Name", "UITextSizeConstraint")
packed__.set(360, "MaxTextSize", 14)
packed__.set(361, "Name", "UIPadding")
packed__.set(361, "PaddingBottom", UDim.new(0, 2))
packed__.set(361, "PaddingLeft", UDim.new(0, 4))
packed__.set(361, "PaddingRight", UDim.new(0, 4))
packed__.set(361, "PaddingTop", UDim.new(0, 2))
packed__.set(362, "Name", "Off")
packed__.set(362, "HoverImage", "rbxassetid://5275290705")
packed__.set(362, "HoverImageContent", Content.fromUri("rbxassetid://5275290705"))
packed__.set(362, "Image", "rbxassetid://5275291385")
packed__.set(362, "ImageColor3", Color3.new(0.77254903316497803, 0.3490196168422699, 0.3490196168422699))
packed__.set(362, "ImageContent", Content.fromUri("rbxassetid://5275291385"))
packed__.set(362, "ImageTransparency", 1)
packed__.set(362, "PressedImage", "rbxassetid://5275290141")
packed__.set(362, "PressedImageContent", Content.fromUri("rbxassetid://5275290141"))
packed__.set(362, "ScaleType", Enum.ScaleType.Slice)
packed__.set(362, "SliceCenter", Rect.new(6, 6, 30, 30))
packed__.set(362, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(362, "BackgroundColor", BrickColor.new(1007))
packed__.set(362, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
task.wait()
packed__.set(362, "BackgroundTransparency", 0.80000001192092896)
packed__.set(362, "Position", UDim2.new(0.97538501024246216, -45, 0.5, 0))
packed__.set(362, "Size", UDim2.new(0, 45, 0, 32))
packed__.set(362, "Transparency", 0.80000001192092896)
packed__.set(362, "ZIndex", 10000000)
packed__.instances[362]:AddTag("UIColor2")
packed__.set(363, "Name", "UICorner")
packed__.set(363, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(363, "BottomRightRadius", UDim.new(0, 4))
packed__.set(363, "CornerRadius", UDim.new(0, 4))
packed__.set(363, "TopLeftRadius", UDim.new(0, 4))
packed__.set(363, "TopRightRadius", UDim.new(0, 4))
packed__.set(364, "Name", "Value")
packed__.set(364, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(364, "Text", "Off")
packed__.set(364, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(364, "TextScaled", true)
packed__.set(364, "TextSize", 12)
packed__.set(364, "TextWrapped", true)
packed__.set(364, "Active", true)
packed__.set(364, "BackgroundColor", BrickColor.new(1001))
packed__.set(364, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(364, "BackgroundTransparency", 1)
packed__.set(364, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(364, "Transparency", 1)
packed__.set(364, "ZIndex", 10000000)
packed__.set(365, "Name", "UIPadding")
packed__.set(365, "PaddingBottom", UDim.new(0, 2))
packed__.set(365, "PaddingLeft", UDim.new(0, 4))
packed__.set(365, "PaddingRight", UDim.new(0, 4))
packed__.set(365, "PaddingTop", UDim.new(0, 2))
packed__.set(366, "Name", "UITextSizeConstraint")
task.wait()
packed__.set(366, "MaxTextSize", 14)
packed__.set(367, "Name", "UICorner")
packed__.set(368, "Name", "Label")
packed__.set(368, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(368, "RichText", true)
packed__.set(368, "Text", "ExampleText")
packed__.set(368, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(368, "TextSize", 15)
packed__.set(368, "TextWrapped", true)
packed__.set(368, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(368, "Active", true)
packed__.set(368, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(368, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(368, "BackgroundColor", BrickColor.new(1001))
packed__.set(368, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(368, "BackgroundTransparency", 1)
packed__.set(368, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(368, "Size", UDim2.new(1, -110, 0, 32))
packed__.set(368, "Transparency", 1)
packed__.set(368, "ZIndex", 10000000)
packed__.set(369, "Name", "UIPadding")
packed__.set(369, "PaddingBottom", UDim.new(0, 2))
packed__.set(369, "PaddingLeft", UDim.new(0, 8))
packed__.set(369, "PaddingRight", UDim.new(0, 2))
packed__.set(369, "PaddingTop", UDim.new(0, 2))
packed__.set(370, "Name", "UITextSizeConstraint")
packed__.set(370, "MaxTextSize", 14)
packed__.set(371, "Name", "Vector3Example")
packed__.set(371, "Active", true)
packed__.set(371, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(371, "BackgroundColor", BrickColor.new(1007))
packed__.set(371, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
task.wait()
packed__.set(371, "BackgroundTransparency", 0.80000001192092896)
packed__.set(371, "LayoutOrder", 1)
packed__.set(371, "Size", UDim2.new(1, 0, 0, 42))
packed__.set(371, "Transparency", 0.80000001192092896)
packed__.set(371, "ZIndex", 10000000)
packed__.instances[371]:AddTag("UIColor2")
packed__.instances[371]:AddTag("UITransparency2")
packed__.set(372, "Name", "UIPadding")
packed__.set(372, "PaddingLeft", UDim.new(0, 6))
packed__.set(372, "PaddingRight", UDim.new(0, 6))
packed__.set(373, "Name", "Folder")
packed__.set(374, "Name", "Z")
packed__.set(374, "ClearTextOnFocus", false)
packed__.set(374, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(374, "PlaceholderColor3", Color3.new(0.28235295414924622, 0.23921568691730499, 0.26666668057441711))
packed__.set(374, "PlaceholderText", "Z")
packed__.set(374, "RichText", true)
packed__.set(374, "Text", "0")
packed__.set(374, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(374, "TextSize", 14)
packed__.set(374, "TextWrapped", true)
packed__.set(374, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(374, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(374, "BackgroundColor", BrickColor.new(1007))
packed__.set(374, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(374, "BackgroundTransparency", 0.80000001192092896)
packed__.set(374, "LayoutOrder", 2)
packed__.set(374, "Position", UDim2.new(0, 110, 0.5, 0))
packed__.set(374, "Size", UDim2.new(0, 40, 0, 32))
packed__.set(374, "Transparency", 0.80000001192092896)
packed__.set(374, "ZIndex", 10000000)
packed__.instances[374]:AddTag("UIColor2")
task.wait()
packed__.instances[374]:AddTag("UITransparency2")
packed__.set(375, "Name", "UIAspectRatioConstraint")
packed__.set(376, "Name", "UICorner")
packed__.set(376, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(376, "BottomRightRadius", UDim.new(0, 4))
packed__.set(376, "CornerRadius", UDim.new(0, 4))
packed__.set(376, "TopLeftRadius", UDim.new(0, 4))
packed__.set(376, "TopRightRadius", UDim.new(0, 4))
packed__.set(377, "Name", "UITextSizeConstraint")
packed__.set(377, "MaxTextSize", 14)
packed__.set(378, "Name", "Y")
packed__.set(378, "ClearTextOnFocus", false)
packed__.set(378, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(378, "PlaceholderColor3", Color3.new(0.28235295414924622, 0.23921568691730499, 0.26666668057441711))
packed__.set(378, "PlaceholderText", "Y")
packed__.set(378, "RichText", true)
packed__.set(378, "Text", "0")
packed__.set(378, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(378, "TextSize", 14)
packed__.set(378, "TextWrapped", true)
packed__.set(378, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(378, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(378, "BackgroundColor", BrickColor.new(1007))
packed__.set(378, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(378, "BackgroundTransparency", 0.80000001192092896)
packed__.set(378, "LayoutOrder", 1)
packed__.set(378, "Position", UDim2.new(0, 110, 0.5, 0))
packed__.set(378, "Size", UDim2.new(0, 40, 0, 32))
packed__.set(378, "Transparency", 0.80000001192092896)
packed__.set(378, "ZIndex", 10000000)
packed__.instances[378]:AddTag("UIColor2")
packed__.instances[378]:AddTag("UITransparency2")
task.wait()
packed__.set(379, "Name", "UIAspectRatioConstraint")
packed__.set(380, "Name", "UICorner")
packed__.set(380, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(380, "BottomRightRadius", UDim.new(0, 4))
packed__.set(380, "CornerRadius", UDim.new(0, 4))
packed__.set(380, "TopLeftRadius", UDim.new(0, 4))
packed__.set(380, "TopRightRadius", UDim.new(0, 4))
packed__.set(381, "Name", "UITextSizeConstraint")
packed__.set(381, "MaxTextSize", 14)
packed__.set(382, "Name", "X")
packed__.set(382, "ClearTextOnFocus", false)
packed__.set(382, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(382, "PlaceholderColor3", Color3.new(0.28235295414924622, 0.23921568691730499, 0.26666668057441711))
packed__.set(382, "PlaceholderText", "X")
packed__.set(382, "RichText", true)
packed__.set(382, "Text", "0")
packed__.set(382, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(382, "TextSize", 14)
packed__.set(382, "TextWrapped", true)
packed__.set(382, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(382, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(382, "BackgroundColor", BrickColor.new(1007))
packed__.set(382, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(382, "BackgroundTransparency", 0.80000001192092896)
packed__.set(382, "Position", UDim2.new(0, 110, 0.5, 0))
packed__.set(382, "Size", UDim2.new(0, 40, 0, 32))
packed__.set(382, "Transparency", 0.80000001192092896)
packed__.set(382, "ZIndex", 10000000)
packed__.instances[382]:AddTag("UIColor2")
packed__.instances[382]:AddTag("UITransparency2")
packed__.set(383, "Name", "UIAspectRatioConstraint")
packed__.set(384, "Name", "UICorner")
task.wait()
packed__.set(384, "BottomLeftRadius", UDim.new(0, 4))
packed__.set(384, "BottomRightRadius", UDim.new(0, 4))
packed__.set(384, "CornerRadius", UDim.new(0, 4))
packed__.set(384, "TopLeftRadius", UDim.new(0, 4))
packed__.set(384, "TopRightRadius", UDim.new(0, 4))
packed__.set(385, "Name", "UITextSizeConstraint")
packed__.set(385, "MaxTextSize", 14)
packed__.set(386, "Name", "UIListLayout")
packed__.set(386, "Padding", UDim.new(0, 10))
packed__.set(386, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(386, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(386, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(386, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(387, "Name", "UICorner")
packed__.set(388, "Name", "Label")
packed__.set(388, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(388, "RichText", true)
packed__.set(388, "Text", "ExampleText")
packed__.set(388, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(388, "TextSize", 15)
packed__.set(388, "TextWrapped", true)
packed__.set(388, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(388, "Active", true)
packed__.set(388, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(388, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(388, "BackgroundColor", BrickColor.new(1001))
packed__.set(388, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(388, "BackgroundTransparency", 1)
packed__.set(388, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(388, "Size", UDim2.new(1, -130, 0, 32))
packed__.set(388, "Transparency", 1)
packed__.set(388, "ZIndex", 10000000)
task.wait()
packed__.set(389, "Name", "UITextSizeConstraint")
packed__.set(389, "MaxTextSize", 14)
packed__.set(390, "Name", "UIPadding")
packed__.set(390, "PaddingBottom", UDim.new(0, 2))
packed__.set(390, "PaddingLeft", UDim.new(0, 8))
packed__.set(390, "PaddingRight", UDim.new(0, 2))
packed__.set(390, "PaddingTop", UDim.new(0, 2))
packed__.set(391, "Name", "UIPadding")
packed__.set(391, "PaddingBottom", UDim.new(0, 5))
packed__.set(391, "PaddingLeft", UDim.new(0, 5))
packed__.set(391, "PaddingRight", UDim.new(0, 5))
packed__.set(391, "PaddingTop", UDim.new(0, 5))
packed__.set(392, "Name", "UIListLayout")
packed__.set(392, "Padding", UDim.new(0, 4))
packed__.set(392, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(393, "Name", "UIGradient")
packed__.set(393, "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.89803922176361084, 0.89803922176361084, 0.89803922176361084))}))
packed__.set(393, "Rotation", 95)
packed__.set(394, "Name", "Tabs")
packed__.set(394, "AutomaticCanvasSize", Enum.AutomaticSize.X)
packed__.set(394, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(394, "ScrollBarImageColor3", Color3.new(0.80000001192092896, 0.364705890417099, 0.364705890417099))
packed__.set(394, "ScrollBarImageTransparency", 1)
packed__.set(394, "ScrollBarThickness", 0)
packed__.set(394, "Active", true)
packed__.set(394, "AnchorPoint", Vector2.new(0.5, 0))
packed__.set(394, "BackgroundColor", BrickColor.new(1001))
packed__.set(394, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(394, "BackgroundTransparency", 1)
packed__.set(394, "Position", UDim2.new(0.5, 0, 0, 0))
packed__.set(394, "Size", UDim2.new(1, 0, 0, 25))
packed__.set(394, "Transparency", 1)
task.wait()
packed__.set(394, "ZIndex", 30)
packed__.instances[394]:AddTag("BarColor")
packed__.instances[394]:AddTag("BarTransparency")
packed__.set(395, "Name", "ExampleTab")
packed__.set(395, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(395, "Text", "Control")
packed__.set(395, "TextColor3", Color3.new(0.18431372940540314, 0.15686275064945221, 0.17254902422428131))
packed__.set(395, "TextSize", 16)
packed__.set(395, "TextYAlignment", Enum.TextYAlignment.Top)
packed__.set(395, "BackgroundColor", BrickColor.new(1007))
packed__.set(395, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(395, "BackgroundTransparency", 0.80000001192092896)
packed__.set(395, "LayoutOrder", 2)
packed__.set(395, "Position", UDim2.new(0.6600000262260437, 5, 0, 5))
packed__.set(395, "Size", UDim2.new(0, 100, 0, 35))
packed__.set(395, "Transparency", 0.80000001192092896)
packed__.set(395, "ZIndex", 31)
packed__.instances[395]:AddTag("UIColor2")
packed__.instances[395]:AddTag("UITransparency2")
packed__.set(396, "Name", "UICorner")
packed__.set(397, "Name", "UIPadding")
packed__.set(397, "PaddingTop", UDim.new(0, 5))
packed__.set(398, "Name", "UIListLayout")
packed__.set(398, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(398, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(399, "Name", "UICorner")
packed__.set(400, "Name", "UIPadding")
packed__.set(400, "PaddingBottom", UDim.new(0, 10))
packed__.set(400, "PaddingLeft", UDim.new(0, 10))
packed__.set(400, "PaddingRight", UDim.new(0, 10))
packed__.set(400, "PaddingTop", UDim.new(0, 10))
packed__.set(401, "Name", "toolsmenu")
task.wait()
packed__.set(401, "Text", "")
packed__.set(401, "TextTransparency", 1)
packed__.set(401, "AutoButtonColor", false)
packed__.set(401, "AnchorPoint", Vector2.new(0, 1))
packed__.set(401, "BackgroundColor", BrickColor.new(337))
packed__.set(401, "BackgroundColor3", Color3.new(1, 0.58039218187332153, 0.58039218187332153))
packed__.set(401, "BorderColor", BrickColor.new(1003))
packed__.set(401, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(401, "BorderSizePixel", 0)
packed__.set(401, "Position", UDim2.new(0, 10, 1, -120))
packed__.set(401, "Size", UDim2.new(0, 350, 0, 100))
packed__.set(401, "Visible", false)
packed__.instances[401]:AddTag("UIColor1")
packed__.instances[401]:AddTag("UITransparency1")
packed__.set(402, "Name", "ScrollingFrame")
packed__.set(402, "AutomaticCanvasSize", Enum.AutomaticSize.X)
packed__.set(402, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(402, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(402, "ScrollBarImageColor3", Color3.new(0.64705884456634521, 0.30980393290519714, 0.30980393290519714))
packed__.set(402, "ScrollBarImageTransparency", 0.5)
packed__.set(402, "ScrollBarThickness", 10)
packed__.set(402, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(402, "Active", true)
packed__.set(402, "BackgroundColor", BrickColor.new(1001))
packed__.set(402, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(402, "BackgroundTransparency", 1)
packed__.set(402, "BorderColor", BrickColor.new(1003))
packed__.set(402, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(402, "BorderSizePixel", 0)
packed__.set(402, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(402, "Transparency", 1)
packed__.instances[402]:AddTag("BarColor")
task.wait()
packed__.instances[402]:AddTag("BarTransparency")
packed__.set(403, "Name", "UIPadding")
packed__.set(403, "PaddingBottom", UDim.new(0, 6))
packed__.set(403, "PaddingLeft", UDim.new(0, 6))
packed__.set(403, "PaddingRight", UDim.new(0, 6))
packed__.set(403, "PaddingTop", UDim.new(0, 6))
packed__.set(404, "Name", "none")
packed__.set(404, "Image", "rbxassetid://12365668909")
packed__.set(404, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(404, "ImageRectOffset", Vector2.new(360, 72))
packed__.set(404, "ImageRectSize", Vector2.new(72, 72))
packed__.set(404, "BackgroundColor", BrickColor.new(1007))
packed__.set(404, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(404, "BackgroundTransparency", 0.80000001192092896)
packed__.set(404, "BorderColor", BrickColor.new(1003))
packed__.set(404, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(404, "BorderSizePixel", 0)
packed__.set(404, "LayoutOrder", 9)
packed__.set(404, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(404, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(404, "Transparency", 0.80000001192092896)
packed__.instances[404]:AddTag("Button")
packed__.instances[404]:AddTag("UIColor2")
packed__.instances[404]:AddTag("UITransparency2")
packed__.set(405, "Name", "UIAspectRatioConstraint")
packed__.set(406, "Name", "UICorner")
packed__.set(407, "Name", "rote")
packed__.set(407, "Image", "rbxassetid://71067308785463")
packed__.set(407, "ImageContent", Content.fromUri("rbxassetid://71067308785463"))
packed__.set(407, "ImageRectSize", Vector2.new(72, 72))
packed__.set(407, "ResampleMode", Enum.ResamplerMode.Pixelated)
packed__.set(407, "BackgroundColor", BrickColor.new(1007))
task.wait()
packed__.set(407, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(407, "BackgroundTransparency", 0.80000001192092896)
packed__.set(407, "BorderColor", BrickColor.new(1003))
packed__.set(407, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(407, "BorderSizePixel", 0)
packed__.set(407, "LayoutOrder", 7)
packed__.set(407, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(407, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(407, "Transparency", 0.80000001192092896)
packed__.instances[407]:AddTag("Button")
packed__.instances[407]:AddTag("UIColor2")
packed__.instances[407]:AddTag("UITransparency2")
packed__.set(408, "Name", "UIAspectRatioConstraint")
packed__.set(409, "Name", "UICorner")
packed__.set(410, "Name", "resize")
packed__.set(410, "Image", "rbxassetid://12365668909")
packed__.set(410, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(410, "ImageRectOffset", Vector2.new(290, 144))
packed__.set(410, "ImageRectSize", Vector2.new(72, 72))
packed__.set(410, "BackgroundColor", BrickColor.new(1007))
packed__.set(410, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(410, "BackgroundTransparency", 0.80000001192092896)
packed__.set(410, "BorderColor", BrickColor.new(1003))
packed__.set(410, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(410, "BorderSizePixel", 0)
packed__.set(410, "LayoutOrder", 5)
packed__.set(410, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(410, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(410, "Transparency", 0.80000001192092896)
packed__.instances[410]:AddTag("Button")
packed__.instances[410]:AddTag("UIColor2")
packed__.instances[410]:AddTag("UITransparency2")
task.wait()
packed__.set(411, "Name", "UIAspectRatioConstraint")
packed__.set(412, "Name", "UICorner")
packed__.set(413, "Name", "recolor")
packed__.set(413, "Image", "rbxassetid://12365668909")
packed__.set(413, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(413, "ImageRectOffset", Vector2.new(144, 0))
packed__.set(413, "ImageRectSize", Vector2.new(72, 72))
packed__.set(413, "BackgroundColor", BrickColor.new(1007))
packed__.set(413, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(413, "BackgroundTransparency", 0.80000001192092896)
packed__.set(413, "BorderColor", BrickColor.new(1003))
packed__.set(413, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(413, "BorderSizePixel", 0)
packed__.set(413, "LayoutOrder", 3)
packed__.set(413, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(413, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(413, "Transparency", 0.80000001192092896)
packed__.instances[413]:AddTag("Button")
packed__.instances[413]:AddTag("UIColor2")
packed__.instances[413]:AddTag("UITransparency2")
packed__.set(414, "Name", "UIAspectRatioConstraint")
packed__.set(415, "Name", "UICorner")
packed__.set(416, "Name", "position")
packed__.set(416, "Image", "rbxassetid://12365668909")
packed__.set(416, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(416, "ImageRectOffset", Vector2.new(360, 144))
packed__.set(416, "ImageRectSize", Vector2.new(72, 72))
packed__.set(416, "BackgroundColor", BrickColor.new(1007))
packed__.set(416, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(416, "BackgroundTransparency", 0.80000001192092896)
packed__.set(416, "BorderColor", BrickColor.new(1003))
packed__.set(416, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
task.wait()
packed__.set(416, "BorderSizePixel", 0)
packed__.set(416, "LayoutOrder", 6)
packed__.set(416, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(416, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(416, "Transparency", 0.80000001192092896)
packed__.instances[416]:AddTag("Button")
packed__.instances[416]:AddTag("UIColor2")
packed__.instances[416]:AddTag("UITransparency2")
packed__.set(417, "Name", "UIAspectRatioConstraint")
packed__.set(418, "Name", "UICorner")
packed__.set(419, "Name", "selection")
packed__.set(419, "Image", "rbxassetid://99463159552749")
packed__.set(419, "ImageContent", Content.fromUri("rbxassetid://99463159552749"))
packed__.set(419, "BackgroundColor", BrickColor.new(1007))
packed__.set(419, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(419, "BackgroundTransparency", 0.80000001192092896)
packed__.set(419, "BorderColor", BrickColor.new(1003))
packed__.set(419, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(419, "BorderSizePixel", 0)
packed__.set(419, "LayoutOrder", 8)
packed__.set(419, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(419, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(419, "Transparency", 0.80000001192092896)
packed__.instances[419]:AddTag("Button")
packed__.instances[419]:AddTag("UIColor2")
packed__.instances[419]:AddTag("UITransparency2")
packed__.set(420, "Name", "UIAspectRatioConstraint")
packed__.set(421, "Name", "UICorner")
packed__.set(422, "Name", "destroy")
packed__.set(422, "Image", "rbxassetid://12365668909")
packed__.set(422, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(422, "ImageRectOffset", Vector2.new(288, 0))
task.wait()
packed__.set(422, "ImageRectSize", Vector2.new(72, 72))
packed__.set(422, "BackgroundColor", BrickColor.new(1007))
packed__.set(422, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(422, "BackgroundTransparency", 0.80000001192092896)
packed__.set(422, "BorderColor", BrickColor.new(1003))
packed__.set(422, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(422, "BorderSizePixel", 0)
packed__.set(422, "LayoutOrder", 1)
packed__.set(422, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(422, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(422, "Transparency", 0.80000001192092896)
packed__.instances[422]:AddTag("Button")
packed__.instances[422]:AddTag("UIColor2")
packed__.instances[422]:AddTag("UITransparency2")
packed__.set(423, "Name", "UIAspectRatioConstraint")
packed__.set(424, "Name", "UICorner")
packed__.set(425, "Name", "copycolor")
packed__.set(425, "Image", "rbxassetid://12365668909")
packed__.set(425, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(425, "ImageRectOffset", Vector2.new(216, 0))
packed__.set(425, "ImageRectSize", Vector2.new(72, 72))
packed__.set(425, "BackgroundColor", BrickColor.new(1007))
packed__.set(425, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(425, "BackgroundTransparency", 0.80000001192092896)
packed__.set(425, "BorderColor", BrickColor.new(1003))
packed__.set(425, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(425, "BorderSizePixel", 0)
packed__.set(425, "LayoutOrder", 4)
packed__.set(425, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(425, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(425, "Transparency", 0.80000001192092896)
packed__.instances[425]:AddTag("Button")
task.wait()
packed__.instances[425]:AddTag("UIColor2")
packed__.instances[425]:AddTag("UITransparency2")
packed__.set(426, "Name", "UIAspectRatioConstraint")
packed__.set(427, "Name", "UICorner")
packed__.set(428, "Name", "add")
packed__.set(428, "Image", "rbxassetid://12365668909")
packed__.set(428, "ImageContent", Content.fromUri("rbxassetid://12365668909"))
packed__.set(428, "ImageRectOffset", Vector2.new(72, 72))
packed__.set(428, "ImageRectSize", Vector2.new(72, 72))
packed__.set(428, "BackgroundColor", BrickColor.new(1007))
packed__.set(428, "BackgroundColor3", Color3.new(0.63921570777893066, 0.29411765933036804, 0.29411765933036804))
packed__.set(428, "BackgroundTransparency", 0.80000001192092896)
packed__.set(428, "BorderColor", BrickColor.new(1003))
packed__.set(428, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(428, "BorderSizePixel", 0)
packed__.set(428, "LayoutOrder", 2)
packed__.set(428, "Position", UDim2.new(0.024048000574111938, 0, 0.019156299531459808, 0))
packed__.set(428, "Size", UDim2.new(0, 1000, 1, 0))
packed__.set(428, "Transparency", 0.80000001192092896)
packed__.instances[428]:AddTag("Button")
packed__.instances[428]:AddTag("UIColor2")
packed__.instances[428]:AddTag("UITransparency2")
packed__.set(429, "Name", "UIAspectRatioConstraint")
packed__.set(430, "Name", "UICorner")
packed__.set(431, "Name", "UICorner")
packed__.set(432, "Name", "UIListLayout")
packed__.set(432, "Padding", UDim.new(0, 6))
packed__.set(432, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(432, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(432, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(433, "Name", "UICorner")
packed__.set(434, "Name", "Dependencias")
task.wait()
packed__.set(435, "Name", "DataSaver")
packed__.set(436, "Name", "DataID")
packed__.set(436, "Value", "MapStealer")
packed__.set(437, "Name", "AllDataShared")
packed__.set(438, "Name", "ModelsInformation")
packed__.set(439, "Name", "AlignmentSystem")
packed__.set(440, "Name", "ModelsSelection")
packed__.set(441, "Name", "BoxSelector")
packed__.set(442, "Name", "SelectionVisuals")
packed__.set(443, "Name", "SaveFramesData")
packed__.set(444, "Name", "toClipBoard")
packed__.set(445, "Name", "Janitor")
packed__.set(446, "Name", "Pooling")
packed__.set(447, "Name", "FrameBudget")
packed__.set(448, "Name", "UIFuncs")
packed__.set(449, "Name", "UIFuncsScreenGui")
packed__.set(449, "ClipToDeviceSafeArea", false)
packed__.set(449, "DisplayOrder", 999999999)
packed__.set(449, "SafeAreaCompatibility", Enum.SafeAreaCompatibility.None)
packed__.set(449, "ResetOnSpawn", false)
packed__.set(450, "Name", "ExtraInformation")
packed__.set(450, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(450, "RichText", true)
packed__.set(450, "Text", "adadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfjaadadjklñsfja")
packed__.set(450, "TextColor", BrickColor.new(1001))
packed__.set(450, "TextColor3", Color3.new(1, 1, 1))
packed__.set(450, "TextSize", 25)
packed__.set(450, "TextWrapped", true)
packed__.set(450, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(450, "TextYAlignment", Enum.TextYAlignment.Top)
packed__.set(450, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(450, "BackgroundColor", BrickColor.new(1001))
task.wait()
packed__.set(450, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(450, "BackgroundTransparency", 1)
packed__.set(450, "BorderColor", BrickColor.new(1003))
packed__.set(450, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(450, "BorderSizePixel", 0)
packed__.set(450, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(450, "Transparency", 1)
packed__.set(450, "Visible", false)
packed__.set(450, "ZIndex", 999999999)
packed__.set(451, "Name", "UIStroke")
packed__.set(452, "Name", "ExampleResizerButton")
packed__.set(452, "Image", "rbxasset://textures/ui/GuiImagePlaceholder.png")
packed__.set(452, "ImageContent", Content.fromUri("rbxasset://textures/ui/GuiImagePlaceholder.png"))
packed__.set(452, "ImageTransparency", 1)
packed__.set(452, "BackgroundColor", BrickColor.new(1003))
packed__.set(452, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(452, "BackgroundTransparency", 1)
packed__.set(452, "BorderColor", BrickColor.new(1003))
packed__.set(452, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(452, "BorderSizePixel", 0)
packed__.set(452, "Position", UDim2.new(0.41340294480323792, 0, 0.55885851383209229, 0))
packed__.set(452, "Size", UDim2.new(0, 100, 0, 100))
packed__.set(452, "Transparency", 1)
packed__.set(452, "ZIndex", 999999999)
packed__.set(453, "Name", "PlayerListModule")
packed__.set(454, "Name", "PlayerList")
packed__.set(454, "ClipToDeviceSafeArea", false)
packed__.set(454, "ResetOnSpawn", false)
packed__.set(454, "ZIndexBehavior", Enum.ZIndexBehavior.Sibling)
packed__.set(455, "Name", "PlayerList")
packed__.set(455, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(455, "CanvasSize", UDim2.new(0, 0, 0, 0))
task.wait()
packed__.set(455, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(455, "ScrollBarImageColor3", Color3.new(0.64705884456634521, 0.30980393290519714, 0.30980393290519714))
packed__.set(455, "ScrollBarThickness", 10)
packed__.set(455, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(455, "AnchorPoint", Vector2.new(1, 0))
packed__.set(455, "BackgroundColor", BrickColor.new(1001))
packed__.set(455, "BackgroundColor3", Color3.new(0.97254902124404907, 0.97254902124404907, 0.97254902124404907))
packed__.set(455, "BackgroundTransparency", 1)
packed__.set(455, "BorderColor", BrickColor.new(1003))
packed__.set(455, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(455, "BorderSizePixel", 0)
packed__.set(455, "Position", UDim2.new(1, 0, 0, 0))
packed__.set(455, "Size", UDim2.new(0, 200, 0.5, 0))
packed__.set(455, "Transparency", 1)
packed__.instances[455]:AddTag("PlayerList_BarColor")
packed__.instances[455]:AddTag("PlayerList_BarTransparency")
packed__.set(456, "Name", "NoDestroy")
packed__.set(456, "PaddingBottom", UDim.new(0, 6))
packed__.set(456, "PaddingLeft", UDim.new(0, 6))
packed__.set(456, "PaddingRight", UDim.new(0, 6))
packed__.set(456, "PaddingTop", UDim.new(0, 6))
packed__.set(457, "Name", "TeamExample")
packed__.set(457, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(457, "BackgroundColor", BrickColor.new(1001))
packed__.set(457, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(457, "BackgroundTransparency", 1)
packed__.set(457, "BorderColor", BrickColor.new(1003))
packed__.set(457, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(457, "BorderSizePixel", 0)
packed__.set(457, "LayoutOrder", 1)
packed__.set(457, "Size", UDim2.new(1, 0, 0, 0))
packed__.set(457, "Transparency", 1)
task.wait()
packed__.set(458, "Name", "Players")
packed__.set(458, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(458, "BackgroundColor", BrickColor.new(1001))
packed__.set(458, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(458, "BackgroundTransparency", 1)
packed__.set(458, "BorderColor", BrickColor.new(1003))
packed__.set(458, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(458, "BorderSizePixel", 0)
packed__.set(458, "LayoutOrder", 1)
packed__.set(458, "Size", UDim2.new(0.89999997615814209, 0, 0, 0))
packed__.set(458, "Transparency", 1)
packed__.set(459, "Name", "NoDestroy")
packed__.set(459, "Padding", UDim.new(0, 3))
packed__.set(459, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(459, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(460, "Name", "PlayerExample")
packed__.set(460, "ImageColor3", Color3.new(0, 0, 0))
packed__.set(460, "ImageTransparency", 1)
packed__.set(460, "BackgroundColor", BrickColor.new(1003))
packed__.set(460, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(460, "BackgroundTransparency", 0.75)
packed__.set(460, "BorderColor", BrickColor.new(1003))
packed__.set(460, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(460, "BorderSizePixel", 0)
packed__.set(460, "LayoutOrder", 1)
packed__.set(460, "Size", UDim2.new(1, 0, 0, 50))
packed__.set(460, "Transparency", 0.75)
packed__.instances[460]:AddTag("PlayerUI")
packed__.set(461, "Name", "UIPadding")
packed__.set(461, "PaddingBottom", UDim.new(0, 4))
packed__.set(461, "PaddingLeft", UDim.new(0, 4))
packed__.set(461, "PaddingRight", UDim.new(0, 4))
task.wait()
packed__.set(461, "PaddingTop", UDim.new(0, 4))
packed__.set(462, "Name", "UICorner")
packed__.set(463, "Name", "Principal")
packed__.set(464, "Name", "PlayerIcon")
packed__.set(464, "Image", "rbxthumb://type=AvatarHeadShot&id=3655756785&w=180&h=180")
packed__.set(464, "ImageContent", Content.fromUri("rbxthumb://type=AvatarHeadShot&id=3655756785&w=180&h=180"))
packed__.set(464, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(464, "BackgroundColor", BrickColor.new(1001))
packed__.set(464, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(464, "BackgroundTransparency", 1)
packed__.set(464, "BorderColor", BrickColor.new(1003))
packed__.set(464, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(464, "BorderSizePixel", 0)
packed__.set(464, "Position", UDim2.new(0, 13, 0.5, 0))
packed__.set(464, "Size", UDim2.new(0.33000001311302185, 0, 1, 0))
packed__.set(464, "Transparency", 1)
packed__.set(465, "Name", "UIAspectRatioConstraint")
packed__.set(466, "Name", "PlayerInformation")
packed__.set(466, "BackgroundColor", BrickColor.new(1001))
packed__.set(466, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(466, "BackgroundTransparency", 1)
packed__.set(466, "BorderColor", BrickColor.new(1003))
packed__.set(466, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(466, "BorderSizePixel", 0)
packed__.set(466, "LayoutOrder", 1)
packed__.set(466, "Size", UDim2.new(0.76999998092651367, 0, 1, 0))
packed__.set(466, "Transparency", 1)
packed__.set(467, "Name", "Icons")
packed__.set(467, "BackgroundColor", BrickColor.new(1001))
packed__.set(467, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(467, "BackgroundTransparency", 1)
packed__.set(467, "BorderColor", BrickColor.new(1003))
task.wait()
packed__.set(467, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(467, "BorderSizePixel", 0)
packed__.set(467, "LayoutOrder", 1)
packed__.set(467, "Size", UDim2.new(1, 0, 0, 20))
packed__.set(467, "Transparency", 1)
packed__.set(468, "Name", "UIListLayout")
packed__.set(468, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(468, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(468, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(469, "Name", "IconExample")
packed__.set(469, "BackgroundColor", BrickColor.new(1001))
packed__.set(469, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(469, "BackgroundTransparency", 1)
packed__.set(469, "BorderColor", BrickColor.new(1003))
packed__.set(469, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(469, "BorderSizePixel", 0)
packed__.set(469, "Size", UDim2.new(0, 50, 1, 0))
packed__.set(469, "Transparency", 1)
packed__.set(470, "Name", "UICorner")
packed__.set(471, "Name", "UIAspectRatioConstraint")
packed__.set(472, "Name", "UIListLayout")
packed__.set(472, "VerticalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(472, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(473, "Name", "PlayerName")
packed__.set(473, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(473, "Text", "lox (@loxirr1)")
packed__.set(473, "TextColor", BrickColor.new(1001))
packed__.set(473, "TextColor3", Color3.new(1, 1, 1))
packed__.set(473, "TextScaled", true)
packed__.set(473, "TextSize", 14)
packed__.set(473, "TextWrapped", true)
packed__.set(473, "TextXAlignment", Enum.TextXAlignment.Left)
task.wait()
packed__.set(473, "TextYAlignment", Enum.TextYAlignment.Top)
packed__.set(473, "BackgroundColor", BrickColor.new(1001))
packed__.set(473, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(473, "BackgroundTransparency", 1)
packed__.set(473, "BorderColor", BrickColor.new(1003))
packed__.set(473, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(473, "BorderSizePixel", 0)
packed__.set(473, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(473, "Transparency", 1)
packed__.set(474, "Name", "UIStroke")
packed__.set(475, "Name", "UIListLayout")
packed__.set(475, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(475, "Padding", UDim.new(0, 6))
packed__.set(475, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(475, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(475, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(476, "Name", "TeamName")
packed__.set(476, "BackgroundColor", BrickColor.new(1003))
packed__.set(476, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(476, "BackgroundTransparency", 0.75)
packed__.set(476, "BorderColor", BrickColor.new(1003))
packed__.set(476, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(476, "BorderSizePixel", 0)
packed__.set(476, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(476, "Transparency", 0.75)
packed__.set(477, "Name", "UICorner")
packed__.set(478, "Name", "TeamIcon")
packed__.set(478, "Text", "")
packed__.set(478, "TextColor", BrickColor.new(1001))
packed__.set(478, "TextColor3", Color3.new(1, 1, 1))
packed__.set(478, "TextScaled", true)
packed__.set(478, "TextWrapped", true)
task.wait()
packed__.set(478, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(478, "BackgroundColor", BrickColor.new(1001))
packed__.set(478, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(478, "BorderColor", BrickColor.new(1003))
packed__.set(478, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(478, "BorderSizePixel", 0)
packed__.set(478, "Position", UDim2.new(0, 13, 0.5, 0))
packed__.set(478, "Size", UDim2.new(0, 25, 0, 25))
packed__.set(479, "Name", "UIStroke")
packed__.set(480, "Name", "UIStroke")
packed__.set(480, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(480, "Thickness", 2)
packed__.set(480, "Transparency", 0.5)
packed__.set(481, "Name", "UICorner")
packed__.set(482, "Name", "UIPadding")
packed__.set(482, "PaddingBottom", UDim.new(0, 6))
packed__.set(482, "PaddingLeft", UDim.new(0, 6))
packed__.set(482, "PaddingRight", UDim.new(0, 6))
packed__.set(482, "PaddingTop", UDim.new(0, 6))
packed__.set(483, "Name", "UIListLayout")
packed__.set(483, "Padding", UDim.new(0, 6))
packed__.set(483, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(483, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(483, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(484, "Name", "TeamName")
packed__.set(484, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(484, "Text", "Red team")
packed__.set(484, "TextColor", BrickColor.new(1001))
packed__.set(484, "TextColor3", Color3.new(1, 1, 1))
packed__.set(484, "TextScaled", true)
packed__.set(484, "TextSize", 14)
packed__.set(484, "TextWrapped", true)
task.wait()
packed__.set(484, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(484, "BackgroundColor", BrickColor.new(1001))
packed__.set(484, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(484, "BackgroundTransparency", 1)
packed__.set(484, "BorderColor", BrickColor.new(1003))
packed__.set(484, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(484, "BorderSizePixel", 0)
packed__.set(484, "LayoutOrder", 1)
packed__.set(484, "Size", UDim2.new(0, 120, 0, 30))
packed__.set(484, "Transparency", 1)
packed__.set(485, "Name", "UIStroke")
packed__.set(486, "Name", "UIListLayout")
packed__.set(486, "Padding", UDim.new(0, 3))
packed__.set(486, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(486, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(487, "Name", "NoDestroy")
packed__.set(487, "Padding", UDim.new(0, 6))
packed__.set(487, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(487, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(488, "Name", "PlayerMenu")
packed__.set(488, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(488, "BackgroundColor", BrickColor.new(1003))
packed__.set(488, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(488, "BackgroundTransparency", 0.75)
packed__.set(488, "BorderColor", BrickColor.new(1003))
packed__.set(488, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(488, "BorderSizePixel", 0)
packed__.set(488, "Position", UDim2.new(0.67862999439239502, 0, 0.048611100763082504, 0))
packed__.set(488, "Size", UDim2.new(0, 200, 0, 0))
packed__.set(488, "Transparency", 0.75)
packed__.set(489, "Name", "ToggleExample")
packed__.set(489, "Active", true)
task.wait()
packed__.set(489, "BackgroundColor", BrickColor.new(1003))
packed__.set(489, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(489, "BackgroundTransparency", 0.75)
packed__.set(489, "BorderColor", BrickColor.new(1003))
packed__.set(489, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(489, "BorderSizePixel", 0)
packed__.set(489, "Position", UDim2.new(0.67862999439239502, 0, 0.048611100763082504, 0))
packed__.set(489, "Size", UDim2.new(1, 0, 0, 40))
packed__.set(489, "Transparency", 0.75)
packed__.set(490, "Name", "TogglePart")
packed__.set(490, "BackgroundColor", BrickColor.new(1001))
packed__.set(490, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(490, "BackgroundTransparency", 0.75)
packed__.set(490, "BorderColor", BrickColor.new(1003))
packed__.set(490, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(490, "BorderSizePixel", 0)
packed__.set(490, "LayoutOrder", 2)
packed__.set(490, "Size", UDim2.new(0.15000000596046448, 0, 0, 21))
packed__.set(490, "Transparency", 0.75)
packed__.set(491, "Name", "UIPadding")
packed__.set(491, "PaddingBottom", UDim.new(0, 3))
packed__.set(491, "PaddingLeft", UDim.new(0, 3))
packed__.set(491, "PaddingRight", UDim.new(0, 3))
packed__.set(491, "PaddingTop", UDim.new(0, 3))
packed__.set(492, "Name", "MiniToggle")
packed__.set(492, "BackgroundColor", BrickColor.new(1003))
packed__.set(492, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(492, "BackgroundTransparency", 0.75)
packed__.set(492, "BorderColor", BrickColor.new(1003))
packed__.set(492, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(492, "BorderSizePixel", 0)
packed__.set(492, "LayoutOrder", 1)
task.wait()
packed__.set(492, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(492, "Transparency", 0.75)
packed__.set(493, "Name", "UIAspectRatioConstraint")
packed__.set(494, "Name", "UICorner")
packed__.set(494, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(494, "BottomRightRadius", UDim.new(1, 0))
packed__.set(494, "CornerRadius", UDim.new(1, 0))
packed__.set(494, "TopLeftRadius", UDim.new(1, 0))
packed__.set(494, "TopRightRadius", UDim.new(1, 0))
packed__.set(495, "Name", "UIAspectRatioConstraint")
packed__.set(495, "AspectRatio", 1.7400000095367432)
packed__.set(496, "Name", "UICorner")
packed__.set(496, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(496, "BottomRightRadius", UDim.new(1, 0))
packed__.set(496, "CornerRadius", UDim.new(1, 0))
packed__.set(496, "TopLeftRadius", UDim.new(1, 0))
packed__.set(496, "TopRightRadius", UDim.new(1, 0))
packed__.set(497, "Name", "TextLabel")
packed__.set(497, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(497, "Text", "Example_Toggle")
packed__.set(497, "TextColor", BrickColor.new(1001))
packed__.set(497, "TextColor3", Color3.new(1, 1, 1))
packed__.set(497, "TextScaled", true)
packed__.set(497, "TextSize", 14)
packed__.set(497, "TextWrapped", true)
packed__.set(497, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(497, "BackgroundColor", BrickColor.new(1001))
packed__.set(497, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(497, "BackgroundTransparency", 1)
packed__.set(497, "BorderColor", BrickColor.new(1003))
packed__.set(497, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(497, "BorderSizePixel", 0)
task.wait()
packed__.set(497, "LayoutOrder", 1)
packed__.set(497, "Size", UDim2.new(0.34999999403953552, 0, 0, 30))
packed__.set(497, "Transparency", 1)
packed__.set(498, "Name", "UIStroke")
packed__.set(499, "Name", "UIPadding")
packed__.set(499, "PaddingBottom", UDim.new(0, 2))
packed__.set(499, "PaddingLeft", UDim.new(0, 2))
packed__.set(499, "PaddingRight", UDim.new(0, 2))
packed__.set(499, "PaddingTop", UDim.new(0, 2))
packed__.set(500, "Name", "UIListLayout")
packed__.set(500, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(500, "Padding", UDim.new(0, 5))
packed__.set(500, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(500, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(500, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(501, "Name", "ImageLabel")
packed__.set(501, "Image", "rbxasset://textures/ui/GuiImagePlaceholder.png")
packed__.set(501, "ImageContent", Content.fromUri("rbxasset://textures/ui/GuiImagePlaceholder.png"))
packed__.set(501, "BackgroundColor", BrickColor.new(1001))
packed__.set(501, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(501, "BackgroundTransparency", 1)
packed__.set(501, "BorderColor", BrickColor.new(1003))
packed__.set(501, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(501, "BorderSizePixel", 0)
packed__.set(501, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(501, "Transparency", 1)
packed__.set(502, "Name", "UICorner")
packed__.set(503, "Name", "UIAspectRatioConstraint")
packed__.set(504, "Name", "UICorner")
packed__.set(505, "Name", "ButtonExample")
packed__.set(505, "ImageTransparency", 1)
packed__.set(505, "BackgroundColor", BrickColor.new(1003))
task.wait()
packed__.set(505, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(505, "BackgroundTransparency", 0.75)
packed__.set(505, "BorderColor", BrickColor.new(1003))
packed__.set(505, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(505, "BorderSizePixel", 0)
packed__.set(505, "Position", UDim2.new(0.67862999439239502, 0, 0.048611100763082504, 0))
packed__.set(505, "Size", UDim2.new(1, 0, 0, 40))
packed__.set(505, "Transparency", 0.75)
packed__.set(506, "Name", "TextLabel")
packed__.set(506, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(506, "Text", "Example_Button")
packed__.set(506, "TextColor", BrickColor.new(1001))
packed__.set(506, "TextColor3", Color3.new(1, 1, 1))
packed__.set(506, "TextScaled", true)
packed__.set(506, "TextSize", 14)
packed__.set(506, "TextWrapped", true)
packed__.set(506, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(506, "BackgroundColor", BrickColor.new(1001))
packed__.set(506, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(506, "BackgroundTransparency", 1)
packed__.set(506, "BorderColor", BrickColor.new(1003))
packed__.set(506, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(506, "BorderSizePixel", 0)
packed__.set(506, "LayoutOrder", 1)
packed__.set(506, "Size", UDim2.new(0.76999998092651367, 0, 0, 30))
packed__.set(506, "Transparency", 1)
packed__.set(507, "Name", "UIStroke")
packed__.set(508, "Name", "UIPadding")
packed__.set(508, "PaddingBottom", UDim.new(0, 2))
packed__.set(508, "PaddingLeft", UDim.new(0, 2))
packed__.set(508, "PaddingRight", UDim.new(0, 2))
packed__.set(508, "PaddingTop", UDim.new(0, 2))
task.wait()
packed__.set(509, "Name", "UIListLayout")
packed__.set(509, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(509, "Padding", UDim.new(0, 5))
packed__.set(509, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(509, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(509, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(510, "Name", "ImageLabel")
packed__.set(510, "Image", "rbxasset://textures/ui/GuiImagePlaceholder.png")
packed__.set(510, "ImageContent", Content.fromUri("rbxasset://textures/ui/GuiImagePlaceholder.png"))
packed__.set(510, "BackgroundColor", BrickColor.new(1001))
packed__.set(510, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(510, "BackgroundTransparency", 1)
packed__.set(510, "BorderColor", BrickColor.new(1003))
packed__.set(510, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(510, "BorderSizePixel", 0)
packed__.set(510, "Size", UDim2.new(0.33000001311302185, 0, 1, 0))
packed__.set(510, "Transparency", 1)
packed__.set(511, "Name", "UICorner")
packed__.set(512, "Name", "UIAspectRatioConstraint")
packed__.set(513, "Name", "UICorner")
packed__.set(514, "Name", "SeparatorExample")
packed__.set(514, "BackgroundColor", BrickColor.new(1003))
packed__.set(514, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(514, "BackgroundTransparency", 0.75)
packed__.set(514, "BorderColor", BrickColor.new(1003))
packed__.set(514, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(514, "BorderSizePixel", 0)
packed__.set(514, "Position", UDim2.new(0.67862999439239502, 0, 0.048611100763082504, 0))
packed__.set(514, "Size", UDim2.new(1, 0, 0, 5))
packed__.set(514, "Transparency", 0.75)
packed__.set(515, "Name", "UICorner")
packed__.set(516, "Name", "UIPadding")
task.wait()
packed__.set(516, "PaddingBottom", UDim.new(0, 4))
packed__.set(516, "PaddingLeft", UDim.new(0, 4))
packed__.set(516, "PaddingRight", UDim.new(0, 4))
packed__.set(516, "PaddingTop", UDim.new(0, 4))
packed__.set(517, "Name", "UIListLayout")
packed__.set(517, "Padding", UDim.new(0, 5))
packed__.set(517, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(517, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(518, "Name", "PlayerInformation")
packed__.set(518, "BackgroundColor", BrickColor.new(1001))
packed__.set(518, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(518, "BackgroundTransparency", 1)
packed__.set(518, "BorderColor", BrickColor.new(1003))
packed__.set(518, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(518, "BorderSizePixel", 0)
packed__.set(518, "Size", UDim2.new(1, 0, 0, 50))
packed__.set(518, "Transparency", 1)
packed__.set(519, "Name", "PlayerName")
packed__.set(519, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(519, "Text", "lox (@loxirr1)")
packed__.set(519, "TextColor", BrickColor.new(1001))
packed__.set(519, "TextColor3", Color3.new(1, 1, 1))
packed__.set(519, "TextScaled", true)
packed__.set(519, "TextSize", 14)
packed__.set(519, "TextWrapped", true)
packed__.set(519, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(519, "BackgroundColor", BrickColor.new(1001))
packed__.set(519, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(519, "BackgroundTransparency", 1)
packed__.set(519, "BorderColor", BrickColor.new(1003))
packed__.set(519, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(519, "BorderSizePixel", 0)
task.wait()
packed__.set(519, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(519, "Transparency", 1)
packed__.set(520, "Name", "UIStroke")
packed__.set(521, "Name", "PlayerIcon")
packed__.set(521, "Image", "rbxthumb://type=AvatarHeadShot&id=3655756785&w=180&h=180")
packed__.set(521, "ImageContent", Content.fromUri("rbxthumb://type=AvatarHeadShot&id=3655756785&w=180&h=180"))
packed__.set(521, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(521, "BackgroundColor", BrickColor.new(1001))
packed__.set(521, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(521, "BackgroundTransparency", 1)
packed__.set(521, "BorderColor", BrickColor.new(1003))
packed__.set(521, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(521, "BorderSizePixel", 0)
packed__.set(521, "Position", UDim2.new(0, 13, 0.5, 0))
packed__.set(521, "Size", UDim2.new(0.33000001311302185, 0, 1, 0))
packed__.set(521, "Transparency", 1)
packed__.set(522, "Name", "UIAspectRatioConstraint")
packed__.set(523, "Name", "UIListLayout")
packed__.set(523, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(523, "Padding", UDim.new(0, 6))
packed__.set(523, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(523, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(523, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(524, "Name", "UICorner")
packed__.set(525, "Name", "OperationQueue")
packed__.set(526, "Name", "BuildOperations")
packed__.set(527, "Name", "Duplicator")
packed__.set(528, "Name", "Notification")
packed__.set(529, "Name", "NotificationScreenGui")
packed__.set(529, "ClipToDeviceSafeArea", false)
packed__.set(529, "DisplayOrder", 999999990)
packed__.set(529, "IgnoreGuiInset", true)
task.wait()
packed__.set(529, "ScreenInsets", Enum.ScreenInsets.DeviceSafeInsets)
packed__.set(529, "ResetOnSpawn", false)
packed__.set(529, "ZIndexBehavior", Enum.ZIndexBehavior.Sibling)
packed__.set(530, "Name", "NotificationContainer")
packed__.set(530, "BackgroundColor", BrickColor.new(1001))
packed__.set(530, "BackgroundColor3", Color3.new(0.97254908084869385, 0.97254908084869385, 0.97254908084869385))
packed__.set(530, "BackgroundTransparency", 1)
packed__.set(530, "BorderColor", BrickColor.new(1003))
packed__.set(530, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(530, "BorderSizePixel", 0)
packed__.set(530, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(530, "Transparency", 1)
packed__.set(530, "ZIndex", 999999990)
packed__.set(531, "Name", "UIListLayout")
packed__.set(531, "Padding", UDim.new(0, 5))
packed__.set(531, "Wraps", true)
packed__.set(531, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(531, "VerticalAlignment", Enum.VerticalAlignment.Bottom)
packed__.set(532, "Name", "UIPadding")
packed__.set(532, "PaddingBottom", UDim.new(0, 25))
packed__.set(532, "PaddingLeft", UDim.new(0, 5))
packed__.set(532, "PaddingRight", UDim.new(0, 25))
packed__.set(532, "PaddingTop", UDim.new(0, 5))
packed__.set(533, "Name", "NotificationExample")
packed__.set(533, "BackgroundColor", BrickColor.new(1003))
packed__.set(533, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(533, "BackgroundTransparency", 0.60000002384185791)
packed__.set(533, "BorderColor", BrickColor.new(1003))
packed__.set(533, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(533, "BorderSizePixel", 0)
packed__.set(533, "LayoutOrder", 157)
packed__.set(533, "Size", UDim2.new(0, 300, 0, 50))
task.wait()
packed__.set(533, "Transparency", 0.60000002384185791)
packed__.set(534, "Name", "Frame")
packed__.set(534, "BackgroundColor", BrickColor.new(1001))
packed__.set(534, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(534, "BackgroundTransparency", 14)
packed__.set(534, "BorderColor", BrickColor.new(1003))
packed__.set(534, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(534, "BorderSizePixel", 0)
packed__.set(534, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(534, "Transparency", 14)
packed__.set(535, "Name", "UIPadding")
packed__.set(535, "PaddingBottom", UDim.new(0, 6))
packed__.set(535, "PaddingLeft", UDim.new(0, 6))
packed__.set(535, "PaddingRight", UDim.new(0, 6))
packed__.set(535, "PaddingTop", UDim.new(0, 6))
packed__.set(536, "Name", "ImageLabel")
packed__.set(536, "Image", "rbxassetid://11401835376")
packed__.set(536, "ImageContent", Content.fromUri("rbxassetid://11401835376"))
packed__.set(536, "BackgroundColor", BrickColor.new(1003))
packed__.set(536, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(536, "BackgroundTransparency", 0.60000002384185791)
packed__.set(536, "BorderColor", BrickColor.new(1003))
packed__.set(536, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(536, "BorderSizePixel", 0)
packed__.set(536, "Size", UDim2.new(0, 100, 1, 0))
packed__.set(536, "Transparency", 0.60000002384185791)
packed__.set(537, "Name", "UIAspectRatioConstraint")
packed__.set(538, "Name", "UICorner")
packed__.set(539, "Name", "TextLabel")
packed__.set(539, "Text", "Instances converted into piggy data")
packed__.set(539, "TextColor", BrickColor.new(1001))
packed__.set(539, "TextColor3", Color3.new(0.97254908084869385, 0.97254908084869385, 0.97254908084869385))
task.wait()
packed__.set(539, "TextScaled", true)
packed__.set(539, "TextTransparency", 0.60000002384185791)
packed__.set(539, "TextWrapped", true)
packed__.set(539, "BackgroundColor", BrickColor.new(1003))
packed__.set(539, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(539, "BackgroundTransparency", 0.60000002384185791)
packed__.set(539, "BorderColor", BrickColor.new(1003))
packed__.set(539, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(539, "BorderSizePixel", 0)
packed__.set(539, "LayoutOrder", 1)
packed__.set(539, "Size", UDim2.new(0, 100, 1, 0))
packed__.set(539, "Transparency", 0.60000002384185791)
packed__.set(540, "Name", "UICorner")
packed__.set(541, "Name", "UIListLayout")
packed__.set(541, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(541, "Padding", UDim.new(0, 6))
packed__.set(541, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(541, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(541, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(541, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(542, "Name", "UICorner")
packed__.set(543, "Name", "Close")
packed__.set(543, "Image", "rbxassetid://109757326745560")
packed__.set(543, "ImageContent", Content.fromUri("rbxassetid://109757326745560"))
packed__.set(543, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(543, "BackgroundColor", BrickColor.new(1003))
packed__.set(543, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(543, "BackgroundTransparency", 0.60000002384185791)
packed__.set(543, "BorderColor", BrickColor.new(1003))
packed__.set(543, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(543, "BorderSizePixel", 0)
packed__.set(543, "Position", UDim2.new(1, 0, 0, 0))
task.wait()
packed__.set(543, "Size", UDim2.new(0, 20, 0, 20))
packed__.set(543, "Transparency", 0.60000002384185791)
packed__.set(544, "Name", "UICorner")
packed__.set(545, "Name", "UIShadow")
packed__.set(545, "BlurRadius", UDim.new(0, 15))
packed__.set(545, "Color", Color3.new(1, 1, 1))
packed__.set(545, "Spread", UDim2.new(0, 15, 0, 15))
packed__.set(545, "Transparency", 0.89999997615814209)
packed__.set(546, "Name", "SchedulerSystem")
packed__.set(547, "Name", "SafeModeConfig")
packed__.set(548, "Name", "JsonEncoder")
packed__.set(549, "Name", "WaitPerWorking")
packed__.set(550, "Name", "WaitPerTime")
packed__.set(551, "Name", "NetworkController")
packed__.set(552, "Name", "TableModule")
packed__.set(553, "Name", "pressKey")
packed__.set(554, "Name", "UniqueIdCreator")
packed__.set(555, "Name", "DebugModule")
packed__.set(556, "Name", "Bindables")
packed__.set(557, "Name", "Events")
packed__.set(558, "Name", "Notify")
packed__.set(559, "Name", "CustomConsoleFuncs")
packed__.set(560, "Name", "Functions")
packed__.set(561, "Name", "CustomConsole")
packed__.set(562, "Name", "ConsoleUI")
packed__.set(562, "BackgroundColor", BrickColor.new(1003))
packed__.set(562, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(562, "BackgroundTransparency", 1)
packed__.set(562, "BorderColor", BrickColor.new(1003))
packed__.set(562, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(562, "BorderSizePixel", 0)
packed__.set(562, "Size", UDim2.new(1, 0, 1, 0))
task.wait()
packed__.set(562, "Transparency", 1)
packed__.set(563, "Name", "UIPadding")
packed__.set(563, "PaddingBottom", UDim.new(0, 10))
packed__.set(563, "PaddingLeft", UDim.new(0, 10))
packed__.set(563, "PaddingRight", UDim.new(0, 10))
packed__.set(563, "PaddingTop", UDim.new(0, 10))
packed__.set(564, "Name", "Scroll")
packed__.set(564, "AutomaticCanvasSize", Enum.AutomaticSize.Y)
packed__.set(564, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(564, "HorizontalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(564, "ScrollBarImageColor3", Color3.new(0, 0, 0))
packed__.set(564, "ScrollBarImageTransparency", 0.60000002384185791)
packed__.set(564, "VerticalScrollBarInset", Enum.ScrollBarInset.ScrollBar)
packed__.set(564, "BackgroundColor", BrickColor.new(1003))
packed__.set(564, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(564, "BackgroundTransparency", 0.60000002384185791)
packed__.set(564, "BorderColor", BrickColor.new(1003))
packed__.set(564, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(564, "BorderSizePixel", 0)
packed__.set(564, "LayoutOrder", 1)
packed__.set(564, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(564, "Transparency", 0.60000002384185791)
packed__.set(565, "Name", "UIListLayout")
packed__.set(565, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(565, "Padding", UDim.new(0, 5))
packed__.set(565, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(566, "Name", "ExampleConsoleMessage")
packed__.set(566, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(566, "BackgroundColor", BrickColor.new(1003))
packed__.set(566, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(566, "BackgroundTransparency", 0.60000002384185791)
packed__.set(566, "BorderColor", BrickColor.new(1003))
task.wait()
packed__.set(566, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(566, "BorderSizePixel", 0)
packed__.set(566, "Size", UDim2.new(1, 0, 0, 25))
packed__.set(566, "Transparency", 0.60000002384185791)
packed__.set(567, "Name", "UICorner")
packed__.set(568, "Name", "TextLabel")
packed__.set(568, "ClearTextOnFocus", false)
packed__.set(568, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(568, "Text", "asdasdasdasdasdasdasdasd")
packed__.set(568, "TextColor", BrickColor.new(1001))
packed__.set(568, "TextColor3", Color3.new(0.97254908084869385, 0.97254908084869385, 0.97254908084869385))
packed__.set(568, "TextEditable", false)
packed__.set(568, "TextSize", 18)
packed__.set(568, "TextWrapped", true)
packed__.set(568, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(568, "Active", false)
packed__.set(568, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(568, "BackgroundColor", BrickColor.new(1003))
packed__.set(568, "BackgroundColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(568, "BackgroundTransparency", 1)
packed__.set(568, "BorderColor", BrickColor.new(1003))
packed__.set(568, "BorderColor3", Color3.new(0.066666670143604279, 0.066666670143604279, 0.066666670143604279))
packed__.set(568, "BorderSizePixel", 0)
packed__.set(568, "Size", UDim2.new(1, -10, 1, 0))
packed__.set(568, "Transparency", 1)
packed__.set(569, "Name", "UICorner")
packed__.set(570, "Name", "UIPadding")
packed__.set(570, "PaddingBottom", UDim.new(0, 5))
packed__.set(570, "PaddingLeft", UDim.new(0, 5))
packed__.set(570, "PaddingRight", UDim.new(0, 5))
packed__.set(570, "PaddingTop", UDim.new(0, 5))
packed__.set(571, "Name", "CustomConsoleFuncs")
task.wait()
packed__.set(572, "Name", "GetExampleFunc")
packed__.set(573, "Name", "SoundModule")
packed__.set(574, "Name", "WaitForAll")
packed__.set(575, "Name", "variableToString")
packed__.set(576, "Name", "CreateApplicationUI")
packed__.set(577, "Name", "ApplicationsScreenGui")
packed__.set(577, "ClipToDeviceSafeArea", false)
packed__.set(577, "DisplayOrder", 999999990)
packed__.set(577, "IgnoreGuiInset", true)
packed__.set(577, "ScreenInsets", Enum.ScreenInsets.DeviceSafeInsets)
packed__.set(577, "ResetOnSpawn", false)
packed__.set(577, "ZIndexBehavior", Enum.ZIndexBehavior.Sibling)
packed__.set(578, "Name", "ExampleApplication")
packed__.set(578, "ImageTransparency", 1)
packed__.set(578, "AutoButtonColor", false)
packed__.set(578, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(578, "BackgroundColor", BrickColor.new(199))
packed__.set(578, "BackgroundColor3", Color3.new(0.38039219379425049, 0.38039219379425049, 0.38039219379425049))
packed__.set(578, "BorderColor", BrickColor.new(1003))
packed__.set(578, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(578, "BorderSizePixel", 0)
packed__.set(578, "Position", UDim2.new(0.46360152959823608, 0, 0.5, 0))
packed__.set(578, "Size", UDim2.new(0.42720305919647217, 0, 0.5, 0))
packed__.set(578, "ZIndex", 999999990)
packed__.set(579, "Name", "UICorner")
packed__.set(580, "Name", "Frame")
packed__.set(580, "BackgroundColor", BrickColor.new(1001))
packed__.set(580, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(580, "BackgroundTransparency", 1)
packed__.set(580, "BorderColor", BrickColor.new(1003))
packed__.set(580, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(580, "BorderSizePixel", 0)
task.wait()
packed__.set(580, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(580, "Transparency", 1)
packed__.set(581, "Name", "UIPadding")
packed__.set(581, "PaddingBottom", UDim.new(0, 5))
packed__.set(581, "PaddingLeft", UDim.new(0, 5))
packed__.set(581, "PaddingRight", UDim.new(0, 5))
packed__.set(581, "PaddingTop", UDim.new(0, 5))
packed__.set(582, "Name", "Bar")
packed__.set(582, "AutoButtonColor", false)
packed__.set(582, "AnchorPoint", Vector2.new(0.5, 0))
packed__.set(582, "AutomaticSize", Enum.AutomaticSize.Y)
packed__.set(582, "BackgroundColor", BrickColor.new(1003))
packed__.set(582, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(582, "BackgroundTransparency", 0.60000002384185791)
packed__.set(582, "BorderColor", BrickColor.new(1003))
packed__.set(582, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(582, "BorderSizePixel", 0)
packed__.set(582, "Position", UDim2.new(0.5, 0, 0, 0))
packed__.set(582, "Size", UDim2.new(1, 0, 0, 15))
packed__.set(582, "Transparency", 0.60000002384185791)
packed__.set(583, "Name", "UICorner")
packed__.set(584, "Name", "UIListLayout")
packed__.set(584, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(584, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(584, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(584, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(584, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(585, "Name", "Left")
packed__.set(585, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(585, "BackgroundColor", BrickColor.new(1001))
packed__.set(585, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(585, "BackgroundTransparency", 1)
task.wait()
packed__.set(585, "BorderColor", BrickColor.new(1003))
packed__.set(585, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(585, "BorderSizePixel", 0)
packed__.set(585, "Size", UDim2.new(0, 15, 0, 15))
packed__.set(585, "Transparency", 1)
packed__.set(586, "Name", "UIListLayout")
packed__.set(586, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(586, "ItemLineAlignment", Enum.ItemLineAlignment.Center)
packed__.set(586, "Padding", UDim.new(0, 10))
packed__.set(586, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(586, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(586, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(587, "Name", "Textlabel")
packed__.set(587, "Text", "example_Application")
packed__.set(587, "TextColor", BrickColor.new(1001))
packed__.set(587, "TextColor3", Color3.new(1, 1, 1))
packed__.set(587, "TextScaled", true)
packed__.set(587, "TextWrapped", true)
packed__.set(587, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(587, "Active", true)
packed__.set(587, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(587, "BackgroundColor", BrickColor.new(1003))
packed__.set(587, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(587, "BackgroundTransparency", 1)
packed__.set(587, "BorderColor", BrickColor.new(1003))
packed__.set(587, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(587, "BorderSizePixel", 0)
packed__.set(587, "LayoutOrder", 1)
packed__.set(587, "Size", UDim2.new(0, 0, 1, 0))
packed__.set(587, "Transparency", 1)
packed__.set(588, "Name", "UICorner")
packed__.set(589, "Name", "Icon")
task.wait()
packed__.set(589, "Image", "rbxassetid://76353728742756")
packed__.set(589, "ImageContent", Content.fromUri("rbxassetid://76353728742756"))
packed__.set(589, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(589, "BackgroundColor", BrickColor.new(1001))
packed__.set(589, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(589, "BackgroundTransparency", 1)
packed__.set(589, "BorderColor", BrickColor.new(1003))
packed__.set(589, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(589, "BorderSizePixel", 0)
packed__.set(589, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(589, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(589, "Transparency", 1)
packed__.set(590, "Name", "UIAspectRatioConstraint")
packed__.set(591, "Name", "Right")
packed__.set(591, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(591, "BackgroundColor", BrickColor.new(1001))
packed__.set(591, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(591, "BackgroundTransparency", 1)
packed__.set(591, "BorderColor", BrickColor.new(1003))
packed__.set(591, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(591, "BorderSizePixel", 0)
packed__.set(591, "Size", UDim2.new(0, 15, 0, 15))
packed__.set(591, "Transparency", 1)
packed__.set(592, "Name", "UIListLayout")
packed__.set(592, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(592, "ItemLineAlignment", Enum.ItemLineAlignment.Center)
packed__.set(592, "Padding", UDim.new(0, 2))
packed__.set(592, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(592, "HorizontalAlignment", Enum.HorizontalAlignment.Right)
packed__.set(592, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(592, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(593, "Name", "ExampleButton")
task.wait()
packed__.set(593, "BackgroundColor", BrickColor.new(1003))
packed__.set(593, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(593, "BackgroundTransparency", 1)
packed__.set(593, "BorderColor", BrickColor.new(1003))
packed__.set(593, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(593, "BorderSizePixel", 0)
packed__.set(593, "LayoutOrder", 5)
packed__.set(593, "Size", UDim2.new(0, 30, 1, 0))
packed__.set(593, "Transparency", 1)
packed__.set(594, "Name", "UICorner")
packed__.set(595, "Name", "ImageLabel")
packed__.set(595, "Image", "rbxassetid://103344771690872")
packed__.set(595, "ImageContent", Content.fromUri("rbxassetid://103344771690872"))
packed__.set(595, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(595, "BackgroundColor", BrickColor.new(1001))
packed__.set(595, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(595, "BackgroundTransparency", 1)
packed__.set(595, "BorderColor", BrickColor.new(1003))
packed__.set(595, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(595, "BorderSizePixel", 0)
packed__.set(595, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(595, "Size", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(595, "Transparency", 1)
packed__.set(596, "Name", "UIAspectRatioConstraint")
packed__.set(597, "Name", "UIPadding")
packed__.set(597, "PaddingBottom", UDim.new(0, 3))
packed__.set(597, "PaddingLeft", UDim.new(0, 3))
packed__.set(597, "PaddingRight", UDim.new(0, 3))
packed__.set(597, "PaddingTop", UDim.new(0, 3))
packed__.set(598, "Name", "TabsFrame")
packed__.set(598, "AnchorPoint", Vector2.new(0.5, 1))
packed__.set(598, "BackgroundColor", BrickColor.new(1003))
task.wait()
packed__.set(598, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(598, "BackgroundTransparency", 0.60000002384185791)
packed__.set(598, "BorderColor", BrickColor.new(1003))
packed__.set(598, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(598, "BorderSizePixel", 0)
packed__.set(598, "Position", UDim2.new(0.5, 0, 1, 0))
packed__.set(598, "Size", UDim2.new(1, 0, 1, -30))
packed__.set(598, "Transparency", 0.60000002384185791)
packed__.set(599, "Name", "UICorner")
packed__.set(600, "Name", "Tabs")
packed__.set(600, "AutomaticCanvasSize", Enum.AutomaticSize.X)
packed__.set(600, "CanvasSize", UDim2.new(0, 0, 0, 0))
packed__.set(600, "HorizontalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(600, "ScrollBarThickness", 4)
packed__.set(600, "ScrollingDirection", Enum.ScrollingDirection.X)
packed__.set(600, "VerticalScrollBarInset", Enum.ScrollBarInset.Always)
packed__.set(600, "Active", true)
packed__.set(600, "BackgroundColor", BrickColor.new(1001))
packed__.set(600, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(600, "BackgroundTransparency", 1)
packed__.set(600, "BorderColor", BrickColor.new(1003))
packed__.set(600, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(600, "BorderSizePixel", 0)
packed__.set(600, "Size", UDim2.new(1, 0, 0, 25))
packed__.set(600, "Transparency", 1)
packed__.set(601, "Name", "UIListLayout")
packed__.set(601, "Padding", UDim.new(0, 5))
packed__.set(601, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(601, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(601, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(602, "Name", "AddTabButton")
packed__.set(602, "ImageTransparency", 1)
task.wait()
packed__.set(602, "BackgroundColor", BrickColor.new(1003))
packed__.set(602, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(602, "BackgroundTransparency", 1)
packed__.set(602, "BorderColor", BrickColor.new(1003))
packed__.set(602, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(602, "BorderSizePixel", 0)
packed__.set(602, "LayoutOrder", 1)
packed__.set(602, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(602, "Transparency", 1)
packed__.set(603, "Name", "UIAspectRatioConstraint")
packed__.set(604, "Name", "UICorner")
packed__.set(604, "BottomLeftRadius", UDim.new(0, 5))
packed__.set(604, "BottomRightRadius", UDim.new(0, 5))
packed__.set(604, "CornerRadius", UDim.new(0, 5))
packed__.set(604, "TopLeftRadius", UDim.new(0, 5))
packed__.set(604, "TopRightRadius", UDim.new(0, 5))
packed__.set(605, "Name", "ImageLabel")
packed__.set(605, "Image", "rbxassetid://78654787894867")
packed__.set(605, "ImageContent", Content.fromUri("rbxassetid://78654787894867"))
packed__.set(605, "AnchorPoint", Vector2.new(0.5, 0.5))
packed__.set(605, "BackgroundColor", BrickColor.new(1001))
packed__.set(605, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(605, "BackgroundTransparency", 1)
packed__.set(605, "BorderColor", BrickColor.new(1003))
packed__.set(605, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(605, "BorderSizePixel", 0)
packed__.set(605, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(605, "Size", UDim2.new(0.75, 0, 0.75, 0))
packed__.set(605, "Transparency", 1)
packed__.set(606, "Name", "ExampleTabButton")
packed__.set(606, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(606, "Text", "")
task.wait()
packed__.set(606, "TextColor", BrickColor.new(1001))
packed__.set(606, "TextColor3", Color3.new(1, 1, 1))
packed__.set(606, "TextSize", 14)
packed__.set(606, "TextTransparency", 1)
packed__.set(606, "TextWrapped", true)
packed__.set(606, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(606, "BackgroundColor", BrickColor.new(1003))
packed__.set(606, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(606, "BackgroundTransparency", 0.60000002384185791)
packed__.set(606, "BorderColor", BrickColor.new(1003))
packed__.set(606, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(606, "BorderSizePixel", 0)
packed__.set(606, "Size", UDim2.new(0, 0, 1, 0))
packed__.set(606, "Transparency", 0.60000002384185791)
packed__.set(607, "Name", "TextBox")
packed__.set(607, "ClearTextOnFocus", false)
packed__.set(607, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal))
packed__.set(607, "PlaceholderText", "Tab name")
packed__.set(607, "Text", "")
packed__.set(607, "TextColor", BrickColor.new(1001))
packed__.set(607, "TextColor3", Color3.new(1, 1, 1))
packed__.set(607, "TextSize", 14)
packed__.set(607, "AutomaticSize", Enum.AutomaticSize.X)
packed__.set(607, "BackgroundColor", BrickColor.new(1001))
packed__.set(607, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(607, "BackgroundTransparency", 1)
packed__.set(607, "BorderColor", BrickColor.new(1003))
packed__.set(607, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(607, "BorderSizePixel", 0)
packed__.set(607, "Size", UDim2.new(0, 0, 1, 0))
packed__.set(607, "Transparency", 1)
packed__.set(608, "Name", "UICorner")
task.wait()
packed__.set(608, "BottomLeftRadius", UDim.new(0, 5))
packed__.set(608, "BottomRightRadius", UDim.new(0, 5))
packed__.set(608, "CornerRadius", UDim.new(0, 5))
packed__.set(608, "TopLeftRadius", UDim.new(0, 5))
packed__.set(608, "TopRightRadius", UDim.new(0, 5))
packed__.set(609, "Name", "UIListLayout")
packed__.set(609, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(609, "Padding", UDim.new(0, 3))
packed__.set(609, "VerticalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(609, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(609, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(609, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(610, "Name", "UIPadding")
packed__.set(610, "PaddingBottom", UDim.new(0, 1))
packed__.set(610, "PaddingLeft", UDim.new(0, 1))
packed__.set(610, "PaddingRight", UDim.new(0, 1))
packed__.set(610, "PaddingTop", UDim.new(0, 1))
packed__.set(611, "Name", "CloseButton")
packed__.set(611, "ImageTransparency", 1)
packed__.set(611, "BackgroundColor", BrickColor.new(1003))
packed__.set(611, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(611, "BackgroundTransparency", 1)
packed__.set(611, "BorderColor", BrickColor.new(1003))
packed__.set(611, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(611, "BorderSizePixel", 0)
packed__.set(611, "LayoutOrder", 1)
packed__.set(611, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(611, "Transparency", 1)
packed__.set(612, "Name", "ImageLabel")
packed__.set(612, "Image", "rbxassetid://103344771690872")
packed__.set(612, "ImageContent", Content.fromUri("rbxassetid://103344771690872"))
packed__.set(612, "AnchorPoint", Vector2.new(0.5, 0.5))
task.wait()
packed__.set(612, "BackgroundColor", BrickColor.new(1001))
packed__.set(612, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(612, "BackgroundTransparency", 1)
packed__.set(612, "BorderColor", BrickColor.new(1003))
packed__.set(612, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(612, "BorderSizePixel", 0)
packed__.set(612, "Position", UDim2.new(0.5, 0, 0.5, 0))
packed__.set(612, "Size", UDim2.new(0.75, 0, 0.75, 0))
packed__.set(612, "Transparency", 1)
packed__.set(613, "Name", "UIAspectRatioConstraint")
packed__.set(614, "Name", "UIPadding")
packed__.set(614, "PaddingBottom", UDim.new(0, 5))
packed__.set(614, "PaddingLeft", UDim.new(0, 5))
packed__.set(614, "PaddingRight", UDim.new(0, 5))
packed__.set(614, "PaddingTop", UDim.new(0, 5))
packed__.set(615, "Name", "UIListLayout")
packed__.set(615, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(615, "Padding", UDim.new(0, 2))
packed__.set(615, "VerticalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(615, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(615, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(616, "Name", "Frame")
packed__.set(616, "BackgroundColor", BrickColor.new(1001))
packed__.set(616, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(616, "BackgroundTransparency", 1)
packed__.set(616, "BorderColor", BrickColor.new(1003))
packed__.set(616, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(616, "BorderSizePixel", 0)
packed__.set(616, "Size", UDim2.new(1, 0, 1, -17))
packed__.set(616, "Transparency", 1)
packed__.set(617, "Name", "UIListLayout")
packed__.set(617, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
task.wait()
packed__.set(617, "Padding", UDim.new(0, 5))
packed__.set(617, "VerticalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(617, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(617, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(617, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(618, "Name", "UIShadow")
packed__.set(618, "BlurRadius", UDim.new(0, 30))
packed__.set(618, "Offset", UDim2.new(0, 5, 0, 5))
packed__.set(618, "Spread", UDim2.new(0, 10, 0, 10))
packed__.set(619, "Name", "ConfigurationsBuilder")
packed__.set(620, "Name", "TextBoxNormal")
packed__.set(620, "BackgroundColor", BrickColor.new(1003))
packed__.set(620, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(620, "BackgroundTransparency", 0.60000002384185791)
packed__.set(620, "BorderColor", BrickColor.new(1003))
packed__.set(620, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(620, "BorderSizePixel", 0)
packed__.set(620, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(620, "Transparency", 0.60000002384185791)
packed__.set(621, "Name", "UICorner")
packed__.set(622, "Name", "UIPadding")
packed__.set(622, "PaddingBottom", UDim.new(0, 5))
packed__.set(622, "PaddingLeft", UDim.new(0, 5))
packed__.set(622, "PaddingRight", UDim.new(0, 5))
packed__.set(622, "PaddingTop", UDim.new(0, 5))
packed__.set(623, "Name", "Information")
packed__.set(623, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(623, "TextColor", BrickColor.new(1001))
packed__.set(623, "TextColor3", Color3.new(1, 1, 1))
packed__.set(623, "TextScaled", true)
packed__.set(623, "TextSize", 14)
packed__.set(623, "TextWrapped", true)
task.wait()
packed__.set(623, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(623, "BackgroundColor", BrickColor.new(1001))
packed__.set(623, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(623, "BackgroundTransparency", 1)
packed__.set(623, "BorderColor", BrickColor.new(1003))
packed__.set(623, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(623, "BorderSizePixel", 0)
packed__.set(623, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(623, "Transparency", 1)
packed__.set(624, "Name", "UIListLayout")
packed__.set(624, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(624, "Padding", UDim.new(0, 5))
packed__.set(624, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(624, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(624, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(624, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(625, "Name", "UIStroke")
packed__.set(625, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(625, "Color", Color3.new(1, 1, 1))
packed__.set(625, "Transparency", 0.80000001192092896)
packed__.set(626, "Name", "TextBoxNormal")
packed__.set(626, "ClearTextOnFocus", false)
packed__.set(626, "PlaceholderColor3", Color3.new(0.49803924560546875, 0.49803924560546875, 0.49803924560546875))
packed__.set(626, "Text", "")
packed__.set(626, "TextColor", BrickColor.new(1001))
packed__.set(626, "TextColor3", Color3.new(1, 1, 1))
packed__.set(626, "TextScaled", true)
packed__.set(626, "TextWrapped", true)
packed__.set(626, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(626, "BackgroundColor", BrickColor.new(1003))
packed__.set(626, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(626, "BackgroundTransparency", 0.60000002384185791)
task.wait()
packed__.set(626, "BorderColor", BrickColor.new(1003))
packed__.set(626, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(626, "BorderSizePixel", 0)
packed__.set(626, "LayoutOrder", 1)
packed__.set(626, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(626, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(626, "Transparency", 0.60000002384185791)
packed__.set(627, "Name", "UIPadding")
packed__.set(627, "PaddingBottom", UDim.new(0, 5))
packed__.set(627, "PaddingLeft", UDim.new(0, 5))
packed__.set(627, "PaddingRight", UDim.new(0, 5))
packed__.set(627, "PaddingTop", UDim.new(0, 5))
packed__.set(628, "Name", "UIStroke")
packed__.set(628, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(628, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(628, "Color", Color3.new(1, 1, 1))
packed__.set(628, "Thickness", 2)
packed__.set(628, "Transparency", 0.80000001192092896)
packed__.set(629, "Name", "UICorner")
packed__.set(630, "Name", "UITextSizeConstraint")
packed__.set(630, "MaxTextSize", 8)
packed__.set(631, "Name", "TextBoxNumerico")
packed__.set(631, "BackgroundColor", BrickColor.new(1003))
packed__.set(631, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(631, "BackgroundTransparency", 0.60000002384185791)
packed__.set(631, "BorderColor", BrickColor.new(1003))
packed__.set(631, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(631, "BorderSizePixel", 0)
packed__.set(631, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(631, "Transparency", 0.60000002384185791)
packed__.set(632, "Name", "UICorner")
packed__.set(633, "Name", "UIPadding")
task.wait()
packed__.set(633, "PaddingBottom", UDim.new(0, 5))
packed__.set(633, "PaddingLeft", UDim.new(0, 5))
packed__.set(633, "PaddingRight", UDim.new(0, 5))
packed__.set(633, "PaddingTop", UDim.new(0, 5))
packed__.set(634, "Name", "Information")
packed__.set(634, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(634, "TextColor", BrickColor.new(1001))
packed__.set(634, "TextColor3", Color3.new(1, 1, 1))
packed__.set(634, "TextScaled", true)
packed__.set(634, "TextSize", 14)
packed__.set(634, "TextWrapped", true)
packed__.set(634, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(634, "BackgroundColor", BrickColor.new(1001))
packed__.set(634, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(634, "BackgroundTransparency", 1)
packed__.set(634, "BorderColor", BrickColor.new(1003))
packed__.set(634, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(634, "BorderSizePixel", 0)
packed__.set(634, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(634, "Transparency", 1)
packed__.set(635, "Name", "UIListLayout")
packed__.set(635, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(635, "Padding", UDim.new(0, 5))
packed__.set(635, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(635, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(635, "SortOrder", Enum.SortOrder.LayoutOrder)
packed__.set(635, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(636, "Name", "UIStroke")
packed__.set(636, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(636, "Color", Color3.new(1, 1, 1))
packed__.set(636, "Transparency", 0.80000001192092896)
packed__.set(637, "Name", "TextBoxNumerico")
task.wait()
packed__.set(637, "ClearTextOnFocus", false)
packed__.set(637, "PlaceholderColor3", Color3.new(0.49803924560546875, 0.49803924560546875, 0.49803924560546875))
packed__.set(637, "Text", "")
packed__.set(637, "TextColor", BrickColor.new(1001))
packed__.set(637, "TextColor3", Color3.new(1, 1, 1))
packed__.set(637, "TextScaled", true)
packed__.set(637, "TextWrapped", true)
packed__.set(637, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(637, "BackgroundColor", BrickColor.new(1003))
packed__.set(637, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(637, "BackgroundTransparency", 0.60000002384185791)
packed__.set(637, "BorderColor", BrickColor.new(1003))
packed__.set(637, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(637, "BorderSizePixel", 0)
packed__.set(637, "LayoutOrder", 1)
packed__.set(637, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(637, "Size", UDim2.new(0.5, 0, 1, 0))
packed__.set(637, "Transparency", 0.60000002384185791)
packed__.set(638, "Name", "UIPadding")
packed__.set(638, "PaddingBottom", UDim.new(0, 5))
packed__.set(638, "PaddingLeft", UDim.new(0, 5))
packed__.set(638, "PaddingRight", UDim.new(0, 5))
packed__.set(638, "PaddingTop", UDim.new(0, 5))
packed__.set(639, "Name", "UIStroke")
packed__.set(639, "ApplyStrokeMode", Enum.ApplyStrokeMode.Border)
packed__.set(639, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(639, "Color", Color3.new(1, 1, 1))
packed__.set(639, "Thickness", 2)
packed__.set(639, "Transparency", 0.80000001192092896)
packed__.set(640, "Name", "UICorner")
packed__.set(641, "Name", "UITextSizeConstraint")
packed__.set(641, "MaxTextSize", 8)
task.wait()
packed__.set(642, "Name", "Button")
packed__.set(642, "Active", false)
packed__.set(642, "BackgroundColor", BrickColor.new(1003))
packed__.set(642, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(642, "BackgroundTransparency", 0.60000002384185791)
packed__.set(642, "BorderColor", BrickColor.new(1003))
packed__.set(642, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(642, "BorderSizePixel", 0)
packed__.set(642, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(642, "Transparency", 0.60000002384185791)
packed__.set(643, "Name", "UICorner")
packed__.set(644, "Name", "UIStroke")
packed__.set(644, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(644, "Color", Color3.new(1, 1, 1))
packed__.set(644, "Transparency", 0.80000001192092896)
packed__.set(645, "Name", "UIPadding")
packed__.set(645, "PaddingBottom", UDim.new(0, 5))
packed__.set(645, "PaddingLeft", UDim.new(0, 5))
packed__.set(645, "PaddingRight", UDim.new(0, 5))
packed__.set(645, "PaddingTop", UDim.new(0, 5))
packed__.set(646, "Name", "Information")
packed__.set(646, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(646, "TextColor", BrickColor.new(1001))
packed__.set(646, "TextColor3", Color3.new(1, 1, 1))
packed__.set(646, "TextScaled", true)
packed__.set(646, "TextSize", 14)
packed__.set(646, "TextWrapped", true)
packed__.set(646, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(646, "BackgroundColor", BrickColor.new(1001))
packed__.set(646, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(646, "BackgroundTransparency", 1)
packed__.set(646, "BorderColor", BrickColor.new(1003))
task.wait()
packed__.set(646, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(646, "BorderSizePixel", 0)
packed__.set(646, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(646, "Transparency", 1)
packed__.set(647, "Name", "TextLabel")
packed__.set(647, "BackgroundColor", BrickColor.new(1003))
packed__.set(647, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(647, "BackgroundTransparency", 0.60000002384185791)
packed__.set(647, "BorderColor", BrickColor.new(1003))
packed__.set(647, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(647, "BorderSizePixel", 0)
packed__.set(647, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(647, "Transparency", 0.60000002384185791)
packed__.set(648, "Name", "UICorner")
packed__.set(649, "Name", "UIPadding")
packed__.set(649, "PaddingBottom", UDim.new(0, 5))
packed__.set(649, "PaddingLeft", UDim.new(0, 5))
packed__.set(649, "PaddingRight", UDim.new(0, 5))
packed__.set(649, "PaddingTop", UDim.new(0, 5))
packed__.set(650, "Name", "Information")
packed__.set(650, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(650, "TextColor", BrickColor.new(1001))
packed__.set(650, "TextColor3", Color3.new(1, 1, 1))
packed__.set(650, "TextScaled", true)
packed__.set(650, "TextSize", 14)
packed__.set(650, "TextWrapped", true)
packed__.set(650, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(650, "BackgroundColor", BrickColor.new(1001))
packed__.set(650, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(650, "BackgroundTransparency", 1)
packed__.set(650, "BorderColor", BrickColor.new(1003))
packed__.set(650, "BorderColor3", Color3.new(0, 0, 0))
task.wait()
packed__.set(650, "BorderSizePixel", 0)
packed__.set(650, "Size", UDim2.new(1, 0, 1, 0))
packed__.set(650, "Transparency", 1)
packed__.set(651, "Name", "UIStroke")
packed__.set(651, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(651, "Color", Color3.new(1, 1, 1))
packed__.set(651, "Transparency", 0.80000001192092896)
packed__.set(652, "Name", "Toggle")
packed__.set(652, "BackgroundColor", BrickColor.new(1003))
packed__.set(652, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(652, "BackgroundTransparency", 0.60000002384185791)
packed__.set(652, "BorderColor", BrickColor.new(1003))
packed__.set(652, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(652, "BorderSizePixel", 0)
packed__.set(652, "Size", UDim2.new(1, 0, 0, 30))
packed__.set(652, "Transparency", 0.60000002384185791)
packed__.set(653, "Name", "ToggleButton")
packed__.set(653, "Image", "rbxasset://textures/ui/GuiImagePlaceholder.png")
packed__.set(653, "ImageContent", Content.fromUri("rbxasset://textures/ui/GuiImagePlaceholder.png"))
packed__.set(653, "ImageTransparency", 1)
packed__.set(653, "AnchorPoint", Vector2.new(1, 0.5))
packed__.set(653, "BackgroundColor", BrickColor.new(1003))
packed__.set(653, "BackgroundColor3", Color3.new(0, 0, 0))
packed__.set(653, "BackgroundTransparency", 0.60000002384185791)
packed__.set(653, "BorderColor", BrickColor.new(1003))
packed__.set(653, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(653, "BorderSizePixel", 0)
packed__.set(653, "LayoutOrder", 1)
packed__.set(653, "Position", UDim2.new(1, 0, 0.5, 0))
packed__.set(653, "Size", UDim2.new(0.25, 0, 1, 0))
packed__.set(653, "Transparency", 0.60000002384185791)
packed__.set(654, "Name", "UICorner")
task.wait()
packed__.set(654, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(654, "BottomRightRadius", UDim.new(1, 0))
packed__.set(654, "CornerRadius", UDim.new(1, 0))
packed__.set(654, "TopLeftRadius", UDim.new(1, 0))
packed__.set(654, "TopRightRadius", UDim.new(1, 0))
packed__.set(655, "Name", "UIPadding")
packed__.set(655, "PaddingBottom", UDim.new(0, 5))
packed__.set(655, "PaddingLeft", UDim.new(0, 5))
packed__.set(655, "PaddingRight", UDim.new(0, 5))
packed__.set(655, "PaddingTop", UDim.new(0, 5))
packed__.set(656, "Name", "ToggleCirculo")
packed__.set(656, "AnchorPoint", Vector2.new(0, 0.5))
packed__.set(656, "BackgroundColor", BrickColor.new(1001))
packed__.set(656, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(656, "BackgroundTransparency", 0.60000002384185791)
packed__.set(656, "BorderColor", BrickColor.new(1003))
packed__.set(656, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(656, "BorderSizePixel", 0)
packed__.set(656, "Interactable", false)
packed__.set(656, "Position", UDim2.new(0, 0, 0.5, 0))
packed__.set(656, "Size", UDim2.new(0, 100, 1, 0))
packed__.set(656, "Transparency", 0.60000002384185791)
packed__.set(657, "Name", "UICorner")
packed__.set(657, "BottomLeftRadius", UDim.new(1, 0))
packed__.set(657, "BottomRightRadius", UDim.new(1, 0))
packed__.set(657, "CornerRadius", UDim.new(1, 0))
packed__.set(657, "TopLeftRadius", UDim.new(1, 0))
packed__.set(657, "TopRightRadius", UDim.new(1, 0))
packed__.set(658, "Name", "UIAspectRatioConstraint")
packed__.set(659, "Name", "UIStroke")
packed__.set(659, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(659, "Color", Color3.new(1, 1, 1))
task.wait()
packed__.set(659, "Thickness", 2)
packed__.set(659, "Transparency", 0.80000001192092896)
packed__.set(660, "Name", "UIAspectRatioConstraint")
packed__.set(660, "AspectRatio", 1.6000000238418579)
packed__.set(661, "Name", "UICorner")
packed__.set(662, "Name", "UIPadding")
packed__.set(662, "PaddingBottom", UDim.new(0, 5))
packed__.set(662, "PaddingLeft", UDim.new(0, 5))
packed__.set(662, "PaddingRight", UDim.new(0, 5))
packed__.set(662, "PaddingTop", UDim.new(0, 5))
packed__.set(663, "Name", "Information")
packed__.set(663, "FontFace", Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal))
packed__.set(663, "TextColor", BrickColor.new(1001))
packed__.set(663, "TextColor3", Color3.new(1, 1, 1))
packed__.set(663, "TextScaled", true)
packed__.set(663, "TextSize", 14)
packed__.set(663, "TextWrapped", true)
packed__.set(663, "TextXAlignment", Enum.TextXAlignment.Left)
packed__.set(663, "BackgroundColor", BrickColor.new(1001))
packed__.set(663, "BackgroundColor3", Color3.new(1, 1, 1))
packed__.set(663, "BackgroundTransparency", 1)
packed__.set(663, "BorderColor", BrickColor.new(1003))
packed__.set(663, "BorderColor3", Color3.new(0, 0, 0))
packed__.set(663, "BorderSizePixel", 0)
packed__.set(663, "Size", UDim2.new(0.75, 0, 1, 0))
packed__.set(663, "Transparency", 1)
packed__.set(664, "Name", "UIListLayout")
packed__.set(664, "HorizontalFlex", Enum.UIFlexAlignment.Fill)
packed__.set(664, "Padding", UDim.new(0, 5))
packed__.set(664, "FillDirection", Enum.FillDirection.Horizontal)
packed__.set(664, "HorizontalAlignment", Enum.HorizontalAlignment.Center)
packed__.set(664, "SortOrder", Enum.SortOrder.LayoutOrder)
task.wait()
packed__.set(664, "VerticalAlignment", Enum.VerticalAlignment.Center)
packed__.set(665, "Name", "UIStroke")
packed__.set(665, "BorderStrokePosition", Enum.BorderStrokePosition.Inner)
packed__.set(665, "Color", Color3.new(1, 1, 1))
packed__.set(665, "Transparency", 0.80000001192092896)
packed__.set(666, "Name", "MultiFind")
print("Iniciando jerarquía...")
task.wait()
packed__.instances[3].Parent = packed__.instances[2]
packed__.instances[4].Parent = packed__.instances[3]
packed__.instances[5].Parent = packed__.instances[2]
packed__.instances[6].Parent = packed__.instances[5]
packed__.instances[7].Parent = packed__.instances[6]
packed__.instances[8].Parent = packed__.instances[7]
packed__.instances[9].Parent = packed__.instances[6]
packed__.instances[10].Parent = packed__.instances[6]
packed__.instances[11].Parent = packed__.instances[5]
packed__.instances[12].Parent = packed__.instances[11]
packed__.instances[13].Parent = packed__.instances[11]
packed__.instances[14].Parent = packed__.instances[11]
packed__.instances[15].Parent = packed__.instances[5]
packed__.instances[16].Parent = packed__.instances[15]
packed__.instances[17].Parent = packed__.instances[15]
packed__.instances[18].Parent = packed__.instances[15]
packed__.instances[19].Parent = packed__.instances[5]
packed__.instances[20].Parent = packed__.instances[19]
packed__.instances[21].Parent = packed__.instances[19]
packed__.instances[22].Parent = packed__.instances[19]
packed__.instances[23].Parent = packed__.instances[5]
packed__.instances[24].Parent = packed__.instances[23]
packed__.instances[25].Parent = packed__.instances[23]
packed__.instances[26].Parent = packed__.instances[23]
packed__.instances[27].Parent = packed__.instances[5]
packed__.instances[28].Parent = packed__.instances[27]
task.wait()
packed__.instances[29].Parent = packed__.instances[27]
packed__.instances[30].Parent = packed__.instances[27]
packed__.instances[31].Parent = packed__.instances[5]
packed__.instances[32].Parent = packed__.instances[31]
packed__.instances[33].Parent = packed__.instances[31]
packed__.instances[34].Parent = packed__.instances[31]
packed__.instances[35].Parent = packed__.instances[5]
packed__.instances[36].Parent = packed__.instances[35]
packed__.instances[37].Parent = packed__.instances[36]
packed__.instances[38].Parent = packed__.instances[37]
packed__.instances[39].Parent = packed__.instances[38]
packed__.instances[40].Parent = packed__.instances[38]
packed__.instances[41].Parent = packed__.instances[38]
packed__.instances[42].Parent = packed__.instances[37]
packed__.instances[43].Parent = packed__.instances[36]
packed__.instances[44].Parent = packed__.instances[43]
packed__.instances[45].Parent = packed__.instances[44]
packed__.instances[46].Parent = packed__.instances[44]
packed__.instances[47].Parent = packed__.instances[44]
packed__.instances[48].Parent = packed__.instances[43]
packed__.instances[49].Parent = packed__.instances[43]
packed__.instances[50].Parent = packed__.instances[43]
packed__.instances[51].Parent = packed__.instances[36]
packed__.instances[52].Parent = packed__.instances[51]
packed__.instances[53].Parent = packed__.instances[52]
packed__.instances[54].Parent = packed__.instances[52]
packed__.instances[55].Parent = packed__.instances[51]
packed__.instances[56].Parent = packed__.instances[51]
packed__.instances[57].Parent = packed__.instances[51]
packed__.instances[58].Parent = packed__.instances[36]
packed__.instances[59].Parent = packed__.instances[58]
packed__.instances[60].Parent = packed__.instances[58]
task.wait()
packed__.instances[61].Parent = packed__.instances[36]
packed__.instances[62].Parent = packed__.instances[36]
packed__.instances[63].Parent = packed__.instances[35]
packed__.instances[64].Parent = packed__.instances[63]
packed__.instances[65].Parent = packed__.instances[63]
packed__.instances[66].Parent = packed__.instances[63]
packed__.instances[67].Parent = packed__.instances[66]
packed__.instances[68].Parent = packed__.instances[63]
packed__.instances[69].Parent = packed__.instances[68]
packed__.instances[70].Parent = packed__.instances[35]
packed__.instances[71].Parent = packed__.instances[35]
packed__.instances[72].Parent = packed__.instances[71]
packed__.instances[73].Parent = packed__.instances[71]
packed__.instances[74].Parent = packed__.instances[71]
packed__.instances[75].Parent = packed__.instances[74]
packed__.instances[76].Parent = packed__.instances[35]
packed__.instances[77].Parent = packed__.instances[76]
packed__.instances[78].Parent = packed__.instances[76]
packed__.instances[79].Parent = packed__.instances[78]
packed__.instances[80].Parent = packed__.instances[76]
packed__.instances[81].Parent = packed__.instances[76]
packed__.instances[82].Parent = packed__.instances[81]
packed__.instances[83].Parent = packed__.instances[35]
packed__.instances[84].Parent = packed__.instances[35]
packed__.instances[85].Parent = packed__.instances[5]
packed__.instances[86].Parent = packed__.instances[85]
packed__.instances[87].Parent = packed__.instances[86]
packed__.instances[88].Parent = packed__.instances[86]
packed__.instances[89].Parent = packed__.instances[88]
packed__.instances[90].Parent = packed__.instances[88]
packed__.instances[91].Parent = packed__.instances[88]
packed__.instances[92].Parent = packed__.instances[91]
task.wait()
packed__.instances[93].Parent = packed__.instances[85]
packed__.instances[94].Parent = packed__.instances[85]
packed__.instances[95].Parent = packed__.instances[2]
packed__.instances[96].Parent = packed__.instances[95]
packed__.instances[97].Parent = packed__.instances[95]
packed__.instances[98].Parent = packed__.instances[2]
packed__.instances[99].Parent = packed__.instances[98]
packed__.instances[100].Parent = packed__.instances[99]
packed__.instances[101].Parent = packed__.instances[99]
packed__.instances[102].Parent = packed__.instances[101]
packed__.instances[103].Parent = packed__.instances[101]
packed__.instances[104].Parent = packed__.instances[101]
packed__.instances[105].Parent = packed__.instances[104]
packed__.instances[106].Parent = packed__.instances[101]
packed__.instances[107].Parent = packed__.instances[101]
packed__.instances[108].Parent = packed__.instances[99]
packed__.instances[109].Parent = packed__.instances[108]
packed__.instances[110].Parent = packed__.instances[108]
packed__.instances[111].Parent = packed__.instances[110]
packed__.instances[112].Parent = packed__.instances[108]
packed__.instances[113].Parent = packed__.instances[108]
packed__.instances[114].Parent = packed__.instances[108]
packed__.instances[115].Parent = packed__.instances[99]
packed__.instances[116].Parent = packed__.instances[115]
packed__.instances[117].Parent = packed__.instances[115]
packed__.instances[118].Parent = packed__.instances[99]
packed__.instances[119].Parent = packed__.instances[98]
packed__.instances[120].Parent = packed__.instances[2]
packed__.instances[121].Parent = packed__.instances[120]
packed__.instances[122].Parent = packed__.instances[120]
packed__.instances[123].Parent = packed__.instances[122]
packed__.instances[124].Parent = packed__.instances[123]
task.wait()
packed__.instances[125].Parent = packed__.instances[123]
packed__.instances[126].Parent = packed__.instances[123]
packed__.instances[127].Parent = packed__.instances[122]
packed__.instances[128].Parent = packed__.instances[122]
packed__.instances[129].Parent = packed__.instances[128]
packed__.instances[130].Parent = packed__.instances[128]
packed__.instances[131].Parent = packed__.instances[130]
packed__.instances[132].Parent = packed__.instances[128]
packed__.instances[133].Parent = packed__.instances[122]
packed__.instances[134].Parent = packed__.instances[133]
packed__.instances[135].Parent = packed__.instances[133]
packed__.instances[136].Parent = packed__.instances[133]
packed__.instances[137].Parent = packed__.instances[122]
packed__.instances[138].Parent = packed__.instances[137]
packed__.instances[139].Parent = packed__.instances[137]
packed__.instances[140].Parent = packed__.instances[139]
packed__.instances[141].Parent = packed__.instances[140]
packed__.instances[142].Parent = packed__.instances[139]
packed__.instances[143].Parent = packed__.instances[137]
packed__.instances[144].Parent = packed__.instances[122]
packed__.instances[145].Parent = packed__.instances[144]
packed__.instances[146].Parent = packed__.instances[144]
packed__.instances[147].Parent = packed__.instances[146]
packed__.instances[148].Parent = packed__.instances[144]
packed__.instances[149].Parent = packed__.instances[122]
packed__.instances[150].Parent = packed__.instances[149]
packed__.instances[151].Parent = packed__.instances[149]
packed__.instances[152].Parent = packed__.instances[149]
packed__.instances[153].Parent = packed__.instances[149]
packed__.instances[154].Parent = packed__.instances[149]
packed__.instances[155].Parent = packed__.instances[149]
packed__.instances[156].Parent = packed__.instances[149]
task.wait()
packed__.instances[157].Parent = packed__.instances[149]
packed__.instances[158].Parent = packed__.instances[149]
packed__.instances[159].Parent = packed__.instances[149]
packed__.instances[160].Parent = packed__.instances[149]
packed__.instances[161].Parent = packed__.instances[122]
packed__.instances[162].Parent = packed__.instances[2]
packed__.instances[163].Parent = packed__.instances[162]
packed__.instances[164].Parent = packed__.instances[163]
packed__.instances[165].Parent = packed__.instances[164]
packed__.instances[166].Parent = packed__.instances[164]
packed__.instances[167].Parent = packed__.instances[164]
packed__.instances[168].Parent = packed__.instances[163]
packed__.instances[169].Parent = packed__.instances[168]
packed__.instances[170].Parent = packed__.instances[168]
packed__.instances[171].Parent = packed__.instances[163]
packed__.instances[172].Parent = packed__.instances[163]
packed__.instances[173].Parent = packed__.instances[162]
packed__.instances[174].Parent = packed__.instances[173]
packed__.instances[175].Parent = packed__.instances[173]
packed__.instances[176].Parent = packed__.instances[173]
packed__.instances[177].Parent = packed__.instances[162]
packed__.instances[178].Parent = packed__.instances[177]
packed__.instances[179].Parent = packed__.instances[178]
packed__.instances[180].Parent = packed__.instances[179]
packed__.instances[181].Parent = packed__.instances[179]
packed__.instances[182].Parent = packed__.instances[178]
packed__.instances[183].Parent = packed__.instances[178]
packed__.instances[184].Parent = packed__.instances[183]
packed__.instances[185].Parent = packed__.instances[184]
packed__.instances[186].Parent = packed__.instances[183]
packed__.instances[187].Parent = packed__.instances[178]
packed__.instances[188].Parent = packed__.instances[177]
task.wait()
packed__.instances[189].Parent = packed__.instances[162]
packed__.instances[190].Parent = packed__.instances[162]
packed__.instances[191].Parent = packed__.instances[2]
packed__.instances[192].Parent = packed__.instances[191]
packed__.instances[193].Parent = packed__.instances[192]
packed__.instances[194].Parent = packed__.instances[193]
packed__.instances[195].Parent = packed__.instances[193]
packed__.instances[196].Parent = packed__.instances[193]
packed__.instances[197].Parent = packed__.instances[192]
packed__.instances[198].Parent = packed__.instances[197]
packed__.instances[199].Parent = packed__.instances[197]
packed__.instances[200].Parent = packed__.instances[192]
packed__.instances[201].Parent = packed__.instances[192]
packed__.instances[202].Parent = packed__.instances[191]
packed__.instances[203].Parent = packed__.instances[202]
packed__.instances[204].Parent = packed__.instances[203]
packed__.instances[205].Parent = packed__.instances[204]
packed__.instances[206].Parent = packed__.instances[204]
packed__.instances[207].Parent = packed__.instances[203]
packed__.instances[208].Parent = packed__.instances[203]
packed__.instances[209].Parent = packed__.instances[208]
packed__.instances[210].Parent = packed__.instances[209]
packed__.instances[211].Parent = packed__.instances[208]
packed__.instances[212].Parent = packed__.instances[203]
packed__.instances[213].Parent = packed__.instances[202]
packed__.instances[214].Parent = packed__.instances[191]
packed__.instances[215].Parent = packed__.instances[191]
packed__.instances[216].Parent = packed__.instances[2]
packed__.instances[217].Parent = packed__.instances[216]
packed__.instances[218].Parent = packed__.instances[217]
packed__.instances[219].Parent = packed__.instances[218]
packed__.instances[220].Parent = packed__.instances[218]
task.wait()
packed__.instances[221].Parent = packed__.instances[218]
packed__.instances[222].Parent = packed__.instances[217]
packed__.instances[223].Parent = packed__.instances[222]
packed__.instances[224].Parent = packed__.instances[222]
packed__.instances[225].Parent = packed__.instances[217]
packed__.instances[226].Parent = packed__.instances[217]
packed__.instances[227].Parent = packed__.instances[216]
packed__.instances[228].Parent = packed__.instances[227]
packed__.instances[229].Parent = packed__.instances[227]
packed__.instances[230].Parent = packed__.instances[229]
packed__.instances[231].Parent = packed__.instances[230]
packed__.instances[232].Parent = packed__.instances[230]
packed__.instances[233].Parent = packed__.instances[229]
packed__.instances[234].Parent = packed__.instances[229]
packed__.instances[235].Parent = packed__.instances[234]
packed__.instances[236].Parent = packed__.instances[229]
packed__.instances[237].Parent = packed__.instances[227]
packed__.instances[238].Parent = packed__.instances[216]
packed__.instances[239].Parent = packed__.instances[238]
packed__.instances[240].Parent = packed__.instances[239]
packed__.instances[241].Parent = packed__.instances[240]
packed__.instances[242].Parent = packed__.instances[240]
packed__.instances[243].Parent = packed__.instances[242]
packed__.instances[244].Parent = packed__.instances[243]
packed__.instances[245].Parent = packed__.instances[243]
packed__.instances[246].Parent = packed__.instances[242]
packed__.instances[247].Parent = packed__.instances[242]
packed__.instances[248].Parent = packed__.instances[247]
packed__.instances[249].Parent = packed__.instances[242]
packed__.instances[250].Parent = packed__.instances[240]
packed__.instances[251].Parent = packed__.instances[216]
packed__.instances[252].Parent = packed__.instances[216]
task.wait()
packed__.instances[253].Parent = packed__.instances[2]
packed__.instances[254].Parent = packed__.instances[253]
packed__.instances[255].Parent = packed__.instances[254]
packed__.instances[256].Parent = packed__.instances[254]
packed__.instances[257].Parent = packed__.instances[256]
packed__.instances[258].Parent = packed__.instances[257]
packed__.instances[259].Parent = packed__.instances[257]
packed__.instances[260].Parent = packed__.instances[259]
packed__.instances[261].Parent = packed__.instances[259]
packed__.instances[262].Parent = packed__.instances[261]
packed__.instances[263].Parent = packed__.instances[261]
packed__.instances[264].Parent = packed__.instances[263]
packed__.instances[265].Parent = packed__.instances[263]
packed__.instances[266].Parent = packed__.instances[257]
packed__.instances[267].Parent = packed__.instances[257]
packed__.instances[268].Parent = packed__.instances[267]
packed__.instances[269].Parent = packed__.instances[267]
packed__.instances[270].Parent = packed__.instances[256]
packed__.instances[271].Parent = packed__.instances[270]
packed__.instances[272].Parent = packed__.instances[270]
packed__.instances[273].Parent = packed__.instances[272]
packed__.instances[274].Parent = packed__.instances[272]
packed__.instances[275].Parent = packed__.instances[272]
packed__.instances[276].Parent = packed__.instances[270]
packed__.instances[277].Parent = packed__.instances[256]
packed__.instances[278].Parent = packed__.instances[277]
packed__.instances[279].Parent = packed__.instances[277]
packed__.instances[280].Parent = packed__.instances[279]
packed__.instances[281].Parent = packed__.instances[280]
packed__.instances[282].Parent = packed__.instances[279]
packed__.instances[283].Parent = packed__.instances[282]
packed__.instances[284].Parent = packed__.instances[282]
task.wait()
packed__.instances[285].Parent = packed__.instances[279]
packed__.instances[286].Parent = packed__.instances[277]
packed__.instances[287].Parent = packed__.instances[277]
packed__.instances[288].Parent = packed__.instances[287]
packed__.instances[289].Parent = packed__.instances[287]
packed__.instances[290].Parent = packed__.instances[256]
packed__.instances[291].Parent = packed__.instances[290]
packed__.instances[292].Parent = packed__.instances[290]
packed__.instances[293].Parent = packed__.instances[292]
packed__.instances[294].Parent = packed__.instances[293]
packed__.instances[295].Parent = packed__.instances[293]
packed__.instances[296].Parent = packed__.instances[293]
packed__.instances[297].Parent = packed__.instances[292]
packed__.instances[298].Parent = packed__.instances[297]
packed__.instances[299].Parent = packed__.instances[297]
packed__.instances[300].Parent = packed__.instances[297]
packed__.instances[301].Parent = packed__.instances[292]
packed__.instances[302].Parent = packed__.instances[301]
packed__.instances[303].Parent = packed__.instances[301]
packed__.instances[304].Parent = packed__.instances[301]
packed__.instances[305].Parent = packed__.instances[292]
packed__.instances[306].Parent = packed__.instances[290]
packed__.instances[307].Parent = packed__.instances[290]
packed__.instances[308].Parent = packed__.instances[307]
packed__.instances[309].Parent = packed__.instances[307]
packed__.instances[310].Parent = packed__.instances[256]
packed__.instances[311].Parent = packed__.instances[310]
packed__.instances[312].Parent = packed__.instances[310]
packed__.instances[313].Parent = packed__.instances[312]
packed__.instances[314].Parent = packed__.instances[313]
packed__.instances[315].Parent = packed__.instances[313]
packed__.instances[316].Parent = packed__.instances[313]
task.wait()
packed__.instances[317].Parent = packed__.instances[312]
packed__.instances[318].Parent = packed__.instances[310]
packed__.instances[319].Parent = packed__.instances[310]
packed__.instances[320].Parent = packed__.instances[319]
packed__.instances[321].Parent = packed__.instances[319]
packed__.instances[322].Parent = packed__.instances[256]
packed__.instances[323].Parent = packed__.instances[322]
packed__.instances[324].Parent = packed__.instances[323]
packed__.instances[325].Parent = packed__.instances[324]
packed__.instances[326].Parent = packed__.instances[324]
packed__.instances[327].Parent = packed__.instances[326]
packed__.instances[328].Parent = packed__.instances[326]
packed__.instances[329].Parent = packed__.instances[323]
packed__.instances[330].Parent = packed__.instances[322]
packed__.instances[331].Parent = packed__.instances[322]
packed__.instances[332].Parent = packed__.instances[331]
packed__.instances[333].Parent = packed__.instances[331]
packed__.instances[334].Parent = packed__.instances[322]
packed__.instances[335].Parent = packed__.instances[256]
packed__.instances[336].Parent = packed__.instances[335]
packed__.instances[337].Parent = packed__.instances[335]
packed__.instances[338].Parent = packed__.instances[337]
packed__.instances[339].Parent = packed__.instances[338]
packed__.instances[340].Parent = packed__.instances[337]
packed__.instances[341].Parent = packed__.instances[335]
packed__.instances[342].Parent = packed__.instances[335]
packed__.instances[343].Parent = packed__.instances[342]
packed__.instances[344].Parent = packed__.instances[342]
packed__.instances[345].Parent = packed__.instances[256]
packed__.instances[346].Parent = packed__.instances[345]
packed__.instances[347].Parent = packed__.instances[346]
packed__.instances[348].Parent = packed__.instances[346]
task.wait()
packed__.instances[349].Parent = packed__.instances[346]
packed__.instances[350].Parent = packed__.instances[349]
packed__.instances[351].Parent = packed__.instances[349]
packed__.instances[352].Parent = packed__.instances[349]
packed__.instances[353].Parent = packed__.instances[256]
packed__.instances[354].Parent = packed__.instances[353]
packed__.instances[355].Parent = packed__.instances[353]
packed__.instances[356].Parent = packed__.instances[355]
packed__.instances[357].Parent = packed__.instances[355]
packed__.instances[358].Parent = packed__.instances[357]
packed__.instances[359].Parent = packed__.instances[357]
packed__.instances[360].Parent = packed__.instances[359]
packed__.instances[361].Parent = packed__.instances[359]
packed__.instances[362].Parent = packed__.instances[355]
packed__.instances[363].Parent = packed__.instances[362]
packed__.instances[364].Parent = packed__.instances[362]
packed__.instances[365].Parent = packed__.instances[364]
packed__.instances[366].Parent = packed__.instances[364]
packed__.instances[367].Parent = packed__.instances[353]
packed__.instances[368].Parent = packed__.instances[353]
packed__.instances[369].Parent = packed__.instances[368]
packed__.instances[370].Parent = packed__.instances[368]
packed__.instances[371].Parent = packed__.instances[256]
packed__.instances[372].Parent = packed__.instances[371]
packed__.instances[373].Parent = packed__.instances[371]
packed__.instances[374].Parent = packed__.instances[373]
packed__.instances[375].Parent = packed__.instances[374]
packed__.instances[376].Parent = packed__.instances[374]
packed__.instances[377].Parent = packed__.instances[374]
packed__.instances[378].Parent = packed__.instances[373]
packed__.instances[379].Parent = packed__.instances[378]
packed__.instances[380].Parent = packed__.instances[378]
task.wait()
packed__.instances[381].Parent = packed__.instances[378]
packed__.instances[382].Parent = packed__.instances[373]
packed__.instances[383].Parent = packed__.instances[382]
packed__.instances[384].Parent = packed__.instances[382]
packed__.instances[385].Parent = packed__.instances[382]
packed__.instances[386].Parent = packed__.instances[373]
packed__.instances[387].Parent = packed__.instances[371]
packed__.instances[388].Parent = packed__.instances[371]
packed__.instances[389].Parent = packed__.instances[388]
packed__.instances[390].Parent = packed__.instances[388]
packed__.instances[391].Parent = packed__.instances[256]
packed__.instances[392].Parent = packed__.instances[256]
packed__.instances[393].Parent = packed__.instances[256]
packed__.instances[394].Parent = packed__.instances[253]
packed__.instances[395].Parent = packed__.instances[394]
packed__.instances[396].Parent = packed__.instances[395]
packed__.instances[397].Parent = packed__.instances[395]
packed__.instances[398].Parent = packed__.instances[394]
packed__.instances[399].Parent = packed__.instances[253]
packed__.instances[400].Parent = packed__.instances[253]
packed__.instances[401].Parent = packed__.instances[2]
packed__.instances[402].Parent = packed__.instances[401]
packed__.instances[403].Parent = packed__.instances[402]
packed__.instances[404].Parent = packed__.instances[402]
packed__.instances[405].Parent = packed__.instances[404]
packed__.instances[406].Parent = packed__.instances[404]
packed__.instances[407].Parent = packed__.instances[402]
packed__.instances[408].Parent = packed__.instances[407]
packed__.instances[409].Parent = packed__.instances[407]
packed__.instances[410].Parent = packed__.instances[402]
packed__.instances[411].Parent = packed__.instances[410]
packed__.instances[412].Parent = packed__.instances[410]
task.wait()
packed__.instances[413].Parent = packed__.instances[402]
packed__.instances[414].Parent = packed__.instances[413]
packed__.instances[415].Parent = packed__.instances[413]
packed__.instances[416].Parent = packed__.instances[402]
packed__.instances[417].Parent = packed__.instances[416]
packed__.instances[418].Parent = packed__.instances[416]
packed__.instances[419].Parent = packed__.instances[402]
packed__.instances[420].Parent = packed__.instances[419]
packed__.instances[421].Parent = packed__.instances[419]
packed__.instances[422].Parent = packed__.instances[402]
packed__.instances[423].Parent = packed__.instances[422]
packed__.instances[424].Parent = packed__.instances[422]
packed__.instances[425].Parent = packed__.instances[402]
packed__.instances[426].Parent = packed__.instances[425]
packed__.instances[427].Parent = packed__.instances[425]
packed__.instances[428].Parent = packed__.instances[402]
packed__.instances[429].Parent = packed__.instances[428]
packed__.instances[430].Parent = packed__.instances[428]
packed__.instances[431].Parent = packed__.instances[402]
packed__.instances[432].Parent = packed__.instances[402]
packed__.instances[433].Parent = packed__.instances[401]
packed__.instances[435].Parent = packed__.instances[434]
packed__.instances[436].Parent = packed__.instances[435]
packed__.instances[437].Parent = packed__.instances[434]
packed__.instances[438].Parent = packed__.instances[434]
packed__.instances[439].Parent = packed__.instances[434]
packed__.instances[440].Parent = packed__.instances[434]
packed__.instances[441].Parent = packed__.instances[434]
packed__.instances[442].Parent = packed__.instances[434]
packed__.instances[443].Parent = packed__.instances[434]
packed__.instances[444].Parent = packed__.instances[434]
packed__.instances[445].Parent = packed__.instances[434]
task.wait()
packed__.instances[446].Parent = packed__.instances[434]
packed__.instances[447].Parent = packed__.instances[434]
packed__.instances[448].Parent = packed__.instances[434]
packed__.instances[449].Parent = packed__.instances[448]
packed__.instances[450].Parent = packed__.instances[449]
packed__.instances[451].Parent = packed__.instances[450]
packed__.instances[452].Parent = packed__.instances[449]
packed__.instances[453].Parent = packed__.instances[434]
packed__.instances[454].Parent = packed__.instances[453]
packed__.instances[455].Parent = packed__.instances[454]
packed__.instances[456].Parent = packed__.instances[455]
packed__.instances[457].Parent = packed__.instances[455]
packed__.instances[458].Parent = packed__.instances[457]
packed__.instances[459].Parent = packed__.instances[458]
packed__.instances[460].Parent = packed__.instances[458]
packed__.instances[461].Parent = packed__.instances[460]
packed__.instances[462].Parent = packed__.instances[460]
packed__.instances[463].Parent = packed__.instances[460]
packed__.instances[464].Parent = packed__.instances[463]
packed__.instances[465].Parent = packed__.instances[464]
packed__.instances[466].Parent = packed__.instances[463]
packed__.instances[467].Parent = packed__.instances[466]
packed__.instances[468].Parent = packed__.instances[467]
packed__.instances[469].Parent = packed__.instances[467]
packed__.instances[470].Parent = packed__.instances[469]
packed__.instances[471].Parent = packed__.instances[469]
packed__.instances[472].Parent = packed__.instances[466]
packed__.instances[473].Parent = packed__.instances[466]
packed__.instances[474].Parent = packed__.instances[473]
packed__.instances[475].Parent = packed__.instances[463]
packed__.instances[476].Parent = packed__.instances[457]
packed__.instances[477].Parent = packed__.instances[476]
task.wait()
packed__.instances[478].Parent = packed__.instances[476]
packed__.instances[479].Parent = packed__.instances[478]
packed__.instances[480].Parent = packed__.instances[478]
packed__.instances[481].Parent = packed__.instances[478]
packed__.instances[482].Parent = packed__.instances[476]
packed__.instances[483].Parent = packed__.instances[476]
packed__.instances[484].Parent = packed__.instances[476]
packed__.instances[485].Parent = packed__.instances[484]
packed__.instances[486].Parent = packed__.instances[457]
packed__.instances[487].Parent = packed__.instances[455]
packed__.instances[488].Parent = packed__.instances[454]
packed__.instances[489].Parent = packed__.instances[488]
packed__.instances[490].Parent = packed__.instances[489]
packed__.instances[491].Parent = packed__.instances[490]
packed__.instances[492].Parent = packed__.instances[490]
packed__.instances[493].Parent = packed__.instances[492]
packed__.instances[494].Parent = packed__.instances[492]
packed__.instances[495].Parent = packed__.instances[490]
packed__.instances[496].Parent = packed__.instances[490]
packed__.instances[497].Parent = packed__.instances[489]
packed__.instances[498].Parent = packed__.instances[497]
packed__.instances[499].Parent = packed__.instances[489]
packed__.instances[500].Parent = packed__.instances[489]
packed__.instances[501].Parent = packed__.instances[489]
packed__.instances[502].Parent = packed__.instances[501]
packed__.instances[503].Parent = packed__.instances[501]
packed__.instances[504].Parent = packed__.instances[489]
packed__.instances[505].Parent = packed__.instances[488]
packed__.instances[506].Parent = packed__.instances[505]
packed__.instances[507].Parent = packed__.instances[506]
packed__.instances[508].Parent = packed__.instances[505]
packed__.instances[509].Parent = packed__.instances[505]
task.wait()
packed__.instances[510].Parent = packed__.instances[505]
packed__.instances[511].Parent = packed__.instances[510]
packed__.instances[512].Parent = packed__.instances[510]
packed__.instances[513].Parent = packed__.instances[505]
packed__.instances[514].Parent = packed__.instances[488]
packed__.instances[515].Parent = packed__.instances[514]
packed__.instances[516].Parent = packed__.instances[488]
packed__.instances[517].Parent = packed__.instances[488]
packed__.instances[518].Parent = packed__.instances[488]
packed__.instances[519].Parent = packed__.instances[518]
packed__.instances[520].Parent = packed__.instances[519]
packed__.instances[521].Parent = packed__.instances[518]
packed__.instances[522].Parent = packed__.instances[521]
packed__.instances[523].Parent = packed__.instances[518]
packed__.instances[524].Parent = packed__.instances[488]
packed__.instances[525].Parent = packed__.instances[434]
packed__.instances[526].Parent = packed__.instances[434]
packed__.instances[527].Parent = packed__.instances[434]
packed__.instances[528].Parent = packed__.instances[434]
packed__.instances[529].Parent = packed__.instances[528]
packed__.instances[530].Parent = packed__.instances[529]
packed__.instances[531].Parent = packed__.instances[530]
packed__.instances[532].Parent = packed__.instances[530]
packed__.instances[533].Parent = packed__.instances[530]
packed__.instances[534].Parent = packed__.instances[533]
packed__.instances[535].Parent = packed__.instances[534]
packed__.instances[536].Parent = packed__.instances[534]
packed__.instances[537].Parent = packed__.instances[536]
packed__.instances[538].Parent = packed__.instances[536]
packed__.instances[539].Parent = packed__.instances[534]
packed__.instances[540].Parent = packed__.instances[539]
packed__.instances[541].Parent = packed__.instances[534]
task.wait()
packed__.instances[542].Parent = packed__.instances[533]
packed__.instances[543].Parent = packed__.instances[533]
packed__.instances[544].Parent = packed__.instances[543]
packed__.instances[545].Parent = packed__.instances[533]
packed__.instances[546].Parent = packed__.instances[434]
packed__.instances[547].Parent = packed__.instances[434]
packed__.instances[548].Parent = packed__.instances[434]
packed__.instances[549].Parent = packed__.instances[434]
packed__.instances[550].Parent = packed__.instances[434]
packed__.instances[551].Parent = packed__.instances[434]
packed__.instances[552].Parent = packed__.instances[434]
packed__.instances[553].Parent = packed__.instances[434]
packed__.instances[554].Parent = packed__.instances[434]
packed__.instances[555].Parent = packed__.instances[434]
packed__.instances[556].Parent = packed__.instances[434]
packed__.instances[557].Parent = packed__.instances[556]
packed__.instances[558].Parent = packed__.instances[557]
packed__.instances[559].Parent = packed__.instances[557]
packed__.instances[560].Parent = packed__.instances[556]
packed__.instances[561].Parent = packed__.instances[434]
packed__.instances[562].Parent = packed__.instances[561]
packed__.instances[563].Parent = packed__.instances[562]
packed__.instances[564].Parent = packed__.instances[562]
packed__.instances[565].Parent = packed__.instances[564]
packed__.instances[566].Parent = packed__.instances[564]
packed__.instances[567].Parent = packed__.instances[566]
packed__.instances[568].Parent = packed__.instances[566]
packed__.instances[569].Parent = packed__.instances[564]
packed__.instances[570].Parent = packed__.instances[564]
packed__.instances[571].Parent = packed__.instances[561]
packed__.instances[572].Parent = packed__.instances[434]
packed__.instances[573].Parent = packed__.instances[434]
task.wait()
packed__.instances[574].Parent = packed__.instances[434]
packed__.instances[575].Parent = packed__.instances[434]
packed__.instances[576].Parent = packed__.instances[434]
packed__.instances[577].Parent = packed__.instances[576]
packed__.instances[578].Parent = packed__.instances[577]
packed__.instances[579].Parent = packed__.instances[578]
packed__.instances[580].Parent = packed__.instances[578]
packed__.instances[581].Parent = packed__.instances[580]
packed__.instances[582].Parent = packed__.instances[580]
packed__.instances[583].Parent = packed__.instances[582]
packed__.instances[584].Parent = packed__.instances[582]
packed__.instances[585].Parent = packed__.instances[582]
packed__.instances[586].Parent = packed__.instances[585]
packed__.instances[587].Parent = packed__.instances[585]
packed__.instances[588].Parent = packed__.instances[587]
packed__.instances[589].Parent = packed__.instances[585]
packed__.instances[590].Parent = packed__.instances[589]
packed__.instances[591].Parent = packed__.instances[582]
packed__.instances[592].Parent = packed__.instances[591]
packed__.instances[593].Parent = packed__.instances[591]
packed__.instances[594].Parent = packed__.instances[593]
packed__.instances[595].Parent = packed__.instances[593]
packed__.instances[596].Parent = packed__.instances[593]
packed__.instances[597].Parent = packed__.instances[582]
packed__.instances[598].Parent = packed__.instances[580]
packed__.instances[599].Parent = packed__.instances[598]
packed__.instances[600].Parent = packed__.instances[598]
packed__.instances[601].Parent = packed__.instances[600]
packed__.instances[602].Parent = packed__.instances[600]
packed__.instances[603].Parent = packed__.instances[602]
packed__.instances[604].Parent = packed__.instances[602]
packed__.instances[605].Parent = packed__.instances[602]
task.wait()
packed__.instances[606].Parent = packed__.instances[600]
packed__.instances[607].Parent = packed__.instances[606]
packed__.instances[608].Parent = packed__.instances[606]
packed__.instances[609].Parent = packed__.instances[606]
packed__.instances[610].Parent = packed__.instances[606]
packed__.instances[611].Parent = packed__.instances[606]
packed__.instances[612].Parent = packed__.instances[611]
packed__.instances[613].Parent = packed__.instances[611]
packed__.instances[614].Parent = packed__.instances[598]
packed__.instances[615].Parent = packed__.instances[598]
packed__.instances[616].Parent = packed__.instances[598]
packed__.instances[617].Parent = packed__.instances[580]
packed__.instances[618].Parent = packed__.instances[578]
packed__.instances[619].Parent = packed__.instances[434]
packed__.instances[620].Parent = packed__.instances[619]
packed__.instances[621].Parent = packed__.instances[620]
packed__.instances[622].Parent = packed__.instances[620]
packed__.instances[623].Parent = packed__.instances[620]
packed__.instances[624].Parent = packed__.instances[620]
packed__.instances[625].Parent = packed__.instances[620]
packed__.instances[626].Parent = packed__.instances[620]
packed__.instances[627].Parent = packed__.instances[626]
packed__.instances[628].Parent = packed__.instances[626]
packed__.instances[629].Parent = packed__.instances[626]
packed__.instances[630].Parent = packed__.instances[626]
packed__.instances[631].Parent = packed__.instances[619]
packed__.instances[632].Parent = packed__.instances[631]
packed__.instances[633].Parent = packed__.instances[631]
packed__.instances[634].Parent = packed__.instances[631]
packed__.instances[635].Parent = packed__.instances[631]
packed__.instances[636].Parent = packed__.instances[631]
packed__.instances[637].Parent = packed__.instances[631]
task.wait()
packed__.instances[638].Parent = packed__.instances[637]
packed__.instances[639].Parent = packed__.instances[637]
packed__.instances[640].Parent = packed__.instances[637]
packed__.instances[641].Parent = packed__.instances[637]
packed__.instances[642].Parent = packed__.instances[619]
packed__.instances[643].Parent = packed__.instances[642]
packed__.instances[644].Parent = packed__.instances[642]
packed__.instances[645].Parent = packed__.instances[642]
packed__.instances[646].Parent = packed__.instances[642]
packed__.instances[647].Parent = packed__.instances[619]
packed__.instances[648].Parent = packed__.instances[647]
packed__.instances[649].Parent = packed__.instances[647]
packed__.instances[650].Parent = packed__.instances[647]
packed__.instances[651].Parent = packed__.instances[647]
packed__.instances[652].Parent = packed__.instances[619]
packed__.instances[653].Parent = packed__.instances[652]
packed__.instances[654].Parent = packed__.instances[653]
packed__.instances[655].Parent = packed__.instances[653]
packed__.instances[656].Parent = packed__.instances[653]
packed__.instances[657].Parent = packed__.instances[656]
packed__.instances[658].Parent = packed__.instances[656]
packed__.instances[659].Parent = packed__.instances[653]
packed__.instances[660].Parent = packed__.instances[653]
packed__.instances[661].Parent = packed__.instances[652]
packed__.instances[662].Parent = packed__.instances[652]
packed__.instances[663].Parent = packed__.instances[652]
packed__.instances[664].Parent = packed__.instances[652]
packed__.instances[665].Parent = packed__.instances[652]
packed__.instances[666].Parent = packed__.instances[434]
packed__.instances[2].Parent = packed__.instances[1]
packed__.instances[434].Parent = packed__.instances[1]
packed__.modules[435] = function(...)
local script = packed__.instances[435]
-- Description: Local data storage for MapStealer (chunked files).
-- Deferred loading with SafeModeConfig; in safe mode it never touches files.
-- Exposes JSON copy/import to transfer data between sessions.
local DataID = tostring(script.DataID.Value)

local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Notification = require(packed__.instances[528])
local SchedulerSystem = require(packed__.instances[546])
local AllDataShared = require(packed__.instances[437])
local GlobalJanitor = AllDataShared.GlobalJanitor
local GlobalSchedulerWaitPerWorking = AllDataShared.GlobalSchedulerWaitPerWorking
local SafeModeConfig = require(packed__.instances[547])

local DataScheduler
DataScheduler = SchedulerSystem.new({
	SequentialExecution = true,
})

local module = {}
local JsonEncoder = require(packed__.instances[548])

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
packed__.modules[437] = function(...)
local script = packed__.instances[437]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[445])
local WaitPerWorking = require(packed__.instances[549])
local WaitPerTime = require(packed__.instances[550])
local SchedulerSystem = require(packed__.instances[546])
local NetworkController = require(packed__.instances[551])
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
packed__.modules[438] = function(...)
local script = packed__.instances[438]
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
packed__.modules[439] = function(...)
local script = packed__.instances[439]
-- Descripcion: Sistema de alineacion reutilizable: proyecta puntos de partes cercanas sobre un
-- eje y hace snap de una caja a ellos, dibujando bolas de puntos, candidatas y linea guia.
-- Por defecto ignora partes de personajes/avatares; IncludeCharacters = true las incluye.
-- Uso: cliente; NewSession(opts) -> session: SetCandidates(pos), Snap(pos), Destroy().
-- Dependencias: Players, workspace.CurrentCamera (tamano de bolas) y Janitor opcional.
-- Efectos: crea Parts y Highlights; Destroy() o el Janitor recibido cierran y destruyen todo.
local module = {}

local Players = game:GetService("Players")

local DEFAULT_MAX_POINTS = 50
local DEFAULT_QUERY_LENGTH = 2048
local DEFAULT_TOLERANCE = 0.5
local BASE_BALL_SIZE = Vector3.new(0.02, 0.02, 0.02)
local MIN_POINT_DISTANCE = 0.01
local LINE_WIDTH = 0.05
local CANDIDATE_SLOTS = 3
local LINE_OUTLINE_TRANSPARENCY = 0.5
local COLOR_WHITE = Color3.new(1, 1, 1)
local COLOR_BLACK = Color3.new(0, 0, 0)
local COLOR_GRAY = Color3.new(0.611765, 0.611765, 0.611765)
local COLOR_RED = Color3.new(1, 0, 0)
local COLOR_GREEN = Color3.new(0, 1, 0)

-- API publica de calculo puro

--[[
	Devuelve las 8 esquinas de la parte en coordenadas del mundo.
]]
function module.GetPointsInPart(part: BasePart): {Vector3}
	local points = {}
	local partCFrame = part.CFrame
	local halfSize = part.Size / 2
	for x = -1, 1, 2 do
		for y = -1, 1, 2 do
			for z = -1, 1, 2 do
				local point = partCFrame.Position
					+ partCFrame.RightVector * halfSize.X * x
					+ partCFrame.UpVector * halfSize.Y * y
					+ partCFrame.LookVector * halfSize.Z * z
				table.insert(points, point)
			end
		end
	end
	return points
end

--[[
	Punto cuyo Dot(axis) es menor respecto a origin; sin axis usa la distancia euclidea.
	Devuelve el punto y la medida de comparacion (puede ser negativa con axis).
]]
function module.GetClosestPoint(origin: Vector3, points: {Vector3}, axis: Vector3?)
	local closest
	local closestDistance = math.huge
	if axis then
		local originProjection = origin:Dot(axis)
		for _, point in ipairs(points) do
			local distance = point:Dot(axis) - originProjection
			if distance < closestDistance then
				closestDistance = distance
				closest = point
			end
		end
	else
		for _, point in ipairs(points) do
			local distance = (point - origin).Magnitude
			if distance < closestDistance then
				closestDistance = distance
				closest = point
			end
		end
	end
	return closest, closestDistance
end

--[[
	Punto cuyo Dot(axis) es mayor respecto a origin; sin axis usa la distancia euclidea.
]]
function module.GetFarthestPoint(origin: Vector3, points: {Vector3}, axis: Vector3?)
	local farthest
	local farthestDistance = -math.huge
	if axis then
		local originProjection = origin:Dot(axis)
		for _, point in ipairs(points) do
			local distance = point:Dot(axis) - originProjection
			if distance > farthestDistance then
				farthestDistance = distance
				farthest = point
			end
		end
	else
		for _, point in ipairs(points) do
			local distance = (point - origin).Magnitude
			if distance > farthestDistance then
				farthestDistance = distance
				farthest = point
			end
		end
	end
	return farthest, farthestDistance
end

--[[
	Indica si la parte pertenece a un personaje/avatar: algun Model ancestro tiene Humanoid
	o es el personaje de un jugador. Cubre accesorios, herramientas y Models anidados.
]]
local function isCharacterPart(part: BasePart): boolean
	local node: Instance? = part
	while node and node ~= workspace do
		if node:IsA("Model")
			and (node:FindFirstChildOfClass("Humanoid") ~= nil
				or Players:GetPlayerFromCharacter(node) ~= nil)
		then
			return true
		end
		node = node.Parent
	end
	return false
end

--[[
	Crea una sesion de alineacion. opts = { Janitor?, OriginCFrame, Axis, Size, Exclude?, MaxPoints?,
	QueryLength?, RayOrigin?, Visuals?, IncludeCharacters? }. Consulta las partes en el prisma del
	eje y guarda en session.Points los puntos entry/exit/center generados (una vez por punto,
	maximo MaxPoints). Ignora partes de personajes/avatares salvo IncludeCharacters = true.
	Devuelve session con Points, SetCandidates, Snap y Destroy.
]]
function module.NewSession(opts)
	assert(type(opts) == "table", "opts es obligatorio")
	local originCFrame = opts.OriginCFrame
	local rawAxis = opts.Axis
	local size = opts.Size
	assert(typeof(originCFrame) == "CFrame", "OriginCFrame debe ser CFrame")
	assert(typeof(rawAxis) == "Vector3" and rawAxis.Magnitude > 0, "Axis debe ser Vector3 no nulo")
	assert(typeof(size) == "Vector3", "Size debe ser Vector3")

	local janitor = opts.Janitor
	local exclude = opts.Exclude
	local includeCharacters = opts.IncludeCharacters == true
	local maxPoints = opts.MaxPoints or DEFAULT_MAX_POINTS
	local queryLength = opts.QueryLength or DEFAULT_QUERY_LENGTH
	local visuals = opts.Visuals ~= false
	local axis = rawAxis.Magnitude > 1e-6 and rawAxis.Unit or Vector3.new(0, 1, 0)
	local originPosition = originCFrame.Position

	local points = {}
	local instances = {}
	local connections = {}
	local candidateBalls = {}
	local destroyed = false

	local function trackInstance(instance: Instance): Instance
		table.insert(instances, instance)
		if janitor then
			janitor:AddInstance(instance, nil, {})
		end
		return instance
	end

	local function trackConnection(connection: RBXScriptConnection): RBXScriptConnection
		table.insert(connections, connection)
		return connection
	end

	local function updateBallSize(ball: Part)
		local camera = workspace.CurrentCamera
		if not camera then
			ball.Size = BASE_BALL_SIZE
			return
		end
		ball.Size = BASE_BALL_SIZE * (camera.CFrame.Position - ball.Position).Magnitude
	end

	local function newVisual(shape: Enum.PartType, outlineTransparency: number, followCamera: boolean)
		local part = Instance.new("Part")
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.Transparency = 0
		part.Color = COLOR_WHITE
		part.Material = Enum.Material.SmoothPlastic
		part.Shape = shape
		part.Parent = workspace

		local highlight = Instance.new("Highlight")
		highlight.Adornee = part
		highlight.FillTransparency = 0
		highlight.OutlineTransparency = outlineTransparency
		highlight.OutlineColor = COLOR_BLACK
		highlight.FillColor = COLOR_WHITE
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Parent = workspace

		trackInstance(part)
		trackInstance(highlight)

		if followCamera then
			local camera = workspace.CurrentCamera
			if camera then
				local conn
				conn = camera.Changed:Connect(function(property)
					if not part.Parent then
						conn:Disconnect()
						return
					end
					if property == "CFrame" then
						updateBallSize(part)
					end
				end)
				trackConnection(conn)
			end
		end

		return part, highlight
	end

	local function newBall(position: Vector3, fillColor: Color3): (Part, Highlight)
		local ball, highlight = newVisual(Enum.PartType.Ball, 0, true)
		ball.Position = position
		updateBallSize(ball)
		highlight.FillColor = fillColor
		return ball, highlight
	end

	local function ensureCandidate(index: number)
		local candidate = candidateBalls[index]
		if candidate then
			return candidate
		end
		local part, highlight = newBall(Vector3.zero, COLOR_RED)
		candidate = { Part = part, Highlight = highlight }
		candidateBalls[index] = candidate
		return candidate
	end

	local function placeCandidates(positions: {Vector3})
		if not visuals then
			return
		end
		for i = 1, CANDIDATE_SLOTS do
			local position = positions[i]
			local candidate = candidateBalls[i]
			if position then
				if not candidate then
					candidate = ensureCandidate(i)
				end
				candidate.Part.Transparency = 0
				candidate.Highlight.Enabled = true
				candidate.Part.Position = position
				updateBallSize(candidate.Part)
			elseif candidate then
				candidate.Part.Transparency = 1
				candidate.Highlight.Enabled = false
			end
		end
	end

	local function registerPoint(point: Vector3): boolean
		for _, existing in ipairs(points) do
			if (existing - point).Magnitude < MIN_POINT_DISTANCE then
				return false
			end
		end
		if #points >= maxPoints then
			return false
		end
		table.insert(points, point)
		return true
	end

	local cross = math.max(math.abs(size.X), math.abs(size.Y), math.abs(size.Z)) * 5
	if cross <= 0 then cross = 1 end
	local queryCF = CFrame.lookAt(originPosition, originPosition + axis)
	local parts = workspace:GetPartBoundsInBox(queryCF, Vector3.new(cross, cross, queryLength))
	local rayOrigin = opts.RayOrigin
	if rayOrigin then
		table.sort(parts, function(a, b)
			return (a.Position - rayOrigin).Magnitude < (b.Position - rayOrigin).Magnitude
		end)
	end

	if visuals then
		local line = newVisual(Enum.PartType.Block, LINE_OUTLINE_TRANSPARENCY, false)
		line.Size = Vector3.new(LINE_WIDTH, LINE_WIDTH, queryLength)
		line.CFrame = queryCF
	end

	for _, part in ipairs(parts) do
		if not part:IsA("BasePart") then
			continue
		end
		if not includeCharacters and isCharacterPart(part) then
			continue
		end
		if exclude and exclude(part) then
			continue
		end
		local corners = module.GetPointsInPart(part)
		local face1 = module.GetClosestPoint(originPosition, corners, axis)
		local face2 = module.GetFarthestPoint(originPosition, corners, axis)
		if not face1 or not face2 then
			continue
		end
		local entry = originPosition + (face1:Dot(axis) - originPosition:Dot(axis)) * axis
		local exitPoint = originPosition + (face2:Dot(axis) - originPosition:Dot(axis)) * axis
		local center = (entry + exitPoint) / 2

		if registerPoint(entry) and visuals then
			newBall(entry, COLOR_WHITE)
		end
		if registerPoint(exitPoint) and visuals then
			newBall(exitPoint, COLOR_WHITE)
		end
		if registerPoint(center) and visuals then
			newBall(center, COLOR_GRAY)
		end
		if #points >= maxPoints then
			break
		end
	end

	if janitor then
		janitor:AddTable(points, nil, {})
	end

	local session = { Points = points }

	if janitor then
		janitor:AddTask(function()
			session:Destroy()
		end, nil, {})
	end

	function session:SetCandidates(positions: {Vector3})
		if destroyed then
			return
		end
		placeCandidates(positions)
	end

	--[[
		Elige el primer candidato a <= tolerance de algun punto y devuelve el desplazamiento
		sobre el eje y su indice (1 inicial, 2 final, 3 intermedia); verde el elegido, rojo el resto.
	]]
	function session:Snap(positions: {Vector3}, tolerance: number?)
		if destroyed then
			return nil
		end
		tolerance = tolerance or DEFAULT_TOLERANCE
		placeCandidates(positions)
		local delta, index = nil, nil
		for i = 1, math.min(#positions, CANDIDATE_SLOTS) do
			local closest, distance = module.GetClosestPoint(positions[i], points)
			if closest and distance <= tolerance then
				delta = (closest - positions[i]):Dot(axis)
				index = i
				break
			end
		end
		if visuals then
			for i = 1, math.min(#positions, CANDIDATE_SLOTS) do
				local candidate = candidateBalls[i]
				if candidate then
					if i == index then
						candidate.Highlight.FillColor = COLOR_GREEN
					else
						candidate.Highlight.FillColor = COLOR_RED
					end
				end
			end
		end
		return delta, index
	end

	function session:Destroy()
		if destroyed then
			return
		end
		destroyed = true
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		for _, instance in ipairs(instances) do
			if instance and instance.Parent then
				instance:Destroy()
			end
		end
		table.clear(instances)
		table.clear(candidateBalls)
		table.clear(points)
	end

	return session
end

return module

end
packed__.modules[440] = function(...)
local script = packed__.instances[440]
-- Descripcion: Seleccion de Models/BaseParts con pertenencia O(1) y cambios agrupados por frame.
-- Uso: require en cliente; API sincrona y OnSelectionChanged(Added, Removed, Selection).
-- Respeta LockSelection; Flush() emite ya; SetModelFilter(fn) filtra altas. Sin dependencias de Piggy.
-- Emite una vez por frame (Heartbeat); SetModelsToSelection avisa aunque solo cambie el orden.
-- Destroying acumula bajas y compacta en una pasada; RemoveManyFromSelection hace lo mismo.
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local AllDataShared = require(packed__.instances[437])
local GlobalJanitor = AllDataShared.GlobalJanitor

local Selection = {}
local SelectionIndex = {}
local Conns = {}

local Delta = {}
local DeltaOrder = {}
local Dirty = false
local FlushScheduled = false
local PendingFlushConn = nil
local Emitting = false
local PendingRemove = {}
local PendingRemoveList = {}

local CompletedPromise = {
	Await = function()
		return { Result = {}, Success = true }
	end,
}

module.IsLocked = false
module.ModelFilter = nil

module.OnSelectionChanged = Instance.new("BindableEvent")
GlobalJanitor:AddInstance(module.OnSelectionChanged, nil, { Destruir = true })

local function scheduleFlush()
	if FlushScheduled or Emitting then return end
	FlushScheduled = true
	PendingFlushConn = RunService.Heartbeat:Once(function()
		PendingFlushConn = nil
		FlushScheduled = false
		module.Flush()
	end)
end

local function cancelScheduledFlush()
	if PendingFlushConn then
		PendingFlushConn:Disconnect()
		PendingFlushConn = nil
	end
	FlushScheduled = false
end

-- Anota el cambio neto pendiente de un modelo (alta o baja) sin duplicar entradas.
local function markDelta(Model, Added)
	local state = Delta[Model]
	if Added then
		if state == true then return end
		if state == false then
			Delta[Model] = nil
		else
			Delta[Model] = true
			DeltaOrder[#DeltaOrder + 1] = Model
		end
	else
		if state == false then return end
		if state == true then
			Delta[Model] = nil
		else
			Delta[Model] = false
			DeltaOrder[#DeltaOrder + 1] = Model
		end
	end
	Dirty = true
	scheduleFlush()
end

local function isValidSelectionItem(Model)
	if typeof(Model) ~= "Instance" then return false end
	if not (Model:IsA("Model") or Model:IsA("BasePart")) then return false end
	local filter = module.ModelFilter
	if filter and not filter(Model) then return false end
	return true
end

-- Quita el conjunto RemoveSet de Selection en una sola pasada, conservando el orden.
local function compactSelection(RemoveSet)
	local Write = 0
	local Count = #Selection
	for i = 1, Count do
		local Model = Selection[i]
		if RemoveSet[Model] then
			SelectionIndex[Model] = nil
			local conn = Conns[Model]
			if conn then
				conn:Disconnect()
				Conns[Model] = nil
			end
			markDelta(Model, false)
		else
			Write += 1
			Selection[Write] = Model
			SelectionIndex[Model] = Write
		end
	end
	for i = Count, Write + 1, -1 do
		Selection[i] = nil
	end
end

-- Quita un modelo manteniendo el orden de seleccion; reindexa solo el tramo afectado.
local function removeInternal(Model)
	local index = SelectionIndex[Model]
	if not index then return false end
	SelectionIndex[Model] = nil
	table.remove(Selection, index)
	for i = index, #Selection do
		SelectionIndex[Selection[i]] = i
	end
	local conn = Conns[Model]
	if conn then
		conn:Disconnect()
		Conns[Model] = nil
	end
	PendingRemove[Model] = nil
	markDelta(Model, false)
	return true
end

-- Encola la baja por destruccion para compactar todas juntas al emitir.
local function queueRemoval(Model)
	if not SelectionIndex[Model] or PendingRemove[Model] then return end
	PendingRemove[Model] = true
	PendingRemoveList[#PendingRemoveList + 1] = Model
	Dirty = true
	scheduleFlush()
end

local function compactPending()
	if #PendingRemoveList == 0 then return end
	local RemoveSet = {}
	for _, Model in ipairs(PendingRemoveList) do
		PendingRemove[Model] = nil
		if SelectionIndex[Model] then RemoveSet[Model] = true end
	end
	table.clear(PendingRemoveList)
	compactSelection(RemoveSet)
end

local function addInternal(Model)
	if SelectionIndex[Model] then return false end
	Selection[#Selection + 1] = Model
	SelectionIndex[Model] = #Selection
	PendingRemove[Model] = nil
	Conns[Model] = Model.Destroying:Once(function()
		Conns[Model] = nil
		queueRemoval(Model)
	end)
	markDelta(Model, true)
	return true
end

local function consumeDelta()
	local Added, Removed = {}, {}
	for _, Model in ipairs(DeltaOrder) do
		local state = Delta[Model]
		if state == true then
			Added[#Added + 1] = Model
		elseif state == false then
			Removed[#Removed + 1] = Model
		end
		Delta[Model] = nil
	end
	table.clear(DeltaOrder)
	Dirty = false
	return Added, Removed
end

-- Emite el delta neto acumulado. Si un listener cambia la seleccion, se agenda otro flush.
function module.Flush()
	cancelScheduledFlush()
	if Emitting or not Dirty then return end
	Emitting = true
	compactPending()
	local Added, Removed = consumeDelta()
	module.OnSelectionChanged:Fire(Added, Removed, Selection)
	Emitting = false
	if Dirty then
		FlushScheduled = false
		scheduleFlush()
	end
end

function module.AddToSelection(Model)
	if module.IsLocked then return CompletedPromise end
	if not isValidSelectionItem(Model) then return CompletedPromise end
	addInternal(Model)
	return CompletedPromise
end

function module.RemoveFromSelection(Model)
	if module.IsLocked then return CompletedPromise end
	removeInternal(Model)
	return CompletedPromise
end

function module.RemoveManyFromSelection(Models)
	if module.IsLocked then return CompletedPromise end
	if type(Models) ~= "table" then return CompletedPromise end
	local RemoveSet = {}
	local Any = false
	for _, Model in ipairs(Models) do
		if SelectionIndex[Model] and not RemoveSet[Model] then
			RemoveSet[Model] = true
			PendingRemove[Model] = nil
			Any = true
		end
	end
	if Any then compactSelection(RemoveSet) end
	return CompletedPromise
end

function module.RemoveAllFromSelection()
	if module.IsLocked then return CompletedPromise end
	for _, Model in ipairs(Selection) do
		local conn = Conns[Model]
		if conn then conn:Disconnect() end
		markDelta(Model, false)
	end
	table.clear(Selection)
	table.clear(SelectionIndex)
	table.clear(Conns)
	table.clear(PendingRemove)
	table.clear(PendingRemoveList)
	return CompletedPromise
end

-- Reemplaza la seleccion en bloque saltando duplicados e invalidos; conserva el orden recibido.
function module.SetModelsToSelection(TableOfNewModels)
	if module.IsLocked then return CompletedPromise end
	if type(TableOfNewModels) ~= "table" then return CompletedPromise end

	local NewSelection = {}
	local NewIndex = {}
	for _, Model in ipairs(TableOfNewModels) do
		if isValidSelectionItem(Model) and not NewIndex[Model] then
			NewSelection[#NewSelection + 1] = Model
			NewIndex[Model] = #NewSelection
		end
	end

	local OrderChanged = #Selection ~= #NewSelection
	if not OrderChanged then
		for i = 1, #NewSelection do
			if Selection[i] ~= NewSelection[i] then
				OrderChanged = true
				break
			end
		end
	end

	for _, Model in ipairs(Selection) do
		if not NewIndex[Model] then
			local conn = Conns[Model]
			if conn then conn:Disconnect() end
			Conns[Model] = nil
			PendingRemove[Model] = nil
		end
	end

	for _, Model in ipairs(NewSelection) do
		if not SelectionIndex[Model] then
			Conns[Model] = Model.Destroying:Once(function()
				Conns[Model] = nil
				queueRemoval(Model)
			end)
		end
	end

	for _, Model in ipairs(Selection) do
		if not NewIndex[Model] then markDelta(Model, false) end
	end
	for _, Model in ipairs(NewSelection) do
		if not SelectionIndex[Model] then markDelta(Model, true) end
	end

	table.clear(Selection)
	table.clear(SelectionIndex)
	for i, Model in ipairs(NewSelection) do
		Selection[i] = Model
		SelectionIndex[Model] = i
	end

	-- Sin altas ni bajas, un cambio de orden/ancla igual debe avisar.
	if OrderChanged and not Dirty then
		Dirty = true
		scheduleFlush()
	end
	return CompletedPromise
end

function module.IsSelected(Model)
	return SelectionIndex[Model] ~= nil
end

-- Devuelve la tabla viva de seleccion (no modificarla directamente).
function module.GetSelection()
	return Selection
end

-- Con la seleccion sincrona solo hace falta emitir el delta pendiente.
function module.WaitForSelectionTasks()
	module.Flush()
end

function module.LockSelection()
	module.IsLocked = true
end

function module.UnlockSelection()
	module.IsLocked = false
end

-- Filtro opcional de altas: fn(Model) -> boolean. nil deja de filtrar.
function module.SetModelFilter(Filter)
	module.ModelFilter = Filter
end

return module


end
packed__.modules[441] = function(...)
local script = packed__.instances[441]
-- Descripcion: Seleccion por caja en pantalla de Models hijos de un contenedor (cliente, generico).
-- Uso: BoxSelector.new(Opciones) -> Begin(inicial, "Add"|"Replace") -> Update(p1, p2) por frame
-- y Finish(p1, p2) al soltar. Opciones: Camera, Container, MaxDistance, Exclude(Model)?,
-- ResolveModel(parte)?, BudgetPerUpdate?. Proyecta con WorldToViewportPoint (viewport): si mide
-- en GUI, reste GuiService:GetGuiInset(). Descarta detras de camara y cajas que la contienen.
-- Candidatos = Models hijos (incluye vacios hasta recibir BaseParts); distancia y cajas se
-- reevaluan al escanear/verificar. Durante el arrastre se devuelve el ultimo resultado completo.
-- Sin input ni GUI. Efectos: escucha cambios del contenedor; Destroy/Cancel son idempotentes.
local BoxSelector = {}
BoxSelector.__index = BoxSelector

local DEFAULT_BUDGET = 256
local DEFAULT_MAX_DISTANCE = 1125
local NEAR_PLANE = 0.1
local VALID_MODES = { Add = true, Replace = true }

local CornerBuffer = {}
local PointBuffer = {}

-- Funcion pura: seleccion resultante segun modo; "Add" = inicial union caja, "Replace" = caja.
function BoxSelector.BuildSelection(BoxModels, InitialSelection, Mode)
	local Result = {}
	local InResult = {}
	if Mode ~= "Replace" and type(InitialSelection) == "table" then
		for _, Model in ipairs(InitialSelection) do
			if not InResult[Model] then
				InResult[Model] = true
				Result[#Result + 1] = Model
			end
		end
	end
	if type(BoxModels) == "table" then
		for _, Model in ipairs(BoxModels) do
			if not InResult[Model] then
				InResult[Model] = true
				Result[#Result + 1] = Model
			end
		end
	end
	return Result
end

local function distanceToBox(Position, BoxCF, BoxSize)
	local localPoint = BoxCF:PointToObjectSpace(Position)
	local half = BoxSize * 0.5
	local clamped = Vector3.new(
		math.clamp(localPoint.X, -half.X, half.X),
		math.clamp(localPoint.Y, -half.Y, half.Y),
		math.clamp(localPoint.Z, -half.Z, half.Z)
	)
	local nearestWorld = BoxCF:PointToWorldSpace(clamped)
	return (nearestWorld - Position).Magnitude
end

local function getBox(Model)
	local cf, size = Model:GetBoundingBox()
	if size.X <= 0 or size.Y <= 0 or size.Z <= 0 then return nil end
	return cf, size
end

-- Relee caja y pivote del Model; devuelve true si cambio algo (Size, CFrame o pivote).
local function revalidateEntry(entry)
	local Model = entry.Model
	local cf, size = getBox(Model)
	local pivot = Model:GetPivot()
	local changed = entry.CFrame ~= cf or entry.Size ~= size or entry.Pivot ~= pivot
	if changed then
		entry.CFrame = cf
		entry.Size = size
		entry.HasBox = cf ~= nil
		entry.Pivot = pivot
		entry.Version = -1
	end
	entry.NeedsBoxUpdate = false
	return changed
end

-- Proyecta la caja recortada contra el plano cercano; devuelve rectangulo en pantalla o nil.
local function computeScreenBounds(Camera, CamCF, BoxCF, BoxSize)
	local half = BoxSize * 0.5
	local relCam = BoxCF:PointToObjectSpace(CamCF.Position)
	if math.abs(relCam.X) <= half.X and math.abs(relCam.Y) <= half.Y and math.abs(relCam.Z) <= half.Z then
		return nil
	end

	local cornerCount = 0
	for sx = -1, 1, 2 do
		for sy = -1, 1, 2 do
			for sz = -1, 1, 2 do
				cornerCount += 1
				local worldCorner = BoxCF * Vector3.new(half.X * sx, half.Y * sy, half.Z * sz)
				CornerBuffer[cornerCount] = CamCF:PointToObjectSpace(worldCorner)
			end
		end
	end

	local nearZ = -NEAR_PLANE
	local pointCount = 0
	for i = 1, 8 do
		local v = CornerBuffer[i]
		if v.Z <= nearZ then
			pointCount += 1
			PointBuffer[pointCount] = v
		end
	end
	for idx = 0, 7 do
		local v1 = CornerBuffer[idx + 1]
		for _, bit in ipairs({ 1, 2, 4 }) do
			if math.floor(idx / bit) % 2 == 0 then
				local v2 = CornerBuffer[idx + bit + 1]
				if (v1.Z <= nearZ) ~= (v2.Z <= nearZ) then
					local t = (nearZ - v1.Z) / (v2.Z - v1.Z)
					local p = v1:Lerp(v2, t)
					pointCount += 1
					PointBuffer[pointCount] = Vector3.new(p.X, p.Y, nearZ)
				end
			end
		end
	end
	if pointCount == 0 then return nil end

	local minX, minY = math.huge, math.huge
	local maxX, maxY = -math.huge, -math.huge
	for i = 1, pointCount do
		local screenPos = Camera:WorldToViewportPoint(CamCF:PointToWorldSpace(PointBuffer[i]))
		if screenPos.X < minX then minX = screenPos.X end
		if screenPos.Y < minY then minY = screenPos.Y end
		if screenPos.X > maxX then maxX = screenPos.X end
		if screenPos.Y > maxY then maxY = screenPos.Y end
	end
	if minX == math.huge then return nil end
	return minX, minY, maxX, maxY
end

local function removeFromSetList(Set, List, Model)
	if not Set[Model] then return end
	Set[Model] = nil
	local index = table.find(List, Model)
	if index then table.remove(List, index) end
end

function BoxSelector.new(Options)
	assert(type(Options) == "table", "BoxSelector.new requiere una tabla de opciones")
	assert(Options.Camera, "BoxSelector: falta Camera")
	assert(Options.Container, "BoxSelector: falta Container")

	local self = setmetatable({}, BoxSelector)
	self.Camera = Options.Camera
	self.Container = Options.Container
	self.MaxDistance = Options.MaxDistance or DEFAULT_MAX_DISTANCE
	self.Exclude = Options.Exclude
	self.ResolveModel = Options.ResolveModel
	self.Budget = math.max(1, Options.BudgetPerUpdate or DEFAULT_BUDGET)

	self.Candidates = {}
	self.CandidateByModel = {}
	self.WorkingSet = {}
	self.WorkingList = {}
	self.ResultSet = {}
	self.ResultList = {}
	self.ScanIndex = 1
	self.VerifyIndex = 1
	self.Working = false
	self.Complete = false
	self.TargetDirty = true
	self.HasRect = false
	self.MinX = 0
	self.MaxX = 0
	self.MinY = 0
	self.MaxY = 0
	self.ScanMinX = 0
	self.ScanMaxX = 0
	self.ScanMinY = 0
	self.ScanMaxY = 0
	self.CamVersion = 0
	self.ScanCamVersion = 0
	self.ScanCamCF = nil
	self.LastCameraCF = nil
	self.LastFov = nil
	self.LastViewport = nil
	self.InitialSelection = {}
	self.Mode = "Replace"
	self.Destroyed = false
	self.Connections = {}

	for _, child in ipairs(self.Container:GetChildren()) do
		if child:IsA("Model") then
			self:addCandidate(child)
		end
	end
	self:connectContainer()
	return self
end

function BoxSelector.setRect(self, P1, P2)
	local rectMinX = math.min(P1.X, P2.X)
	local rectMaxX = math.max(P1.X, P2.X)
	local rectMinY = math.min(P1.Y, P2.Y)
	local rectMaxY = math.max(P1.Y, P2.Y)
	if self.HasRect
		and rectMinX == self.MinX and rectMaxX == self.MaxX
		and rectMinY == self.MinY and rectMaxY == self.MaxY
	then
		return
	end
	self.HasRect = true
	self.MinX, self.MaxX, self.MinY, self.MaxY = rectMinX, rectMaxX, rectMinY, rectMaxY
	self.TargetDirty = true
	self.Complete = false
end

function BoxSelector.syncCamera(self)
	local Camera = self.Camera
	local camCF = Camera.CFrame
	local fov = Camera.FieldOfView
	local viewport = Camera.ViewportSize
	if camCF ~= self.LastCameraCF or fov ~= self.LastFov or viewport ~= self.LastViewport then
		self.LastCameraCF, self.LastFov, self.LastViewport = camCF, fov, viewport
		self.CamVersion += 1
		self.TargetDirty = true
		self.Complete = false
	end
end

function BoxSelector.addCandidate(self, Model)
	if self.Destroyed or self.CandidateByModel[Model] then return end
	if not Model:IsA("Model") or Model.Parent ~= self.Container then return end
	if self.Exclude and self.Exclude(Model) then return end

	local cf, size = getBox(Model)
	local entry = {
		Model = Model,
		CFrame = cf,
		Size = size,
		HasBox = cf ~= nil,
		Pivot = Model:GetPivot(),
		Visible = false,
		Version = -1,
		NeedsBoxUpdate = false,
		Index = #self.Candidates + 1,
	}
	self.Candidates[entry.Index] = entry
	self.CandidateByModel[Model] = entry
	self.TargetDirty = true
	self.Complete = false
end

function BoxSelector.removeCandidate(self, entry)
	local index = entry.Index
	if not index then return end
	local list = self.Candidates
	local last = list[#list]
	list[index] = last
	last.Index = index
	list[#list] = nil
	self.CandidateByModel[entry.Model] = nil
	entry.Index = nil

	removeFromSetList(self.WorkingSet, self.WorkingList, entry.Model)
	removeFromSetList(self.ResultSet, self.ResultList, entry.Model)
	self.TargetDirty = true
	self.Complete = false
end

function BoxSelector.resolveModel(self, Part)
	if self.ResolveModel then
		local Model = self.ResolveModel(Part)
		if typeof(Model) == "Instance" then return Model end
		return nil
	end
	local node = Part
	while node and node.Parent ~= self.Container do
		node = node.Parent
	end
	if node and node:IsA("Model") then return node end
	return nil
end

function BoxSelector.invalidateModelOfPart(self, Part)
	local Model = self:resolveModel(Part)
	local entry = Model and self.CandidateByModel[Model]
	if not entry then return end
	entry.NeedsBoxUpdate = true
	entry.Version = -1
	self.TargetDirty = true
	self.Complete = false
end

function BoxSelector.connectContainer(self)
	local Container = self.Container
	self.Connections[#self.Connections + 1] = Container.ChildAdded:Connect(function(child)
		if self.Destroyed then return end
		if child:IsA("Model") then self:addCandidate(child) end
	end)
	self.Connections[#self.Connections + 1] = Container.ChildRemoved:Connect(function(child)
		if self.Destroyed then return end
		local entry = self.CandidateByModel[child]
		if entry then self:removeCandidate(entry) end
	end)
	self.Connections[#self.Connections + 1] = Container.DescendantAdded:Connect(function(descendant)
		if self.Destroyed or not descendant:IsA("BasePart") then return end
		self:invalidateModelOfPart(descendant)
	end)
	self.Connections[#self.Connections + 1] = Container.DescendantRemoving:Connect(function(descendant)
		if self.Destroyed or not descendant:IsA("BasePart") then return end
		self:invalidateModelOfPart(descendant)
	end)
end

local function projectEntry(self, entry)
	if entry.Version == self.ScanCamVersion then return end
	entry.Version = self.ScanCamVersion
	local camCF = self.ScanCamCF
	if not entry.HasBox or not camCF then
		entry.Visible = false
		return
	end
	if distanceToBox(camCF.Position, entry.CFrame, entry.Size) > self.MaxDistance then
		entry.Visible = false
		return
	end
	local minX, minY, maxX, maxY = computeScreenBounds(self.Camera, camCF, entry.CFrame, entry.Size)
	if not minX then
		entry.Visible = false
		return
	end
	entry.Visible = true
	entry.MinX = minX
	entry.MinY = minY
	entry.MaxX = maxX
	entry.MaxY = maxY
end

function BoxSelector.beginScan(self)
	table.clear(self.WorkingSet)
	table.clear(self.WorkingList)
	self.ScanIndex = 1
	self.ScanCamVersion = self.CamVersion
	self.ScanCamCF = self.LastCameraCF
	self.ScanMinX, self.ScanMaxX = self.MinX, self.MaxX
	self.ScanMinY, self.ScanMaxY = self.MinY, self.MaxY
	self.TargetDirty = false
	self.Working = true
	self.Complete = false
end

-- Avanza el escaneo actual hasta Budget candidatos; no reinicia por cambios de objetivo.
function BoxSelector.processScan(self, Budget)
	local processed = 0
	local list = self.Candidates
	while self.ScanIndex <= #list and processed < Budget do
		local entry = list[self.ScanIndex]
		processed += 1

		if entry.Model.Parent ~= self.Container then
			self:removeCandidate(entry)
		else
			local pivotChanged = entry.Pivot ~= entry.Model:GetPivot()
			if entry.NeedsBoxUpdate or pivotChanged then
				revalidateEntry(entry)
			end
			if pivotChanged then
				return false, true, processed
			end

			projectEntry(self, entry)
			if entry.Visible
				and entry.MaxX >= self.ScanMinX and entry.MinX <= self.ScanMaxX
				and entry.MaxY >= self.ScanMinY and entry.MinY <= self.ScanMaxY
				and not self.WorkingSet[entry.Model]
			then
				self.WorkingSet[entry.Model] = true
				self.WorkingList[#self.WorkingList + 1] = entry.Model
			end
			self.ScanIndex += 1
		end
	end
	return self.ScanIndex > #self.Candidates, false, processed
end

function BoxSelector.publishScan(self)
	table.clear(self.ResultSet)
	table.clear(self.ResultList)
	for _, Model in ipairs(self.WorkingList) do
		self.ResultSet[Model] = true
		self.ResultList[#self.ResultList + 1] = Model
	end
end

-- Reevalua cajas/pivotes en ronda acotada (detecta Size cambiado sin cambiar pivote).
function BoxSelector.verifyEntries(self, Budget)
	local checked = 0
	local changed = false
	while checked < Budget and #self.Candidates > 0 do
		if self.VerifyIndex > #self.Candidates then self.VerifyIndex = 1 end
		local entry = self.Candidates[self.VerifyIndex]
		if not entry then break end
		checked += 1
		if entry.Model.Parent ~= self.Container then
			self:removeCandidate(entry)
			changed = true
		elseif entry.NeedsBoxUpdate or revalidateEntry(entry) then
			changed = true
		end
		self.VerifyIndex += 1
	end
	if changed then
		self.TargetDirty = true
		self.Complete = false
	end
	return changed
end

function BoxSelector.Begin(self, InitialSelection, Mode)
	if self.Destroyed then return end
	self.InitialSelection = {}
	if type(InitialSelection) == "table" then
		for i, Model in ipairs(InitialSelection) do
			self.InitialSelection[i] = Model
		end
	end
	self.Mode = VALID_MODES[Mode] and Mode or "Replace"
	self.HasRect = false
	self.VerifyIndex = 1
	self.Working = false
	self.Complete = false
	self.TargetDirty = true
	table.clear(self.WorkingSet)
	table.clear(self.WorkingList)
	table.clear(self.ResultSet)
	table.clear(self.ResultList)
end

function BoxSelector.SetMode(self, Mode)
	if self.Destroyed then return end
	if not VALID_MODES[Mode] then return end
	self.Mode = Mode
end

function BoxSelector.GetSelection(self, BoxModels)
	return BoxSelector.BuildSelection(BoxModels or self.ResultList, self.InitialSelection, self.Mode)
end

function BoxSelector.Destroy(self)
	if self.Destroyed then return end
	self.Destroyed = true
	for _, conn in ipairs(self.Connections) do conn:Disconnect() end
	table.clear(self.Connections)
	table.clear(self.Candidates)
	table.clear(self.CandidateByModel)
	table.clear(self.WorkingSet)
	table.clear(self.WorkingList)
	table.clear(self.ResultSet)
	table.clear(self.ResultList)
	self.InitialSelection = {}
end

function BoxSelector.Cancel(self)
	if self.Destroyed then return end
	self.Working = false
	self.Complete = false
	self.TargetDirty = false
	self.HasRect = false
	self.ScanIndex = 1
	self.VerifyIndex = 1
	table.clear(self.WorkingSet)
	table.clear(self.WorkingList)
	table.clear(self.ResultSet)
	table.clear(self.ResultList)
	self.InitialSelection = {}
end

function BoxSelector.Update(self, P1, P2)
	if self.Destroyed then return {}, true end
	self:setRect(P1, P2)
	self:syncCamera()

	local processed = 0
	if not self.Working and (self.TargetDirty or not self.Complete) then
		self:beginScan()
	end

	if self.Working then
		local finished, restart
		finished, restart, processed = self:processScan(self.Budget)
		if restart then
			self:beginScan()
		elseif finished then
			self.Working = false
			if self.TargetDirty then
				self.Complete = false
			else
				self:publishScan()
				self.Complete = true
			end
		end
	end

	if self.Complete and not self.Working and processed < self.Budget then
		self:verifyEntries(self.Budget - processed)
	end

	return self.ResultList, self.Complete
end

-- Completa el escaneo de forma sincrona para el rectangulo actual y devuelve la seleccion final.
function BoxSelector.Finish(self, P1, P2)
	if self.Destroyed then return {} end
	self:setRect(P1, P2)
	self:syncCamera()

	local index = 1
	while index <= #self.Candidates do
		local entry = self.Candidates[index]
		if entry.Model.Parent ~= self.Container then
			self:removeCandidate(entry)
		else
			revalidateEntry(entry)
			index += 1
		end
	end

	for _ = 1, 8 do
		self:beginScan()
		local finished, restart = self:processScan(math.huge)
		if finished and not restart and not self.TargetDirty then break end
	end
	self.Working = false
	self:publishScan()
	self.Complete = true
	self.TargetDirty = false
	return self.ResultList
end

return BoxSelector


end
packed__.modules[442] = function(...)
local script = packed__.instances[442]
-- Descripcion: Visuales de seleccion por delta: SelectionBox en pool + Highlight con limite.
-- Uso: SelectionVisuals.new(Opciones) -> Update(Added, Removed) / Clear() / Destroy();
-- SelectionVisuals.GetGroupBounds(Models) reutiliza ModelsInformation. Adornee + carpeta externa en
-- workspace (no se clona con los Models). Highlight se destruye al salir, no se desactiva.
-- SetStyle(caja?, highlight?) cambia aspecto; SetEnabled(false/true) oculta/restaura visuales.
-- Depende de ModelsInformation; integrable con Janitor: janitor:Add(visuals, "Destroy", nil, {Destruir=true}).
local SelectionVisuals = {}
SelectionVisuals.__index = SelectionVisuals

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ModelsInformation = require(packed__.instances[438])

local DEFAULT_SELECTION_BOX_STYLE = {
	Color = Color3.new(0, 0.6, 1),
	Transparency = 0,
	LineThickness = 0.01,
}
local DEFAULT_HIGHLIGHT_STYLE = {
	FillColor = Color3.new(0, 0.6, 1),
	FillTransparency = 0.9,
	OutlineColor = Color3.new(1, 1, 1),
	OutlineTransparency = 1,
}
local DEFAULT_HIGHLIGHT_LIMIT = 64
local MAX_HIGHLIGHT_LIMIT = 128
local FOLDER_NAME = "SelectionVisuals"

local function isValidTarget(Target)
	if typeof(Target) ~= "Instance" then return false end
	return Target:IsA("Model") or Target:IsA("BasePart")
end

local function mergeStyle(Defaults, Provided)
	local Style = {}
	for Key, Value in pairs(Defaults) do Style[Key] = Value end
	if type(Provided) == "table" then
		for Key, Value in pairs(Provided) do
			if Style[Key] ~= nil then Style[Key] = Value end
		end
	end
	return Style
end

local function applySelectionBoxStyle(Box, Style)
	Box.Color3 = Style.Color
	Box.Transparency = Style.Transparency
	Box.LineThickness = Style.LineThickness
end

local function applyHighlightStyle(Highlight, Style)
	Highlight.FillColor = Style.FillColor
	Highlight.FillTransparency = Style.FillTransparency
	Highlight.OutlineColor = Style.OutlineColor
	Highlight.OutlineTransparency = Style.OutlineTransparency
end

-- Caja que rodea a todos los Models/BaseParts dados (aprox. AABB en ejes mundo).
function SelectionVisuals.GetGroupBounds(Models)
	if type(Models) ~= "table" then return nil end
	local minPoint = Vector3.new(math.huge, math.huge, math.huge)
	local maxPoint = Vector3.new(-math.huge, -math.huge, -math.huge)
	local found = false
	for _, Model in ipairs(Models) do
		if typeof(Model) ~= "Instance" then continue end
		local center, extents
		if Model:IsA("Model") then
			local boxCF = Model:GetBoundingBox()
			center = boxCF.Position
			extents = ModelsInformation.GetExtentsInFrame(Model, nil)
		elseif Model:IsA("BasePart") then
			center = Model.Position
			local pCF = Model.CFrame
			local pSize = Model.Size
			local xAx, yAx, zAx = pCF.XVector, pCF.YVector, pCF.ZVector
			extents = Vector3.new(
				math.abs(xAx.X) * pSize.X + math.abs(yAx.X) * pSize.Y + math.abs(zAx.X) * pSize.Z,
				math.abs(xAx.Y) * pSize.X + math.abs(yAx.Y) * pSize.Y + math.abs(zAx.Y) * pSize.Z,
				math.abs(xAx.Z) * pSize.X + math.abs(yAx.Z) * pSize.Y + math.abs(zAx.Z) * pSize.Z
			)
		else
			continue
		end
		if extents.X <= 0 and extents.Y <= 0 and extents.Z <= 0 then continue end
		local half = extents * 0.5
		minPoint = minPoint:Min(center - half)
		maxPoint = maxPoint:Max(center + half)
		found = true
	end
	if not found then return nil end
	return {
		CenterPosition = (minPoint + maxPoint) * 0.5,
		TotalSize = maxPoint - minPoint,
	}
end

function SelectionVisuals.new(Options)
	Options = Options or {}
	local self = setmetatable({}, SelectionVisuals)

	local Folder = Instance.new("Folder")
	Folder.Name = FOLDER_NAME
	Folder.Parent = workspace
	self.Folder = Folder

	self.SelectionBoxStyle = mergeStyle(DEFAULT_SELECTION_BOX_STYLE, Options.SelectionBox)
	self.HighlightStyle = mergeStyle(DEFAULT_HIGHLIGHT_STYLE, Options.Highlight)
	self.HighlightLimit = math.clamp(math.floor(Options.HighlightLimit or DEFAULT_HIGHLIGHT_LIMIT), 0, MAX_HIGHLIGHT_LIMIT)

	self.BoxByModel = {}
	self.BoxPool = {}
	self.HighlightByModel = {}
	self.HighlightCount = 0
	self.Selected = {}
	self.ModelConns = {}
	self.PendingHighlight = {}
	self.Enabled = true
	self.Destroyed = false

	return self
end

function SelectionVisuals.acquireBox(self)
	local Box = table.remove(self.BoxPool)
	if Box then return Box end
	Box = Instance.new("SelectionBox")
	Box.Name = "SelectionBox"
	applySelectionBoxStyle(Box, self.SelectionBoxStyle)
	return Box
end

function SelectionVisuals.releaseBox(self, Box)
	Box.Adornee = nil
	Box.Parent = nil
	self.BoxPool[#self.BoxPool + 1] = Box
end

function SelectionVisuals.createHighlight(self, Model)
	local Highlight = Instance.new("Highlight")
	Highlight.Name = "SelectionHighlight"
	applyHighlightStyle(Highlight, self.HighlightStyle)
	Highlight.Adornee = Model
	Highlight.Parent = self.Folder
	self.HighlightByModel[Model] = Highlight
	self.HighlightCount += 1
end

function SelectionVisuals.requestHighlight(self, Model)
	if not self.Enabled or self.HighlightLimit <= 0 then return end
	if self.HighlightCount < self.HighlightLimit then
		self:createHighlight(Model)
		return
	end
	self.PendingHighlight[Model] = true
end

function SelectionVisuals.promoteHighlights(self)
	if not self.Enabled or self.HighlightLimit <= 0 then
		table.clear(self.PendingHighlight)
		return
	end
	for Model in pairs(self.PendingHighlight) do
		if self.HighlightCount >= self.HighlightLimit then break end
		self.PendingHighlight[Model] = nil
		if self.Selected[Model] and not self.HighlightByModel[Model] and Model.Parent ~= nil then
			self:createHighlight(Model)
		end
	end
end

function SelectionVisuals.attachVisual(self, Model)
	if not isValidTarget(Model) or not Model.Parent then return end
	local Box = self:acquireBox()
	applySelectionBoxStyle(Box, self.SelectionBoxStyle)
	Box.Adornee = Model
	Box.Parent = self.Folder
	self.BoxByModel[Model] = Box
	self:requestHighlight(Model)
end

function SelectionVisuals.addModel(self, Model)
	if self.Destroyed or self.Selected[Model] then return end
	if not isValidTarget(Model) or not Model.Parent then return end
	self.Selected[Model] = true
	self.ModelConns[Model] = Model.Destroying:Once(function()
		self.ModelConns[Model] = nil
		self:removeModel(Model)
	end)
	if self.Enabled then
		self:attachVisual(Model)
	end
end

function SelectionVisuals.removeModel(self, Model)
	local Box = self.BoxByModel[Model]
	if Box then
		self.BoxByModel[Model] = nil
		self:releaseBox(Box)
	end
	local conn = self.ModelConns[Model]
	if conn then
		self.ModelConns[Model] = nil
		conn:Disconnect()
	end
	self.Selected[Model] = nil
	self.PendingHighlight[Model] = nil
	local Highlight = self.HighlightByModel[Model]
	if Highlight then
		self.HighlightByModel[Model] = nil
		self.HighlightCount -= 1
		Highlight:Destroy()
		self:promoteHighlights()
	end
end

-- Aplica un delta de seleccion: quita Removed y agrega Added sin recorrer el resto.
function SelectionVisuals.Update(self, Added, Removed)
	if self.Destroyed then return end
	if type(Removed) == "table" then
		for _, Model in ipairs(Removed) do self:removeModel(Model) end
	end
	if type(Added) == "table" then
		for _, Model in ipairs(Added) do self:addModel(Model) end
	end
end

-- Cambia color/transparencia de los visuales activos y de los futuros.
function SelectionVisuals.SetStyle(self, SelectionBoxStyle, HighlightStyle)
	if self.Destroyed then return end
	self.SelectionBoxStyle = mergeStyle(self.SelectionBoxStyle, SelectionBoxStyle)
	self.HighlightStyle = mergeStyle(self.HighlightStyle, HighlightStyle)
	for _, Box in pairs(self.BoxByModel) do
		applySelectionBoxStyle(Box, self.SelectionBoxStyle)
	end
	for _, Highlight in pairs(self.HighlightByModel) do
		applyHighlightStyle(Highlight, self.HighlightStyle)
	end
end

-- Oculta o restaura visuales sin perder la seleccion rastreada.
function SelectionVisuals.SetEnabled(self, Enabled)
	if self.Destroyed then return end
	Enabled = Enabled and true or false
	if self.Enabled == Enabled then return end
	self.Enabled = Enabled
	if not Enabled then
		for Model, Box in pairs(self.BoxByModel) do
			self:releaseBox(Box)
			self.BoxByModel[Model] = nil
		end
		for Model, Highlight in pairs(self.HighlightByModel) do
			Highlight:Destroy()
			self.HighlightByModel[Model] = nil
		end
		self.HighlightCount = 0
		table.clear(self.PendingHighlight)
		return
	end
	for Model in pairs(self.Selected) do
		if not self.BoxByModel[Model] then
			self:attachVisual(Model)
		end
	end
end

function SelectionVisuals.Clear(self)
	if self.Destroyed then return end
	for Model, Box in pairs(self.BoxByModel) do
		self:releaseBox(Box)
		self.BoxByModel[Model] = nil
	end
	for Model, Highlight in pairs(self.HighlightByModel) do
		Highlight:Destroy()
		self.HighlightByModel[Model] = nil
	end
	self.HighlightCount = 0
	for Model, conn in pairs(self.ModelConns) do
		conn:Disconnect()
		self.ModelConns[Model] = nil
	end
	table.clear(self.Selected)
	table.clear(self.PendingHighlight)
end

function SelectionVisuals.Destroy(self)
	if self.Destroyed then return end
	self:Clear()
	self.Destroyed = true
	for _, Box in ipairs(self.BoxPool) do Box:Destroy() end
	table.clear(self.BoxPool)
	if self.Folder then
		self.Folder:Destroy()
		self.Folder = nil
	end
end

return SelectionVisuals


end
packed__.modules[443] = function(...)
local script = packed__.instances[443]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataSaver = require(packed__.instances[435])
local TableModule = require(packed__.instances[552])
local Janitor = require(packed__.instances[445])
local UIFuncs = require(packed__.instances[448])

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

local AllDataShared = require(packed__.instances[437])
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
packed__.modules[444] = function(...)
local script = packed__.instances[444]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local pressKey = require(packed__.instances[553])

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
packed__.modules[445] = function(...)
local script = packed__.instances[445]
local module = {}
local JanitorObj = {}

local JanitorsOfInstances = {}

local RunService = game:GetService("RunService")

local table_clear = table.clear
local insert = table.insert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UniqueIdCreator = require(packed__.instances[554])
local TableModule = require(packed__.instances[552])

local WaitPerWorking = require(packed__.instances[549])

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
packed__.modules[446] = function(...)
local script = packed__.instances[446]

	--[=[
    Pool System — Object Array Pooling
    Optimizado para minificar garbage collection y maximizar reutilización de memoria.
]=]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AllDataShared = require(packed__.instances[437])
local globalJanitor = AllDataShared.GlobalJanitor
local DebugModule = require(packed__.instances[555])
local Janitor = require(packed__.instances[445])

local Pool = {}
local PoolObject = {}
local Actualpool = 0

-- ═══════════════════════════════════════════════════════════
-- VALIDACIÓN INTERNA (sin crear strings de error innecesarios)
-- ═══════════════════════════════════════════════════════════
local ERR_TABLE_SIZE = "TableSize is not a number"
local ERR_INDEX_STR = "Index is not a string"
local ERR_ARRAY_TBL = "Array is not a table"

-- ═══════════════════════════════════════════════════════════
-- GetArray — Obtiene o crea un array del pool.
-- OPTIMIZACIÓN: Solo llama table.clear si el array era
-- reutilizado (ya existía), NO si fue recién creado.
-- ═══════════════════════════════════════════════════════════
function PoolObject.GetArray(self: PoolObject, Index: string?, TableSize: number?, DefaultObject: any,InstruccionID:string?): {any}
	if self.PoolJanitor:IsDestroyed() then return end
	local size: number = TableSize or 1
	assert(typeof(size) == "number", ERR_TABLE_SIZE)

	local NewArray: {any}

	if Index then
		assert(typeof(Index) == "string", ERR_INDEX_STR)
		local Arrays = self.ArraysWithIndex
		NewArray = Arrays[Index]
		if not NewArray then
			-- Crear nuevo — NO necesita clear
			NewArray = table.create(size, DefaultObject)
			Arrays[Index] = NewArray
			DebugModule.AdvancedDebugPrint(self.DebugState,
				"GetArray-Pooling",
				"NUEVO con index: " .. Index,
				"ID: " .. self.ID,
				"Ins: " .. (InstruccionID or "No ins")
			)
		else
			-- Reutilizado — limpiar contenido previo
			table.clear(NewArray)
			for i = 1,size do
				NewArray[i] = DefaultObject
			end
			DebugModule.AdvancedDebugPrint(self.DebugState,
				"GetArray-Pooling",
				"REUTILIZADO con index: " .. Index,
				"ID: " .. self.ID,
				"Ins: " .. (InstruccionID or "No ins")
			)
		end
	else
		self.ActualArray += 1
		local idx: number = self.ActualArray
		local Arrays = self.Arrays
		NewArray = Arrays[idx]
		if not NewArray then
			-- Crear nuevo
			NewArray = table.create(size, DefaultObject)
			Arrays[idx] = NewArray
			DebugModule.AdvancedDebugPrint(self.DebugState,
				"GetArray-Pooling",
				"NUEVO sin index: " .. idx,
				"ID: " .. self.ID,
				"Ins: " .. (InstruccionID or "No ins")
			)
		else
			-- Reutilizado
			table.clear(NewArray)
			for i = 1,size do
				NewArray[i] = DefaultObject
			end
			DebugModule.AdvancedDebugPrint(self.DebugState,
				"GetArray-Pooling",
				"REUTILIZADO sin index: " .. idx,
				"ID: " .. self.ID,
				"Ins: " .. (InstruccionID or "No ins")
			)
		end
	end

	-- OPTIMIZACIÓN: Solo hacer clear si se reutilizó
	-- (Ya se hizo arriba condicionalmente, eliminamos el clear incondicional original)

	return NewArray :: {}
end

-- ═══════════════════════════════════════════════════════════
-- AddArray — Registra un array al pool.
-- OPTIMIZACIÓN: Sin Index, simplemente append al final.
-- Ya no hace shifting de elementos existentes (era O(n)).
-- ═══════════════════════════════════════════════════════════
function PoolObject.AddArray(self: PoolObject, Array: {}, Index: string?,InstruccionID:string?): ({}, number | string)
	if self.PoolJanitor:IsDestroyed() then return end
	assert(typeof(Array) == "table", ERR_ARRAY_TBL)

	if Index then
		assert(typeof(Index) == "string", ERR_INDEX_STR)

		local Arrays = self.ArraysWithIndex
		local existing = Arrays[Index]
		if existing then
			table.clear(existing)
			DebugModule.AdvancedDebugPrint(self.DebugState,
				"AddArray-Pooling",
				"REEMPLAZADO index: " .. Index,
				"ID: " .. self.ID,
				"Ins: " .. (InstruccionID or "No ins")
			)
		else
			DebugModule.AdvancedDebugPrint(self.DebugState,
				"AddArray-Pooling",
				"NUEVO index: " .. Index,
				"ID: " .. self.ID,
				"Ins: " .. (InstruccionID or "No ins")
			)
		end
		Arrays[Index] = Array
		return Array, Index
	end

	-- Sin índice: append directo, O(1) — sin shifting
	self.ActualArray += 1
	local idx: number = self.ActualArray
	local Result = self.Arrays[idx]
	if Result then
		self.Arrays[#self.Arrays+1] = Result
	end
	self.Arrays[idx] = Array

	DebugModule.AdvancedDebugPrint(self.DebugState,
		"AddArray-Pooling",
		"APPEND sin index: " .. idx,
		"ID: " .. self.ID,
		"Ins: " .. (InstruccionID or "No ins")
	)
	return Array, idx
end

-- ═══════════════════════════════════════════════════════════
-- RemoveArray — Remueve un array por su index con nombre.
-- ═══════════════════════════════════════════════════════════
function PoolObject.RemoveArray(self: PoolObject, Index: string,InstruccionID:string?)
	if self.PoolJanitor:IsDestroyed() then return end
	assert(typeof(Index) == "string", ERR_INDEX_STR)

	local element = self.ArraysWithIndex[Index]
	if element then
		table.clear(element)
		DebugModule.AdvancedDebugPrint(self.DebugState,
			"RemoveArray-Pooling",
			"LIMPIADO y removido index: " .. Index,
			"ID: " .. self.ID,
			"Ins: " .. (InstruccionID or "No ins")
		)
		self.ArraysWithIndex[Index] = nil
	else
		DebugModule.AdvancedDebugPrint(self.DebugState,
			"RemoveArray-Pooling",
			"Index no encontrado: " .. Index,
			"ID: " .. self.ID,
			"Ins: " .. (InstruccionID or "No ins")
		)
	end
end

-- ═══════════════════════════════════════════════════════════
-- Clean — Limpia todos los arrays internamente sin destruir
-- la estructura del pool.
-- OPTIMIZACIÓN: Usa el operador continue de Luau y limpia
-- las tablas contenedoras también.
-- ═══════════════════════════════════════════════════════════
function PoolObject.Clean(self: PoolObject,InstruccionID:string?)
	if self.PoolJanitor:IsDestroyed() then return end
	self.ActualArray = 0
	DebugModule.AdvancedDebugPrint(self.DebugState,
		"Clean-Pooling",
		"Limpiado",
		"ID: " .. self.ID,
		"Ins: " .. (InstruccionID or "No ins")
	)
end

-- ═══════════════════════════════════════════════════════════
-- Destroy — Destruye el pool completamente.
-- OPTIMIZACIÓN: Anula el metatable para evitar uso posterior
-- y liberar referencias.
-- ═══════════════════════════════════════════════════════════
function PoolObject.Destroy(self: PoolObject,InstruccionID:string?)
	if self.PoolJanitor:IsDestroyed() then return end
	self.PoolJanitor:Destroy()
	
	DebugModule.AdvancedDebugPrint(self.DebugState,
		"PoolObject-Pooling.Destroy",
		"Pool destruido",
		"ID " .. self.ID,
		"Ins: " .. (InstruccionID or "No ins")
	)
end

function PoolObject.SetDebugMode(self: PoolObject,State:boolean)
	if self.PoolJanitor:IsDestroyed() then return end
	self.DebugState = State
end

-- ═══════════════════════════════════════════════════════════
-- Constructor
-- ═══════════════════════════════════════════════════════════
function Pool.new(ArraysNumber: number?,PoolName:string?): PoolObject
	Actualpool+= 1
	local n: number = ArraysNumber or 0
	local PoolJanitor = Janitor.new()
	
	local self = setmetatable({
		Arrays = table.create(n),
		ArraysWithIndex = {},
		ActualArray = 0,
		ID = PoolName or Actualpool,
		DebugState = DebugModule.DebugState,
		PoolJanitor = PoolJanitor
	}, { __index = PoolObject })
	
	globalJanitor:AddJanitor(PoolJanitor,nil,{Destruir = true,DestruirTarget = true})
	
	PoolJanitor:AddTask(function()
		for i, child in pairs(self.Arrays) do
			table.clear(child)
		end
		table.clear(self.Arrays)
		self.Arrays = nil

		for i, child in pairs(self.ArraysWithIndex) do
			table.clear(child)
		end
		table.clear(self.ArraysWithIndex)
		self.ArraysWithIndex = nil
		self.ActualArray = nil
		self.ID = nil
		self.DebugState = nil
		self.PoolJanitor = nil
	end,nil,{Destruir = true})
	
	DebugModule.AdvancedDebugPrint(DebugModule.DebugState,
		"Pool.new",
		"Pool creado con capacidad: " .. n,
		"ID: " .. self.ID,
		"Pools creados: " .. Actualpool
	)
	return self :: PoolObject
end

-- ═══════════════════════════════════════════════════════════
-- Types
-- OPTIMIZACIÓN: Types correctos que reflejan la estructura real
-- en vez de typeof() circular.
-- ═══════════════════════════════════════════════════════════
type PoolObject = typeof(PoolObject) & {
	PoolJanitor: Janitor.JanitorObj
}
type Pool = typeof(Pool) & {
}

return Pool :: Pool

end
packed__.modules[447] = function(...)
local script = packed__.instances[447]
-- Descripcion: Presupuesto de tiempo por frame compartido entre tareas cooperativas.
-- Uso: local B = FrameBudget.new(20); en bucles largos: B:Step(); SetPercent(n), GetPercent().
-- El limite es comun: se suma el trabajo consumido en el frame y se cede al superar el
-- presupuesto; al reanudar se reparte un turno justo entre las tareas que cedieron.
-- El tiempo dormido en remotes no cuenta. Depende de WaitPerWorking (un objeto por hilo,
-- para no compartir su flag Waiting) y de RunService.Heartbeat. Efectos: abre una conexion
-- Heartbeat que Destroy cierra; Step cede el hilo con Heartbeat cuando se agota el tiempo.
local RunService = game:GetService("RunService")
local WaitPerWorking = require(packed__.instances[549])

local FrameBudget = {}
FrameBudget.__index = FrameBudget

local DEFAULT_PERCENT = 20
local MAX_PERCENT = 100
local DEFAULT_FRAME_TIME = 1 / 60
local MIN_FRAME_TIME = 1 / 120
local MAX_FRAME_TIME = 1 / 15
local FRAME_TIME_SMOOTHING = 0.1

local function clampFrameTime(dt)
	if dt ~= dt then
		return DEFAULT_FRAME_TIME
	end
	return math.clamp(dt, MIN_FRAME_TIME, MAX_FRAME_TIME)
end

function FrameBudget.new(Percent)
	local self = setmetatable({}, FrameBudget)
	self.Destroyed = false
	self.Percent = DEFAULT_PERCENT
	self.SmoothedFrame = DEFAULT_FRAME_TIME
	self.Budget = DEFAULT_FRAME_TIME * DEFAULT_PERCENT / 100
	self.FrameIndex = 0
	self.FrameUsed = 0
	self.Turn = nil
	self.LastFrameClock = os.clock()
	self.States = setmetatable({}, { __mode = "k" })
	self.Parked = {}
	if Percent ~= nil then
		self:SetPercent(Percent)
	end
	self.Connection = RunService.Heartbeat:Connect(function()
		self:onHeartbeat()
	end)
	return self
end

function FrameBudget:SetPercent(Percent)
	assert(
		type(Percent) == "number" and Percent == Percent and Percent > 0,
		"FrameBudget:SetPercent espera un numero mayor que 0"
	)
	self.Percent = math.min(Percent, MAX_PERCENT)
	self.Budget = self.SmoothedFrame * (self.Percent / 100)
end

function FrameBudget:GetPercent()
	return self.Percent
end

function FrameBudget:GetBudget()
	return self.Budget
end

-- Cada frame abre ventana nueva, limpia tareas aparcadas abandonadas y fija un turno justo.
function FrameBudget:onHeartbeat()
	local Now = os.clock()
	local dt = clampFrameTime(Now - self.LastFrameClock)
	self.LastFrameClock = Now
	self.SmoothedFrame += (dt - self.SmoothedFrame) * FRAME_TIME_SMOOTHING
	self.Budget = self.SmoothedFrame * (self.Percent / 100)
	self.FrameIndex += 1
	self.FrameUsed = 0
	local Count = 0
	for State in pairs(self.Parked) do
		if coroutine.status(State.Thread) == "dead" then
			self.Parked[State] = nil
		else
			Count += 1
		end
	end
	if Count > 0 then
		self.Turn = self.Budget / Count
	else
		self.Turn = nil
	end
end

function FrameBudget:getState()
	local Thread = coroutine.running()
	local State = self.States[Thread]
	if State then
		return State
	end
	local Now = os.clock()
	State = {
		Thread = Thread,
		Waiter = WaitPerWorking.new(self.Budget),
		Frame = -1,
		Mark = Now,
		Used = 0,
	}
	self.States[Thread] = State
	return State
end

-- Cede un frame con el WaitPerWorking propio del hilo; la espera no cuenta como trabajo.
function FrameBudget:waitNextFrame(State)
	local ParkedFrame = self.FrameIndex
	self.Parked[State] = true
	State.Waiter:WaitFrame()
	self.Parked[State] = nil
	if self.FrameIndex == ParkedFrame then
		-- El Heartbeat aun no abrio la ventana: abrirla aqui para no bloquear la tarea.
		self.FrameIndex += 1
		self.FrameUsed = 0
	end
	local Now = os.clock()
	State.Frame = self.FrameIndex
	State.Mark = Now
	State.Used = 0
end

function FrameBudget:Step()
	if self.Destroyed then
		return
	end
	local State = self:getState()
	local Now = os.clock()
	if State.Frame ~= self.FrameIndex then
		-- Primera llamada del frame (o tras dormir en un remote): el tiempo dormido no cuenta.
		State.Frame = self.FrameIndex
		State.Mark = Now
		State.Used = 0
		return
	end
	local Elapsed = Now - State.Mark
	State.Mark = Now
	if Elapsed < 0 then
		Elapsed = 0
	end
	self.FrameUsed += Elapsed
	State.Used += Elapsed
	local OverCommon = self.FrameUsed >= self.Budget
	local OverTurn = self.Turn ~= nil and State.Used >= self.Turn
	if not OverCommon and not OverTurn then
		return
	end
	self:waitNextFrame(State)
end

function FrameBudget:Destroy()
	if self.Destroyed then
		return
	end
	self.Destroyed = true
	if self.Connection then
		self.Connection:Disconnect()
		self.Connection = nil
	end
	table.clear(self.Parked)
	table.clear(self.States)
end

return FrameBudget

end
packed__.modules[448] = function(...)
local script = packed__.instances[448]

local module = {}

local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[445])
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local UniqueIDCreator = require(packed__.instances[554])
local Bindables = require(packed__.instances[556])
local DataSaver = require(packed__.instances[435])
local CustomConsoleFuncs = require(packed__.instances[571])
local UniqueIdCreator = require(packed__.instances[554])

local AllDataShared = require(packed__.instances[437])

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
packed__.modules[453] = function(...)
local script = packed__.instances[453]

local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AllDataShared = require(packed__.instances[437])
local Janitor = require(packed__.instances[445])
local Bindables = require(packed__.instances[556])
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local UIFuncs = require(packed__.instances[448])
local GuiService = game:GetService("GuiService")
local GroupService = game:GetService("GroupService")

local UniqueIdCreator = require(packed__.instances[554])

local GlobalJanitor = AllDataShared.GlobalJanitor
local PlayerGui = AllDataShared.PlayerGui
local Player = AllDataShared.Player

--Player list by loxirr1
local module = {}
local PlayersData = {}
module.GetIconsEvent = Bindables.GetBindableEvent()
local PlayerListJanitor = Janitor.new()
local Developers = {}
local ButtonsFunctions = {}
local friendedEvent = StarterGui:GetCore("PlayerFriendedEvent") :: BindableEvent
local unfriendedEvent = StarterGui:GetCore("PlayerUnfriendedEvent") :: BindableEvent

local ScreenGui = script.PlayerList
local PlayerList = ScreenGui.PlayerList:: ScrollingFrame
ScreenGui.Enabled = false

ScreenGui.Parent = PlayerGui

local function GetExampleElement(Element:GuiObject)
	Element.Parent = nil
	Element.Visible = true
	PlayerListJanitor:AddInstance(Element,nil,{Destruir = true})
	return Element
end

local TeamExample = GetExampleElement(PlayerList.TeamExample) :: Frame
local TeamName = TeamExample.TeamName :: ImageButton
local PlayersContainer = TeamExample.Players :: Frame
local PlayerExample = GetExampleElement(PlayersContainer.PlayerExample) :: ImageButton
local ExampleIcon = GetExampleElement(PlayerExample.Principal.PlayerInformation.Icons.IconExample) :: ImageLabel

local PlayerMenu = ScreenGui.PlayerMenu :: ScrollingFrame
PlayerMenu.Visible = false

local ExampleButton = GetExampleElement(PlayerMenu.ButtonExample)
local ToggleExample = GetExampleElement(PlayerMenu.ToggleExample)
local SeparatorExample = GetExampleElement(PlayerMenu.SeparatorExample)

--obtener la player data del jugador argumentado
local function GetPlayerData(Player:Player)
	local UserId = tostring(Player.UserId)
	local PlayerData = PlayersData[UserId]
	if not PlayerData then
		PlayerData = {}
		PlayersData[UserId] = PlayerData
	end
	return PlayerData
end

--Obtiene el janitor del jugador, si no existe lo crea
local function GetPlayerJanitor(Player:Player)
	local PlayerData = GetPlayerData(Player)
	local PlayerJanitor = PlayerData.PlayerJanitor
	if not PlayerJanitor then
		local PlayerJanitor = Janitor.new()

		---

		--Sincronizar con otro janitor
		GlobalJanitor:AddJanitor(PlayerJanitor,nil,{Destruir = true, DestruirTarget = true})

		---
		PlayerData.PlayerJanitor = PlayerJanitor
	end
	return PlayerJanitor
end

local function RemovePlayerData(Player:Player)
	local UserId = tostring(Player.UserId)
	local PlayerData = PlayersData[UserId]
	if PlayerData then
		table.clear(PlayerData)
		PlayersData[UserId] = nil
	end
end

--obtener la imagen del icono de la player argumentada
local function GetPlayerIcon(Player:Player)
	local PlayerData = GetPlayerData(Player)
	local Icon = PlayerData.Icon
	if not Icon then
		local ready = false
		Icon,ready = Players:GetUserThumbnailAsync(
			Player.UserId,
			Enum.ThumbnailType.HeadShot,
			Enum.ThumbnailSize.Size180x180
		)
		while not ready do
			task.wait()
		end
		PlayerData.Icon = Icon
	end
	return Icon
end

--Obtiene el team si existe
local function GetTeam(TeamName:string)
	return PlayerList:FindFirstChild(TeamName)
end

--obtener el team, si no existe, crearlo
local function CreateTeam(TeamName:string,TeamColor:Color3)
	local TeamUI = GetTeam(TeamName)
	if not TeamUI then
		TeamUI = TeamExample:Clone()
		TeamUI.Parent = PlayerList

		TeamUI.Name = TeamName
		local Button = TeamUI.TeamName

		Button.TeamIcon.BackgroundColor3 = TeamColor
		Button.TeamName.Text = TeamName

		local TeamJanitor = Janitor.new()
		PlayerListJanitor:AddJanitor(TeamJanitor,nil,{Destruir = true, DestruirTarget = true})
		
		---

		TeamJanitor:AddConnection(Button.MouseButton1Up:Connect(function()
			TeamUI.Players.Visible = not TeamUI.Players.Visible
		end),nil,{Destruir = true})

	end
	return TeamUI
end

--esta funcion buscara si el team indicado existe y lo borrara
local function RemoveTeam(TeamName:string)
	local TeamUI = GetTeam(TeamName)
	if TeamUI then	
		TeamUI:Destroy()
	end
end

--recorre todos los jugadores, detecta sus teams, y crea los teams en base a eso
local function GetActualTeams()
	local ActualPlayers = Players:GetPlayers()

	local Teams = {}
	for i, child in ipairs(ActualPlayers) do
		local team = child.Team
		local TeamName = team and tostring(team.Name) or "Neutral"
		local ColorTeam = team and child.TeamColor or Color3.new(1, 1, 1)
		table.insert(Teams,{TeamName,ColorTeam})
	end

	return Teams
end

local ButtonTempJanitor = Janitor.new()
GlobalJanitor:AddJanitor(ButtonTempJanitor,nil,{DestruirTarget = true,Destruir = true})
local function GetPlayerUI(TargetedPlayer:Player,NoUpdateTeams:boolean?)
	local PlayerData = GetPlayerData(TargetedPlayer)
	local PlayerJanitor = GetPlayerJanitor(TargetedPlayer)
	local UI = PlayerData.UI
	if not UI then
		UI = PlayerExample:Clone()
		PlayerData.UI = UI
		UI.Principal.PlayerIcon.Image = GetPlayerIcon(TargetedPlayer)

		local TempJanitor = Janitor.new()

		---

		PlayerListJanitor:AddJanitor(TempJanitor,nil,{
			DestruirTarget = true,
			Destruir = true
		})

		---

		local DisplayName = TargetedPlayer.DisplayName
		local Name = TargetedPlayer.Name
		if Name == DisplayName then
			UI.Principal.PlayerInformation.PlayerName.Text = DisplayName
		else
			local Textlabel = UI.Principal.PlayerInformation.PlayerName
			Textlabel.Text = DisplayName
			TempJanitor:AddConnection(Textlabel.MouseEnter:Connect(function()
				Textlabel.Text = "@" .. Name 
			end),nil,{Destruir = true})
			TempJanitor:AddConnection(Textlabel.MouseLeave:Connect(function()
				Textlabel.Text = DisplayName
			end),nil,{Destruir = true})
		end
		UI.Name = Name

		TempJanitor:AddConnection(UI.MouseButton1Up:Connect(function()
			local function CloseMenu()
				ButtonTempJanitor:Cleanup()
				PlayerMenu.Name = ""
				PlayerMenu.Visible = false
			end
			if PlayerMenu.Name == TargetedPlayer.Name then
				CloseMenu()
				return
			else
				ButtonTempJanitor:Cleanup()
				PlayerMenu.Name = TargetedPlayer.Name
				PlayerMenu.Visible = true

				PlayerMenu.Position = UDim2.fromOffset(
					UI.AbsolutePosition.X - PlayerMenu.AbsoluteSize.X - 20,
					UI.AbsolutePosition.Y
				)
				ButtonTempJanitor:AddConnection(UI.Changed:Connect(function(Pro)
					if Pro == "AbsolutePosition" then
						PlayerMenu.Position = UDim2.fromOffset(
							UI.AbsolutePosition.X - PlayerMenu.AbsoluteSize.X - 20,
							UI.AbsolutePosition.Y
						)
					end
				end),nil,{})

				local PlayerIsInMenu = true
				ButtonTempJanitor:AddConnection(PlayerMenu.MouseEnter:Connect(function()
					PlayerIsInMenu = true
				end),nil,{})
				ButtonTempJanitor:AddConnection(PlayerMenu.MouseLeave:Connect(function()
					PlayerIsInMenu = false
				end),nil,{})
				ButtonTempJanitor:AddConnection(UI.MouseEnter:Connect(function()
					PlayerIsInMenu = true
				end),nil,{})
				ButtonTempJanitor:AddConnection(UI.MouseLeave:Connect(function()
					PlayerIsInMenu = false
				end),nil,{})
				ButtonTempJanitor:AddConnection(UserInputService.InputBegan:Connect(function(imp)
					if PlayerIsInMenu then return end
					if imp.UserInputType == Enum.UserInputType.MouseButton1 or imp.UserInputType == Enum.UserInputType.Touch then
						CloseMenu()
					end
				end),nil,{})

				local FinalText
				local DisplayName = TargetedPlayer.DisplayName
				local Name = TargetedPlayer.Name
				if Name == DisplayName then
					FinalText = DisplayName
				else
					FinalText = DisplayName .. " (@" .. Name .. ")"
				end
				PlayerMenu.PlayerInformation.PlayerIcon.Image = GetPlayerIcon(TargetedPlayer)
				PlayerMenu.PlayerInformation.PlayerName.Text = FinalText

				for i, child in ipairs(ButtonsFunctions) do
					local SuccessFunction = child[1]
					local success,ExtraResult1,ExtraResult2
					if SuccessFunction then
						success,ExtraResult1,ExtraResult2 = SuccessFunction(TargetedPlayer)
						if not success then continue end
					end

					local Type = child[2]

					if Type == "Button" then
						local Name = child[3]
						local Icon = child[4]
						local Order = child[5]
						local func = child[6]

						local Clone = ExampleButton:Clone()
						Clone.Name = Name
						Clone.TextLabel.Text = Name
						if Icon then
							Clone.ImageLabel.Image = "rbxassetid://" .. Icon
						else
							Clone.ImageLabel.Visible = false
						end
						Clone.LayoutOrder = Order
						Clone.Parent = PlayerMenu
						ButtonTempJanitor:AddConnection(Clone.MouseButton1Up:Connect(function()
							func(TargetedPlayer)
						end),nil,{})
						ButtonTempJanitor:AddInstance(Clone,nil,{})
					elseif Type == "Toggle" then
						local Name = child[3]
						local Icon = child[4]
						local Order = child[5]
						local func = child[6]

						local actualState = ExtraResult1

						local Clone = ToggleExample:Clone()
						Clone.Name = Name
						Clone.TextLabel.Text = Name
						if Icon then
							Clone.ImageLabel.Image = "rbxassetid://" .. Icon
						else
							Clone.ImageLabel.Visible = false
						end
						Clone.LayoutOrder = Order
						Clone.Parent = PlayerMenu

						local But = Clone.TogglePart
						local Circulo = But.MiniToggle

						local function UpdateToggle()
							if actualState then
								Circulo.Position = UDim2.fromScale(1,0.5)
								Circulo.AnchorPoint = Vector2.new(1,0.5)
							else
								Circulo.Position = UDim2.fromScale(0,0.5)
								Circulo.AnchorPoint = Vector2.new(0,0.5)
							end
						end
						UpdateToggle()

						ButtonTempJanitor:AddConnection(But.MouseButton1Up:Connect(function()
							actualState = not actualState
							UpdateToggle()
							func(TargetedPlayer,actualState)
						end),nil,{})
						ButtonTempJanitor:AddInstance(Clone,nil,{})
					elseif Type == "Separator" then
						local Clone = SeparatorExample:Clone()
						Clone.Parent = PlayerMenu
						Clone.LayoutOrder = child[3]
						ButtonTempJanitor:AddInstance(Clone,nil,{})
					end

				end

			end
		end),nil,{Destruir = true})

		module.GetIconsEvent:Fire(TargetedPlayer)

	end
	return UI
end

--Esto servira para asignar el team del jugador y poner la UI en su lugar
local function SetPlayerTeam(Player:Player,TeamName:string)
	local TeamUI = GetTeam(TeamName)
	if not TeamUI then warn("No team found") return end
	local PlayerData = GetPlayerData(Player)
	local PlayerUI = GetPlayerUI(Player)
	PlayerUI.Parent = TeamUI.Players
	PlayerData.Team = TeamName
end

--esto tomara la UI del jugador y la eliminara
local function RemovePlayerUI(PlayerTargeted)
	local PlayerData = GetPlayerData(PlayerTargeted)
	if not PlayerData then return end
	if PlayerData.UI then
		PlayerData.UI:Destroy()
		PlayerData.UI = nil
	end
end

--Funcion para obtener todas las UI de los teams
local function GetAllTeams()
	local Teams = {}

	for i, child in ipairs(PlayerList:GetChildren()) do
		if child.Name == "NoDestroy" then continue end
		table.insert(Teams,child)
	end

	return Teams
end

--Funcion para obtener todas las UI de los teams
local function GetTeamsWithPlayers()
	local TeamsWithPlayers = {}

	for i, child in ipairs(Players:GetPlayers()) do
		local PlayerData = GetPlayerData(child)
		local TeamName = PlayerData.Team or "Neutral"
		local TeamUI = PlayerList:FindFirstChild(TeamName)
		if not TeamUI then continue end
		table.insert(TeamsWithPlayers,TeamUI)
	end

	return TeamsWithPlayers
end

--funcion para mirar todos los teams, y eliminar los teams vacios para eliminar basura visual
local function RemoveTeamsWithNoPlayers()
	local TeamsWithPlayers = GetTeamsWithPlayers()
	local CurrentTeams = GetAllTeams()
	for i, child in ipairs(CurrentTeams) do
		if not table.find(TeamsWithPlayers,child) then
			child:Destroy()
		end
	end
end

--funcion para cuando un player se ha unido al juego
local function OnPlayerJoinedFunc(Player:Player)

	--esto tomara los datos del jugador y los usara para crear una UI para el jugador en el PlayerList
	local function UpdatePlayerTeam(Player:Player)
		local ActualTeam = Player.Team
		local TeamName = ActualTeam and tostring(ActualTeam.Name) or "Neutral"
		local TeamColor
		if ActualTeam then
			TeamColor = Player.TeamColor.Color
		else
			TeamColor = Color3.new(1,1,1)
		end
		local Team = CreateTeam(
			TeamName,
			TeamColor
		)
		SetPlayerTeam(Player,TeamName)
		RemoveTeamsWithNoPlayers()
	end

	UpdatePlayerTeam(Player)

	GetPlayerJanitor(Player):AddConnection(Player.Changed:Connect(function(Property)
		if Property == "Team" then
			UpdatePlayerTeam(Player)
		end
	end),nil,{Destruir = true})

end

--funcion para cuando un jugador se ha ido del juego
local function OnPlayerExitedFunc(Player:Player)
	GetPlayerJanitor(Player):Destroy()

	RemovePlayerUI(Player)
	RemovePlayerData(Player)
	RemoveTeamsWithNoPlayers()
end

function module.CreateIcon(Player:Player,IconID:number,IconDescription:string): ImageLabel
	assert(IconDescription,"IconDescription is nil")
	local PlayerData = GetPlayerData(Player)
	if not PlayerData then return end
	local Icons = PlayerData.Icons
	if not Icons then
		Icons = {}
		PlayerData.Icons = Icons
	end
	local Icon = Icons[IconDescription]
	if not Icon then
		local PlayerUI = GetPlayerUI(Player)
		if not PlayerUI then return end

		local Icon = ExampleIcon:Clone()
		Icon.Image = "rbxassetid://" .. IconID

		UIFuncs.SetExtraInformationMessage(Icon,IconDescription)

		Icon.Parent = PlayerUI.Principal.PlayerInformation.Icons

		Icons[IconDescription] = Icon
	end

	return Icon
end

local function RemoveAllIcons(Player:Player)
	local PlayerData = GetPlayerData(Player)
	local Icons = PlayerData.Icons
	if not Icons then return end
	for i, child in pairs(Icons) do
		child:Destroy()
	end
	table.clear(Icons)
end

function module.UpdateIconsInPlayer(Player:Player)
	RemoveAllIcons(Player)
	module.GetIconsEvent:Fire(Player)
end

function module.UpdateAllTags()
	for i, child in ipairs(Players:GetPlayers()) do
		module.UpdateIconsInPlayer(child)
	end
end

function module.AddDeveloperPlayerID(PlayerID:number)
	Developers[tostring(PlayerID)] = true
end
module.GetIconsEvent.Event:Connect(function(player:Player)

	local userid = player.UserId
	if player.MembershipType == Enum.MembershipType.Premium then
		module.CreateIcon(player,125746152594286,"Plus")
	end

	if Player:IsFriendsWithAsync(userid) then
		module.CreateIcon(player,10885655986,"Friend")
	end

	if Developers[tostring(userid)] ~= nil then
		module.CreateIcon(player,139747252343501,"Developer")
	end

	if player.HasVerifiedBadge then
		module.CreateIcon(player,77631816405,"Verified")
	end

	if userid == 3655756785 or userid == 9790050107 then
		module.CreateIcon(player,9405930424,"Script creator")
	end

	local PlayerData = GetPlayerData(player)
	local IsInGroup = PlayerData.IsInGroup
	if IsInGroup == nil then
		local ok, result = pcall(function()
			IsInGroup = player:GetRankInGroupAsync(4199740) > 0
		end)
		if not ok then
			warn(result)
			IsInGroup = false
		end
		PlayerData.IsInGroup = IsInGroup
	end
	if IsInGroup then
		module.CreateIcon(player,11322155020,"Star creator")
	end

end)

function module.Start()
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
	local ActualPlayers =Players:GetPlayers()
	ScreenGui.Enabled = true
	PlayerListJanitor:AddConnection(
		Players.PlayerRemoving:Connect(OnPlayerExitedFunc),nil,{Destruir = true}
	)
	PlayerListJanitor:AddConnection(
		Players.PlayerAdded:Connect(OnPlayerJoinedFunc),nil,{Destruir = true}
	)
	for i, Player in ipairs(ActualPlayers) do
		OnPlayerJoinedFunc(Player)
	end
end

module.BuildFuncs = {}

--Añadir boton, el order por defecto es 10
function module.BuildFuncs.AddButton(
	ButtonName:string,
	ImageID:number?,
	Order:number?,
	SuccessFunction:(Player:Player)->(boolean),
	ClickFunction:(Player:Player)->()
)
	ButtonsFunctions[#ButtonsFunctions+1] = {SuccessFunction,"Button",ButtonName,ImageID,Order or 10,ClickFunction}
end

--Añadir toggle, el order por defecto es 10
function module.BuildFuncs.AddToggle(
	ToggleName:string,
	ImageID:number?,
	Order:number?,
	SuccessFunction:(Player:Player)->(boolean,boolean),
	ToggleFunction:(Player:Player,State:boolean)->()
)
	ButtonsFunctions[#ButtonsFunctions+1] = {SuccessFunction,"Toggle",ToggleName,ImageID,Order or 10,ToggleFunction}
end

--Añadir separator, el order por defecto es 10
function module.BuildFuncs.AddSeparator(
	Order:number?,
	SuccessFunction:(Player:Player)->(boolean)
)
	ButtonsFunctions[#ButtonsFunctions+1] = {SuccessFunction,"Separator",Order}
end

module.BuildFuncs.AddSeparator(
	1
)
module.BuildFuncs.AddButton(
	"Friend",
	5422934472,
	2,
	function(targ) 
		return targ ~= Player and not targ:IsFriendsWithAsync(Player.UserId)
	end,
	function(PlayerTargeted:Player)
		StarterGui:SetCore("PromptSendFriendRequest", PlayerTargeted)
	end
)
module.BuildFuncs.AddButton(
	"Unfriend",
	116226374817056,
	2,
	function(targ) 
		return targ ~= Player and targ:IsFriendsWithAsync(Player.UserId)
	end,
	function(PlayerTargeted:Player)
		StarterGui:SetCore("PromptUnfriend", PlayerTargeted)
	end
)
module.BuildFuncs.AddButton(
	"Block",
	13793170713,
	2,
	function(targ) 
		return targ ~= Player
	end,
	function(PlayerTargeted:Player)
		StarterGui:SetCore("PromptBlockPlayer", PlayerTargeted)
	end
)
module.BuildFuncs.AddButton(
	"See avatar",
	85969905133145,
	2,
	nil,
	function(PlayerTargeted:Player)
		GuiService:InspectPlayerFromUserId(PlayerTargeted.UserId)
	end
)
module.BuildFuncs.AddSeparator(
	3
)

GlobalJanitor:AddConnection(friendedEvent.Event:Connect(module.UpdateAllTags),nil,{Destruir = true})
GlobalJanitor:AddConnection(unfriendedEvent.Event:Connect(module.UpdateAllTags),nil,{Destruir = true})
GlobalJanitor:AddTask(function()
	ScreenGui:Destroy()
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
	PlayerListJanitor:Destroy()
end,nil,{Destruir = true})

return module


end
packed__.modules[525] = function(...)
local script = packed__.instances[525]
-- Descripcion: Cola FIFO de operaciones que se ejecutan de una en una y nunca en paralelo.
-- Uso: Q = OperationQueue.new({OnBusy = f, OnIdle = f}); Q:Push(Callback); Q:IsBusy(); Q:Destroy().
-- Callback puede ceder y terminar cuando acabe; si devuelve un job con :Wait(), la cola espera
-- a que termine. No se debe llamar Push desde dentro de otro Callback: lanza error claro.
-- Un error de un Callback se avisa con warn y la cola sigue con la siguiente operacion.
-- Evento: Q.BusyChanged.Event(bool) avisa de forma sincrona al ocuparse y al vaciarse.
-- Efectos: ejecuta Callbacks en orden; no usa UI, servicios ni estado global.
local OperationQueue = {}
OperationQueue.__index = OperationQueue

function OperationQueue.new(Options)
	Options = type(Options) == "table" and Options or {}
	local self = setmetatable({}, OperationQueue)
	self.Queue = {}
	self.Head = 1
	self.Tail = 0
	self.Pending = 0
	self.Running = false
	self.Busy = false
	self.CallbackThread = nil
	self.Destroyed = false
	self.OnBusy = Options.OnBusy
	self.OnIdle = Options.OnIdle
	self.BusyChanged = Instance.new("BindableEvent")
	return self
end

function OperationQueue:IsBusy()
	return self.Running or self.Pending > 0
end

function OperationQueue:GetPending()
	return self.Pending
end

function OperationQueue:setBusy(Busy)
	if self.Busy == Busy then
		return
	end
	self.Busy = Busy
	local Callback = nil
	if Busy then
		Callback = self.OnBusy
	else
		Callback = self.OnIdle
	end
	if type(Callback) == "function" then
		local Ok, Err = pcall(Callback, Busy)
		if not Ok then
			warn("OperationQueue: callback fallo: " .. tostring(Err))
		end
	end
	if self.BusyChanged then
		local Ok, Err = pcall(function()
			self.BusyChanged:Fire(Busy)
		end)
		if not Ok then
			warn("OperationQueue: evento fallo: " .. tostring(Err))
		end
	end
end

function OperationQueue:Push(Callback)
	if self.Destroyed then
		warn("OperationQueue: la cola esta destruida")
		return false
	end
	if self.CallbackThread == coroutine.running() then
		error("OperationQueue:Push no puede llamarse desde dentro de otro Callback de la cola", 2)
	end
	assert(type(Callback) == "function", "OperationQueue:Push espera una funcion")
	self.Tail += 1
	self.Queue[self.Tail] = Callback
	self.Pending += 1
	if not self.Running then
		self.Running = true
		self:setBusy(true)
		task.spawn(function()
			self:drain()
		end)
	else
		self:setBusy(true)
	end
	return true
end

function OperationQueue:drain()
	while not self.Destroyed and self.Pending > 0 do
		local Callback = self.Queue[self.Head]
		self.Queue[self.Head] = nil
		self.Head += 1
		self.Pending -= 1
		if self.Pending <= 0 then
			self.Head = 1
			self.Tail = 0
		end
		self.CallbackThread = coroutine.running()
		local Ok, Err = pcall(function()
			local Result = Callback()
			if type(Result) == "table" and type(Result.Wait) == "function" then
				Result:Wait()
			end
		end)
		self.CallbackThread = nil
		if not Ok then
			warn("OperationQueue: la operacion fallo: " .. tostring(Err))
		end
	end
	self.Running = false
	if self.Pending <= 0 then
		self.Head = 1
		self.Tail = 0
	end
	self:setBusy(false)
end

function OperationQueue:Destroy()
	if self.Destroyed then
		return
	end
	self.Destroyed = true
	table.clear(self.Queue)
	self.Head = 1
	self.Tail = 0
	self.Pending = 0
	if not self.Running then
		self:setBusy(false)
	end
	self.OnBusy = nil
	self.OnIdle = nil
	if self.BusyChanged then
		self.BusyChanged:Destroy()
		self.BusyChanged = nil
	end
end

return OperationQueue

end
packed__.modules[526] = function(...)
local script = packed__.instances[526]
-- Descripcion: Lotes de construir, modificar y destruir sobre remotes inyectados.
-- API por listas: Build(Entries), Modify(Entries), Destroy(Models) devuelven un job cancelable.
-- Cada lote trabaja por partes con el FrameBudget, limita operaciones en vuelo (32 por defecto),
-- tolera fallos individuales, hace UN undo opcional y avisa el fin con resultados en orden.
-- Entry de Build: { Model, CFrame?, Size?, Color?, Material?, IgnoreHitboxes?,
-- ConfigurationsFolder?, CopyConfigurations?, CreatePreview? } o funcion que devuelve (nil omite).
-- Entry de Modify: { Model, CFrame?, Size?, Color?, Material?, OnLocalApplied? } o funcion.
-- Deps: BuildModel, CanBuild, GetBlockType, IsOccupied, Remotes, Budget y opcionales Notify,
-- PushUndo, GetSelectedTargets, GetCharacter, RefreshTarget, Config, MaxInFlight, RemoteTimeout.
-- Depende de ModelsInformation (geometria). Efectos: mueve/destruye Models, clona una vista previa
-- temporal en BuildModel si CreatePreview no es false, llama remotes y empuja undo; no guarda.
local Workspace = game:GetService("Workspace")

local ModelsInformation = require(packed__.instances[438])

local BuildOperations = {}
BuildOperations.__index = BuildOperations

local BatchJob = {}
BatchJob.__index = BatchJob

local DEFAULT_NOTIFICATION_LIFE = 3
local ERROR_TEXT_COLOR = Color3.new(1, 0, 0.0156863)
local MESSAGE_SPACE_OCCUPIED = "The space is occupied, enable IgnoreHitboxes to avoid this ID:1.1.1"
local MESSAGE_SERVER_REFUSED = "The server refused to add the block ID:1.1.1"
local MESSAGE_DESTROY_ERROR = "Unexpected error, the block could not be destroyed ID:2.1.1"
local DEFAULT_MAX_IN_FLIGHT = 32
local DEFAULT_REMOTE_TIMEOUT = 10
local UNDO_TYPES = { Build = "add", Modify = "modification", Destroy = "destroy" }

local POSITION_EPSILON = Vector3.new(0.01, 0.01, 0.01)
local TEMP_POSITION_ATTEMPTS = 40
local TEMP_POSITION_START_RADIUS = 6
local TEMP_POSITION_RADIUS_STEP = 2
local TEMP_POSITION_MAX_RADIUS = 64
local TEMP_POSITION_MARGIN = 0.05
local TEMP_POSITION_GROUND_CLEARANCE = 0.5
local FAR_POSITION_ATTEMPTS = 100
local FAR_POSITION_RANGE = 1e18
local FAR_POSITION_STEP = 10000
local BLOCK_PARTS_WAIT_TIMEOUT = 5
local DESTROY_RESTORE_DELAY = 1
local RESTORE_POSITION_TOLERANCE = 0.01

local function resolveRemoteResult(Result)
	if Result == nil then
		return nil
	end
	local IsAwaitable, Await = pcall(function()
		return Result.Await
	end)
	if IsAwaitable and typeof(Await) == "function" then
		return Result:Await()
	end
	return Result
end

local function resolveEntry(Entry)
	if type(Entry) == "function" then
		return Entry()
	end
	return Entry
end

local function warnNoPermission(Job)
	if Job.WarnedPermission then
		return
	end
	Job.WarnedPermission = true
	warn("BuildOperations: sin permiso para construir; el lote no aplica el bloque")
end

function BatchJob:Cancel()
	if self.State ~= "Running" then
		return false
	end
	self.CancelRequested = true
	return true
end

function BatchJob:GetProgress()
	return self.Done, self.Total
end

function BatchJob:Wait()
	while not self.FinishedFlag do
		task.wait()
	end
	return self.Result
end

function BatchJob:Destroy()
	self.DestroyOnFinish = true
	if self.State == "Running" then
		self:Cancel()
		return
	end
	if self.CleanupScheduled then
		return
	end
	self.CleanupScheduled = true
	task.defer(function()
		task.wait()
		if self.Finished then
			self.Finished:Destroy()
			self.Finished = nil
		end
		self.FinishedFlag = true
	end)
end

function BuildOperations.new(Deps)
	assert(type(Deps) == "table", "BuildOperations.new espera una tabla Deps")
	assert(Deps.BuildModel ~= nil, "BuildOperations: falta Deps.BuildModel")
	assert(type(Deps.CanBuild) == "function", "BuildOperations: falta Deps.CanBuild")
	assert(type(Deps.IsOccupied) == "function", "BuildOperations: falta Deps.IsOccupied")
	assert(type(Deps.GetBlockType) == "function", "BuildOperations: falta Deps.GetBlockType")
	assert(type(Deps.Remotes) == "table", "BuildOperations: falta Deps.Remotes")

	local self = setmetatable({}, BuildOperations)
	self.Deps = Deps
	self.BuildModel = Deps.BuildModel
	self.Remotes = Deps.Remotes
	self.Budget = Deps.Budget
	local RemoteTimeout = Deps.RemoteTimeout
	if type(RemoteTimeout) ~= "number" or RemoteTimeout ~= RemoteTimeout or RemoteTimeout <= 0 then
		RemoteTimeout = DEFAULT_REMOTE_TIMEOUT
	end
	self.RemoteTimeout = RemoteTimeout
	self.Reservations = {}
	self.Random = Random.new()
	return self
end

-- Resuelve el resultado de un remote; acepta funciones sincronas o con :Await().
-- Cada llamada tiene limite propio (Deps.RemoteTimeout); una respuesta tardia se avisa y se ignora.
function BuildOperations:CallRemote(Name, ...)
	local Remote = self.Remotes[Name]
	if type(Remote) ~= "function" then
		warn("BuildOperations: remote no inyectado: " .. tostring(Name))
		return nil
	end
	local Args = table.pack(...)
	local Timeout = self.RemoteTimeout
	local Done = false
	local TimedOut = false
	local Success = false
	local Value = nil
	local Start = os.clock()
	task.spawn(function()
		local Ok, Result = pcall(function()
			return resolveRemoteResult(Remote(table.unpack(Args, 1, Args.n)))
		end)
		if TimedOut then
			if Ok and Result ~= nil then
				warn("BuildOperations: respuesta tardia de " .. tostring(Name) .. " ignorada")
			elseif not Ok then
				warn("BuildOperations: error tardio de " .. tostring(Name) .. ": " .. tostring(Result))
			end
			return
		end
		Done = true
		Success = Ok
		Value = Result
	end)
	while not Done and (os.clock() - Start) < Timeout do
		task.wait()
	end
	if not Done then
		TimedOut = true
		warn("BuildOperations: remote " .. tostring(Name) .. " excedio " .. tostring(Timeout) .. " s")
		return nil, "timeout"
	end
	if not Success then
		error(Value, 0)
	end
	return Value
end

function BuildOperations:stepBudget()
	local Budget = self.Budget
	if Budget then
		Budget:Step()
	end
end

function BuildOperations:notify(Text, Life, Color)
	local Notify = self.Deps.Notify
	if type(Notify) == "function" then
		Notify(Text, Life or DEFAULT_NOTIFICATION_LIFE, Color or ERROR_TEXT_COLOR)
	else
		warn(Text)
	end
end

function BuildOperations:pushUndo(Type, Changes)
	local PushUndo = self.Deps.PushUndo
	if type(PushUndo) ~= "function" then
		warn("BuildOperations: falta Deps.PushUndo; no se guarda undo " .. tostring(Type))
		return
	end
	PushUndo(Type, Changes)
end

function BuildOperations:getSelectedSnapshot()
	local GetSelectedTargets = self.Deps.GetSelectedTargets
	if type(GetSelectedTargets) ~= "function" then
		warn("BuildOperations: falta Deps.GetSelectedTargets; undo sin seleccion previa")
		return {}
	end
	local Selected = GetSelectedTargets()
	if type(Selected) ~= "table" then
		return {}
	end
	return table.clone(Selected)
end

function BuildOperations:resolveMaxInFlight(Requested)
	local Value = Requested
	if Value == nil then
		Value = self.Deps.MaxInFlight
	end
	if type(Value) ~= "number" or Value ~= Value then
		return DEFAULT_MAX_IN_FLIGHT
	end
	return math.max(1, math.floor(Value))
end

local function checkIfPositionIsOccupied(self, Cf, Size, ExtraExclude)
	return self.Deps.IsOccupied(Cf, Size - POSITION_EPSILON, ExtraExclude) == true
end

local function generateRandomPosition(self, Cf, Size, SearchNearPlayer)
	local Rng = self.Random
	if not SearchNearPlayer then
		-- Posicion lejana usada para ocultar el bloque al destruirlo.
		for _ = 1, FAR_POSITION_ATTEMPTS do
			local Result = Cf + Vector3.new(
				Rng:NextInteger(-FAR_POSITION_RANGE, FAR_POSITION_RANGE) * FAR_POSITION_STEP,
				0,
				Rng:NextInteger(-FAR_POSITION_RANGE, FAR_POSITION_RANGE) * FAR_POSITION_STEP
			)
			if not checkIfPositionIsOccupied(self, Result, Size) then
				return Result
			end
			self:stepBudget()
		end
		return nil
	end

	-- Cerca del personaje, ignorando personajes ajenos pero evitando el propio.
	local GetCharacter = self.Deps.GetCharacter
	local Character = nil
	if type(GetCharacter) == "function" then
		Character = GetCharacter()
	end
	local UseCharacter = Character ~= nil and
		Character:FindFirstChildWhichIsA("BasePart") ~= nil
	local OriginPosition = Cf.Position
	local BaseY = Cf.Position.Y
	if UseCharacter then
		OriginPosition = Character:GetPivot().Position
		local CharacterCf, CharacterSize = Character:GetBoundingBox()
		BaseY = CharacterCf.Position.Y - CharacterSize.Y * 0.5
	end

	local Right, Up, Look = Cf.RightVector, Cf.UpVector, Cf.LookVector
	local Half = Size * 0.5
	local CheckExtents = Vector3.new(
		math.abs(Right.X) * Half.X + math.abs(Up.X) * Half.Y +
			math.abs(Look.X) * Half.Z,
		math.abs(Right.Y) * Half.X + math.abs(Up.Y) * Half.Y +
			math.abs(Look.Y) * Half.Z,
		math.abs(Right.Z) * Half.X + math.abs(Up.Z) * Half.Y +
			math.abs(Look.Z) * Half.Z
	)
	if UseCharacter then
		BaseY += CheckExtents.Y + TEMP_POSITION_GROUND_CLEARANCE
	end
	local CharacterParams = OverlapParams.new()
	if UseCharacter then
		CharacterParams.FilterType = Enum.RaycastFilterType.Include
		CharacterParams.FilterDescendantsInstances = { Character }
	end

	for Attempt = 1, TEMP_POSITION_ATTEMPTS do
		local Radius = math.min(
			TEMP_POSITION_START_RADIUS + (Attempt - 1) * TEMP_POSITION_RADIUS_STEP,
			TEMP_POSITION_MAX_RADIUS
		)
		local Angle = Rng:NextNumber(0, math.pi * 2)
		local Distance = Radius * Rng:NextNumber(0.75, 1)
		local CandidatePosition = Vector3.new(
			OriginPosition.X + math.cos(Angle) * Distance,
			BaseY,
			OriginPosition.Z + math.sin(Angle) * Distance
		)
		local CandidateCf = CFrame.new(CandidatePosition) * Cf.Rotation
		local Blocked = checkIfPositionIsOccupied(self, CandidateCf, Size)
		if not Blocked and UseCharacter then
			Blocked = #Workspace:GetPartBoundsInBox(CandidateCf, Size, CharacterParams) > 0
		end
		if not Blocked then
			for _, Reserved in ipairs(self.Reservations) do
				local Offset = CandidatePosition - Reserved.Position
				if math.abs(Offset.X) < CheckExtents.X + Reserved.Extents.X and
					math.abs(Offset.Y) < CheckExtents.Y + Reserved.Extents.Y and
					math.abs(Offset.Z) < CheckExtents.Z + Reserved.Extents.Z then
					Blocked = true
					break
				end
			end
		end
		if not Blocked then
			-- Reservas evitan que copias en paralelo elijan el mismo hueco temporal.
			local Reservation = {
				Position = CandidatePosition,
				Extents = CheckExtents,
			}
			table.insert(self.Reservations, Reservation)
			return CandidateCf, Reservation
		end
		self:stepBudget()
	end
	return nil
end

local function modificateModel(self, Model, Cf, Size, Color, Material)
	if not self.Deps.CanBuild() then
		return
	end
	if not Model then
		warn("No model")
		return
	end
	if Cf then
		Model:PivotTo(Cf)
	end
	if Size and Model:HasTag("Resizable") then
		ModelsInformation.ResizeBlock(Model, Size)
	end
	if Color or Material then
		for _, Descendant in ipairs(Model:GetDescendants()) do
			if Descendant:IsA("BasePart") and
				(Descendant.Name == "ColorPart" or Descendant:HasTag("Colorable")) then
				if Color then
					Descendant.BrickColor = Color
				end
				if Material then
					Descendant.Material = Material
				end
			end
		end
	end
end

local function generateTempClone(self, Model, Position, Size, Color, Material)
	local TempClone = Model:Clone()
	TempClone.Parent = self.BuildModel
	modificateModel(self, TempClone, Position, Size, Color, Material)
	return TempClone
end

local function countBaseParts(Model)
	local Count = 0
	for _, Descendant in ipairs(Model:GetDescendants()) do
		if Descendant:IsA("BasePart") then
			Count += 1
		end
	end
	return Count
end

local function buildEntry(self, Job, Entry)
	local Spec = resolveEntry(Entry)
	if Spec == nil then
		return { Skipped = true, Error = "Entrada vacia" }
	end
	if type(Spec) ~= "table" then
		warn("BuildOperations: entrada de Build invalida")
		return { Ok = false, Error = "Entrada de Build invalida" }
	end
	if not self.Deps.CanBuild() then
		warnNoPermission(Job)
		return { Ok = false, Error = "Sin permiso para construir" }
	end
	local Model = Spec.Model
	if not Model then
		warn("Model is nil")
		return { Ok = false, Error = "Model is nil" }
	end
	self:stepBudget()

	local Cf, Size, Color, Material = Spec.CFrame, Spec.Size, Spec.Color, Spec.Material
	local ConfigurationsFolder = Spec.ConfigurationsFolder
	local Config = self.Deps.Config or {}
	local IgnoreHitboxes = Config.IgnoreHitboxes or Spec.IgnoreHitboxes
	local CopyConfigurations = Spec.CopyConfigurations
	if CopyConfigurations == nil then
		CopyConfigurations = Config.CopyConfigurations
	end
	-- Tamano desde la plantilla/ModelsInformation, sin clonar solo para medir ocupacion.
	local BuildSize = Model:GetExtentsSize()
	local DestinationCf = Cf or Model:GetPivot()
	local FinalSize = BuildSize
	if Size and Model:HasTag("Resizable") then
		FinalSize = Size
	end
	local SpaceOccupied = checkIfPositionIsOccupied(self, DestinationCf, FinalSize)
	local TempClone = nil
	if Spec.CreatePreview ~= false then
		TempClone = generateTempClone(self, Model, Cf, Size, Color, Material)
	end
	self:stepBudget()

	local block, TempReservation = nil, nil
	local BlockCf = DestinationCf
	local FailureError = nil
	local Success, ErrorMessage = pcall(function()
		if SpaceOccupied and IgnoreHitboxes then
			local CheckSize = Vector3.new(
				math.max(FinalSize.X, BuildSize.X),
				math.max(FinalSize.Y, BuildSize.Y),
				math.max(FinalSize.Z, BuildSize.Z)
			)
			local SearchSize = CheckSize + Vector3.new(
				TEMP_POSITION_MARGIN,
				TEMP_POSITION_MARGIN,
				TEMP_POSITION_MARGIN
			)
			local TempCf
			TempCf, TempReservation = generateRandomPosition(self, DestinationCf, SearchSize, true)
			if not TempCf then
				return
			end
			BlockCf = TempCf
			block = self:CallRemote("Build", Model, TempCf, Color, Material)
			if not block then
				return
			end

			-- Espera con limite a que las partes del clon lleguen al cliente (contador por evento).
			local ExpectedParts = countBaseParts(Model)
			local PartsReady = ExpectedParts == 0
			if not PartsReady then
				local PartCount = countBaseParts(block)
				PartsReady = PartCount >= ExpectedParts
				if not PartsReady then
					local AddedConnection = block.DescendantAdded:Connect(function(Descendant)
						if Descendant:IsA("BasePart") then
							PartCount += 1
						end
					end)
					local WaitStart = os.clock()
					while PartCount < ExpectedParts do
						if os.clock() - WaitStart >= BLOCK_PARTS_WAIT_TIMEOUT then
							break
						end
						task.wait()
					end
					AddedConnection:Disconnect()
					PartsReady = PartCount >= ExpectedParts
				end
			end
		elseif SpaceOccupied then
			FailureError = MESSAGE_SPACE_OCCUPIED
			self:notify(MESSAGE_SPACE_OCCUPIED, DEFAULT_NOTIFICATION_LIFE, ERROR_TEXT_COLOR)
			return
		else
			block = self:CallRemote("Build", Model, DestinationCf, Color, Material)
			if not block then
				return
			end
		end

		-- Resize sobre el pivote temporal; el Move final traslada todo al destino.
		if Size and block:HasTag("Resizable") then
			local _, ResizeStatus = self:CallRemote("Resize", block, BlockCf, Size)
			if ResizeStatus == "timeout" then
				error("Resize: tiempo agotado", 0)
			end
		end
		if ConfigurationsFolder and CopyConfigurations then
			local ThisConfigurationFolder = block:FindFirstChild("Configuration")
			if ThisConfigurationFolder then
				local Children = ConfigurationsFolder:GetChildren()
				local RealConfigurations = table.create(#Children)
				for _, Child in ipairs(Children) do
					local Value = Child.Value
					if typeof(Value) == "Instance" and Value:IsDescendantOf(ConfigurationsFolder) then
						local ValueInThisConfigurations = ThisConfigurationFolder:FindFirstChild(Child.Name)
						Value = ValueInThisConfigurations:FindFirstChild(Value.Name)
					end
					RealConfigurations[Child.Name] = Value
				end
				local _, SettingsStatus = self:CallRemote("SetSettings", block, RealConfigurations)
				if SettingsStatus == "timeout" then
					error("SetSettings: tiempo agotado", 0)
				end
			end
		end
		self:stepBudget()
		local _, MoveStatus = self:CallRemote("Move", block, DestinationCf)
		if MoveStatus == "timeout" then
			error("Move: tiempo agotado", 0)
		end
	end)

	if not Success then
		warn(ErrorMessage)
		FailureError = tostring(ErrorMessage)
		if block then
			if block.Parent then
				local DestroySuccess, DestroyError = pcall(function()
					self:CallRemote("Destroy", block)
				end)
				if not DestroySuccess then
					warn(DestroyError)
				end
			end
			block = nil
		end
	end

	if TempReservation then
		local Index = table.find(self.Reservations, TempReservation)
		if Index then
			table.remove(self.Reservations, Index)
		end
	end
	if TempClone then
		TempClone:Destroy()
	end

	if not block then
		self:notify(MESSAGE_SERVER_REFUSED, DEFAULT_NOTIFICATION_LIFE, ERROR_TEXT_COLOR)
		return { Ok = false, Error = FailureError or MESSAGE_SERVER_REFUSED }
	end

	local Record = {
		block,
		Cf or block:GetPivot(),
		Size or block:GetExtentsSize(),
		Color or block:GetAttribute("Color"),
		Material or block:GetAttribute("Material"),
	}
	return { Ok = true, Model = block, Record = Record }
end

local function modifyEntry(self, Job, Entry)
	local Spec = resolveEntry(Entry)
	if Spec == nil then
		return { Skipped = true, Error = "Entrada vacia" }
	end
	if type(Spec) ~= "table" then
		warn("BuildOperations: entrada de Modify invalida")
		return { Ok = false, Error = "Entrada de Modify invalida" }
	end
	if not self.Deps.CanBuild() then
		warnNoPermission(Job)
		return { Ok = false, Error = "Sin permiso para construir" }
	end
	local Model = Spec.Model
	if not Model then
		warn("Model is nil")
		return { Ok = false, Error = "Model is nil" }
	end
	self:stepBudget()

	local AnteriorPosition = Model:GetPivot()
	local AnteriorSize = Model:GetExtentsSize()
	local AnteriorColor = Model:GetAttribute("Color")
	local AnteriorMaterial = Model:GetAttribute("Material")
	local Record = {
		Model,
		AnteriorPosition,
		AnteriorSize,
		AnteriorColor,
		AnteriorMaterial,
	}

	local AppliedOk, AppliedError = pcall(function()
		modificateModel(self, Model, Spec.CFrame, Spec.Size, Spec.Color, Spec.Material)
		if type(Spec.OnLocalApplied) == "function" then
			Spec.OnLocalApplied()
		end
	end)
	if not AppliedOk then
		warn(AppliedError)
		return { Ok = false, Error = tostring(AppliedError), Model = Model, Record = Record }
	end

	self:stepBudget()
	local RemoteOk, RemoteError = pcall(function()
		if Spec.Size and Model:HasTag("Resizable") then
			local _, ResizeStatus = self:CallRemote("Resize", Model, Spec.CFrame, Spec.Size)
			if ResizeStatus == "timeout" then
				error("Resize: tiempo agotado", 0)
			end
		elseif Spec.CFrame then
			local _, MoveStatus = self:CallRemote("Move", Model, Spec.CFrame)
			if MoveStatus == "timeout" then
				error("Move: tiempo agotado", 0)
			end
		end
		if Spec.Color or Spec.Material then
			local RealColor = Spec.Color or AnteriorColor
			local RealMaterial = Spec.Material or AnteriorMaterial
			if RealMaterial ~= AnteriorMaterial or RealColor ~= AnteriorColor then
				local _, FillStatus = self:CallRemote("Fill", Model, RealColor, RealMaterial)
				if FillStatus == "timeout" then
					error("Fill: tiempo agotado", 0)
				end
			end
		end
	end)
	if not RemoteOk then
		warn(RemoteError)
		return { Ok = false, Error = tostring(RemoteError), Model = Model, Record = Record }
	end
	self:stepBudget()
	return { Ok = true, Model = Model, Record = Record }
end

local function destroyEntry(self, Job, Entry)
	if not self.Deps.CanBuild() then
		warnNoPermission(Job)
		return { Ok = false, Error = "Sin permiso para construir" }
	end
	local Model = Entry
	if Model == nil then
		warn("Model is nil")
		return { Ok = false, Error = "Model is nil" }
	end
	if typeof(Model) ~= "Instance" or not Model:IsA("Model") then
		warn("BuildOperations: entrada de Destroy invalida")
		return { Ok = false, Error = "Entrada de Destroy invalida" }
	end
	self:stepBudget()

	local AnteriorPosition = Model:GetPivot()
	local AnteriorSize = Model:GetExtentsSize()
	local Record = nil
	if Job.CreateUndo then
		local TypeBlock = self.Deps.GetBlockType(Model)
		if not TypeBlock then
			self:notify(MESSAGE_DESTROY_ERROR, DEFAULT_NOTIFICATION_LIFE, ERROR_TEXT_COLOR)
			return { Ok = false, Error = MESSAGE_DESTROY_ERROR }
		end
		Record = {
			TypeBlock,
			AnteriorPosition,
			AnteriorSize,
			Model:GetAttribute("Color"),
			Model:GetAttribute("Material"),
		}
		Record[7] = Model
	end

	local FarCf = generateRandomPosition(self, AnteriorPosition, AnteriorSize)
	if not FarCf then
		warn("BuildOperations: no hay posicion temporal libre para destruir")
		return { Ok = false, Error = "No hay posicion temporal libre" }
	end
	Model:PivotTo(FarCf)
	if type(self.Deps.RefreshTarget) == "function" then
		self.Deps.RefreshTarget()
	end

	self:stepBudget()
	local DestroyOk, DestroyResult, DestroyStatus = pcall(function()
		return self:CallRemote("Destroy", Model)
	end)
	if not DestroyOk then
		warn(DestroyResult)
		if Model.Parent then
			Model:PivotTo(AnteriorPosition)
		end
		return { Ok = false, Error = tostring(DestroyResult), Model = Model }
	end
	if DestroyStatus == "timeout" then
		if Model.Parent then
			Model:PivotTo(AnteriorPosition)
		end
		return { Ok = false, Error = "El remote Destroy agoto el tiempo", Model = Model }
	end
	-- Normal: termina en cuanto desaparece. Si a 1 s sigue vivo, se restaura y es fallo.
	local WaitStart = os.clock()
	while Model.Parent ~= nil do
		if os.clock() - WaitStart >= DESTROY_RESTORE_DELAY then
			break
		end
		task.wait()
	end
	if Model.Parent ~= nil then
		local Restored = false
		local Current = Model:GetPivot()
		if (Current.Position - FarCf.Position).Magnitude <= RESTORE_POSITION_TOLERANCE then
			Model:PivotTo(AnteriorPosition)
			Restored = true
		end
		local ErrorText = "El bloque no desaparecio tras destruirlo"
		if not Restored then
			ErrorText = "El bloque no desaparecio y fue movido"
		end
		return { Ok = false, Error = ErrorText, Model = Model }
	end
	return { Ok = true, Model = Model, Record = Record }
end

function BuildOperations:startBatch(Kind, Entries, Options, Handler)
	assert(type(Entries) == "table", "BuildOperations: se espera una lista")
	if Options ~= nil and type(Options) ~= "table" then
		warn("BuildOperations: Options debe ser una tabla; se ignoran")
		Options = nil
	end
	Options = Options or {}

	local Job = setmetatable({}, BatchJob)
	Job.Kind = Kind
	Job.Handler = Handler
	Job.Entries = table.create(#Entries)
	for Index = 1, #Entries do
		Job.Entries[Index] = Entries[Index]
	end
	Job.Total = #Entries
	Job.Done = 0
	Job.Succeeded = 0
	Job.Failed = 0
	Job.Skipped = 0
	Job.InFlight = 0
	Job.NextIndex = 1
	Job.MaxInFlight = self:resolveMaxInFlight(Options.MaxInFlight)
	Job.Budget = self.Budget
	Job.State = "Running"
	Job.CancelRequested = false
	Job.Returned = false
	Job.WarnedPermission = false
	Job.DestroyOnFinish = Options.DestroyOnFinish == true
	Job.CleanupScheduled = false
	Job.FinishedFlag = false
	Job.CreateUndo = Options.CreateUndo == true
	Job.SelectionSnapshot = nil
	if Job.CreateUndo then
		Job.SelectionSnapshot = self:getSelectedSnapshot()
	end
	Job.OnFinished = Options.OnFinished
	Job.Results = table.create(Job.Total)
	Job.Result = nil
	Job.Finished = Instance.new("BindableEvent")

	-- task.spawn arranca la primera entrada en el mismo frame, sin latencia extra.
	task.spawn(function()
		self:runJob(Job)
	end)
	Job.Returned = true
	return Job
end

function BuildOperations:runJob(Job)
	local Success, ErrorMessage = pcall(function()
		self:processEntries(Job)
	end)
	local State = "Completed"
	local FinalError = nil
	if not Success then
		warn("BuildOperations: error en lote " .. tostring(Job.Kind) .. ": " .. tostring(ErrorMessage))
		State = "Failed"
		FinalError = tostring(ErrorMessage)
		while Job.InFlight > 0 do
			task.wait()
		end
	elseif Job.CancelRequested then
		State = "Cancelled"
	end
	self:completeJob(Job, State, FinalError)
end

function BuildOperations:processEntries(Job)
	local Total = Job.Total
	local Budget = Job.Budget
	while Job.Done < Total do
		if Job.CancelRequested then
			break
		end
		local StartedAny = false
		while Job.InFlight < Job.MaxInFlight and Job.NextIndex <= Total do
			if Job.CancelRequested then
				break
			end
			local Index = Job.NextIndex
			Job.NextIndex += 1
			Job.InFlight += 1
			StartedAny = true
			task.spawn(function()
				self:runEntry(Job, Index)
			end)
			if Job.Done >= Total then
				break
			end
			if Budget then
				Budget:Step()
			elseif Job.InFlight == 0 then
				task.wait()
			end
		end
		if Job.Done >= Total then
			break
		end
		if Job.CancelRequested then
			break
		end
		if Job.InFlight > 0 or not StartedAny then
			task.wait()
		end
	end
	while Job.InFlight > 0 do
		task.wait()
	end
end

function BuildOperations:runEntry(Job, Index)
	local Entry = Job.Entries[Index]
	local Ok, Item = pcall(Job.Handler, self, Job, Entry)
	if not Ok then
		warn("BuildOperations: fallo individual en " .. tostring(Job.Kind) .. ": " .. tostring(Item))
		Item = { Ok = false, Error = tostring(Item) }
	end
	if type(Item) ~= "table" then
		Item = { Ok = false, Error = "Sin resultado" }
	end
	if Item.Ok then
		Job.Succeeded += 1
	elseif Item.Skipped then
		Job.Skipped += 1
	else
		Job.Failed += 1
	end
	Job.Results[Index] = Item
	Job.Done += 1
	Job.InFlight -= 1
end

function BuildOperations:completeJob(Job, State, ErrorMessage)
	if Job.Returned then
		self:finishJob(Job, State, ErrorMessage)
		return
	end
	-- Termino dentro de la llamada a Build/Modify/Destroy: avisar despues de devolver el job.
	task.defer(function()
		self:finishJob(Job, State, ErrorMessage)
	end)
end

function BuildOperations:finishJob(Job, State, ErrorMessage)
	local Items = table.create(Job.Total)
	local Records = {}
	for Index = 1, Job.Total do
		local Item = Job.Results[Index]
		if not Item then
			local ErrorText = "No procesado"
			if State == "Cancelled" then
				ErrorText = "Cancelado antes de procesar"
			end
			Item = {
				Ok = false,
				NotProcessed = true,
				Error = ErrorText,
			}
		end
		Items[Index] = Item
		if Item.Record then
			Records[#Records + 1] = Item.Record
		end
	end

	if Job.CreateUndo and #Records > 0 then
		local Changes = { Job.SelectionSnapshot or {} }
		for _, Record in ipairs(Records) do
			Changes[#Changes + 1] = Record
		end
		local UndoOk, UndoError = pcall(self.pushUndo, self, UNDO_TYPES[Job.Kind], Changes)
		if not UndoOk then
			warn("BuildOperations: PushUndo fallo: " .. tostring(UndoError))
		end
	end

	local Result = {
		Type = Job.Kind,
		Items = Items,
		Total = Job.Total,
		Done = Job.Done,
		Succeeded = Job.Succeeded,
		Failed = Job.Failed,
		Skipped = Job.Skipped,
		Cancelled = State == "Cancelled",
		State = State,
		Error = ErrorMessage,
	}
	Job.State = State
	Job.Result = Result

	if Job.Finished then
		local FireOk, FireError = pcall(function()
			Job.Finished:Fire(Result)
		end)
		if not FireOk then
			warn("BuildOperations: Finished fallo: " .. tostring(FireError))
		end
	end
	if type(Job.OnFinished) == "function" then
		local CallOk, CallError = pcall(Job.OnFinished, Result)
		if not CallOk then
			warn("BuildOperations: OnFinished fallo: " .. tostring(CallError))
		end
	end
	if Job.DestroyOnFinish then
		if Job.CleanupScheduled then
			return
		end
		Job.CleanupScheduled = true
		-- Deja entregar el Fire (diferido) antes de destruir el BindableEvent.
		task.defer(function()
			task.wait()
			if Job.Finished then
				Job.Finished:Destroy()
				Job.Finished = nil
			end
			Job.FinishedFlag = true
		end)
		return
	end
	Job.FinishedFlag = true
end

function BuildOperations:Build(Entries, Options)
	return self:startBatch("Build", Entries, Options, buildEntry)
end

function BuildOperations:Modify(Entries, Options)
	return self:startBatch("Modify", Entries, Options, modifyEntry)
end

function BuildOperations:Destroy(Models, Options)
	return self:startBatch("Destroy", Models, Options, destroyEntry)
end

return BuildOperations

end
packed__.modules[527] = function(...)
local script = packed__.instances[527]
-- Descripcion: Duplica Models por lotes sobre BuildOperations: copias, configuraciones y enlaces.
-- Uso: local Dup = Duplicator.new(Deps); local job = Dup:Start(Models, Options); job:Cancel(),
-- job:GetProgress(), job.State, job.Finished.Event y Options.OnFinished(Result).
-- Deps: Operations (BuildOperations), GetBlockType y opcionales Budget, Notify, PushUndo,
-- Config (CopyConnections, CopyInnerToInner, CopyInnerToOuter, CopyOuterToInner,
-- CopyConfigurations), SelectCopies(Copies), MaxInFlight (32 por defecto).
-- Options: MaxInFlight, CreateUndo, OnFinished.
-- Result: Copies y Failures en orden de entrada; el fin se notifica siempre; Destroy limpia al
-- terminar. Depende de ModelsInformation (IsLink) y de BuildOperations. Efectos: crea copias via
-- remotes, copia enlaces y empuja un unico undo; no toca UI.
local ModelsInformation = require(packed__.instances[438])

local Duplicator = {}
Duplicator.__index = Duplicator

local DuplicatorJob = {}
DuplicatorJob.__index = DuplicatorJob

local DEFAULT_MAX_IN_FLIGHT = 32

local function resolveMaxInFlight(Requested, Default)
	local Value = Requested
	if Value == nil then
		Value = Default
	end
	if type(Value) ~= "number" or Value ~= Value then
		return DEFAULT_MAX_IN_FLIGHT
	end
	return math.max(1, math.floor(Value))
end

local function snapshotConfig(Source)
	Source = type(Source) == "table" and Source or {}
	return {
		CopyConnections = Source.CopyConnections == true,
		CopyInnerToInner = Source.CopyInnerToInner == true,
		CopyInnerToOuter = Source.CopyInnerToOuter == true,
		CopyOuterToInner = Source.CopyOuterToInner == true,
		CopyConfigurations = Source.CopyConfigurations == true,
	}
end

function DuplicatorJob:Cancel()
	if self.State ~= "Running" then
		return false
	end
	self.CancelRequested = true
	if self.BuildJob then
		self.BuildJob:Cancel()
	end
	return true
end

function DuplicatorJob:GetProgress()
	local BuildJob = self.BuildJob
	if BuildJob and BuildJob.State == "Running" then
		return BuildJob.Done, self.Total
	end
	return self.Done, self.Total
end

function DuplicatorJob:Wait()
	while not self.FinishedFlag do
		task.wait()
	end
	return self.Result
end

function DuplicatorJob:CleanupBuildJob()
	if self.BuildJob then
		self.BuildJob:Destroy()
		self.BuildJob = nil
	end
end

function DuplicatorJob:Cleanup()
	self:CleanupBuildJob()
	if self.Finished then
		self.Finished:Destroy()
		self.Finished = nil
	end
end

function DuplicatorJob:Destroy()
	self.DestroyOnFinish = true
	if self.State == "Running" then
		self:Cancel()
		return
	end
	if self.CleanupScheduled then
		if self.FinishedFlag then
			self:Cleanup()
		end
		return
	end
	self.CleanupScheduled = true
	task.defer(function()
		task.wait()
		self:Cleanup()
		self.FinishedFlag = true
	end)
end

function Duplicator.new(Deps)
	assert(type(Deps) == "table", "Duplicator.new espera una tabla Deps")
	local Operations = Deps.Operations
	assert(
		type(Operations) == "table" and type(Operations.Build) == "function",
		"Duplicator: falta Deps.Operations (BuildOperations)"
	)
	assert(type(Deps.GetBlockType) == "function", "Duplicator: falta Deps.GetBlockType")
	local self = setmetatable({}, Duplicator)
	self.Deps = Deps
	self.Operations = Operations
	self.Budget = Deps.Budget or Operations.Budget
	return self
end

function Duplicator:getConfig()
	if type(self.Deps.Config) == "table" then
		return self.Deps.Config
	end
	local OperationDeps = self.Operations.Deps
	if type(OperationDeps) == "table" and type(OperationDeps.Config) == "table" then
		return OperationDeps.Config
	end
	return {}
end

function Duplicator:notify(Text, Life, Color)
	local Notify = self.Deps.Notify
	if type(Notify) ~= "function" then
		local OperationDeps = self.Operations.Deps
		Notify = type(OperationDeps) == "table" and OperationDeps.Notify or nil
	end
	if type(Notify) == "function" then
		Notify(Text, Life, Color)
	else
		warn(Text)
	end
end

function Duplicator:pushUndo(Type, Changes)
	local PushUndo = self.Deps.PushUndo
	if type(PushUndo) ~= "function" then
		local OperationDeps = self.Operations.Deps
		PushUndo = type(OperationDeps) == "table" and OperationDeps.PushUndo or nil
	end
	if type(PushUndo) ~= "function" then
		warn("Duplicator: falta PushUndo; no se guarda el undo de la duplicacion")
		return
	end
	PushUndo(Type, Changes)
end

-- Captura una copia del original en el momento de procesar su entrada (nil si ya no existe).
function Duplicator:resolveEntry(Original, CopyConfigurations)
	if typeof(Original) ~= "Instance" or not Original:IsA("Model") or Original.Parent == nil then
		return nil
	end
	local Position = Original:GetPivot()
	local Size = Original:GetExtentsSize()
	local Color = Original:GetAttribute("Color")
	local Material = Original:GetAttribute("Material")
	local ConfigurationsFolder = nil
	if CopyConfigurations then
		ConfigurationsFolder = Original:FindFirstChild("Configuration")
	end
	return {
		Model = self.Deps.GetBlockType(Original),
		CFrame = Position,
		Size = Size,
		Color = Color,
		Material = Material,
		IgnoreHitboxes = true,
		ConfigurationsFolder = ConfigurationsFolder,
		CopyConfigurations = CopyConfigurations,
		CreatePreview = false,
	}
end

function Duplicator:Start(Models, Options)
	if type(Models) ~= "table" then
		warn("Duplicator:Start espera una lista de Models")
		return nil
	end
	if Options ~= nil and type(Options) ~= "table" then
		warn("Duplicator:Start espera Options como tabla")
		return nil
	end
	Options = Options or {}

	local Originals = table.clone(Models)
	local Job = setmetatable({}, DuplicatorJob)
	Job.Total = #Originals
	Job.Done = 0
	Job.Skipped = 0
	Job.NotProcessed = 0
	Job.State = "Running"
	Job.CancelRequested = false
	Job.FinishedState = false
	Job.DestroyOnFinish = Options.DestroyOnFinish == true
	Job.CleanupScheduled = false
	Job.FinishedFlag = false
	Job.CreateUndo = Options.CreateUndo ~= false
	Job.OnFinished = Options.OnFinished
	local DefaultMaxInFlight = self.Deps.MaxInFlight
	if DefaultMaxInFlight == nil and type(self.Operations.Deps) == "table" then
		DefaultMaxInFlight = self.Operations.Deps.MaxInFlight
	end
	Job.MaxInFlight = resolveMaxInFlight(Options.MaxInFlight, DefaultMaxInFlight)
	Job.Originals = Originals
	Job.Config = snapshotConfig(self:getConfig())
	Job.Copies = {}
	Job.Records = {}
	Job.Failures = {}
	Job.Finished = Instance.new("BindableEvent")

	local Entries = table.create(#Originals)
	local CopyConfigurations = Job.Config.CopyConfigurations
	for Index = 1, #Originals do
		local Original = Originals[Index]
		Entries[Index] = function()
			return self:resolveEntry(Original, CopyConfigurations)
		end
	end
	Job.Entries = Entries

	local BuildJob = self.Operations:Build(Entries, {
		CreateUndo = false,
		DestroyOnFinish = true,
		MaxInFlight = Job.MaxInFlight,
		OnFinished = function(Result)
			self:onBuildFinished(Job, Result)
		end,
	})
	Job.BuildJob = BuildJob
	return Job
end

function Duplicator:onBuildFinished(Job, BuildResult)
	if Job.BuildResult then
		return
	end
	Job.BuildResult = BuildResult
	task.spawn(function()
		local Ok, ErrorMessage = pcall(function()
			self:processBuildResult(Job, BuildResult)
		end)
		if not Ok then
			warn("Duplicator: error tras construir las copias: " .. tostring(ErrorMessage))
			self:finishJob(Job, "Failed", tostring(ErrorMessage))
		end
	end)
end

function Duplicator:processBuildResult(Job, BuildResult)
	local Items = BuildResult.Items or {}
	local Copies = {}
	local Records = {}
	local Failures = {}
	local LinkBlocks = {}
	local Skipped = 0
	local NotProcessed = 0

	for Index = 1, Job.Total do
		local Item = Items[Index]
		local Original = Job.Originals[Index]
		if Item == nil or Item.NotProcessed then
			NotProcessed += 1
		elseif Item.Ok then
			Copies[#Copies + 1] = Item.Model
			Records[#Records + 1] = Item.Record
			if ModelsInformation.IsLink(Original) then
				LinkBlocks[Index] = Item.Model
			end
		elseif Item.Skipped then
			Skipped += 1
		else
			Failures[#Failures + 1] = {
				Index = Index,
				Original = Original,
				Error = Item.Error or "Fallo desconocido",
			}
		end
	end

	Job.Copies = Copies
	Job.Records = Records
	Job.Failures = Failures
	Job.Skipped = Skipped
	Job.NotProcessed = NotProcessed
	Job.Done = BuildResult.Done or 0

	if not Job.CancelRequested and BuildResult.State ~= "Cancelled" then
		local LinkOk, LinkError = pcall(function()
			self:copyConnections(Job, LinkBlocks, Failures)
		end)
		if not LinkOk then
			warn("Duplicator: fallo al copiar enlaces: " .. tostring(LinkError))
			Failures[#Failures + 1] = {
				Index = nil,
				Original = nil,
				Error = tostring(LinkError),
			}
		end
	end
	Job.Done = BuildResult.Done or Job.Done

	local State = "Completed"
	if Job.CancelRequested or BuildResult.State == "Cancelled" then
		State = "Cancelled"
	elseif BuildResult.State == "Failed" then
		State = "Failed"
	end
	self:finishJob(Job, State, BuildResult.Error)
end

function Duplicator:callRemote(Job, Name, Failures, ...)
	local Arguments = table.pack(...)
	local Ok, Result, Status = pcall(function()
		return self.Operations:CallRemote(Name, table.unpack(Arguments, 1, Arguments.n))
	end)
	if not Ok then
		local Message = tostring(Result)
		warn("Duplicator: remote " .. tostring(Name) .. " fallo: " .. Message)
		Failures[#Failures + 1] = {
			Index = nil,
			Original = nil,
			Error = tostring(Name) .. ": " .. Message,
		}
		return nil, false
	end
	if Status == "timeout" then
		Failures[#Failures + 1] = {
			Index = nil,
			Original = nil,
			Error = tostring(Name) .. ": timeout",
		}
		return nil, false
	end
	return Result, true
end

function Duplicator:getConnectionList(Job, Name, Model, Failures)
	local Result, Ok = self:callRemote(Job, Name, Failures, Model)
	if not Ok or type(Result) ~= "table" then
		return {}
	end
	return Result
end

-- Copia enlaces como en el flujo original: hijos primero y padres externos al final.
function Duplicator:copyConnections(Job, LinkBlocks, Failures)
	local Config = Job.Config
	if not Config.CopyConnections then
		return
	end
	local OldToNew = {}
	local LinkPairs = {}
	for Index = 1, Job.Total do
		local NewBlock = LinkBlocks[Index]
		if NewBlock then
			local Original = Job.Originals[Index]
			OldToNew[Original] = NewBlock
			LinkPairs[#LinkPairs + 1] = { Old = Original, New = NewBlock }
		end
	end
	if #LinkPairs == 0 then
		return
	end
	self:notify("Copying connections...")
	local Budget = self.Budget or self.Operations.Budget
	local ParentsLinks = {}
	local ParentOrder = {}
	for _, Pair in ipairs(LinkPairs) do
		if Job.CancelRequested then
			return
		end
		local OldLink, NewLink = Pair.Old, Pair.New
		if Config.CopyInnerToInner or Config.CopyInnerToOuter then
			local ChildConnections = self:getConnectionList(Job, "GetChildConnections", OldLink, Failures)
			local NewLinkConnections = {}
			for _, Child in ipairs(ChildConnections) do
				local Mapped = OldToNew[Child]
				if Mapped then
					if Config.CopyInnerToInner then
						table.insert(NewLinkConnections, Mapped)
					end
				elseif Config.CopyInnerToOuter then
					table.insert(NewLinkConnections, Child)
				end
			end
			self:callRemote(Job, "SetConnections", Failures, NewLink, NewLinkConnections)
			if Budget then
				Budget:Step()
			end
		end
		if Config.CopyOuterToInner then
			local ParentConnections = self:getConnectionList(Job, "GetParentConnections", OldLink, Failures)
			for _, ParentLink in ipairs(ParentConnections) do
				if OldToNew[ParentLink] then
					continue
				end
				local Rebuilt = ParentsLinks[ParentLink]
				if not Rebuilt then
					local Existing = self:getConnectionList(Job, "GetChildConnections", ParentLink, Failures)
					Rebuilt = {}
					for _, Child in ipairs(Existing) do
						Rebuilt[#Rebuilt + 1] = Child
					end
					ParentsLinks[ParentLink] = Rebuilt
					ParentOrder[#ParentOrder + 1] = ParentLink
				end
				Rebuilt[#Rebuilt + 1] = NewLink
				if Budget then
					Budget:Step()
				end
			end
		end
	end
	if Config.CopyOuterToInner then
		for _, ParentLink in ipairs(ParentOrder) do
			if Job.CancelRequested then
				return
			end
			self:callRemote(Job, "SetConnections", Failures, ParentLink, ParentsLinks[ParentLink])
			if Budget then
				Budget:Step()
			end
		end
	end
	if Job.CancelRequested then
		return
	end
	self:notify("Connections copied!")
end

function Duplicator:finishJob(Job, State, ErrorMessage)
	if Job.FinishedState then
		return
	end
	Job.FinishedState = true
	Job.State = State

	local Copies = Job.Copies or {}
	local Failures = Job.Failures or {}
	local Records = Job.Records or {}

	local SelectCopies = self.Deps.SelectCopies
	if type(SelectCopies) == "function" and #Copies > 0 then
		local SelectOk, SelectError = pcall(SelectCopies, Copies)
		if not SelectOk then
			warn("Duplicator: SelectCopies fallo: " .. tostring(SelectError))
		end
	end

	if Job.CreateUndo and #Records > 0 then
		local Changes = { table.clone(Job.Originals) }
		for _, Record in ipairs(Records) do
			Changes[#Changes + 1] = Record
		end
		local UndoOk, UndoError = pcall(self.pushUndo, self, "add", Changes)
		if not UndoOk then
			warn("Duplicator: PushUndo fallo: " .. tostring(UndoError))
		end
	end

	local Result = {
		Copies = Copies,
		Failures = Failures,
		Total = Job.Total,
		Done = Job.Done,
		Succeeded = #Copies,
		Failed = #Failures,
		Skipped = Job.Skipped or 0,
		NotProcessed = Job.NotProcessed or 0,
		Cancelled = State == "Cancelled",
		State = State,
		Error = ErrorMessage,
	}
	Job.Result = Result

	if Job.Finished then
		local FireOk, FireError = pcall(function()
			Job.Finished:Fire(Result)
		end)
		if not FireOk then
			warn("Duplicator: Finished fallo: " .. tostring(FireError))
		end
	end
	if type(Job.OnFinished) == "function" then
		local CallOk, CallError = pcall(Job.OnFinished, Result)
		if not CallOk then
			warn("Duplicator: OnFinished fallo: " .. tostring(CallError))
		end
	end
	local function finalizeJob()
		Job:CleanupBuildJob()
		if Job.DestroyOnFinish and Job.Finished then
			Job.Finished:Destroy()
			Job.Finished = nil
		end
		Job.FinishedFlag = true
	end
	if Job.CleanupScheduled then
		return
	end
	Job.CleanupScheduled = true
	-- Deja entregar el Fire (diferido) y limpia tambien el job interno de Build.
	task.defer(function()
		task.wait()
		finalizeJob()
	end)
end

return Duplicator

end
packed__.modules[528] = function(...)
local script = packed__.instances[528]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GetExampleFunc = require(packed__.instances[572])
local Janitor = require(packed__.instances[445])
local SoundModule = require(packed__.instances[573])
local AllDataShared = require(packed__.instances[437])
local GlobalJanitor = AllDataShared.GlobalJanitor
local Bindables = require(packed__.instances[556])

local NotificationScreenGui = script.NotificationScreenGui
local NotificationContainer = NotificationScreenGui.NotificationContainer
local NotificationExample = GetExampleFunc(NotificationContainer.NotificationExample)
GlobalJanitor:AddInstance(NotificationScreenGui,nil,{Destruir = true})
NotificationScreenGui.Parent = AllDataShared.PlayerGui

local UniqueIdCreator = require(packed__.instances[554])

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
packed__.modules[546] = function(...)
local script = packed__.instances[546]

local Scheduler = {}
Scheduler.__index = Scheduler

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[445])
local WaitForAll = require(packed__.instances[574])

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
local variableToString = require(packed__.instances[575])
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
packed__.modules[547] = function(...)
local script = packed__.instances[547]
-- Description: Shared state of the MapStealer safe data saving mode.
-- Enabled = data only in memory; Deferred = DataSaver does not read files yet.
-- No dependencies; required by DataSaver, MapStealer and SafeModeUI.

local module = {}

module.Enabled = false
module.Deferred = false

return module

end
packed__.modules[548] = function(...)
local script = packed__.instances[548]
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Notification = require(packed__.instances[528])
local SchedulerSystem = require(packed__.instances[546])
local AllDataShared = require(packed__.instances[437])
local WaitPerWorking = require(packed__.instances[549])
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
packed__.modules[549] = function(...)
local script = packed__.instances[549]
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
packed__.modules[550] = function(...)
local script = packed__.instances[550]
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
packed__.modules[551] = function(...)
local script = packed__.instances[551]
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
packed__.modules[552] = function(...)
local script = packed__.instances[552]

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
packed__.modules[553] = function(...)
local script = packed__.instances[553]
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
packed__.modules[554] = function(...)
local script = packed__.instances[554]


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
packed__.modules[555] = function(...)
local script = packed__.instances[555]
local module = {}

module.DebugState = false



function module.SetGeneralDebugState(State)
	module.DebugState = State
	print("DebugState: ",module.DebugState)
end

function module.AdvancedDebugPrint(SecondCondition:boolean?,Name:string,...)
	if not SecondCondition and not module.DebugState then return end
	local DataToPrint = {...}
	local FinalString = "\n"
	for i, child in ipairs(DataToPrint) do
		FinalString =  FinalString .. tostring(child) .. "\n"
	end
	local Data = {}

	for Index = 2, 1000 do
		local source = debug.info(Index, "s")
		local line = debug.info(Index, "l")
		local msg = debug.info(Index, "n")

		if msg and #msg == 0 then
			msg = "Unknown"
		end

		if not source or not line or not msg then break end

		Data[Index-1] = {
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
	print("[" .. Name .. "]" .. FinalString)
	table.clear(DataToPrint)

end

function module.NormalDebugPrint(Condition:boolean,Name:string,...)
	if not Condition and not module.DebugState then return end
	local DataToPrint = {...}
	local FinalString = "|"
	for i, child in ipairs(DataToPrint) do
		FinalString =  FinalString .. tostring(child) .. "|"
	end
	print("[" .. Name .. "]: " .. FinalString)
end

return module
end
packed__.modules[556] = function(...)
local script = packed__.instances[556]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[445])
local AllDataShared = require(packed__.instances[437])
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
packed__.modules[561] = function(...)
local script = packed__.instances[561]
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Stats = game:GetService("Stats")
local LogService = game:GetService("LogService")
local Janitor = require(packed__.instances[445])
local variableToString = require(packed__.instances[575])
local CreateApplicationUI = require(packed__.instances[576])
local ConfigurationsBuilder = require(packed__.instances[619])
local AllDataShared = require(packed__.instances[437])
local ScriptJanitor = AllDataShared.GlobalJanitor
local Bindables = require(packed__.instances[556])

local Bindable = Bindables.CreateAndGetEvent("CustomConsoleFuncs")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UIFuncs = require(packed__.instances[448])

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
packed__.modules[571] = function(...)
local script = packed__.instances[571]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Bindables = require(packed__.instances[556])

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
packed__.modules[572] = function(...)
local script = packed__.instances[572]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AllDataShared = require(packed__.instances[437])
local GlobalJanitor = AllDataShared.GlobalJanitor

local function GetExample<T>(Example:T & GuiObject):T
	Example.Parent = nil
	GlobalJanitor:AddInstance(Example,nil,{Destruir = true})
	return Example
end

return GetExample
end
packed__.modules[573] = function(...)
local script = packed__.instances[573]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[445])
local AllDataShared = require(packed__.instances[437])
local GlobalJanitor = AllDataShared.GlobalJanitor
local UniqueIdCreator = require(packed__.instances[554])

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
packed__.modules[574] = function(...)
local script = packed__.instances[574]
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
packed__.modules[575] = function(...)
local script = packed__.instances[575]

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
packed__.modules[576] = function(...)
local script = packed__.instances[576]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UIFuncs = require(packed__.instances[448])
local GetExampleFunc = require(packed__.instances[572])
local AllDataShared = require(packed__.instances[437])
local Janitor = require(packed__.instances[445])
local SaveFramesData = require(packed__.instances[443])
local UniqueIdCreator = require(packed__.instances[554])
local TableModule = require(packed__.instances[552])

local MultiFind = require(packed__.instances[666])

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
packed__.modules[619] = function(...)
local script = packed__.instances[619]
local module = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(packed__.instances[445])
local Bindables = require(packed__.instances[556])
local TweenService = game:GetService("TweenService")
local UIFuncs = require(packed__.instances[448])
local AllDataShared = require(packed__.instances[437])
local globalJanitor = AllDataShared.GlobalJanitor
local UserInputService = game:GetService("UserInputService")

local GetExampleFunc = require(packed__.instances[572])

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
packed__.modules[666] = function(...)
local script = packed__.instances[666]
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
for _, child in packed__.scripts do
	if child.client == game:GetService("RunService"):IsClient() then
		task.defer(child.run)
	end
end
print("Iniciando script principal...")
while time() < 3 do
	task.wait(1)
end

print("starting inyecting")

--roblox services
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local Debris = game:GetService("Debris")
local CollectionService = game:GetService("CollectionService")
local VirtualUser = game:GetService("VirtualUser")
local StarterGui = game:GetService("StarterGui")
local AvatarEditorService = game:GetService("AvatarEditorService")

--Player
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local Mouse = Player:GetMouse()
local PlayerCamera = workspace:WaitForChild("Camera")

local DataSaver = require(packed__.instances[435])
local AllDataShared = require(packed__.instances[437])

local PiggyNewModules = nil
local ModelsInformation = require(packed__.instances[438])
local AlignmentSystem = require(packed__.instances[439])
local ModelsSelection = require(packed__.instances[440])
local BoxSelector = require(packed__.instances[441])
local SelectionVisualsModule = require(packed__.instances[442])

local GlobalJanitor = AllDataShared.GlobalJanitor
local SaveFramesData = require(packed__.instances[443])
local toClipBoard = require(packed__.instances[444])


--Si no eres desarrollador no te recomiendo activar esto, solo consumira ram de forma innecesaria
--If you're not a developer, I don't recommend enabling this; it will only consume RAM unnecessarily.
local DebugState: boolean = false

local function SetGeneralDebugState(State)
	DebugState = State
	print("DebugState: ",DebugState)
end

local function AdvancedDebugPrint(SecondCondition:boolean?,Name:string,...)
	if not SecondCondition and not DebugState then return end
	local DataToPrint = {...}
	local FinalString = "\n"
	for i, child in ipairs(DataToPrint) do
		FinalString =  FinalString .. tostring(child) .. "\n"
	end
	local Data = {}

	for Index = 2, 1000 do
		local source = debug.info(Index, "s")
		local line = debug.info(Index, "l")
		local msg = debug.info(Index, "n")

		if msg and #msg == 0 then
			msg = "Unknown"
		end

		if not source or not line or not msg then break end

		Data[Index-1] = {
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
	print("[" .. Name .. "]" .. FinalString)
	table.clear(DataToPrint)

end

local function NormalDebugPrint(Condition:boolean,Name:string,...)
	if not Condition and not DebugState then return end
	local DataToPrint = {...}
	local FinalString = "|"
	for i, child in ipairs(DataToPrint) do
		FinalString =  FinalString .. tostring(child) .. "|"
	end
	print("[" .. Name .. "]: " .. FinalString)
end

--modules

local UniqueIDCreator = (function()

	local module = {}

	local UniqueID = 0

	function module.GenerateID(InitialString:string?,FinalString:string?)
		InitialString = (InitialString or "ID") .. ": ["
		FinalString = (FinalString or "") .. "]"

		UniqueID += 1

		return InitialString .. UniqueID .. FinalString
	end

	return module

end)()

--Janitor EZ
local Janitor = require(packed__.instances[445])
local Pooling = require(packed__.instances[446])


local WaitFunc = (function()
	local module = {}

	local WaitObject = {}

	function module.new(Frames:number)
		local self = setmetatable({}, {__index = WaitObject})
		self.Number = 0
		self.Frames = Frames or 5
		return self :: WaitObject
	end

	function WaitObject.Wait(self:WaitObject)
		self.Number += 1
		while self.Number >= self.Frames do
			self.Number -= self.Frames
			task.wait()
		end
	end

	function WaitObject.SetCalculatePerFrame(self:WaitObject,NewFrames:number)
		self.Frames = NewFrames
		self.Number = 0
	end

	type WaitObject = typeof(WaitObject) & {

	}

	return module
end)()

local function safeDiv(a, b)
	return b ~= 0 and a / b or 0
end

-- Delegado a ModelsInformation; conserva la firma (escala, tamano inicial, actual).
local GetScale = ModelsInformation.GetScale

local OwnerValue = ReplicatedStorage:FindFirstChild("Owner")
local TeamBuilders = ReplicatedStorage:FindFirstChild("TeamBuilders")
local GameRunning = ReplicatedStorage:FindFirstChild("GameRunning")
local function PlayerHasAdmin(TargetPlayer:Player)
	local function GetOwner()
		return tostring(OwnerValue and OwnerValue.Value or Player.Name)
	end
	local Name = tostring(TargetPlayer.Name)
	if RunService:IsStudio() or Name == GetOwner() then
		return "Owner"
	end
	for i, child in ipairs(TeamBuilders:GetChildren()) do
		if Name == child.Name then
			return "Builder"
		end
	end
end

local function PlayerIsOwner(PlayerTargeted)
	local AdminType = PlayerHasAdmin(PlayerTargeted)
	return AdminType and AdminType == "Owner"
end

local function PlayerIsBuilder(PlayerTargeted)
	local AdminType = PlayerHasAdmin(PlayerTargeted)
	return AdminType and AdminType == "Builder"
end

local function PlayerCanBuild(PlayerTargeted)
	local GameIsRunning 
	if GameRunning then
		GameIsRunning = GameRunning.Value
	else
		GameIsRunning = false
	end
	local result = PlayerHasAdmin(PlayerTargeted) and not GameIsRunning
	return result
end

-- Envuelve ResizeBlock con el permiso de construccion del jugador local.
local function ResizeModel(Model, Size, IsScale)
	if not PlayerCanBuild(Player) then return end
	return ModelsInformation.ResizeBlock(Model, Size, IsScale)
end

--Screengui
--
--
--
--
--
--
--
--siempre se me pierde puta screengui
--
--
local ScreenGui = script.ScreenGui
ScreenGui.Enabled = false
ScreenGui.Parent = PlayerGui

local Examples = ScreenGui:FindFirstChild("Examples")
GlobalJanitor:AddTask(
	function()
		StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
	end,nil,{Destruir = true}
)
GlobalJanitor:LinkToInstance(ScreenGui,nil,{Destruir = true, DestroyInstance = true})
local GeneralPoolObject = Pooling.new(nil,"General pool")
GlobalJanitor:AddJanitor(GeneralPoolObject.PoolJanitor,nil,{Destruir = true, DestruirTarget = true})

--Sound moudle, servira para generar sonidos y eso
local SoundModule = (function()
	local module = GeneralPoolObject:GetArray()

	function module.GetNewSound(SoundId:number)
		local Sound = Instance.new("Sound")
		Sound.Parent = workspace
		Sound.SoundId = "rbxassetid://"..SoundId
		GlobalJanitor:AddInstance(Sound, nil,{Destruir = true})
		return Sound
	end

	return module
end)()

-- tabla de Configurations123
local configurationsDataSaver = DataSaver.GetFunctionsWithID("Configurations",{
	--UI personalization
	UIColor1 = Color3.fromRGB(255, 148, 148),
	UITransparency1 = 0,

	UIColor2 = Color3.fromRGB(163, 75, 75),
	UITransparency2 = 0.8,

	BarColor = Color3.fromRGB(165, 79, 79),
	BarTransparency = 0,

	NotificationColor = Color3.fromRGB(255, 255, 255),
	NotificationTransparency = 0.5,

	--Tools personalization

	addBaseColor = Color3.new(0, 0, 1),

	copycolorBaseColor = Color3.new(0.0392157, 1, 0.439216),

	destroyBaseColor = Color3.new(1, 0.0313725, 0.0470588),

	recolorBaseColor = Color3.new(0.717647, 0, 1),

	selectionBaseColor = Color3.new(0, 0.917647, 1),
	selectionSelectedColor = Color3.new(0, 0.6, 1),

	positionBaseColor = Color3.new(0, 1, 1),
	positionSelectedColor = Color3.new(0.235294, 0, 1),
	positionHandlesColor = Color3.new(0.235294, 0, 1),

	resizeBaseColor = Color3.new(1, 0.784314, 0),
	resizeSelectedColor = Color3.new(0.72549, 0.568627, 0),
	resizeHandlesColor = Color3.new(0.72549, 0.568627, 0),

	roteBaseColor = Color3.new(0, 1, 0),
	roteSelectedColor = Color3.new(0.160784, 0.596078, 0),

	--Sonidos

	--Extra
	BannedPlayers = GeneralPoolObject:GetArray(),
	Waypoints = GeneralPoolObject:GetArray(),
	Notes = GeneralPoolObject:GetArray(),
	NOtificacionAlPlayerEntrar = true,
	NotificacionAlPlayerLikear = true,
	AntiAfkState = false,
	ReplicationPerFrame = 5,
	FrameBudgetPercent = 20,

	--multiselector box
	MultiSelectorDistanceLimit = 1125,
	MultiSelectorBoxEnabled = false,
	MultiSelectionEnabled = false,

	--duplicar
	CopiarConfiguracionesAlDuplicar = true,
	CopiarConexionesAlDuplicar = true,
	CopiarConexionesDeInteriorAInterior = true,
	CopiarConexionesDeExteriorAinterior = true,
	CopiarConexionesDeInteriorAExterior = true,

	--links
	RemoveAutomaticallyLinksLimits = true,

	--rote
	RotarseDesdeCentro = false,
	RotarIndividualmente = false,

	--add
	AddToolsRoteTheModel = false,

	--general
	PrecisionMode = false,

	--redimensionar
	EstirarEnAmbosEjes = false,
	Alinear = true,
	EstirarProporcionalmente = false,
	EstirarProporcionalmenteEnGrupo = false,
	ScaleChangesPosition = false,

	--selector

	--Notifications
	NotificationMinLifetime = 0,
	MaxNotificationLog = 50,
	NotificationSound = 139308638407157,
})

local Configurations = configurationsDataSaver.Get()
if Configurations.Alinear == nil then
	Configurations.Alinear = true
end
if type(Configurations.FrameBudgetPercent) ~= "number" then
	Configurations.FrameBudgetPercent = 20
end
Configurations.FrameBudgetPercent = math.clamp(Configurations.FrameBudgetPercent, 5, 60)
local FrameBudget = require(packed__.instances[447]).new(Configurations.FrameBudgetPercent)

GlobalJanitor:AddTask(function()
	configurationsDataSaver.Update(function(OldData: {any}?): {any}? 
		return Configurations
	end)
end,nil,{Destruir = true})
GlobalJanitor:AddThread(task.spawn(function()
	while true do
		task.wait(10)
		configurationsDataSaver.Update(function(OldData: {any}?): {any}? 
			return Configurations
		end)
	end
end),nil,{Destruir = true})


--UI funcs
local UIFuncs = (function()
	local UIFuncsReal = require(packed__.instances[448])
	local module = {}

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

	----------------------------------------------------------------
	-- 📌 2. APLICAR GUI INSET CORRECTAMENTE
	----------------------------------------------------------------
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

	local function GetObject(ObjectName:string):TextButton
		local Example = Examples:FindFirstChild(ObjectName)
		if not Example then
			error("No esta objeto imbecil, programa bien 🤓😭😭🥀🥀")
		end
		GlobalJanitor:AddInstance(Example,nil,{Destruir = true})
		Example.Visible = true
		Example.Parent = nil
		return Example
	end

	local ScrollingFrameExampleToFuncs = Examples.ScrollingFrameExampleToFuncs
	GlobalJanitor:AddInstance(ScrollingFrameExampleToFuncs,nil,{Destruir = true})
	ScrollingFrameExampleToFuncs.Visible = true
	ScrollingFrameExampleToFuncs.Parent = nil

	local function GetScrollingFrame(Frame:Frame)
		local ScrollingFrame = Frame:FindFirstChild("ScrollingFrameExampleToFuncs")
		if not ScrollingFrame then
			ScrollingFrame = ScrollingFrameExampleToFuncs:Clone()
			ScrollingFrame.Parent = Frame
		end
		return ScrollingFrame
	end

	local MenuRemoverExample = GetObject("MenuRemoverExample")

	function module.AddMenuRemover(Frame:Frame):TextButton
		local ScrollingFrame = GetScrollingFrame(Frame)
		local MenuRemover = ScrollingFrame:FindFirstChild("MenuRemoverExample")
		if not MenuRemover then
			MenuRemover = MenuRemoverExample:Clone()
			MenuRemover.Parent = ScrollingFrame

			local FrameJanitor = Janitor.new("Menu remover")
			FrameJanitor:LinkToInstance(MenuRemover,nil,{Destruir = true,DestroyInstance = true})
			GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

			FrameJanitor:AddConnection(MenuRemover.MouseButton1Up:Connect(function()
				Frame.Visible = false
			end),nil,{Destruir = true})
		end
		return MenuRemover
	end

	local MenuNumber = 0

	local MenuDraggerExample = GetObject("MenuDraggerExample")

	function module.AddMenuDragger(Frame:Frame)
		UIFuncsReal.SetButtonDragger(Frame,Frame)
	end

	local MenuResizerExample = GetObject("MenuResizerExample")

	function module.AddMenuResizer(Frame:Frame)
		UIFuncsReal.SetButtonResizer(Frame)
	end

	local MinimizeExample = GetObject("MinimizeExample")
	local MaximixeExample = GetObject("MaximixeExample")

	function module.AddMenuMinimizer(Frame:Frame)
		local ScrollingFrame = GetScrollingFrame(Frame)
		local MenuMinimizer = ScrollingFrame:FindFirstChild("MinimizeExample") :: TextButton
		if not MenuMinimizer then
			MenuMinimizer = MinimizeExample:Clone()
			MenuMinimizer.Parent = ScrollingFrame

			local FrameJanitor = Janitor.new("Menu remover")
			FrameJanitor:LinkToInstance(MenuMinimizer,nil,{Destruir = true,DestroyInstance = true})
			GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

			FrameJanitor:AddConnection(MenuMinimizer.MouseButton1Click:Connect(function()
				FrameJanitor:Cleanup()
				Frame.Visible = not Frame.Visible
				local Cloned = MaximixeExample:Clone()
				Cloned.Position = UDim2.fromOffset(
					Frame.AbsolutePosition.X,
					Frame.AbsolutePosition.Y
				)
				Cloned.Parent = ScreenGui
				FrameJanitor:AddInstance(Cloned,nil,{})
				FrameJanitor:AddConnection(
					Cloned.MouseButton1Click:Once(function()
						Cloned:Destroy()
						FrameJanitor:Cleanup()
						Frame.Visible = true
					end),nil,{}
				)
				FrameJanitor:AddConnection(
					Frame.Changed:Connect(function(property)
						if property == "Visible" then
							Frame.Visible = false
						end
					end),nil,{}
				)
			end),nil,{Destruir = true})
		end
		return MenuMinimizer
	end

	local ActualmenteViendo = nil
	local ExtraInformationTextlabel = ScreenGui.ExtraInformation
	--Funcion para hacer que el frame otorgado tenga un mensaje de informacion
	function module.SetExtraInformationMessage(Frame:GuiButton,Information:string)

		Information = Information or ""

		local function OnMouseEnter()
			ActualmenteViendo = Frame
			ExtraInformationTextlabel.Visible = true
			ExtraInformationTextlabel.Text = Frame:GetAttribute("ExtraInformation")
		end

		if Frame:GetAttribute("ExtraInformation") then 
			Frame:SetAttribute("ExtraInformation",Information)	

			if ActualmenteViendo == Frame then
				OnMouseEnter()
			end

			return
		end
		Frame:SetAttribute("ExtraInformation",Information)

		local FrameJanitor = Janitor.new("Menu remover")
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		FrameJanitor:AddConnection(
			Frame.MouseEnter:Connect(OnMouseEnter),nil,{Destruir = true}
		)
		FrameJanitor:AddConnection(
			Frame.MouseLeave:Connect(function()
				ActualmenteViendo = nil
				ExtraInformationTextlabel.Visible = false
			end),nil,{Destruir = true}
		)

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
	function module.GetMousePercentageInBar(bar: GuiObject): number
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

	return module
end)()

--event module
local EventModule = (function()

	local EventModule = {}

	local Folder = Instance.new("Folder") 
	Folder.Parent = ReplicatedStorage
	Folder.Name = "Events"

	function EventModule.GetEvent() : BindableEvent
		local Event = Instance.new("BindableEvent")
		Event.Parent = ScreenGui
		GlobalJanitor:AddInstance(Event,nil,{Destruir = true})
		return Event :: BindableEvent
	end

	return EventModule

end)()


--Notification system
local Notification = (function()
	local module = {}

	module.OnNotificationLaunched = EventModule.GetEvent()

	local NotificationFrame = ScreenGui.NotificationFrame
	local NotificationExample = Examples.NotificationExample
	NotificationExample.Visible = true
	GlobalJanitor:AddInstance(NotificationExample,nil,{Destruir = true})
	NotificationExample.Parent = nil

	local ActualNotification = 0

	function module.Notify(Text:string,NotificationLife:number?,TextColor:Color3?)
		if not Text or not tostring(Text) then
			return
		end
		local NewSound = SoundModule.GetNewSound(Configurations.NotificationSound)
		NotificationLife = (NotificationLife or 5) + Configurations.NotificationMinLifetime
		TextColor = TextColor or Color3.new(1, 1, 1)

		ActualNotification += 1
		local ThisNotificationNumber = ActualNotification

		local Notification = NotificationExample:Clone()
		Notification.Parent = NotificationFrame
		Notification.LayoutOrder = ThisNotificationNumber
		NewSound:Play()

		local TextLabel = Notification.TextLabel
		TextLabel.Text = Text
		TextLabel.TextColor3 = TextColor

		local conn = UIFuncs.AddMenuRemover(Notification)

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Notification,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		FrameJanitor:AddConnection(
			conn.MouseButton1Up:Connect(function()
				if not FrameJanitor then return end
				FrameJanitor:Destroy()
			end),nil,{Destruir = true}
		)
		FrameJanitor:AddThread(
			task.delay(NotificationLife,function()
				if not FrameJanitor then return end
				FrameJanitor:Destroy()
			end),nil,{Destruir = true}
		)
		module.OnNotificationLaunched:Fire(Text,TextColor)
		return Notification
	end

	return module
end)()	

--basic build functions
local RemotesSimplificados = (function() 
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

	function Functions.Build(
		block:Model,
		Position:CFrame,
		Color:BrickColor,
		Material:Enum.Material
	):Model
		if not PlayerCanBuild(Player) then return end
		assert(block, "No block")
		assert(Position, "No Position")
		assert(Color, "No Color")
		assert(Material, "No Material")

		return BuildRemote:InvokeServer(
			block,
			Position,
			Color,
			Material
		)

	end

	function Functions.Fill(
		block:Model,
		Color:BrickColor,
		Material:Enum.Material
	):nil		
		if not PlayerCanBuild(Player) then return end
		assert(block, "No block")
		assert(Color, "No Color")
		assert(Material, "No Material")
		return FillRemote:InvokeServer(
			block,
			Color,
			Material
		)
	end

	function Functions.GetConfigs(
		block:Model
	): (BrickColor,string)
		if not PlayerCanBuild(Player) then return end
		assert(block, "No block")
		return block:GetAttribute("Color"), block:GetAttribute("Material")
	end

	function Functions.Destroy(
		block:Model
	)
		if not PlayerCanBuild(Player) then return end
		assert(block, "No block")
		return DestroyRemote:InvokeServer(
			block
		)
	end

	function Functions.Resize(
		block:Model,
		Position:CFrame,
		Size:Vector3
	):boolean
		if not PlayerCanBuild(Player) then return end
		assert(block, "No block")
		assert(Position, "No Position")
		assert(Size, "No Size")
		local OriginalPosition = block:GetPivot()
		local OriginalSize = block:GetExtentsSize()
		block:PivotTo(Position)
		ResizeModel(block,Size)

		local Children = block:GetChildren()

		local RealChildren = table.create(#Children)
		for i, child in ipairs(Children) do
			if child:IsA("BasePart") then
				RealChildren[#RealChildren+1] = child
			end
		end
		table.clear(Children)
		local Data = table.create(#RealChildren*3)
		for i, child in ipairs(RealChildren) do
			local realI = i*3
			Data[realI-2] = child
			Data[realI-1] = child.CFrame
			Data[realI] = child.Size
		end
		table.clear(RealChildren)

		block:PivotTo(OriginalPosition)
		ResizeModel(block,OriginalSize)
		local success, data = pcall(function()			
			return ResizeRemote:InvokeServer(
				block,
				Data
			)
		end)

		if success then
			return data
		else
			warn("Error al redimensionar el bloque:", data) -- Muestra el mensaje de error
		end

	end

	function Functions.Move(
		block:Model,
		Position:CFrame
	):nil
		if not PlayerCanBuild(Player) then return end
		assert(block,"No block")
		assert(Position,"No Position")
		return MoveRemote:InvokeServer(
			block,
			Position
		)

	end

	function Functions.SetSettings(
		block:Model,
		TableOfConfigurations:{
			[string]:any
		}
	)
		if not PlayerCanBuild(Player) then return end
		assert(block,"No block")
		UpdateBlockSettings:InvokeServer(block,TableOfConfigurations)
	end

	function Functions.SetConnections(
		block:Model,
		TableOfConnections:{
			[number]:Model
		}
	)
		if not PlayerCanBuild(Player) then return end
		assert(block,"No block")
		UpdateBlockLink:InvokeServer(block,TableOfConnections)
	end

	function Functions.GetParentConnections(
		block:Model
	)
		if not PlayerCanBuild(Player) then return end
		assert(block,"No block")
		return GetParentLinks:InvokeServer(block)
	end

	function Functions.GetChildConnections(
		block:Model
	)
		if not PlayerCanBuild(Player) then return end
		assert(block,"No block")
		return GetChildLinks:InvokeServer(block)
	end

	function Functions.KickPlayer(
		PlayerToKick:Player
	)
		if not PlayerIsOwner(Player) then return end
		assert(PlayerToKick,"No Player")
		local result = Kick:InvokeServer(PlayerToKick.Name)

		Notification.Notify(result)

		return result
	end

	return Functions
end)()

--Eventos
local Events = {
	ModelChanged = EventModule.GetEvent(),
	StateChanged = EventModule.GetEvent(),
	MaterialChanged = EventModule.GetEvent(),
	BrickColorChanged = EventModule.GetEvent(),
	WorldStateChanged = EventModule.GetEvent(),
	RotationOffsetChanged = EventModule.GetEvent(),
	ConfigurationIsChanged = EventModule.GetEvent(),
	OnPlayerBanned = EventModule.GetEvent(),
}

local ControlsManager = (function()
	local module = {}

	module.PressingKeysIsChanged = EventModule.GetEvent()

	local ActualPressingsKeys = GeneralPoolObject:GetArray()
	GlobalJanitor:AddTask(function()
		table.clear(ActualPressingsKeys)
	end,nil,{Destruir = true})
	GlobalJanitor:AddConnection(UserInputService.InputBegan:Connect(function(Key)
		local UserInputType = Key.UserInputType
		if 
			UserInputType == Enum.UserInputType.MouseMovement or
			UserInputType == Enum.UserInputType.MouseButton1 or
			UserInputType == Enum.UserInputType.MouseButton2 or
			UserInputType == Enum.UserInputType.MouseButton3 or
			UserInputType == Enum.UserInputType.MouseWheel
		then
			return
		end

		for i, child in pairs(ActualPressingsKeys) do
			if not child then continue end
			if child[1] then
				child[1] = false
			end
		end
		ActualPressingsKeys[Key.KeyCode] = {true}
		module.PressingKeysIsChanged:Fire()
	end),nil,{Destruir = true})
	GlobalJanitor:AddConnection(UserInputService.InputEnded:Connect(function(Key)
		ActualPressingsKeys[Key.KeyCode] = nil
		module.PressingKeysIsChanged:Fire()
	end),nil,{Destruir = true})

	function module.CheckIfIsPressingAndNew(Table:{Enum.KeyCode})

		if #Table <= 0 then
			return false
		end

		local New = false
		for _,Key in pairs(Table) do
			local information = ActualPressingsKeys[Key]
			if not information then
				return false
			end
			if information[1] then
				New = true
			end
		end

		return New
	end

	function module.CheckIfIsPressing(Table:{Enum.KeyCode})

		if #Table <= 0 then
			return false
		end

		for _,Key in pairs(Table) do
			if not ActualPressingsKeys[Key] then
				return false
			end
		end

		return true
	end

	return module
end)()

local Mobile = (function()
	local module = {}

	function module.IsMobile()
		return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
	end

	function module.SensibilityState(state)
		if module.IsMobile() and not state then
			PlayerCamera.CameraType = Enum.CameraType.Scriptable
		else
			PlayerCamera.CameraType = Enum.CameraType.Custom
		end
	end
	GlobalJanitor:AddTask(function()
		PlayerCamera.CameraType = Enum.CameraType.Custom
	end,nil,{Destruir = true})

	return module
end)()

local PlayerListModule = require(packed__.instances[453])

do

	if not RunService:IsStudio() then
		GlobalJanitor:AddConnection(TeamBuilders.ChildAdded:Connect(PlayerListModule.UpdateAllTags),nil,{Destruir = true})
		GlobalJanitor:AddConnection(TeamBuilders.ChildRemoved:Connect(PlayerListModule.UpdateAllTags),nil,{Destruir = true})
	end

	PlayerListModule.GetIconsEvent.Event:Connect(function(TargetPlayer)
		local AdminType = PlayerHasAdmin(TargetPlayer)
		if AdminType then
			if AdminType == "Owner" then
				PlayerListModule.CreateIcon(TargetPlayer,112352744088491,"Owner")
			elseif AdminType == "Builder" then
				PlayerListModule.CreateIcon(TargetPlayer,11860859170,"Builder")
			end
		end
	end)

	PlayerListModule.AddDeveloperPlayerID(346475255)
	PlayerListModule.AddDeveloperPlayerID(606723718)
	PlayerListModule.AddDeveloperPlayerID(752439820)
	PlayerListModule.AddDeveloperPlayerID(60231201)
	PlayerListModule.AddDeveloperPlayerID(21823494)
	PlayerListModule.AddDeveloperPlayerID(1636920472)

	PlayerListModule.BuildFuncs.AddButton(
		"Kick",
		90959211135421,
		11,
		function(targ) 
			return targ ~= Player and PlayerIsOwner(Player)
		end,
		function(PlayerTargeted)
			Notification.Notify(
				RemotesSimplificados.KickPlayer(PlayerTargeted),5
			)
		end
	)

	PlayerListModule.BuildFuncs.AddButton(
		"Ban",
		78105527764905,
		11,
		function(targ) 
			return targ ~= Player and PlayerIsOwner(Player)
		end,
		function(PlayerTargeted:Player)
			Events.OnPlayerBanned:Fire(PlayerTargeted)
		end
	)

	PlayerListModule.BuildFuncs.AddToggle(
		"Player has build (don't work yet)",
		11860859170,
		11,
		function(targ) 
			return targ ~= Player and PlayerIsOwner(Player), PlayerHasAdmin(targ)
		end,
		function(PlayerTargeted:Player,State)

		end
	)

	PlayerListModule.BuildFuncs.AddButton(
		"Teleport",
		12941020168,
		11,
		function(targ) 
			return targ ~= Player and PlayerHasAdmin(Player)
		end,
		function(PlayerTargeted:Player)
			local character = Player.Character
			if not character then return end
			local TargetedCharacter = PlayerTargeted.Character
			if not TargetedCharacter then return end
			character:PivotTo(TargetedCharacter:GetPivot())
		end
	)

	PlayerListModule.BuildFuncs.AddButton(
		"See",
		7035631382,
		11,
		function(targ) 
			return PlayerHasAdmin(Player)
		end,
		function(PlayerTargeted:Player)
			local TargetedCharacter = PlayerTargeted.Character
			if not TargetedCharacter then return end
			local Humanoid = TargetedCharacter:FindFirstChildOfClass("Humanoid")
			if not Humanoid then return end
			PlayerCamera.CameraSubject = Humanoid
			Player.ReplicationFocus = Humanoid
		end
	)
	PlayerListModule.BuildFuncs.AddSeparator(
		12,
		function(targ) 
			return PlayerHasAdmin(Player)
		end
	)

	PlayerListModule.Start()
end

local ConfigurationsConns = GeneralPoolObject:GetArray()

local ColorSelector = (function()

	local module = {}

	local ColorSelector = Examples.ColorSelector
	ColorSelector.Visible = false
	module.ActualColor = Color3.new(1,1,1)

	local Buttons = ColorSelector.Buttons
	local Cancel = Buttons.Cancel
	local Confirm = Buttons.Confirm

	local HexTextBox = ColorSelector.Hex.TextBox
	local function HexToColor3(hex: string): Color3
		-- Quitar el "#" si existe
		hex = hex:gsub("#", "")

		-- Soporte para formato corto (#FFF)
		if #hex == 3 then
			hex = hex:sub(1,1)..hex:sub(1,1)
				..hex:sub(2,2)..hex:sub(2,2)
				..hex:sub(3,3)..hex:sub(3,3)
		end

		-- Validación básica
		if #hex ~= 6 then
			Notification.Notify("Invalid hex ID:3.1.1",3,Color3.new(1, 0, 0.0156863))
			return
		end

		-- Convertir a números
		local r = tonumber(hex:sub(1,2), 16)
		local g = tonumber(hex:sub(3,4), 16)
		local b = tonumber(hex:sub(5,6), 16)

		return Color3.fromRGB(r, g, b)
	end

	local ColorSelectorContainer = ColorSelector.ColorSelectorContainer

	local OscuridadBar = ColorSelectorContainer.OscuridadBar
	local OscuridadBarSelect = OscuridadBar.OscuridadBarSelect

	local PaletaColorImagen = ColorSelectorContainer.PaletaColorImagen
	local PaletaColorImagenSelect = PaletaColorImagen.PaletaColorImagenSelect

	local ResultFrame = ColorSelectorContainer.ResultFrame

	local RecentColors = ColorSelectorContainer.RecentColors
	local RecentColorTemplate = RecentColors.RecentColorTemplate
	local AllColors = GeneralPoolObject:AddArray({RecentColorTemplate})
	GlobalJanitor:AddTask(function()
		table.clear(AllColors)
	end,nil,{Destruir = true})
	for i = 1, 27 do
		local RecentColor = RecentColorTemplate:Clone()
		RecentColor.Parent = RecentColors
		RecentColor.LayoutOrder += i
		table.insert(AllColors,RecentColor)
	end

	function module.AddRecentColor(color: Color3)
		local previousColor = color

		for i, child in ipairs(AllColors) do
			local currentColor = child.BackgroundColor3
			child.BackgroundColor3 = previousColor
			previousColor = currentColor
		end
	end

	local function Color3ToHex(color: Color3): string
		local r = math.floor(color.R * 255)
		local g = math.floor(color.G * 255)
		local b = math.floor(color.B * 255)

		return string.format("#%02X%02X%02X", r, g, b)
	end
	local function UpdateAspect(color:Color3,ColorOriginal:Color3)
		local h, s, v = color:ToHSV()

		--paleta
		do
			local cx = PaletaColorImagen.AbsolutePosition.X + PaletaColorImagen.AbsoluteSize.X/2
			local cy = PaletaColorImagen.AbsolutePosition.Y + PaletaColorImagen.AbsoluteSize.Y/2
			local radius = PaletaColorImagen.AbsoluteSize.X/2 * s

			local angle = (1 - h) * math.pi * 2
			local px = cx - math.cos(angle) * radius
			local py = cy - math.sin(angle) * radius


			PaletaColorImagenSelect.Position = UDim2.new(
				0, px - PaletaColorImagen.AbsolutePosition.X,
				0, py - PaletaColorImagen.AbsolutePosition.Y
			)
		end

		--oscuridad
		do
			local SliderX = (1 - v) * OscuridadBar.AbsoluteSize.X

			OscuridadBarSelect.Position = UDim2.new(
				0,
				SliderX,
				0.5,
				0
			)
		end

		--oscuridad color
		do
			if ColorOriginal then
				OscuridadBar.BackgroundColor3 = ColorOriginal
			end
		end

		--paleta color
		do
			PaletaColorImagen.ImageColor3 = Color3.new(v,v,v)
		end

		--result
		do
			ResultFrame.BackgroundColor3 = color
		end

		--hex
		do
			HexTextBox.Text = Color3ToHex(color)
		end
	end
	local function SetDarkness(color: Color3, darkness: number): Color3
		darkness = math.clamp(darkness, 0, 1)

		local h, s, _ = color:ToHSV()

		local v = 1 - darkness

		return Color3.fromHSV(h, s, v)
	end
	local function GetDarkness(color: Color3): number
		local _, _, v = color:ToHSV()
		return 1-v
	end

	local ResetFunc
	local ColorJanitor = Janitor.new("Color selector janitor")
	GlobalJanitor:AddJanitor(ColorJanitor,nil,{Destruir = true, DestruirTarget = true})
	function module.Open()
		if ResetFunc then
			ResetFunc()
			ResetFunc = nil
		end

		local Connection = {}
		Connection.OnColorChanged = EventModule.GetEvent()
		Connection.OnColorSelected = EventModule.GetEvent()
		Connection.ColorJanitor = ColorJanitor

		local NewColor = module.ActualColor
		local OriginalColor = SetDarkness(NewColor,0)
		local SliderState = false
		local buttonDown = false
		local OscuridadPorcentaje = 0
		UpdateAspect(NewColor,OriginalColor)

		local function CancelFunc()
			NewColor = module.ActualColor
			Connection.OnColorChanged:Fire(NewColor)
			Connection.OnColorSelected:Fire(NewColor)

			ColorSelector.Visible = false
			task.wait()
			ColorJanitor:Cleanup()
			ResetFunc = nil

		end

		local function ConfirmFunc()
			module.ActualColor = NewColor
			Connection.OnColorChanged:Fire(NewColor)
			Connection.OnColorSelected:Fire(NewColor)

			module.AddRecentColor(NewColor)

			ColorSelector.Visible = false
			task.wait()
			ColorJanitor:Cleanup()
			ResetFunc = nil

		end

		ResetFunc = CancelFunc
		ColorJanitor:AddConnection(Confirm.MouseButton1Up:Connect(ConfirmFunc),nil,{})
		ColorJanitor:AddConnection(Cancel.MouseButton1Up:Connect(CancelFunc),nil,{})
		
		local function StartDragging(FrameToDrag:TextButton)
			ColorJanitor:AddConnection(
				FrameToDrag.MouseButton1Down:Connect(function()
					local ID = UniqueIDCreator.GenerateID()
					SliderState = true
					ColorJanitor:AddConnection(
						UserInputService.InputChanged:Connect(function(input)
							if not SliderState then
								ColorJanitor:Remove(ID,{EjecutarTaskAlQuitar = true})
								return
							end
							if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
								OscuridadPorcentaje = UIFuncs.GetMousePercentageInBar(OscuridadBar)
								NewColor = SetDarkness(OriginalColor,OscuridadPorcentaje)
								Connection.OnColorChanged:Fire(NewColor)
							end
						end),nil,{}
					)
				end),nil,{}
			)
		end
		StartDragging(OscuridadBar)
		StartDragging(OscuridadBarSelect)

		ColorJanitor:AddConnection(HexTextBox.FocusLost:Connect(function()
			local AnteriorColor = NewColor
			NewColor = HexToColor3(HexTextBox.Text)
			if not NewColor then 
				NewColor = AnteriorColor
				return
			end
			OscuridadPorcentaje = GetDarkness(NewColor)
			OriginalColor = SetDarkness(NewColor,0)
			Connection.OnColorChanged:Fire(NewColor)
		end),nil,{})

		local function UpdateColor()
			local mousePos = UIFuncs.ApplyGuiInset(UIFuncs.GetPointerPosition(),ScreenGui)

			local centreOfWheel = Vector2.new(PaletaColorImagen.AbsolutePosition.X + (PaletaColorImagen.AbsoluteSize.X/2), PaletaColorImagen.AbsolutePosition.Y + (PaletaColorImagen.AbsoluteSize.Y/2))

			local distanceFromWheel = (mousePos - centreOfWheel).Magnitude


			if distanceFromWheel <= (PaletaColorImagen.AbsoluteSize.X/2) then

				PaletaColorImagenSelect.Position = UDim2.new(0, mousePos.X - PaletaColorImagen.AbsolutePosition.X, 0, mousePos.Y - PaletaColorImagen.AbsolutePosition.Y)

				local colourPickerCentre = Vector2.new(
					PaletaColorImagenSelect.AbsolutePosition.X + (PaletaColorImagenSelect.AbsoluteSize.X/2),
					PaletaColorImagenSelect.AbsolutePosition.Y + (PaletaColorImagenSelect.AbsoluteSize.Y/2)
				)

				local h = (math.pi - math.atan2(colourPickerCentre.Y - centreOfWheel.Y, colourPickerCentre.X - centreOfWheel.X)) / (math.pi * 2)
				local s = (centreOfWheel - colourPickerCentre).Magnitude / (PaletaColorImagen.AbsoluteSize.X/2)

				NewColor = Color3.fromHSV(math.clamp(h, 0, 1), math.clamp(s, 0, 1), math.clamp(1-OscuridadPorcentaje, 0, 1))
				OriginalColor = Color3.fromHSV(math.clamp(h, 0, 1), math.clamp(s, 0, 1), 1)

				Connection.OnColorChanged:Fire(NewColor)

			end
		end

		ColorJanitor:AddConnection(UserInputService.InputChanged:Connect(function(Input)
			if not buttonDown or (Input.UserInputType ~= Enum.UserInputType.MouseMovement and Input.UserInputType ~= Enum.UserInputType.Touch) then return end
			UpdateColor()
		end),nil,{})

		ColorJanitor:AddConnection(Connection.OnColorChanged.Event:Connect(function()
			UpdateAspect(NewColor,OriginalColor)
		end),nil,{})

		ColorJanitor:AddConnection(UserInputService.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				buttonDown = true
				UpdateColor()
			end
		end),nil,{})

		for i, child in ipairs(AllColors) do
			child.Active = true
			ColorJanitor:AddConnection(child.MouseButton1Up:Connect(function()
				NewColor = child.BackgroundColor3
				OscuridadPorcentaje = GetDarkness(NewColor)
				OriginalColor = SetDarkness(NewColor,0)
				Connection.OnColorChanged:Fire(NewColor)
			end),nil,{})
		end

		ColorJanitor:AddConnection(UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				buttonDown = false
			end
		end),nil,{})

		ColorJanitor:AddConnection(
			UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					SliderState = false
				end
			end),nil,{}
		)

		function Connection.SetFirstColor(color:Color3)
			module.ActualColor = color
			NewColor = color
			OscuridadPorcentaje = GetDarkness(NewColor)
			OriginalColor = SetDarkness(NewColor,0)
			ColorSelector.Visible = true
			Connection.OnColorChanged:Fire(NewColor)
		end

		function Connection.SetColor(color:Color3)
			NewColor = color
			OscuridadPorcentaje = GetDarkness(NewColor)
			OriginalColor = SetDarkness(NewColor,0)
			local mousePos = UIFuncs.ApplyGuiInset(UIFuncs.GetPointerPosition(),ScreenGui)
			Connection.OnColorChanged:Fire(NewColor)
		end

		function Connection.CloseCancelando()
			CancelFunc()
		end

		function Connection.CloseConfirmando()
			ConfirmFunc()
		end

		return Connection
	end

	return module

end)()

local ConfigurationsFuncs = (function()
	local settingsmenu = ScreenGui:FindFirstChild("settingsmenu")

	local tabs = settingsmenu.Tabs
	local pages = settingsmenu.SettingsPages

	local ExampleConfigurationPage = pages.ExampleConfigurationPage

	ExampleConfigurationPage.Visible = true
	ExampleConfigurationPage.Parent = nil
	GlobalJanitor:AddInstance(ExampleConfigurationPage,nil,{Destruir = true})

	local ExampleTab = tabs.ExampleTab

	ExampleTab.Visible = true
	ExampleTab.Parent = nil
	GlobalJanitor:AddInstance(ExampleTab,nil,{Destruir = true})

	local module = {}

	module.Examples = {}

	function module.GetPage(name:string)
		local Tab = tabs:FindFirstChild(name)
		if not Tab then
			Tab = ExampleTab:Clone()
			Tab.Name = name
			Tab.Parent = tabs
			Tab.Text = name
		end

		local Page = pages:FindFirstChild(name)
		if not Page then
			Page = ExampleConfigurationPage:Clone()
			Page.Name = name
			Page.Parent = pages
		end

		local TabIsConfigured = Tab:GetAttribute("Configured")
		if not TabIsConfigured then
			Tab:SetAttribute("Configured",true)
			local function SelectPage()
				Page.Visible = true
				for i, OtherPage in ipairs(pages:GetChildren()) do
					if OtherPage:IsA("ScrollingFrame") and OtherPage ~= Page then
						OtherPage.Visible = false
					end
				end
			end
			GlobalJanitor:AddConnection(
				Tab.MouseButton1Up:Connect(SelectPage),nil,{Destruir = true}
			)
			SelectPage()
		end

		return Page
	end

	function module.GetTag(name:string)
		local Tab = tabs:FindFirstChild(name)
		if not Tab then
			Tab = ExampleTab:Clone()
			Tab.Name = name
			Tab.Parent = tabs
			Tab.Text = name
		end

		return Tab
	end

	local function GetExampleConfigurations(Name)
		local ConfigurationRequested = ExampleConfigurationPage:FindFirstChild(Name)
		assert(ConfigurationRequested,"No example")
		ConfigurationRequested.Visible = true
		ConfigurationRequested.Parent = nil
		GlobalJanitor:AddInstance(ConfigurationRequested,nil,{Destruir = true})
		module.Examples[Name] = ConfigurationRequested
		return ConfigurationRequested
	end

		--[[

			Boolean

		]]
	local BooleanExample = GetExampleConfigurations("BooleanExample")
	function module.CreateBooleanSetting(Page:GuiObject,name:string,description:string,tools:{string},IsMobile:boolean?,Order)

		local connection = {}

		local Frame = BooleanExample:Clone()
		Frame.Parent = Page
		Page.LayoutOrder += 1
		Frame.LayoutOrder = Page.LayoutOrder

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		local Off = Frame:FindFirstChild("Folder"):FindFirstChild("Off") :: ImageButton
		local On = Frame:FindFirstChild("Folder"):FindFirstChild("On") :: ImageButton
		local Label = Frame:FindFirstChild("Label") :: TextLabel

		Label.Text = name
		UIFuncs.SetExtraInformationMessage(Frame,description)

		connection.StateChanged = EventModule.GetEvent()
		FrameJanitor:AddInstance(connection.StateChanged,nil,{Destruir = true})
		connection.Instance = Frame

		local ActualState = nil
		function connection.SetState(State)
			if State == ActualState then return end
			ActualState = State
			connection.StateChanged:Fire(State)
			if State then
				On.BackgroundTransparency = 0.4
				Off.BackgroundTransparency = 0.8
			else
				Off.BackgroundTransparency = 0.4
				On.BackgroundTransparency = 0.8
			end
		end

		FrameJanitor:AddConnection(Off.MouseButton1Up:Connect(function()
			connection.SetState(false)
		end),nil,{Destruir = true})
		FrameJanitor:AddConnection(On.MouseButton1Up:Connect(function()
			connection.SetState(true)
		end),nil,{Destruir = true})

		if tools then
			local ToAdd = {}
			ToAdd.Update = connection.SetState
			ToAdd.Name = name
			ToAdd.Type = "boolean"
			ToAdd.Updated = {connection.StateChanged}
			ToAdd.Order = Order or 10
			ToAdd.GetState = function()
				return ActualState
			end
			ToAdd.Mobile = IsMobile or false
			for i, child in ipairs(tools) do
				ConfigurationsConns[child] = ConfigurationsConns[child] or {}
				table.insert(ConfigurationsConns[child],ToAdd)
			end
		end

		return connection
	end

		--[[

			button

		]]
	local ButtonExample = GetExampleConfigurations("ButtonExample")
	function module.CreateButtonSetting(Page:GuiObject,name:string,description:string,tools:{string}?,IsMobile:boolean?,Order:number?)

		local connection = {}

		local Frame = ButtonExample:Clone()
		Frame.Parent = Page
		Page.LayoutOrder += 1
		Frame.LayoutOrder = Page.LayoutOrder

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		local Button = Frame:FindFirstChild("Folder"):FindFirstChild("Button") :: ImageButton
		local Label = Frame:FindFirstChild("Label") :: TextLabel

		Label.Text = name
		UIFuncs.SetExtraInformationMessage(Frame,description)

		connection.ButtonClicked = EventModule.GetEvent()
		FrameJanitor:AddInstance(connection.ButtonClicked,nil,{Destruir = true})
		connection.Instance = Frame
		connection.Button = Button

		FrameJanitor:AddConnection(
			Button.MouseButton1Up:Connect(function()
				connection.ButtonClicked:Fire(true)
			end),nil,{Destruir = true}
		)

		function connection.ArtificialClick()
			connection.ButtonClicked:Fire(false)
		end

		if tools then
			local ToAdd = {}
			ToAdd.Update = connection.ArtificialClick
			ToAdd.Name = name
			ToAdd.Type = "button"
			ToAdd.Updated = {connection.ButtonClicked}
			ToAdd.Mobile = IsMobile or false
			ToAdd.Order = Order or 10
			for i, child in ipairs(tools) do
				ConfigurationsConns[child] = ConfigurationsConns[child] or {}
				table.insert(ConfigurationsConns[child],ToAdd)
			end
		end

		return connection
	end

		--[[

			textbox

		]]
	local TextBoxExample = GetExampleConfigurations("TextBoxExample")
	function module.createTextBoxSetting(Page:GuiObject,name:string,description:string,tools:{string}?,IsMobile:boolean?,Order:number?)

		local connection = {}

		local Frame = TextBoxExample:Clone()
		Frame.Parent = Page
		Page.LayoutOrder += 1
		Frame.LayoutOrder = Page.LayoutOrder

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		local TextBox = Frame:FindFirstChild("Folder"):FindFirstChild("TextBox") :: TextBox
		local Label = Frame:FindFirstChild("Label") :: TextLabel

		Label.Text = name
		UIFuncs.SetExtraInformationMessage(Frame,description)

		connection.Instance = Frame
		connection.TextBox = TextBox

		return connection
	end

		--[[
		
			Slider
		
		]]
	local SliderExample = GetExampleConfigurations("SliderExample")
	function module.CreateSliderSetting(Page:GuiObject,name:string,description:string,tools:{string},IsMobile:boolean?,order:number?)

		local connection = {}

		local Frame = SliderExample:Clone()
		Frame.Parent = Page
		Page.LayoutOrder += 1
		Frame.LayoutOrder = Page.LayoutOrder

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		local Label = Frame:FindFirstChild("Label") :: TextLabel

		Label.Text = name
		UIFuncs.SetExtraInformationMessage(Frame,description)

		local Folder = Frame:FindFirstChildOfClass("Folder")

		local Slider = Folder:FindFirstChild("Slider") :: TextButton
		local Count = Folder:FindFirstChild("Count") :: TextButton

		local Select = Slider:FindFirstChild("Select") :: TextButton

		connection.TextBox = Count
		connection.NumberChanged = EventModule.GetEvent()
		FrameJanitor:AddInstance(connection.NumberChanged,nil,{Destruir = true})

		connection.Instance = Frame

		connection.Number = nil
		connection.MinNumber = 0
		connection.MaxNumber = 100
		connection.Divisor = 1

		function connection.Update(NewValue,DirectNumber:boolean?)
			NewValue = tonumber(NewValue)
			if not NewValue then return end

			if math.isnan(NewValue) then
				return
			end

			if NewValue == connection.Number then return end

			local Divisor = connection.Divisor
			local MinNumber = connection.MinNumber
			local MaxNumber = connection.MaxNumber

			local finalNumber
			if DirectNumber then
				finalNumber = NewValue
			else
				local clamped = math.clamp(NewValue,MinNumber,MaxNumber)
				finalNumber = math.floor(clamped * Divisor) / Divisor
			end

			local Porcentaje = finalNumber / (MaxNumber - MinNumber)
			Select.Position = UDim2.new(Porcentaje,0,0.5,0)

			connection.Number = finalNumber

			connection.NumberChanged:Fire()
		end

		function connection.UpdateAppareance(NewValue)
			NewValue = tonumber(NewValue)

			if math.isnan(NewValue) then
				return
			end

			local Divisor = connection.Divisor
			local MinNumber = connection.MinNumber
			local MaxNumber = connection.MaxNumber

			local clamped = math.clamp(NewValue,MinNumber,MaxNumber)
			local DividedNumber = math.floor(clamped * Divisor) / Divisor

			local Porcentaje = DividedNumber / (MaxNumber - MinNumber)
			Select.Position = UDim2.new(Porcentaje,0,0.5,0)
		end

		local SliderState = false

		local function StartDragging(FrameToDrag:TextButton)
			FrameJanitor:AddConnection(
				FrameToDrag.MouseButton1Down:Connect(function()
					SliderState = true
					local conn
					conn = FrameJanitor:AddConnection(
						UserInputService.InputChanged:Connect(function(input)
							if not SliderState then
								conn:Disconnect()
								return
							end
							if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
								local MousePercentage = UIFuncs.GetMousePercentageInBar(Slider)
								connection.Update((connection.MaxNumber-connection.MinNumber)*MousePercentage)			
							end
						end),nil,{Destruir = true}
					)
				end),nil,{Destruir = true}
			)
		end
		StartDragging(Slider)
		StartDragging(Select)

		FrameJanitor:AddConnection(
			UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					SliderState = false
				end
			end),nil,{Destruir = true}
		)

		if tools then
			local ToAdd = {}
			ToAdd.Update = function(number)
				connection.Update(number,true)
			end
			ToAdd.Name = name
			ToAdd.Type = "number"
			ToAdd.Order = order or 10
			ToAdd.Updated = {connection.NumberChanged}
			ToAdd.GetState = function()
				return connection.Number
			end
			ToAdd.Mobile = IsMobile or false
			for i, child in ipairs(tools) do
				ConfigurationsConns[child] = ConfigurationsConns[child] or {}
				table.insert(ConfigurationsConns[child],ToAdd)
			end
		end

		return connection
	end

		--[[

			Text

		]]
	local TextExample = GetExampleConfigurations("TextExample")
	function module.CreateTextSetting(Page:GuiObject,name:string)

		local connection = {}

		local Frame = TextExample:Clone()
		Frame.Parent = Page
		Page.LayoutOrder += 1
		Frame.LayoutOrder = Page.LayoutOrder

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		local Label = Frame:FindFirstChild("Label") :: TextLabel

		Label.Text = name

		connection.Instance = Frame

		function connection.SetText(NewValue)
			Label.Text = NewValue
		end

		return connection
	end

		--[[
		
			Separator
		
		]]
	local SeparatorExample = GetExampleConfigurations("SeparatorExample")
	function module.CreateSeparatorSetting(Page:GuiObject,name:string)

		local connection = {}

		local Frame = SeparatorExample:Clone()
		Frame.Parent = Page
		Page.LayoutOrder += 1
		Frame.LayoutOrder = Page.LayoutOrder

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		local Label = Frame:FindFirstChild("VisibleUI"):FindFirstChild("Label") :: TextLabel

		Label.Text = name

		connection.Instance = Frame

		return connection
	end

		--[[
		
			Vector3
		
		]]
	local Vector3Example = GetExampleConfigurations("Vector3Example")
	function module.CreateVector3Setting(Page:GuiObject,name:string,description:string)
		local connection = {}

		local Frame = Vector3Example:Clone()
		Frame.Parent = Page
		Page.LayoutOrder += 1
		Frame.LayoutOrder = Page.LayoutOrder

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		local Label = Frame:FindFirstChild("Label") :: TextLabel

		Label.Text = name
		UIFuncs.SetExtraInformationMessage(Frame,description)

		local Folder = Frame:FindFirstChildOfClass("Folder")

		local XTextBox = Folder:FindFirstChild("X") :: TextBox
		local YTextBox = Folder:FindFirstChild("Y") :: TextBox
		local ZTextBox = Folder:FindFirstChild("Z") :: TextBox

		connection.ActualVector = nil
		connection.ActualVectorFocusLost = nil
		connection.OnVector3FocusLost = EventModule.GetEvent()
		FrameJanitor:AddInstance(connection.OnVector3FocusLost,nil,{Destruir = true})
		connection.OnVector3Changed = EventModule.GetEvent()
		FrameJanitor:AddInstance(connection.OnVector3Changed,nil,{Destruir = true})
		connection.Instance = Frame

		function connection.Update(NewVector:Vector3,Axis:Enum.Axis?)
			local AnteriorVector = connection.ActualVector

			if AnteriorVector == NewVector then return end

			if NewVector then
				XTextBox.Text = NewVector.X
				YTextBox.Text = NewVector.Y
				ZTextBox.Text = NewVector.Z
			else
				XTextBox.Text = "empty"
				YTextBox.Text = "empty"
				ZTextBox.Text = "empty"
			end

			connection.ActualVector = NewVector

			connection.OnVector3Changed:Fire(NewVector,AnteriorVector,Axis)
		end

		function connection.GetVector()
			return connection.ActualVector
		end

		FrameJanitor:AddConnection(XTextBox.FocusLost:Connect(function()
			local AnteriorVector = connection.ActualVectorFocusLost or connection.ActualVector or Vector3.new()

			local NewNumber = tonumber(XTextBox.Text) or AnteriorVector.X

			local NewVector = Vector3.new(
				NewNumber,
				AnteriorVector.Y,
				AnteriorVector.Z
			)
			connection.ActualVector = NewVector
			connection.ActualVectorFocusLost = NewVector

			connection.OnVector3FocusLost:Fire(NewVector,AnteriorVector,Enum.Axis.X)
		end),nil,{Destruir = true})
		FrameJanitor:AddConnection(YTextBox.FocusLost:Connect(function()
			local AnteriorVector = connection.ActualVectorFocusLost or connection.ActualVector or Vector3.new()

			local NewNumber = tonumber(YTextBox.Text) or AnteriorVector.Y

			local NewVector = Vector3.new(
				AnteriorVector.X,
				NewNumber,
				AnteriorVector.Z
			)
			connection.ActualVector = NewVector
			connection.ActualVectorFocusLost = NewVector

			connection.OnVector3FocusLost:Fire(NewVector,AnteriorVector,Enum.Axis.Y)
		end),nil,{Destruir = true})
		FrameJanitor:AddConnection(ZTextBox.FocusLost:Connect(function()
			local AnteriorVector = connection.ActualVectorFocusLost or connection.ActualVector or Vector3.new()

			local NewNumber = tonumber(ZTextBox.Text) or AnteriorVector.Z

			local NewVector = Vector3.new(
				AnteriorVector.X,
				AnteriorVector.Y,
				NewNumber
			)
			connection.ActualVector = NewVector
			connection.ActualVectorFocusLost = NewVector

			connection.OnVector3FocusLost:Fire(NewVector,AnteriorVector,Enum.Axis.Z)
		end),nil,{Destruir = true})

		FrameJanitor:AddConnection(XTextBox.Changed:Connect(function(Property)

			if Property  ~= "Text" then return end

			local AnteriorVector = connection.ActualVector or connection.ActualVectorFocusLost or Vector3.new()

			local NewNumber = tonumber(XTextBox.Text) or AnteriorVector.X

			if NewNumber == AnteriorVector.X then return end

			local NewVector = Vector3.new(
				NewNumber,
				AnteriorVector.Y,
				AnteriorVector.Z
			)
			connection.ActualVector = NewVector

			connection.OnVector3Changed:Fire(NewVector,AnteriorVector,Enum.Axis.X)
		end),nil,{Destruir = true})
		FrameJanitor:AddConnection(YTextBox.Changed:Connect(function(Property)

			if Property ~= "Text" then return end

			local AnteriorVector = connection.ActualVector or connection.ActualVectorFocusLost or Vector3.new()

			local NewNumber = tonumber(YTextBox.Text) or AnteriorVector.Y

			if NewNumber == AnteriorVector.Y then return end

			local NewVector = Vector3.new(
				AnteriorVector.X,
				NewNumber,
				AnteriorVector.Z
			)
			connection.ActualVector = NewVector

			connection.OnVector3Changed:Fire(NewVector,AnteriorVector,Enum.Axis.Y)
		end),nil,{Destruir = true})
		FrameJanitor:AddConnection(ZTextBox.Changed:Connect(function(Property)

			if Property ~= "Text" then return end

			local AnteriorVector = connection.ActualVector or connection.ActualVectorFocusLost or Vector3.new()

			local NewNumber = tonumber(ZTextBox.Text) or AnteriorVector.Z

			if NewNumber == AnteriorVector.Z then return end

			local NewVector = Vector3.new(
				AnteriorVector.X,
				AnteriorVector.Y,
				NewNumber
			)
			connection.ActualVector = NewVector

			connection.OnVector3Changed:Fire(NewVector,AnteriorVector,Enum.Axis.Z)
		end),nil,{Destruir = true})

		return connection
	end

		--[[
		
			Controls
		
		]]
	local ControlExample = GetExampleConfigurations("ControlExample")
	function module.CreateKeybindSetting(Page:GuiObject,name:string,description:string)
		local connection = {}

		local Frame = ControlExample:Clone()
		Frame.Parent = Page
		Page.LayoutOrder += 1
		Frame.LayoutOrder = Page.LayoutOrder

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		local Label = Frame:FindFirstChild("Label") :: TextLabel

		Label.Text = name
		UIFuncs.SetExtraInformationMessage(Frame,description)

		local Folder = Frame:FindFirstChildOfClass("Folder")

		local FirstControl = Folder:FindFirstChild("FirstControl") :: TextButton
		local SecondControl = Folder:FindFirstChild("SecondControl") :: TextButton
		local ThirdControl = Folder:FindFirstChild("ThirdControl") :: TextButton

		local FirstControlIsChanging = false
		local SecondControlIsChanging = false
		local ThirdControlIsChanging = false

		connection.ActualControls = {}
		connection.OnControlChanged = EventModule.GetEvent()
		FrameJanitor:AddInstance(connection.OnControlChanged,nil,{Destruir = true})

		function connection.Update(NewControls:{Enum.KeyCode})
			local Controls = connection.ActualControls

			local FirstKeybind = NewControls[1]
			local SecondKeybind = NewControls[2]
			local ThirdKeybind = NewControls[3]

			if 
				FirstKeybind == Controls[1] and
				SecondKeybind == Controls[2] and
				ThirdKeybind == Controls[3] 
			then 
				return 
			end

			FirstControl.Text = FirstKeybind and FirstKeybind.Name or "No Key"
			SecondControl.Text = SecondKeybind and SecondKeybind.Name or "No Key"
			ThirdControl.Text = ThirdKeybind and ThirdKeybind.Name or "No Key"

			connection.ActualControls[1] = FirstKeybind
			connection.ActualControls[2] = SecondKeybind
			connection.ActualControls[3] = ThirdKeybind
			connection.OnControlChanged:Fire(connection.ActualControls)
		end

		FrameJanitor:AddConnection(FirstControl.MouseButton1Down:Connect(function()
			SecondControlIsChanging = false
			ThirdControlIsChanging = false
			FirstControlIsChanging = true
		end),nil,{Destruir = true})

		FrameJanitor:AddConnection(SecondControl.MouseButton1Down:Connect(function()
			FirstControlIsChanging = false
			ThirdControlIsChanging = false
			SecondControlIsChanging = true
		end),nil,{Destruir = true})

		FrameJanitor:AddConnection(ThirdControl.MouseButton1Down:Connect(function()
			FirstControlIsChanging = false
			SecondControlIsChanging = false
			ThirdControlIsChanging = true
		end),nil,{Destruir = true})

		FrameJanitor:AddConnection(UserInputService.InputBegan:Connect(function(Input)

			local KeyCode = Input.KeyCode
			local UserInputType = Input.UserInputType

			if 
				UserInputType == Enum.UserInputType.MouseMovement or
				UserInputType == Enum.UserInputType.MouseButton1 or
				UserInputType == Enum.UserInputType.MouseButton2 or
				UserInputType == Enum.UserInputType.MouseButton3 or
				UserInputType == Enum.UserInputType.MouseWheel
			then
				return
			end

			if KeyCode == Enum.KeyCode.Backspace or KeyCode == Enum.KeyCode.Unknown then
				KeyCode = nil
			end

			if FirstControlIsChanging then
				connection.ActualControls[1] = KeyCode
				FirstControl.Text = KeyCode and KeyCode.Name or "No key"
				FirstControlIsChanging = false
				connection.OnControlChanged:Fire(connection.ActualControls)
			elseif SecondControlIsChanging then
				connection.ActualControls[2] = KeyCode
				SecondControl.Text = KeyCode and KeyCode.Name or "No key"
				SecondControlIsChanging = false
				connection.OnControlChanged:Fire(connection.ActualControls)
			elseif ThirdControlIsChanging then
				connection.ActualControls[3] = KeyCode
				ThirdControl.Text = KeyCode and KeyCode.Name or "No key"
				ThirdControlIsChanging = false
				connection.OnControlChanged:Fire(connection.ActualControls)
			end

		end),nil,{Destruir = true})

		return connection
	end

		--[[
		
			color 3
		
		]]
	local Color3Example = GetExampleConfigurations("Color3Example")
	function module.CreateColor3Setting(Page:GuiObject,name:string,description:string)
		local connection = {}

		local Frame = Color3Example:Clone()
		Frame.Parent = Page
		Page.LayoutOrder += 1
		Frame.LayoutOrder = Page.LayoutOrder

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		local Label = Frame:FindFirstChild("Label") :: TextLabel

		Label.Text = name
		UIFuncs.SetExtraInformationMessage(Frame,description)

		local Folder = Frame:FindFirstChildOfClass("Folder")
		local ColorButton = Folder:FindFirstChild("Color") :: TextButton

		connection.OnColorChanged = EventModule.GetEvent()
		FrameJanitor:AddInstance(connection.OnColorChanged,nil,{Destruir = true})
		connection.OnColorSelected = EventModule.GetEvent()
		FrameJanitor:AddInstance(connection.OnColorSelected,nil,{Destruir = true})
		connection.ActualColor = Color3.new(1,1,1)
		connection.Instance = Frame
		connection.FrameParent = {}

		function connection.SetFrameParent(FrameParent)
			table.insert(connection.FrameParent,FrameParent)
		end

		local conn
		FrameJanitor:AddConnection(ColorButton.MouseButton1Down:Connect(function()
			conn = ColorSelector.Open()
			conn.SetFirstColor(connection.ActualColor)
			conn.ColorJanitor:AddConnection(conn.OnColorChanged.Event:Connect(function(Color)
				connection.OnColorChanged:Fire(Color)
				ColorButton.BackgroundColor3 = Color
				connection.ActualColor = Color
			end),nil,{})
			conn.ColorJanitor:AddConnection(conn.OnColorSelected.Event:Connect(function(Color)
				connection.OnColorSelected:Fire(Color)
			end),nil,{})

			for i, child in ipairs(connection.FrameParent) do
				conn.ColorJanitor:AddConnection(child.Changed:Connect(function(Property)
					if Property == "Visible" and not child.Visible then
						conn.CloseCancelando()
					end
				end),nil,{})
				conn.ColorJanitor:AddConnection(child.Destroying:Once(function()
					conn.CloseCancelando()
				end),nil,{})
			end
			conn.ColorJanitor:AddTask(function()
				task.wait()
				conn = nil
			end,nil,{})
		end),nil,{Destruir = true})
		FrameJanitor:AddTask(function()
			if not conn then return end
			conn.CloseCancelando()
		end,nil,{Destruir = true})

		function connection.SetColor(Color:Color3)
			connection.OnColorChanged:Fire(Color)
			ColorButton.BackgroundColor3 = Color
			connection.ActualColor = Color
		end

		function connection.GetColor()
			return connection.ActualColor
		end

		return connection
	end

	local MenuDesplegableTemplate = Examples:FindFirstChild("MenuExample")
	MenuDesplegableTemplate.Visible = true
	MenuDesplegableTemplate.Parent = nil
	GlobalJanitor:AddInstance(MenuDesplegableTemplate,nil,{Destruir = true})
	function module.CreateMenu(Title:string,Description:string)
		local DestroyMode = true
		local Frame = MenuDesplegableTemplate:Clone()
		Frame.Parent = ScreenGui

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		FrameJanitor:AddConnection(
			UIFuncs.AddMenuRemover(Frame).MouseButton1Up:Connect(function()
				if not DestroyMode then return end
				Frame:Destroy()
			end),nil,{Destruir = true}
		)
		UIFuncs.AddMenuResizer(Frame)
		UIFuncs.AddMenuDragger(Frame)
		UIFuncs.AddMenuMinimizer(Frame)

		local ScroolFrame = Frame:FindFirstChild("ScrollingFrame") :: ScrollingFrame
		local MenuTitle = ScroolFrame:FindFirstChild("Information") :: Frame
		MenuTitle.TextLabel.Text = Title
		UIFuncs.SetExtraInformationMessage(MenuTitle,Description)

		local MenuConn = {}
		MenuConn.Instance = Frame
		MenuConn.Scroll = ScroolFrame
		MenuConn.FrameJanitor = FrameJanitor

		function MenuConn.SetDestroyMode(State:boolean)
			DestroyMode = State
		end

		local MousePos = UIFuncs.ApplyGuiInset(UIFuncs.GetPointerPosition()+Vector2.new(15,15),ScreenGui)
		Frame.Position = UDim2.fromOffset(MousePos.X,MousePos.Y)

		return MenuConn

	end

		--[[

			selection

		]]
	local SelectionExample = GetExampleConfigurations("SelectionExample")
	function module.CreateSelectionSetting(Page:GuiObject,name:string,description:string)

		local connection = {}

		local Frame = SelectionExample:Clone()
		Frame.Parent = Page
		Page.LayoutOrder += 1
		Frame.LayoutOrder = Page.LayoutOrder

		local FrameJanitor = Janitor.new()
		FrameJanitor:LinkToInstance(Frame,nil,{Destruir = true,DestroyInstance = true})
		GlobalJanitor:AddJanitor(FrameJanitor,nil,{Destruir = true, DestruirTarget = true})

		local Button = Frame:FindFirstChild("Folder"):FindFirstChild("SelectionButton") :: ImageButton
		local Label = Frame:FindFirstChild("Label") :: TextLabel

		Label.Text = name
		UIFuncs.SetExtraInformationMessage(Frame,description)

		local SelectionMenu = nil
		local SelectionMenuJanitor = Janitor.new("selection menu janitor")
		FrameJanitor:AddTask(function()
			if SelectionMenu then
				SelectionMenu.Instance:Destroy()
				SelectionMenu = nil
				SelectionMenuJanitor:Destroy()
				SelectionMenuJanitor = nil
			end
		end,nil,{Destruir = true})
		FrameJanitor:AddJanitor(SelectionMenuJanitor,nil,{Destruir = true, DestruirTarget = true})

		connection.OnSelectionChanged = EventModule.GetEvent()
		FrameJanitor:AddInstance(connection.OnSelectionChanged,nil,{Destruir = true})
		connection.OnButtonAdded = EventModule.GetEvent()
		FrameJanitor:AddInstance(connection.OnButtonAdded,nil,{Destruir = true})
		connection.Instance = Frame
		connection.ActualSelection = ""
		connection.Selections = {}

		function connection.SetMenuConfigurations(
			Title:string,
			Description:string
		)
			connection.Title = Title
			connection.Description = Description
		end

		local function updateText()
			Button.Value.Text = connection.ActualSelection
		end

		local function UpdateSelection()
			updateText()
			if SelectionMenu then
				SelectionMenuJanitor:Cleanup()

				for i, child in ipairs(connection.Selections) do
					local String = child[1]
					local Order = child[2]

					local Button = module.CreateButtonSetting(
						SelectionMenu.Scroll,
						String,
						"Select"
					)
					Button.Instance.LayoutOrder = Order
					connection.OnButtonAdded:Fire(Button.Instance,String)
					SelectionMenuJanitor:AddInstance(Button.Instance,nil,{})
					SelectionMenuJanitor:AddConnection(Button.ButtonClicked.Event:Connect(function()
						connection.Select(String)
					end),nil,{})
				end

			end
		end

		local function FindSelectionInTable(Name):number
			for i, Selection in ipairs(connection.Selections) do
				if Selection[1] == Name then
					return i
				end
			end
		end

		function connection.AddOption(OptionName:string,NoUpdate:boolean,NewOrder:number)

			local String
			local Order
			if typeof(OptionName) == "table" then
				String = OptionName[1]
				Order = OptionName[2]
			else
				String = OptionName
				Order = NewOrder or 10000
			end
			if FindSelectionInTable(String) then return end

			table.insert(connection.Selections,{String,Order})
			table.sort(connection.Selections,function(a,b)
				return a[1] < b[1]
			end)
			if NoUpdate then return end
			UpdateSelection()
		end

		function connection.RemoveOption(OptionName:string,NoUpdate:boolean)
			local index = FindSelectionInTable(OptionName)
			if not index then return end
			table.remove(connection.Selections,index)
			table.sort(connection.Selections,function(a,b)
				return a[1] < b[1]
			end)
			if NoUpdate then return end
			UpdateSelection()
		end

		function connection.GetSelection()
			return connection.ActualSelection
		end

		function connection.RemoveAllOptions()
			connection.ActualSelection = ""
			table.clear(connection.Selections)
			UpdateSelection()
		end

		function connection.SetSelections(OptionsTable:{string})
			connection.RemoveAllOptions()
			for i,Option in ipairs(OptionsTable) do
				connection.AddOption(Option,true)
			end
			UpdateSelection()
		end

		function connection.Select(Option:string)
			connection.AddOption(Option)

			connection.ActualSelection = Option
			updateText()
			connection.OnSelectionChanged:Fire(Option)
		end

		FrameJanitor:AddConnection(
			Button.MouseButton1Up:Connect(function()
				if SelectionMenu then
					SelectionMenu.Instance:Destroy()
					SelectionMenu = nil
					return
				end
				SelectionMenu = module.CreateMenu(
					connection.Title,
					connection.Description
				)


				UpdateSelection()

			end),nil,{Destruir = true}
		)

		return connection
	end

	return module

end)()

local function CheckScreenGui()
	if not ScreenGui or not ScreenGui.Parent then
		return false
	end
	return true
end

--extrainformacion procedimientos
do
	local ExtraInformationTextlabel = ScreenGui.ExtraInformation

	GlobalJanitor:AddConnection(UserInputService.InputChanged:Connect(function(Input)
		if 
			ExtraInformationTextlabel.Visible and (
				Input.UserInputType == Enum.UserInputType.MouseMovement or
					Input.UserInputType == Enum.UserInputType.Touch
			)	
		then

			local mousePos = UIFuncs.ApplyGuiInset(UIFuncs.GetPointerPosition(),ScreenGui) + Vector2.new(15,15)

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
	end),nil,{Destruir = true})
end

local function ApuntaCamaraToItem(viewportFrame, camera:Camera, item)
	camera = camera or Instance.new("Camera")
	camera.Parent = viewportFrame
	camera.FieldOfView = 10

	-- Obtener el centro y tamaño del modelo
	local cframe, size = item:GetBoundingBox()
	local center = cframe.Position

	-- Calcular la distancia ideal basada en el tamaño
	local maxSize = math.max(size.X, size.Y, size.Z)
	local distance = maxSize * 10 -- ajusta este multiplicador a tu gusto

	-- Dirección de la cámara (puedes cambiarla si quieres otro ángulo)
	local direction = Vector3.new(1, 1, 1)

	-- Posicionar la cámara
	local cameraPosition = center + direction.Unit * distance

	camera.CFrame = CFrame.new(cameraPosition, center)
	camera.Focus = CFrame.new(center)

	viewportFrame.CurrentCamera = camera
end

--Topbar

--Blocks of game
local BlocksFolder = ReplicatedStorage:FindFirstChild("Blocks")
local SecretBlocksFolder = ReplicatedStorage:FindFirstChild("SecretBlocks") or BlocksFolder
local SpecialBlocksFolder = ReplicatedStorage:FindFirstChild("SpecialBlocks") or BlocksFolder
local BuildModel = workspace:WaitForChild("BuildModel")
ModelsSelection.SetModelFilter(function(Model)
	return Model.Parent == BuildModel
end)

if not RunService:IsStudio() then
	local PiggyMenuUI = PlayerGui:WaitForChild("Menu")
	GlobalJanitor:AddConnection(PiggyMenuUI.Changed:Connect(function(property)
		if property == "Enabled" and PiggyMenuUI.Enabled == false then
			PiggyMenuUI.Enabled = true
		end
	end),nil,{Destruir = true})
	PiggyMenuUI.Enabled = true

	local PiggyMenuUIButton = PiggyMenuUI:WaitForChild("Frame")
	GlobalJanitor:AddConnection(PiggyMenuUIButton.Changed:Connect(function(property)
		if property == "Enabled" and PiggyMenuUIButton.Visible == false then
			PiggyMenuUIButton.Visible = true
		end
	end),nil,{Destruir = true})
	PiggyMenuUIButton.Visible = true
end

--Obtener variables clave
local ActualBrickColor = BrickColor.new("Institutional white")
local ActualMaterial = Enum.Material.SmoothPlastic
local ActualCreationModel = BlocksFolder.Basic.Block.Block
local ActualState = "none"
local ActualToolGridState = true
local ToolGrid = 1
local IgnoreInvisibleBlocks = false
local IgnorePiggyHitboxs = true
local MoveToolIsLocal = true
local RotationOffset = Vector3.new(0,0,0)
local ActualRotationGrid = 45


local ControlsDataSaver = DataSaver.GetFunctionsWithID("Controls",{

	--[[
	
		herramientas de seleccion
	
	]]
	Undo = {
		Enum.KeyCode.LeftControl,
		Enum.KeyCode.Z,
	},
	Redo = {
		Enum.KeyCode.LeftControl,
		Enum.KeyCode.Y,
	},
	MultiSelect = {
		Enum.KeyCode.LeftShift,
	},
	MultiSelectBox = {
		Enum.KeyCode.LeftControl,
	},
	MultiSelectBoxReplace = {
		Enum.KeyCode.LeftAlt,
	},
	Duplicate = {
		Enum.KeyCode.LeftControl,
		Enum.KeyCode.C,
	},
	Delete = {
		Enum.KeyCode.Delete,
	},

	--[[
	
		general
	
	]]
	RemoveToolgrid = {
		Enum.KeyCode.LeftShift,
	},

	--[[
	
		add tool
	
	]]
	RotateY = {
		Enum.KeyCode.LeftShift,
		Enum.KeyCode.R
	},
	RotateX = {
		Enum.KeyCode.LeftShift,
		Enum.KeyCode.T
	},
	RotateZ = {
		Enum.KeyCode.LeftShift,
		Enum.KeyCode.Y
	},
	SelectTargetedBlock = {
		Enum.KeyCode.LeftControl,
		Enum.KeyCode.C,
	},

	--[[
	
		rotate tool
	
	]]
	RotateIndividually = {
		Enum.KeyCode.LeftAlt,
	},
	RotateFromTheCenter = {
		Enum.KeyCode.LeftControl,
	},

	--[[
	
		resize tool
	
	]]
	ResizeToCursorPoint = {
		Enum.KeyCode.Z,
	},
	ResizeProportionally = {
		Enum.KeyCode.LeftAlt,
	},
	ResizeBothSides = {
		Enum.KeyCode.LeftControl,
	},

	--[[
	
		movetool
	
	]]
	ChangeMovementToCursor = {
		Enum.KeyCode.Z,
	},
})
local Controls = ControlsDataSaver.Get()

GlobalJanitor:AddTask(function()
	ControlsDataSaver.Update(function(OldData: {any}?): {any}? 
		return Controls
	end)
end,nil,{Destruir = true})
GlobalJanitor:AddThread(task.spawn(function()
	while true do
		task.wait(10)
		ControlsDataSaver.Update(function(OldData: {any}?): {any}? 
			return Controls
		end)
	end
end),nil,{Destruir = true})

if not RunService:IsStudio() then
	local BuildModeActiveValue = ReplicatedStorage:WaitForChild("BuildModeActive")
	Configurations.BuildToolsEnabled = BuildModeActiveValue.Value
end

local function GetBlockType(Model:Model)
	local modelName = Model.Name
	local Folder = SecretBlocksFolder:FindFirstChild(modelName,true) or
		SpecialBlocksFolder:FindFirstChild(modelName,true) or
		BlocksFolder:FindFirstChild(modelName,true) or
		ReplicatedStorage:FindFirstChild(modelName,true)

	if not Folder:IsA("Folder") then
		Folder.Name = Folder.Parent.Name .. "123"
		return GetBlockType(Model)
	end

	local TypeBlock
	if Folder then
		TypeBlock = Folder:FindFirstChildOfClass("Model")
	else
		warn("Block not found")
	end

	return TypeBlock,Folder
end

local function CheckIfIsLink(Link)
	return Link and Link.Parent and (Link:HasTag("Powerable") or Link:HasTag("Linkable") or Link:HasTag("Linked"))
end

local function SetActualState(State)
	if not State then
		warn(State, "is nil")
	end
	if State == ActualState then return end
	ActualState = State
	Events.StateChanged:Fire(State)
end

local function SetActualCreationModel(Model)
	if not Model then
		warn(Model, "is nil")
	end
	if ActualCreationModel == Model then return end
	ActualCreationModel = GetBlockType(Model) or ActualCreationModel
	Events.ModelChanged:Fire(Model)
end

local function SetActualMaterial(NewMaterial)
	if not NewMaterial then
		warn(NewMaterial, "is nil")
	end
	if ActualMaterial == NewMaterial then return end
	ActualMaterial = NewMaterial
	Events.MaterialChanged:Fire(NewMaterial)
end

local function SetActualBrickColor(NewColor,NotAddToRecent:boolean?)
	if not NewColor then
		warn(NewColor, "is nil")
		return
	end
	if ActualBrickColor == NewColor then return end
	ActualBrickColor = NewColor
	if not NotAddToRecent then
		ColorSelector.AddRecentColor(NewColor.Color)
	end
	Events.BrickColorChanged:Fire(NewColor)
end

local SelectedTargets = ModelsSelection.GetSelection()
local BoxDragActive = false
local OnSelectionColorChanged = nil
local function SetTextOfSelectedTargerts()
	UIFuncs.OpenExtraInformation()
	UIFuncs.SetTextToExtraInformation("Selected: " .. tostring(#SelectedTargets))
end

local brickColors = GeneralPoolObject:GetArray()
local TempChecker = GeneralPoolObject:GetArray()
local Buttons = GeneralPoolObject:GetArray()

--brickcolors
do
	local BrickcolorsWaitObject = WaitFunc.new(5)
	for i = 1, 1250 do
		local color = BrickColor.new(i)

		if TempChecker[color.Name] then
			continue
		else
			TempChecker[color.Name] = true
		end

		table.insert(brickColors, color)

		BrickcolorsWaitObject:Wait()
	end

	table.sort(brickColors, function(a, b)
		local h1, s1, v1 = a.Color:ToHSV()
		local h2, s2, v2 = b.Color:ToHSV()

		if v1 == v2 then
			return h1 < h2 -- ordena por tono si tienen mismo brillo
		end

		return v1 > v2
	end)

	GlobalJanitor:AddTask(
		function()
			table.clear(brickColors)
		end,nil,{destruir = true}
	)

	table.clear(TempChecker)
end
local function getClosestBrickColor(color)
	local closest = nil
	local smallestDistance = math.huge

	for _, brickColor in pairs(brickColors) do
		local bcColor = brickColor.Color

		local distance = (color.R - bcColor.R)^2 +
			(color.G - bcColor.G)^2 +
			(color.B - bcColor.B)^2

		if distance < smallestDistance then
			smallestDistance = distance
			closest = brickColor
		end
	end

	return closest
end

--Poner tag arriba de los characters de todos los jugadores
if PlayerIsOwner(Player) then
	local ExampleTag
	do
		do
			local instances = {}

			instances["Tag"] = Instance.new("BillboardGui")
			instances["Tag"].Active = true
			instances["Tag"].ClipsDescendants = true
			instances["Tag"].LightInfluence = 1
			instances["Tag"].MaxDistance = 100
			instances["Tag"].Name = "Tag"
			instances["Tag"].ResetOnSpawn = false
			instances["Tag"].Size = UDim2.new(5, 0, 0.75, 0)
			instances["Tag"].StudsOffset = Vector3.new(0, 1.5, 0)
			instances["Tag"].ZIndexBehavior = Enum.ZIndexBehavior.Sibling

			instances["TextLabel"] = Instance.new("TextLabel")
			instances["TextLabel"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			instances["TextLabel"].BackgroundTransparency = 1
			instances["TextLabel"].BorderColor3 = Color3.fromRGB(0, 0, 0)
			instances["TextLabel"].BorderSizePixel = 0
			instances["TextLabel"].FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
			instances["TextLabel"].Size = UDim2.new(1, 0, 1, 0)
			instances["TextLabel"].TextColor3 = Color3.fromRGB(255, 255, 255)
			instances["TextLabel"].TextScaled = true
			instances["TextLabel"].TextSize = 14
			instances["TextLabel"].TextWrapped = true

			instances["UIStroke"] = Instance.new("UIStroke")

			instances["UIStroke"].Parent = instances["TextLabel"]
			instances["TextLabel"].Parent = instances["Tag"]

			ExampleTag = instances["Tag"]

			table.clear(instances)
		end
	end
	GlobalJanitor:AddInstance(ExampleTag,nil,{Destruir = true})
	local function PonerTagAPlayer(TargetPlayer:Player)
		if TargetPlayer == Player then return end
		local ID = UniqueIDCreator.GenerateID("PlayerJanitorTag")
		local PlayerJanitor = Janitor.new()
		GlobalJanitor:AddJanitor(PlayerJanitor,nil,{Destruir = true, DestruirTarget = true})
		PlayerJanitor:LinkToInstance(TargetPlayer,nil,{Destruir = true})
		local function PonerTag(Char)
			if not Char then return end
			local Humanoid = Char:WaitForChild("Humanoid") :: Humanoid
			PlayerJanitor:Cleanup()
			Humanoid.DisplayDistanceType = "None"
			local clone = ExampleTag:Clone()
			clone.Parent = Char:WaitForChild("Head")
			clone.Adornee = Char:WaitForChild("Head")

			clone.TextLabel.Text = TargetPlayer.DisplayName

			local cloneID = UniqueIDCreator.GenerateID("CharacterJanitorTag")
			
			PlayerJanitor:LinkToInstance(clone,nil,{DestroyInstance = true})
		end
		PlayerJanitor:AddConnection(TargetPlayer.CharacterAdded:Connect(PonerTag),nil,{Destruir = true})
		PonerTag(TargetPlayer.Character)
	end

	local ActualPLayers = Players:GetPlayers()
	GlobalJanitor:AddConnection(Players.PlayerAdded:Connect(PonerTagAPlayer),nil,{Destruir = true})
	for i, TargetPlayer in pairs(ActualPLayers) do
		PonerTagAPlayer(TargetPlayer)
	end

end

--Sistema pre renderizado para calculos de cada tool
do
	--Variables mundiales
	local PlayersModels = GeneralPoolObject:GetArray()
	local Excluded = GeneralPoolObject:GetArray()
	local TemporalExclude = GeneralPoolObject:GetArray()
	local TransparentBlocks = GeneralPoolObject:GetArray()
	local ActualTarget = GeneralPoolObject:GetArray()

	local OnSelectedTargetsChanged = EventModule.GetEvent()
	local OnToolsDisabledStateChanged = EventModule.GetEvent()

	local ActualTargetingBorderColor = nil
	local ActualSelectedTargetingColor = nil
	local BoxOfAllSelectedModels
	local UpdateBox = true
	local MultiSelectEnabled = true
	local ActualHandleFunc
	local AddActualSelectedToExclude = false
	local ChangeSelectingStateOfNewBlocks = true
	local ToolsDisabled = false
	local LocalStateInBox = true
	local TargetingEnabled = false

	local UndoStack = GeneralPoolObject:GetArray()
	local RedoStack = GeneralPoolObject:GetArray()
	local MaxStack = 50
	local ActualStack = 0
	local ToolsVisual = { Scheduled = false, State = false }
	local function ScheduleToolsVisualUpdate()
		if ToolsVisual.Scheduled then return end
		ToolsVisual.Scheduled = true
		task.defer(function()
			ToolsVisual.Scheduled = false
			if ToolsVisual.State == ToolsDisabled then return end
			ToolsVisual.State = ToolsDisabled
			OnToolsDisabledStateChanged:Fire()
		end)
	end
	local ToolsQueue = require(packed__.instances[525]).new({
		OnBusy = function()
			ToolsDisabled = true
			ScheduleToolsVisualUpdate()
		end,
		OnIdle = function()
			ToolsDisabled = false
			ScheduleToolsVisualUpdate()
		end,
	})

	GlobalJanitor:AddConnection(
		BuildModel.DescendantAdded:Connect(function(child)
			if child.Name == "MouseFilterPart" then
				task.wait(1)
				child:Destroy()
			end
		end),nil,{Destruir = true}
	)

	local AllExcludedFlat = {}
	local AllExcludedDirty = true
	local LastAddSelectedToExclude = nil
	-- Cache plano de excluidos para raycast; se invalida al cambiar seleccion o listas.
	local function GetAllExcluded(IgnoringInvisible:boolean,GetTemporalExclude)
		if not IgnoringInvisible and #TransparentBlocks > 0 then
			table.clear(TransparentBlocks)
			AllExcludedDirty = true
		end
		if not GetTemporalExclude and #TemporalExclude > 0 then
			table.clear(TemporalExclude)
			AllExcludedDirty = true
		end
		local IncludeSelected = AddActualSelectedToExclude and true or false
		if not AllExcludedDirty and LastAddSelectedToExclude == IncludeSelected then
			return AllExcludedFlat
		end
		LastAddSelectedToExclude = IncludeSelected
		AllExcludedDirty = false
		table.clear(AllExcludedFlat)

		local function deseterrar(Table)
			for i, child in ipairs(Table) do
				if typeof(child) == "table" then
					deseterrar(child)
				else
					AllExcludedFlat[#AllExcludedFlat + 1] = child
				end
			end
		end
		local FinalTable = {TransparentBlocks, Excluded, PlayersModels, TemporalExclude}
		if IncludeSelected then
			FinalTable[5] = SelectedTargets
		end
		deseterrar(FinalTable)

		return AllExcludedFlat
	end
	local function AddObjectToExclude(Object,Table:{})
		if not Object or not Object.Parent then return end
		AllExcludedDirty = true
		for i = #Table, 1, -1 do
			local child = Table[i]
			if not child or not child.Parent then
				table.remove(Table,i)
			end
		end
		table.insert(Table,Object)
	end

	local SelectionVisualsObj = SelectionVisualsModule.new({
		HighlightLimit = 64,
		SelectionBox = {
			Color = Configurations.selectionSelectedColor,
			Transparency = 0,
			LineThickness = 0.01,
		},
		Highlight = {
			FillColor = Configurations.selectionSelectedColor,
			FillTransparency = 0.9,
			OutlineColor = Color3.new(1, 1, 1),
			OutlineTransparency = 1,
		},
	})
	GlobalJanitor:AddTask(function()
		SelectionVisualsObj:Destroy()
	end,nil,{Destruir = true})
	SelectionVisualsObj:SetEnabled(false)
	local SelectedVisualsEnabled = false

	local HoverBorder
	local function SetHoverBorder(Model, Color)
		if not Model or not Color then
			if HoverBorder then HoverBorder.Adornee = nil end
			return
		end
		if not HoverBorder then
			HoverBorder = Instance.new("SelectionBox")
			HoverBorder.Name = "TargetBorder"
			HoverBorder.Transparency = 0
			HoverBorder.LineThickness = 0.01
			HoverBorder.Parent = workspace
			GlobalJanitor:AddInstance(HoverBorder,nil,{Destruir = true})
		end
		HoverBorder.Color3 = Color
		HoverBorder.Adornee = Model
	end
	local function UpdateHoverBorder()
		local Target = ActualTarget[1]
		if ActualTargetingBorderColor and Target and (not ActualSelectedTargetingColor or not ModelsSelection.IsSelected(Target)) then
			SetHoverBorder(Target, ActualTargetingBorderColor)
		else
			SetHoverBorder(nil)
		end
	end


	local RayCastParamsGetTarget = RaycastParams.new()
	RayCastParamsGetTarget.FilterType = Enum.RaycastFilterType.Exclude
	local function GetTarget(attemps:number)
		attemps = attemps or 0
		if attemps >= 100 then return end

		RayCastParamsGetTarget.FilterDescendantsInstances = GetAllExcluded(IgnoreInvisibleBlocks)

		local pos = UIFuncs.GetPointerPosition()
		local MouseRay = PlayerCamera:ViewportPointToRay(pos.X, pos.Y)
		pos = nil
		local RayCast = workspace:Raycast(MouseRay.Origin, MouseRay.Direction * 100000, RayCastParamsGetTarget)
		MouseRay = nil

		if not RayCast or not RayCast.Instance then return end

		local NewTarget = RayCast.Instance

		if IgnoreInvisibleBlocks and NewTarget.Transparency >= 1 then
			AddObjectToExclude(NewTarget,TransparentBlocks)
			return GetTarget(attemps+1)
		end

		for i = 1,10 do
			if not NewTarget or not NewTarget.Parent or not NewTarget:IsDescendantOf(BuildModel) then
				NewTarget = nil
				break
			end
			if NewTarget:IsA("Model") and NewTarget.PrimaryPart and NewTarget.Parent == BuildModel then
				break
			end
			NewTarget = NewTarget:FindFirstAncestorOfClass("Model")
		end

		if NewTarget then	
			local MouseFilterPart = NewTarget:FindFirstChild("MouseFilterPart")
			if MouseFilterPart then
				MouseFilterPart:Destroy()
			end
		end	

		return NewTarget,RayCast
	end

	local function SnapToGrid(value, grid)
		if grid <= 0 then
			grid = 0.0001
		end
		return math.floor((value / grid)) * grid
	end

	local function ConvertRaycastToCFrame(Raycast: RaycastResult, SizeOffset: Vector3, Cf: CFrame)
		local position = Raycast.Position
		local normal = Raycast.Normal.Unit

		-- Convertir los ejes del objeto al mundo
		local right = Cf.RightVector
		local up = Cf.UpVector
		local look = Cf.LookVector

		-- Proyectar el tamaño en la normal
		local projectedSize =
			math.abs(right:Dot(normal)) * SizeOffset.X +
			math.abs(up:Dot(normal)) * SizeOffset.Y +
			math.abs(look:Dot(normal)) * SizeOffset.Z

		-- Ajuste hacia afuera de la superficie
		local finalPos = position + normal * (projectedSize / 2)

		-- SNAP A GRID (solo en ejes NO dominantes)
		if ActualToolGridState then

			-- Detectar eje dominante del normal
			local absNormal = Vector3.new(math.abs(normal.X), math.abs(normal.Y), math.abs(normal.Z))

			local dominantAxis
			if absNormal.X > absNormal.Y and absNormal.X > absNormal.Z then
				dominantAxis = "X"
			elseif absNormal.Y > absNormal.X and absNormal.Y > absNormal.Z then
				dominantAxis = "Y"
			else
				dominantAxis = "Z"
			end

			local x, y, z = finalPos.X, finalPos.Y, finalPos.Z
			if dominantAxis ~= "X" then
				x = SnapToGrid(x, ToolGrid)+ToolGrid/2
			end
			if dominantAxis ~= "Y" then
				y = SnapToGrid(y, ToolGrid)+ToolGrid/2
			end
			if dominantAxis ~= "Z" then
				z = SnapToGrid(z, ToolGrid)+ToolGrid/2
			end
			finalPos = Vector3.new(x, y, z)
		end

		-- Orientación correcta respecto a la superficie
		local finalCf
		if Configurations.AddToolsRoteTheModel then
			finalCf = CFrame.lookAt(finalPos, finalPos + normal) 
				* CFrame.Angles(math.rad(270), math.rad(-90), 0)
		else
			finalCf = CFrame.new(finalPos)
		end

		return finalCf
	end

	local function connectplayer(Player)
		local PlayerJanitor = Janitor.new()
		GlobalJanitor:AddJanitor(PlayerJanitor,nil,{Destruir = true, DestruirTarget = true})
		PlayerJanitor:LinkToInstance(Player,nil,{Destruir = true})

		PlayerJanitor:AddConnection(Player.CharacterAdded:Connect(function(Character)
			AddObjectToExclude(Character,PlayersModels)
		end),nil,{Destruir = true})

		AddObjectToExclude(Player.Character,PlayersModels)
	end

	--primeras acciones y conexiones
	for i, ThisPlayer in ipairs(Players:GetPlayers()) do
		connectplayer(ThisPlayer)
	end
	GlobalJanitor:AddConnection(Players.PlayerAdded:Connect(connectplayer),nil,{Destruir = true})

	local function UpdateActualTarget()
		local ActualTargetingCicloPasado = ActualTarget[1]
		local LastRaycastingCicloPasado = ActualTarget[5]

		local ActualTargeting,Raycast = GetTarget()
		local AnteriorTarget
		local NewTarget
		local LastRaycasting = Raycast or LastRaycastingCicloPasado 

		if ActualTargeting ~= ActualTargetingCicloPasado then
			AnteriorTarget = ActualTargetingCicloPasado
			NewTarget = ActualTargeting
		end

		ActualTarget[1] = ActualTargeting
		ActualTarget[2] = Raycast
		ActualTarget[3] = AnteriorTarget
		ActualTarget[4] = NewTarget
		ActualTarget[5] = LastRaycasting

		if AnteriorTarget or NewTarget then
			UpdateHoverBorder()
		end
	end
	local boxJanitor = Janitor.new("box janitor")
	GlobalJanitor:AddJanitor(boxJanitor,nil,{Destruir = true,DestruirTarget = true})

	local function CreateBoxOfAllSelectedModels()
		local Count = #SelectedTargets
		local LastTarget = SelectedTargets[Count]
		if not LastTarget then
			if BoxOfAllSelectedModels then
				BoxOfAllSelectedModels:Destroy()
				BoxOfAllSelectedModels = nil
			end
			return
		end

		if not BoxOfAllSelectedModels then
			boxJanitor:Cleanup()

			BoxOfAllSelectedModels = Instance.new("Part")
			BoxOfAllSelectedModels.Anchored = true
			BoxOfAllSelectedModels.Transparency = 1
			BoxOfAllSelectedModels.CanCollide = false
			BoxOfAllSelectedModels.CanQuery = false
			BoxOfAllSelectedModels.CanTouch = false
			BoxOfAllSelectedModels.Parent = workspace
			AddObjectToExclude(BoxOfAllSelectedModels,Excluded)

			boxJanitor:AddConnection(Events.WorldStateChanged.Event:Connect(function()
				CreateBoxOfAllSelectedModels()
			end),nil,{})

			boxJanitor:AddTask(function()
				if BoxOfAllSelectedModels then
					BoxOfAllSelectedModels:Destroy()
					BoxOfAllSelectedModels = nil
				end
			end,nil,{})

			boxJanitor:AddConnection(BoxOfAllSelectedModels.Destroying:Once(function()
				boxJanitor:Cleanup()
			end),nil,{})
		end

		if not UpdateBox then return end

		local Pivot = LastTarget:GetPivot()

		if LocalStateInBox then
			if Count == 1 then
				BoxOfAllSelectedModels.Size = LastTarget:GetExtentsSize()
				BoxOfAllSelectedModels.CFrame = CFrame.new(Pivot.Position) * Pivot.Rotation
				return
			end

			-- Varios: caja envolvente del grupo en los ejes del ultimo (misma rotacion que el single).
			local Rotation = Pivot.Rotation
			local minPoint = Vector3.new(math.huge, math.huge, math.huge)
			local maxPoint = Vector3.new(-math.huge, -math.huge, -math.huge)
			for _, child in ipairs(SelectedTargets) do
				if not child or not child.Parent then continue end
				local cf, size = child:GetBoundingBox()
				local half = size * 0.5
				for sx = -1, 1, 2 do
					for sy = -1, 1, 2 do
						for sz = -1, 1, 2 do
							local corner = cf * Vector3.new(half.X * sx, half.Y * sy, half.Z * sz)
							local localCorner = Rotation:VectorToObjectSpace(corner)
							minPoint = minPoint:Min(localCorner)
							maxPoint = maxPoint:Max(localCorner)
						end
					end
				end
			end
			if minPoint.X == math.huge then
				BoxOfAllSelectedModels.Size = LastTarget:GetExtentsSize()
				BoxOfAllSelectedModels.CFrame = CFrame.new(Pivot.Position) * Rotation
				return
			end
			local CenterWorld = Rotation:VectorToWorldSpace((minPoint + maxPoint) * 0.5)
			BoxOfAllSelectedModels.Size = maxPoint - minPoint
			BoxOfAllSelectedModels.CFrame = CFrame.new(CenterWorld) * Rotation
		else
			-- Rotar o espacio global: se conserva el ancla en el ultimo bloque.
			local max = 0
			local Size = LastTarget:GetExtentsSize()
			max = math.max(Size.X,max)
			max = math.max(Size.Y,max)
			max = math.max(Size.Z,max)
			BoxOfAllSelectedModels.Size = Vector3.new(max,max,max)
			BoxOfAllSelectedModels.CFrame = CFrame.new(Pivot.Position)
		end
	end
	--punto de control
	local function AddSelectedBlock(Model:Model,OmitirFind:boolean,OmitirAspectoUpdate:boolean)
		if not Model then return end
		if not OmitirFind and ModelsSelection.IsSelected(Model) then return end
		ModelsSelection.AddToSelection(Model)
		if not OmitirAspectoUpdate then
			ModelsSelection.Flush()
		end
	end

	local function ToggleObjectToSelected(Model:Model,OmitirAspectoUpdate:boolean)
		if not Model then return end
		if ModelsSelection.IsSelected(Model) then
			ModelsSelection.RemoveFromSelection(Model)
		else
			ModelsSelection.AddToSelection(Model)
		end
		if not OmitirAspectoUpdate then
			ModelsSelection.Flush()
		end
	end

	local function DeselectAll(ModelsToExclude:{}?)
		if ModelsToExclude then
			local RemoveList = {}
			for _, Model in ipairs(SelectedTargets) do
				if not table.find(ModelsToExclude,Model) then
					RemoveList[#RemoveList+1] = Model
				end
			end
			ModelsSelection.RemoveManyFromSelection(RemoveList)
		else
			ModelsSelection.RemoveAllFromSelection()
		end
		ModelsSelection.Flush()
	end

	local function SelectTargetTable(Group:{})
		ModelsSelection.SetModelsToSelection(Group or {})
		ModelsSelection.Flush()
	end

	local function SelectObject(Model:Model)
		if not Model then return end
		if ModelsSelection.IsSelected(Model) then
			ModelsSelection.RemoveAllFromSelection()
		else
			ModelsSelection.SetModelsToSelection({Model})
		end
		ModelsSelection.Flush()
	end

	local function UpdateBorders()
		if ActualSelectedTargetingColor then
			SelectionVisualsObj:SetStyle(
				{ Color = ActualSelectedTargetingColor },
				{ FillColor = ActualSelectedTargetingColor }
			)
			if not SelectedVisualsEnabled then
				SelectedVisualsEnabled = true
				SelectionVisualsObj:SetEnabled(true)
			end
		elseif SelectedVisualsEnabled then
			SelectedVisualsEnabled = false
			SelectionVisualsObj:SetEnabled(false)
		end
		UpdateHoverBorder()
	end

	OnSelectionColorChanged = function(Tag, Color)
		local ActiveSelectedTag
		local ActiveBaseTag
		if ActualState == "selection" then
			ActiveSelectedTag = "selectionSelectedColor"
			ActiveBaseTag = "selectionBaseColor"
		elseif ActualState == "position" then
			ActiveSelectedTag = "positionSelectedColor"
			ActiveBaseTag = "positionBaseColor"
		elseif ActualState == "resize" then
			ActiveSelectedTag = "resizeSelectedColor"
			ActiveBaseTag = "resizeBaseColor"
		elseif ActualState == "rote" then
			ActiveSelectedTag = "roteSelectedColor"
			ActiveBaseTag = "roteBaseColor"
		elseif ActualState == "recolor" then
			ActiveBaseTag = "addBaseColor"
		elseif ActualState == "destroy" then
			ActiveBaseTag = "destroyBaseColor"
		elseif ActualState == "copycolor" then
			ActiveBaseTag = "copycolorBaseColor"
		end
		local Changed = false
		if Tag == ActiveSelectedTag then
			ActualSelectedTargetingColor = Color
			Changed = true
		end
		if Tag == ActiveBaseTag then
			ActualTargetingBorderColor = Color
			Changed = true
		end
		if Changed then
			UpdateBorders()
		end
	end

	-- Unico origen de cambios de seleccion: actualiza visuales, caja, exclusion y herramientas.
	GlobalJanitor:AddConnection(ModelsSelection.OnSelectionChanged.Event:Connect(function(Added, Removed)
		AllExcludedDirty = true
		SelectionVisualsObj:Update(Added, Removed)
		UpdateBorders()
		CreateBoxOfAllSelectedModels()
		OnSelectedTargetsChanged:Fire()
	end),nil,{Destruir = true})

	local function CreateUndoObject()
		local UndoObject = {}

		UndoObject.Type = "add"
		UndoObject.Changes = {}

		return UndoObject
	end

	local function PushUndoObject(UndoObject)
		if UndoStack[ActualStack+1] then
			for i = ActualStack+1, #UndoStack do
				local object = UndoStack[i]
				if object then
					table.clear(object.Changes)
					table.clear(object)
				end
				UndoStack[i] = nil
			end
		end
		UndoStack[#UndoStack+1] = UndoObject
		if #UndoStack > MaxStack then
			table.remove(UndoStack, 1)
		end
		ActualStack = #UndoStack
		table.clear(RedoStack)
	end

	--retorna la posicion y size, de la seleccion actual
	local function GetCenter(): {CenterPosition:Vector3,TotalSize:Vector3}
		local min = Vector3.new(math.huge, math.huge, math.huge)
		local max = Vector3.new(-math.huge, -math.huge, -math.huge)

		for _, child in ipairs(SelectedTargets) do
			local cf, size = child:GetBoundingBox()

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

	GlobalJanitor:AddConnection(
		Mouse.Move:Connect(function()
			if not PlayerCanBuild(Player) then return end
			if not TargetingEnabled then return end

			UpdateActualTarget()
		end),nil,{Destruir = true}
	)

	local CycleJanitor = Janitor.new("fast access cycle janitor")
	GlobalJanitor:AddJanitor(CycleJanitor,nil,{Destruir = true, DestruirTarget = true})
	local FastAccessFrame = ScreenGui.FastAccess
	SaveFramesData.RestoreFramePosition(FastAccessFrame,"FastAccess",{
		"Position",
		"Size",
		"AnchorPoint",
	})
	UIFuncs.AddMenuResizer(FastAccessFrame)
	UIFuncs.AddMenuDragger(FastAccessFrame)

	local ScrollingFrameFastAccess = FastAccessFrame.Buttons
	local function Get(Name)
		local element = ScrollingFrameFastAccess:FindFirstChild(Name)
		element.Parent = nil
		element.Visible = true
		GlobalJanitor:AddInstance(element,nil,{Destruir = true})
		return element
	end
	local ExampleButton = Get("ExampleButton")
	local ExampleTextBox = Get("ExampleTextBox")
	local ExampleBoolean = Get("ExampleBoolean")
	FastAccessFrame.Visible = false
	GlobalJanitor:AddConnection(
		Events.StateChanged.Event:Connect(function()
			CycleJanitor:Cleanup()
			local TableToIpairs = ConfigurationsConns[ActualState]
			if not TableToIpairs then
				FastAccessFrame.Visible = false
				return
			end
			if #TableToIpairs > 0 then
				local MobileState = Mobile.IsMobile()
				FastAccessFrame.Visible = true
				for i, Information in ipairs(TableToIpairs) do
					local Mobile = Information.Mobile
					if Mobile and not MobileState then
						continue
					end
					local UpdateFunc = Information.Update
					local Name = Information.Name
					local Type = Information.Type
					local UpdateEvents = Information.Updated
					local GetStateFunc = Information.GetState
					local Order = Information.Order or 10

					if Type == "boolean" then
						local UI = ExampleBoolean:Clone()
						UI.LayoutOrder = Order
						local TextButton = UI.TextButton
						CycleJanitor:AddInstance(UI,nil,{})
						UI.Parent = ScrollingFrameFastAccess
						CycleJanitor:AddConnection(
							TextButton.MouseButton1Up:Connect(function()
								UpdateFunc(not GetStateFunc())
							end),nil,{}
						)
						for i, UpdateEvent in ipairs(UpdateEvents) do
							CycleJanitor:AddConnection(
								UpdateEvent.Event:Connect(function()
									local state = GetStateFunc()
									if state then
										TextButton.Text = "on"
									else
										TextButton.Text = "off"
									end
								end),nil,{}
							)
						end
						UI.TextLabel.Text = Name
						local state = GetStateFunc()
						if state then
							TextButton.Text = "on"
						else
							TextButton.Text = "off"
						end
					elseif Type == "number" then
						local UI = ExampleTextBox:Clone()
						UI.LayoutOrder = Order
						local TextBox = UI.TextBox
						CycleJanitor:AddInstance(UI,nil,{})
						UI.Parent = ScrollingFrameFastAccess
						CycleJanitor:AddConnection(
							TextBox.FocusLost:Connect(function()
								UpdateFunc(TextBox.Text)
							end),nil,{}
						)
						for i, UpdateEvent in ipairs(UpdateEvents) do
							CycleJanitor:AddConnection(
								UpdateEvent.Event:Connect(function()
									TextBox.Text = GetStateFunc()
								end),nil,{}
							)
						end
						TextBox.Text = GetStateFunc()
						UI.TextLabel.Text = Name
					elseif Type == "button" then
						local UI = ExampleButton:Clone()
						UI.LayoutOrder = Order
						CycleJanitor:AddInstance(UI,nil,{})
						UI.Parent = ScrollingFrameFastAccess
						CycleJanitor:AddConnection(
							UI.MouseButton1Down:Connect(function()
								UpdateFunc()
							end),nil,{}
						)
						UI.Text = Name
					end
				end
			else
				FastAccessFrame.Visible = false
			end
		end),nil,{Destruir = true}
	)

	local FunctionConfig = setmetatable({}, {
		__index = function(_, Key)
			if Key == "CopyConfigurations" then
				return Configurations.CopiarConfiguracionesAlDuplicar
			elseif Key == "IgnoreHitboxes" then
				return IgnorePiggyHitboxs
			elseif Key == "CopyConnections" then
				return Configurations.CopiarConexionesAlDuplicar
			elseif Key == "CopyInnerToInner" then
				return Configurations.CopiarConexionesDeInteriorAInterior
			elseif Key == "CopyInnerToOuter" then
				return Configurations.CopiarConexionesDeInteriorAExterior
			elseif Key == "CopyOuterToInner" then
				return Configurations.CopiarConexionesDeExteriorAinterior
			end
			return nil
		end,
	})
	local BuildOperations = require(packed__.instances[526]).new({
		BuildModel = BuildModel,
		CanBuild = function()
			return PlayerCanBuild(Player)
		end,
		GetBlockType = function(Model)
			return GetBlockType(Model)
		end,
		IsOccupied = function(Cf, Size, ExtraExclude)
			local Params = OverlapParams.new()
			Params.FilterType = Enum.RaycastFilterType.Exclude
			local ExcludedList = GetAllExcluded(false, false)
			local BaseCount = #ExcludedList
			if ExtraExclude then
				for _, Child in ipairs(ExtraExclude) do
					table.insert(ExcludedList, Child)
				end
			end
			Params.FilterDescendantsInstances = ExcludedList
			local Occupied = #workspace:GetPartBoundsInBox(Cf, Size, Params) > 0
			for i = #ExcludedList, BaseCount + 1, -1 do
				ExcludedList[i] = nil
			end
			return Occupied
		end,
		Remotes = RemotesSimplificados,
		Budget = FrameBudget,
		Notify = function(Text, Life, Color)
			Notification.Notify(Text, Life, Color)
		end,
		PushUndo = function(Type, Changes)
			PushUndoObject({ Type = Type, Changes = Changes })
		end,
		GetSelectedTargets = function()
			return SelectedTargets
		end,
		GetCharacter = function()
			return Player.Character
		end,
		RefreshTarget = function()
			UpdateActualTarget()
		end,
		Config = FunctionConfig,
	})
	local Duplicator = require(packed__.instances[527]).new({
		Operations = BuildOperations,
		GetBlockType = function(Model)
			return GetBlockType(Model)
		end,
		Config = FunctionConfig,
		SelectCopies = function(Copies)
			for _, Copy in ipairs(Copies) do
				AddSelectedBlock(Copy, true, true)
			end
		end,
	})
	local ToolsWaitObject = WaitFunc.new(Configurations.ReplicationPerFrame)

	--menu de propiedades
	local ActualMenu
	local ActualMenuActiveConfigurations = GeneralPoolObject:GetArray()
	local ActualMenuJanitor = Janitor.new("property menu janitor")
	GlobalJanitor:AddJanitor(ActualMenuJanitor,nil,{Destruir = true, DestruirTarget = true})
	local TableMaterials = GeneralPoolObject:GetArray()
	for i, child in ipairs(Enum.Material:GetEnumItems()) do
		table.insert(TableMaterials,child.Name)
	end

	local PropertyMenuPool = Pooling.new(nil,"property menu")
	local function UpdatePropertyMenu()
		if #SelectedTargets > 0 then
			if not ActualMenu then
				ActualMenu = ConfigurationsFuncs.CreateMenu("Property menu","Change propertys of the selection!")
				ActualMenu.Instance.Position = UDim2.new(1, -10,0, 10)
				ActualMenu.Instance.AnchorPoint = Vector2.new(1,0)
				ActualMenu.SetDestroyMode(false)
				SaveFramesData.RestoreFramePosition(ActualMenu.Instance,"PropertyMenu",{
					"Position",
					"Size",
					"AnchorPoint",
				})
			end
			ActualMenu.Instance.Visible = true
			PropertyMenuPool:Clean("Limpiar menu de propiedades")
			ActualMenuJanitor:Cleanup()

			local Separator = ConfigurationsFuncs.CreateSeparatorSetting(
				ActualMenu.Scroll,
				"Universal propertys"
			)

			ActualMenuJanitor:AddInstance(
				Separator.Instance,nil,{}
			)

			local PositionConfiguration = ConfigurationsFuncs.CreateVector3Setting(
				ActualMenu.Scroll,
				"Blocks position",
				"Set the position of the selection"
			)
			local RotacionConfiguration = ConfigurationsFuncs.CreateVector3Setting(
				ActualMenu.Scroll,
				"Blocks rotation",
				"Set the rotation of the selection"
			)
			local SizeConfiguration = ConfigurationsFuncs.CreateVector3Setting(
				ActualMenu.Scroll,
				"Blocks size",
				"Set the size of the selection"
			)
			local ColorConfiguration = ConfigurationsFuncs.CreateColor3Setting(
				ActualMenu.Scroll,
				"Blocks color",
				"Set the color of the selection"
			)
			local MaterialConfiguration = ConfigurationsFuncs.CreateSelectionSetting(
				ActualMenu.Scroll,
				"Blocks material",
				"Set the material of the selection"
			)
			MaterialConfiguration.SetSelections(TableMaterials)
			MaterialConfiguration.SetMenuConfigurations(
				"Materials",
				"Select the material to the blocks!"
			)

			local UpdateBurst = nil
			local function ApplyUpdateBurst(Burst)
				if not Burst.InitialRecords then
					Burst.InitialRecords = {}
					for _, child in ipairs(Burst.Blocks) do
						if child and child.Parent then
							table.insert(Burst.InitialRecords, {
								child,
								child:GetPivot(),
								child:GetExtentsSize(),
								child:GetAttribute("Color"),
								child:GetAttribute("Material"),
							})
						end
					end
				end
				local InitialMap = {}
				for _, Record in ipairs(Burst.InitialRecords) do
					if Record[1] then
						InitialMap[Record[1]] = Record
					end
				end
				local OkBlocks = {}
				local AnyApplied = false
				local FailedCount = 0
				while Burst.Dirty do
					Burst.Dirty = false
					local Fields = Burst.Fields
					Burst.Fields = {}
					local Entries = {}
					for _, child in ipairs(Burst.Blocks) do
						if child and child.Parent then
							local ThisBlockPosition = child:GetPivot()
							local RealPosition
							if Fields.Position then
								RealPosition = CFrame.new(
									Fields.Position.X or ThisBlockPosition.Position.X,
									Fields.Position.Y or ThisBlockPosition.Position.Y,
									Fields.Position.Z or ThisBlockPosition.Position.Z
								)
							else
								RealPosition = ThisBlockPosition
							end
							if Fields.Rotation then
								RealPosition = CFrame.new(RealPosition.Position) * CFrame.Angles(
									math.rad(Fields.Rotation.X or 0),
									math.rad(Fields.Rotation.Y or 0),
									math.rad(Fields.Rotation.Z or 0)
								)
							end
							local FinalSize = nil
							if Fields.Size then
								local ChildSize = child:GetExtentsSize()
								FinalSize = Vector3.new(
									Fields.Size.X or ChildSize.X,
									Fields.Size.Y or ChildSize.Y,
									Fields.Size.Z or ChildSize.Z
								)
							end
							Entries[#Entries + 1] = {
								Model = child,
								CFrame = RealPosition,
								Size = FinalSize,
								Color = Fields.Color,
								Material = Fields.Material,
							}
						end
					end
					if #Entries > 0 then
						local Job = BuildOperations:Modify(Entries, {
							CreateUndo = false,
							DestroyOnFinish = true,
						})
						local Result = Job:Wait()
						local Items = Result and Result.Items or {}
						for i, Item in ipairs(Items) do
							local Entry = Entries[i]
							if Entry then
								if Item and Item.Ok then
									OkBlocks[Entry.Model] = true
									AnyApplied = true
								else
									FailedCount += 1
									local Child = Entry.Model
									local Initial = InitialMap[Child]
									if Child and Child.Parent and Initial then
										if Fields.Position or Fields.Rotation then
											Child:PivotTo(Initial[2])
										end
										if Fields.Size and Child:HasTag("Resizable") then
											ModelsInformation.ResizeBlock(Child, Initial[3])
										end
										if Fields.Color or Fields.Material then
											for _, Part in ipairs(Child:GetDescendants()) do
												if Part:IsA("BasePart") and (Part.Name == "ColorPart" or Part:HasTag("Colorable")) then
													if Fields.Color and Initial[4] then
														Part.BrickColor = Initial[4]
													end
													if Fields.Material and Initial[5] then
														Part.Material = Initial[5]
													end
												end
											end
										end
									end
								end
							end
						end
					end
				end
				if UpdateBurst == Burst then
					UpdateBurst = nil
				end
				if AnyApplied then
					local UndoInformation = CreateUndoObject()
					UndoInformation.Type = "modification"
					UndoInformation.Changes = { table.clone(Burst.Blocks) }
					for _, Record in ipairs(Burst.InitialRecords) do
						if OkBlocks[Record[1]] then
							table.insert(UndoInformation.Changes, Record)
						end
					end
					if #UndoInformation.Changes > 1 then
						PushUndoObject(UndoInformation)
					end
				end
				if FailedCount > 0 then
					warn("[OldPiggy] No se pudieron actualizar " .. FailedCount .. " bloques")
				end
				CreateBoxOfAllSelectedModels()
			end
			local function UpdateAll(Position,Size,Color,Material,Rotation)
				if not (Position or Size or Color or Material or Rotation) then return end
				local Burst = UpdateBurst
				if not Burst then
					Burst = {
						Blocks = table.clone(SelectedTargets),
						Fields = {},
						InitialRecords = nil,
						Dirty = false,
						Queued = false,
					}
					UpdateBurst = Burst
				end
				local Fields = Burst.Fields
				if Position then
					Fields.Position = Fields.Position or {}
					if Position.X ~= nil then Fields.Position.X = Position.X end
					if Position.Y ~= nil then Fields.Position.Y = Position.Y end
					if Position.Z ~= nil then Fields.Position.Z = Position.Z end
				end
				if Size then
					Fields.Size = Fields.Size or {}
					if Size.X ~= nil then Fields.Size.X = Size.X end
					if Size.Y ~= nil then Fields.Size.Y = Size.Y end
					if Size.Z ~= nil then Fields.Size.Z = Size.Z end
				end
				if Rotation then
					Fields.Rotation = Fields.Rotation or {}
					if Rotation.X ~= nil then Fields.Rotation.X = Rotation.X end
					if Rotation.Y ~= nil then Fields.Rotation.Y = Rotation.Y end
					if Rotation.Z ~= nil then Fields.Rotation.Z = Rotation.Z end
				end
				if Color ~= nil then Fields.Color = Color end
				if Material ~= nil then Fields.Material = Material end
				Burst.Dirty = true
				if not Burst.Queued then
					Burst.Queued = true
					ToolsQueue:Push(function()
						ApplyUpdateBurst(Burst)
					end)
				end
			end
			local BasicOrder = SizeConfiguration.Instance.LayoutOrder

			local block = SelectedTargets[#SelectedTargets]
			local BlockPosition = block:GetPivot()
			PositionConfiguration.Update(BlockPosition.Position/4.5)
			local x,y,z = BlockPosition:ToEulerAnglesXYZ()
			RotacionConfiguration.Update(Vector3.new(
				math.deg(x),
				math.deg(y),
				math.deg(z)
				))
			SizeConfiguration.Update(block:GetExtentsSize()/4.5)
			local Color = block:GetAttribute("Color") or BrickColor.White()
			ColorConfiguration.SetColor(Color.Color)
			local material = block:GetAttribute("Material")
			if material then
				if typeof(material) == "string" then
					MaterialConfiguration.Select(material)
				else
					MaterialConfiguration.Select(material.Name)
				end
			end

			local Configuration = block:FindFirstChild("Configuration")
			if Configuration then

				local Separator = ConfigurationsFuncs.CreateSeparatorSetting(
					ActualMenu.Scroll,
					"Block configurations"
				)

				ActualMenuJanitor:AddInstance(
					Separator.Instance,nil,{}
				)

				for i, ThisConfiguration in pairs(Configuration:GetChildren()) do

					local Name = ThisConfiguration:GetAttribute("FriendlyName") or ThisConfiguration.Name
					if Name == "Link" then continue end
					local Order = BasicOrder+(ThisConfiguration:GetAttribute("Order") or i)+100

					local ClassName = ThisConfiguration.ClassName
					local Description = ThisConfiguration:GetAttribute("Description") or ""
					local Type = ThisConfiguration:GetAttribute("Type")
					if ClassName == "BoolValue" then
						local BoolConfiguration = ConfigurationsFuncs.CreateBooleanSetting(
							ActualMenu.Scroll,
							Name,
							Description
						)
						BoolConfiguration.Instance.LayoutOrder = Order


						BoolConfiguration.SetState(ThisConfiguration.Value)

						ActualMenuJanitor:AddInstance(
							BoolConfiguration.Instance,nil,{}
						)
						ActualMenuJanitor:AddConnection(
							BoolConfiguration.StateChanged.Event:Connect(function(New)
								if New == nil then
									New = ThisConfiguration.Value
								end
								ToolsWaitObject:SetCalculatePerFrame(Configurations.ReplicationPerFrame)
								for i, child in ipairs(table.clone(SelectedTargets)) do
									if child.Name == block.Name then
										ToolsWaitObject:Wait()
										task.defer(function()
											RemotesSimplificados.SetSettings(child,
												{[ThisConfiguration.Name] = New}
											)
										end)
									end
								end
							end),nil,{}
						)

					elseif ClassName == "IntValue" or ClassName == "NumberValue" then
						if Type then

							if Type == "BrickColor" then
								local SelectionSetting = ConfigurationsFuncs.CreateSelectionSetting(
									ActualMenu.Scroll,
									Name,
									Description
								)
								SelectionSetting.Instance.LayoutOrder = Order

								ActualMenuJanitor:AddInstance(
									SelectionSetting.Instance,nil,{}
								)

								local ObjectsToSelect = PropertyMenuPool:GetArray(nil,nil,nil,"Obtener brickcolors")
								local BrickColorsIDS = PropertyMenuPool:GetArray(nil,nil,nil,"Obtener brickcolors")
								local BrickColorsIDSInverso = PropertyMenuPool:AddArray({
									["0"] = "None"
								},nil,"Obtener brickcolors invertidos")
								for i, child in ipairs(brickColors) do
									table.insert(ObjectsToSelect,child.Name)
									BrickColorsIDS[child.Name] = tostring(child.Number)
									BrickColorsIDSInverso[tostring(child.Number)] = child.Name
								end
								if ThisConfiguration.Value then
									SelectionSetting.Select(BrickColorsIDSInverso[tostring(ThisConfiguration.Value)])
								end
								SelectionSetting.SetSelections(ObjectsToSelect)
								SelectionSetting.SetMenuConfigurations(
									ThisConfiguration.Name,
									Description
								)


								ActualMenuJanitor:AddConnection(
									SelectionSetting.OnSelectionChanged.Event:Connect(function()
										ToolsWaitObject:SetCalculatePerFrame(Configurations.ReplicationPerFrame)
										local newselected = SelectionSetting.GetSelection()
										local BrickColorID = BrickColorsIDS[newselected]
										if not BrickColorID then return end
										for i, child in ipairs(table.clone(SelectedTargets)) do
											if child.Name == block.Name then		
												ToolsWaitObject:Wait()
												task.defer(function()
													RemotesSimplificados.SetSettings(child,
														{[ThisConfiguration.Name] = tonumber(BrickColorID) or ThisConfiguration.Value}
													)
												end)
											end
										end
									end),nil,{}
								)
								ActualMenuJanitor:AddConnection(
									SelectionSetting.OnButtonAdded.Event:Connect(function(Button,OptionName)
										local OptionID = BrickColorsIDS[OptionName]
										if not OptionID then return end
										local Button = Button.Folder.Button
										Button.BackgroundColor3 = BrickColor.new(tonumber(OptionID)).Color
										Button.BackgroundTransparency = 0
										Button.Value.Text = ""
									end),nil,{}
								)
							elseif Type == "Badge" then
								local SelectionSetting = ConfigurationsFuncs.CreateSelectionSetting(
									ActualMenu.Scroll,
									Name,
									Description
								)
								SelectionSetting.Instance.LayoutOrder = Order

								ActualMenuJanitor:AddInstance(
									SelectionSetting.Instance,nil,{}
								)

								local ObjectsToSelect = PropertyMenuPool:GetArray(nil,nil,nil,"Obtener badges")
								local BadgesId = PropertyMenuPool:GetArray(nil,nil,nil,"Obtener badges")
								local BadgesIdInverso = PropertyMenuPool:AddArray({
									["0"] = "None"
								},nil,"obtener badges inversos")
								for i, child in ipairs(ReplicatedStorage.ServerConfiguration.Badges:GetChildren()) do
									local BadgeName = child:GetAttribute("Name")
									table.insert(ObjectsToSelect,BadgeName)
									BadgesId[BadgeName] = child.Name
									BadgesIdInverso[child.Name] = BadgeName
								end
								SelectionSetting.SetSelections(ObjectsToSelect)
								if ThisConfiguration.Value then
									SelectionSetting.Select(BadgesIdInverso[tostring(ThisConfiguration.Value)])
								end
								SelectionSetting.SetMenuConfigurations(
									ThisConfiguration.Name,
									Description
								)

								ActualMenuJanitor:AddConnection(
									SelectionSetting.OnSelectionChanged.Event:Connect(function()
										ToolsWaitObject:SetCalculatePerFrame(Configurations.ReplicationPerFrame)
										local newselected = SelectionSetting.GetSelection()
										local BadgeId = BadgesId[newselected]
										if not BadgeId then return end
										for i, child in ipairs(table.clone(SelectedTargets)) do
											if child.Name == block.Name then		
												ToolsWaitObject:Wait()
												task.defer(function()
													RemotesSimplificados.SetSettings(child,
														{[ThisConfiguration.Name] = tonumber(BadgeId) or ThisConfiguration.Value}
													)
												end)
											end
										end
									end),nil,{}
								)
							end

						else
							local NumberSetting = ConfigurationsFuncs.CreateSliderSetting(
								ActualMenu.Scroll,
								Name,
								Description
							)
							NumberSetting.Instance.LayoutOrder = Order

							local MinValue = ThisConfiguration:FindFirstChild("Min")
							local MaxValue = ThisConfiguration:FindFirstChild("Max")

							NumberSetting.Divisor = 100
							NumberSetting.MinNumber = MinValue and MinValue.Value or 0
							NumberSetting.MaxNumber = MaxValue and MaxValue.Value or 15
							local NumberSettingTextBox = NumberSetting.TextBox :: TextBox

							ActualMenuJanitor:AddInstance(
								NumberSetting.Instance,nil,{}
							)
							NumberSetting.Update(ThisConfiguration.Value,true)
							NumberSettingTextBox.Text = NumberSetting.Number
							ActualMenuJanitor:AddConnection(
								NumberSetting.NumberChanged.Event:Connect(function()
									ToolsWaitObject:SetCalculatePerFrame(Configurations.ReplicationPerFrame)
									NumberSettingTextBox.Text = NumberSetting.Number
									for i, child in ipairs(table.clone(SelectedTargets)) do
										if child.Name == block.Name then
											ToolsWaitObject:Wait()
											task.defer(function()
												RemotesSimplificados.SetSettings(child,
													{[ThisConfiguration.Name] = NumberSetting.Number or ThisConfiguration.Value}
												)
											end)
										end
									end
								end),nil,{}
							)
							ActualMenuJanitor:AddConnection(
								NumberSettingTextBox.FocusLost:Connect(function()
									NumberSetting.Update(tonumber(NumberSettingTextBox.Text),true)
								end),nil,{}
							)
						end


					elseif ClassName == "StringValue" then
						if Type then
							if Type == "Badge" then
								local SelectionSetting = ConfigurationsFuncs.CreateSelectionSetting(
									ActualMenu.Scroll,
									Name,
									Description
								)
								SelectionSetting.Instance.LayoutOrder = Order

								ActualMenuJanitor:AddInstance(
									SelectionSetting.Instance,nil,{}
								)

								local ObjectsToSelect = PropertyMenuPool:GetArray(nil,nil,nil,"Obtener tabla de badges")
								for i, child in ipairs(ReplicatedStorage.ServerConfigurations.Badges:GetChildren()) do
									table.insert(ObjectsToSelect,child:GetAttribute("Name"))
								end
								SelectionSetting.SetSelections(ObjectsToSelect)
								if ThisConfiguration.Value then
									SelectionSetting.Select(ThisConfiguration.Value)
								end
								SelectionSetting.SetMenuConfigurations(
									ThisConfiguration.Name,
									Description
								)

								ActualMenuJanitor:AddConnection(
									SelectionSetting.OnSelectionChanged.Event:Connect(function()
										ToolsWaitObject:SetCalculatePerFrame(Configurations.ReplicationPerFrame)
										local newselected = SelectionSetting.GetSelection()
										for i, child in ipairs(table.clone(SelectedTargets)) do
											if child.Name == block.Name then		
												local ConfigurationToFind = child:FindFirstChild("Configuration"):FindFirstChild(ThisConfiguration.Name)
												if not ConfigurationToFind then continue end
												local ObjectConfToSelect = ConfigurationToFind:FindFirstChild(newselected)
												if not ObjectConfToSelect then continue end
												ToolsWaitObject:Wait()
												task.defer(function()
													RemotesSimplificados.SetSettings(child,
														{[ThisConfiguration.Name] = ObjectConfToSelect or ThisConfiguration.Value}
													)
												end)
											end
										end
									end),nil,{}
								)
							elseif Type == "Item" then
								local SelectionSetting = ConfigurationsFuncs.CreateSelectionSetting(
									ActualMenu.Scroll,
									Name,
									Description
								)
								SelectionSetting.Instance.LayoutOrder = Order

								ActualMenuJanitor:AddInstance(
									SelectionSetting.Instance,nil,{}
								)

								local ObjectsToSelect = PropertyMenuPool:GetArray(nil,nil,nil,"Obtener items")
								for i, child in ipairs(BlocksFolder.Items:GetChildren()) do
									table.insert(ObjectsToSelect,child.Name)
								end
								SelectionSetting.SetSelections(ObjectsToSelect)
								if ThisConfiguration.Value then
									SelectionSetting.Select(ThisConfiguration.Value)
								end
								SelectionSetting.SetMenuConfigurations(
									ThisConfiguration.Name,
									Description
								)

								ActualMenuJanitor:AddConnection(
									SelectionSetting.OnSelectionChanged.Event:Connect(function()
										ToolsWaitObject:SetCalculatePerFrame(Configurations.ReplicationPerFrame)
										local newselected = SelectionSetting.GetSelection()
										for i, child in ipairs(table.clone(SelectedTargets)) do
											if child.Name == block.Name then		
												local ConfigurationToFind = child:FindFirstChild("Configuration"):FindFirstChild(ThisConfiguration.Name)
												if not ConfigurationToFind then continue end
												local ObjectConfToSelect = ConfigurationToFind:FindFirstChild(newselected)
												if not ObjectConfToSelect then continue end
												ToolsWaitObject:Wait()
												task.defer(function()
													RemotesSimplificados.SetSettings(child,
														{[ThisConfiguration.Name] = ObjectConfToSelect or ThisConfiguration.Value}
													)
												end)
											end
										end
									end),nil,{}
								)
							elseif Type == "Decoration" then
								local SelectionSetting = ConfigurationsFuncs.CreateSelectionSetting(
									ActualMenu.Scroll,
									Name,
									Description
								)
								SelectionSetting.Instance.LayoutOrder = Order

								ActualMenuJanitor:AddInstance(
									SelectionSetting.Instance,nil,{}
								)

								local ObjectsToSelect = PropertyMenuPool:AddArray(
									{"Random"},nil,"Obtener decoraciones"
								)
								for i, child in ipairs(BlocksFolder.Decoration:GetChildren()) do
									table.insert(ObjectsToSelect,child.Name)
								end
								SelectionSetting.SetSelections(ObjectsToSelect)
								if ThisConfiguration.Value then
									SelectionSetting.Select(ThisConfiguration.Value)
								end
								SelectionSetting.SetMenuConfigurations(
									ThisConfiguration.Name,
									Description
								)

								ActualMenuJanitor:AddConnection(
									SelectionSetting.OnSelectionChanged.Event:Connect(function()
										ToolsWaitObject:SetCalculatePerFrame(Configurations.ReplicationPerFrame)
										local newselected = SelectionSetting.GetSelection()
										for i, child in ipairs(table.clone(SelectedTargets)) do
											if child.Name == block.Name then		
												ToolsWaitObject:Wait()
												task.defer(function()
													RemotesSimplificados.SetSettings(child,
														{[ThisConfiguration.Name] = newselected or ThisConfiguration.Value}
													)
												end)
											end
										end
									end),nil,{}
								)
							end
						else
							local StringValue = ConfigurationsFuncs.createTextBoxSetting(
								ActualMenu.Scroll,
								Name,
								Description
							)
							StringValue.Instance.LayoutOrder = Order

							ActualMenuJanitor:AddInstance(
								StringValue.Instance,nil,{}
							)
							ActualMenuJanitor:AddConnection(
								StringValue.TextBox.FocusLost:Connect(function()
									ToolsWaitObject:SetCalculatePerFrame(Configurations.ReplicationPerFrame)
									for i, child in ipairs(table.clone(SelectedTargets)) do
										if child.Name == block.Name then
											ToolsWaitObject:Wait()
											task.defer(function()
												RemotesSimplificados.SetSettings(child,
													{[ThisConfiguration.Name] = StringValue.TextBox.Text}
												)
											end)
										end
									end
								end),nil,{}
							)
							StringValue.TextBox.Text = ThisConfiguration.Value
						end

					elseif ClassName == "ObjectValue" then

						local SelectionSetting = ConfigurationsFuncs.CreateSelectionSetting(
							ActualMenu.Scroll,
							Name,
							Description
						)
						SelectionSetting.Instance.LayoutOrder = Order

						ActualMenuJanitor:AddInstance(
							SelectionSetting.Instance,nil,{}
						)

						local ObjectsToSelect = PropertyMenuPool:GetArray()
						local FriendlyToReal = {}
						for i, child in ipairs(ThisConfiguration:GetChildren()) do
							local Friendly = child:GetAttribute("FriendlyName") or child.Name
							FriendlyToReal[Friendly] = child.Name
							table.insert(ObjectsToSelect,Friendly)
						end
						SelectionSetting.SetSelections(ObjectsToSelect)
						if ThisConfiguration.Value then
							SelectionSetting.Select(ThisConfiguration.Value.Name)
						end
						SelectionSetting.SetMenuConfigurations(
							ThisConfiguration.Name,
							Description
						)

						ActualMenuJanitor:AddConnection(
							SelectionSetting.OnSelectionChanged.Event:Connect(function()
								ToolsWaitObject:SetCalculatePerFrame(Configurations.ReplicationPerFrame)
								local newselected = FriendlyToReal[SelectionSetting.GetSelection()]
								for i, child in ipairs(table.clone(SelectedTargets)) do
									if child.Name == block.Name then		
										local ConfigurationToFind = child:FindFirstChild("Configuration"):FindFirstChild(ThisConfiguration.Name)
										if not ConfigurationToFind then continue end
										local ObjectConfToSelect = ConfigurationToFind:FindFirstChild(newselected)
										if not ObjectConfToSelect then continue end
										ToolsWaitObject:Wait()
										task.defer(function()
											RemotesSimplificados.SetSettings(child,
												{[ThisConfiguration.Name] = ObjectConfToSelect or ThisConfiguration.Value}
											)
										end)
									end
								end
							end),nil,{}
						)

					end
				end
			end

			ActualMenuJanitor:LinkToInstance(ActualMenu.Instance,nil,{})

			local AnteriorPosition = PositionConfiguration.GetVector()
			local AnteriorSize = SizeConfiguration.GetVector()
			ActualMenuJanitor:AddConnection(
				PositionConfiguration.OnVector3FocusLost.Event:Connect(function()
					local Position = PositionConfiguration.GetVector()*4.5
					if not Position then return end

					local RealPosition = PropertyMenuPool:AddArray({
						X = Position.X,
						Y = Position.Y,
						Z = Position.Z
					},nil,"Obtener posicion")

					local Diference = AnteriorPosition-Position
					AnteriorPosition = Position

					if Diference.X == 0 then
						RealPosition.X = nil
					end
					if Diference.Y == 0 then
						RealPosition.Y = nil
					end
					if Diference.Z == 0 then
						RealPosition.Z = nil
					end

					UpdateAll(
						RealPosition,
						nil,
						nil,
						nil
					)
				end),nil,{}
			)
			ActualMenuJanitor:AddConnection(
				RotacionConfiguration.OnVector3FocusLost.Event:Connect(function()
					local Rotacion = RotacionConfiguration.GetVector()
					if not Rotacion then return end
					UpdateAll(
						nil,
						nil,
						nil,
						nil,
						Rotacion
					)
				end),nil,{}
			)
			ActualMenuJanitor:AddConnection(
				SizeConfiguration.OnVector3FocusLost.Event:Connect(function()
					local Size = SizeConfiguration.GetVector()*4.5
					if not Size then return end

					local RealSize = PropertyMenuPool:AddArray({
						X = Size.X,
						Y = Size.Y,
						Z = Size.Z
					},nil,"obtener size")

					local Diference = AnteriorSize-Size
					AnteriorSize = Size

					if Diference.X == 0 then
						RealSize.X = nil
					end
					if Diference.Y == 0 then
						RealSize.Y = nil
					end
					if Diference.Z == 0 then
						RealSize.Z = nil
					end

					UpdateAll(
						nil,
						RealSize,
						nil,
						nil
					)
				end),nil,{}
			)
			ActualMenuJanitor:AddConnection(
				ColorConfiguration.OnColorSelected.Event:Connect(function()
					UpdateAll(
						nil,
						nil,
						getClosestBrickColor(ColorConfiguration.GetColor()),
						nil
					)
				end),nil,{}
			)
			ActualMenuJanitor:AddConnection(
				MaterialConfiguration.OnSelectionChanged.Event:Connect(function(NewMaterial)
					UpdateAll(
						nil,
						nil,
						nil,
						Enum.Material[NewMaterial]
					)
				end),nil,{}
			)
			ActualMenuJanitor:AddInstance(
				PositionConfiguration.Instance,nil,{}
			)
			ActualMenuJanitor:AddInstance(
				RotacionConfiguration.Instance,nil,{}
			)
			ActualMenuJanitor:AddInstance(
				SizeConfiguration.Instance,nil,{}
			)
			ActualMenuJanitor:AddInstance(
				ColorConfiguration.Instance,nil,{}
			)
			ActualMenuJanitor:AddInstance(
				MaterialConfiguration.Instance,nil,{}
			)

		else
			if ActualMenu then
				ActualMenu.Instance.Visible = false
			end
		end
	end

	-- Logica de clic normal sobre el bloque apuntado, compartida por raton y fin de caja.
	local function HandleTargetClick(IgnoreEmptyDeselect:boolean?)
		if not (ActualSelectedTargetingColor and ChangeSelectingStateOfNewBlocks) then return end
		local ActualTargeting = ActualTarget[1]
		if ActualTargeting then
			if Configurations.MultiSelectionEnabled then
				ToggleObjectToSelected(ActualTargeting)
				SetTextOfSelectedTargerts()
			else
				SelectObject(ActualTargeting)
			end
		elseif not IgnoreEmptyDeselect and not Configurations.MultiSelectionEnabled then
			DeselectAll()
		end
	end

	GlobalJanitor:AddConnection(
		Mouse.Button1Down:Connect(function()
			UpdateActualTarget()
			-- Con la caja activa el clic no alterna aqui; lo resuelve soltar si fue clic.
			if BoxDragActive or (ActualSelectedTargetingColor and MultiSelectEnabled and Configurations.MultiSelectorBoxEnabled) then
				return
			end
			HandleTargetClick()
		end),nil,{Destruir = true}
	)

	--Seleccionar pantalla
	do
		local Searcher
		do
			local instances = {}

			instances["Searcher"] = Instance.new("Frame")
			instances["Searcher"].AnchorPoint = Vector2.new(0, 1)
			instances["Searcher"].BackgroundColor3 = Color3.fromRGB(21, 0, 255)
			instances["Searcher"].BackgroundTransparency = 0.75
			instances["Searcher"].BorderColor3 = Color3.fromRGB(0, 0, 0)
			instances["Searcher"].BorderSizePixel = 0
			instances["Searcher"].Name = "Searcher"
			instances["Searcher"].Position = UDim2.new(0.472007, 10, 1, -120)
			instances["Searcher"].Size = UDim2.new(0, 350, 0, 350)
			instances["Searcher"].SizeConstraint = Enum.SizeConstraint.RelativeXX

			instances["UIStroke"] = Instance.new("UIStroke")
			instances["UIStroke"].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			instances["UIStroke"].Color = Color3.fromRGB(0, 47, 255)
			instances["UIStroke"].Thickness = 5
			instances["UIStroke"].Transparency = 0.5

			instances["UIStroke"].Parent = instances["Searcher"]
			instances["Searcher"].Parent = ScreenGui

			Searcher = instances["Searcher"]

			table.clear(instances)
		end
		GlobalJanitor:AddInstance(Searcher,nil,{Destruir = true})

		local BOX_MIN_DRAG = 4
		local BoxSelectorObj = BoxSelector.new({
			Camera = PlayerCamera,
			Container = BuildModel,
			MaxDistance = Configurations.MultiSelectorDistanceLimit,
		})
		GlobalJanitor:AddTask(function()
			BoxSelectorObj:Destroy()
		end,nil,{Destruir = true})

		local function ApplyBoxResult(Result)
			local Current = SelectedTargets
			if #Current == #Result then
				local Same = true
				for i = 1, #Result do
					if Current[i] ~= Result[i] then
						Same = false
						break
					end
				end
				if Same then return end
			end
			ModelsSelection.SetModelsToSelection(Result)
			ModelsSelection.Flush()
		end

		local StopActiveBoxDrag
		GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function()
			if StopActiveBoxDrag then StopActiveBoxDrag(false) end
		end),nil,{Destruir = true})
		GlobalJanitor:AddConnection(OnToolsDisabledStateChanged.Event:Connect(function()
			if ToolsDisabled and StopActiveBoxDrag then StopActiveBoxDrag(false) end
		end),nil,{Destruir = true})

		Searcher.Visible = false
		GlobalJanitor:AddConnection(
			UserInputService.InputBegan:Connect(function(input,StartedOnGui)
				if not ActualSelectedTargetingColor or not MultiSelectEnabled then return end
				if BoxDragActive then return end
				if not (
					(input.UserInputType == Enum.UserInputType.MouseButton1 or
						input.UserInputType == Enum.UserInputType.Touch) and
					Configurations.MultiSelectorBoxEnabled
				) then return end

				local ActiveTouch = input.UserInputType == Enum.UserInputType.Touch and input or nil
				local function GetInputViewportPosition()
					if ActiveTouch then
						-- InputObject.Position ya descuenta el inset; el viewport no lo descuenta.
						local p = ActiveTouch.Position
						return Vector2.new(p.X, p.Y) + GuiService:GetGuiInset()
					end
					return UIFuncs.GetPointerPosition()
				end

				-- Start/End en coordenadas de viewport; el inset solo se aplica al Frame GUI.
				local Start = GetInputViewportPosition()
				local StartGui = UIFuncs.ApplyGuiInset(Start,ScreenGui)
				Searcher.Position = UDim2.fromOffset(StartGui.X,StartGui.Y)
				Searcher.Size = UDim2.new(0, 0, 0, 0)
				Searcher.Visible = true

				local InitialSelection = table.clone(SelectedTargets)
				local PassedDragThreshold = false
				BoxDragActive = true
				Mobile.SensibilityState(false)
				BoxSelectorObj.MaxDistance = Configurations.MultiSelectorDistanceLimit
				BoxSelectorObj:Begin(InitialSelection, "Add")
				SetTextOfSelectedTargerts()

				local InputEndedConn
				local HeartbeatConn
				local function Stop(Commit:boolean)
					if not BoxDragActive then return end
					BoxDragActive = false
					StopActiveBoxDrag = nil
					if InputEndedConn then
						InputEndedConn:Disconnect()
						InputEndedConn = nil
					end
					if HeartbeatConn then
						HeartbeatConn:Disconnect()
						HeartbeatConn = nil
					end
					Searcher.Visible = false
					UIFuncs.CloseExtraInformation()
					Mobile.SensibilityState(true)
					local EndPos = GetInputViewportPosition()
					local IsClick = (EndPos - Start).Magnitude < BOX_MIN_DRAG
					if Commit and not IsClick then
						BoxSelectorObj:SetMode(
							ControlsManager.CheckIfIsPressing(Controls.MultiSelectBoxReplace) and "Replace" or "Add"
						)
						local BoxModels = BoxSelectorObj:Finish(Start, EndPos)
						ApplyBoxResult(BoxSelectorObj:GetSelection(BoxModels))
					else
						BoxSelectorObj:Cancel()
						if PassedDragThreshold then
							-- Cancelacion real: restaurar la seleccion inicial (el filtro quita destruidos).
							ModelsSelection.SetModelsToSelection(InitialSelection)
						end
						ModelsSelection.Flush()
						if Commit and IsClick and not StartedOnGui then
							-- Menos de 4 px: es un clic normal (en vacio no deselecciona).
							UpdateActualTarget()
							HandleTargetClick(true)
						end
					end
				end
				StopActiveBoxDrag = Stop

				InputEndedConn = UserInputService.InputEnded:Connect(function(endedInput)
					if ActiveTouch then
						if endedInput == ActiveTouch then
							Stop(true)
						end
					elseif endedInput.UserInputType == Enum.UserInputType.MouseButton1 then
						Stop(true)
					end
				end)

				HeartbeatConn = RunService.Heartbeat:Connect(function()
					if not BoxDragActive then return end
					if not MultiSelectEnabled or not ActualSelectedTargetingColor
						or ToolsDisabled or not PlayerCanBuild(Player) then
						Stop(false)
						return
					end
					local EndPos = GetInputViewportPosition()
					Searcher.Size = UDim2.fromOffset(
						(EndPos.X - Start.X),
						-(EndPos.Y - Start.Y)
					)
					if not PassedDragThreshold then
						if (EndPos - Start).Magnitude < BOX_MIN_DRAG then
							return
						end
						PassedDragThreshold = true
					end
					BoxSelectorObj:SetMode(
						ControlsManager.CheckIfIsPressing(Controls.MultiSelectBoxReplace) and "Replace" or "Add"
					)
					local BoxModels, Complete = BoxSelectorObj:Update(Start, EndPos)
					if Complete then
						ApplyBoxResult(BoxSelectorObj:GetSelection(BoxModels))
					end
					SetTextOfSelectedTargerts()
				end)
			end),nil,{Destruir = true}
		)
	end

	local FinishActiveDrag: (() -> ())? = nil

	local function ReplaceBlockReferences(Replacements)
		local function ReplaceInTable(Table, Seen)
			if Seen[Table] then return end
			Seen[Table] = true
			for Key, Value in pairs(Table) do
				if type(Value) == "table" then
					ReplaceInTable(Value, Seen)
				else
					local New = Replacements[Value]
					if New ~= nil and New ~= Value then
						Table[Key] = New
					end
				end
			end
		end
		local Seen = {}
		for _, Stack in ipairs({ UndoStack, RedoStack }) do
			for _, Item in ipairs(Stack) do
				if Item and type(Item.Changes) == "table" then
					ReplaceInTable(Item.Changes, Seen)
				end
			end
		end
	end

	local function Undo()
		if FinishActiveDrag then FinishActiveDrag() end
		ToolsQueue:Push(function()
			while ActualStack > 0 and UndoStack[ActualStack] do
				local UndoObject = UndoStack[ActualStack]
				local Type = UndoObject.Type
				local Changes = UndoObject.Changes
				if Type == "add" then
					local ModelsToDestroy = {}
					local RedoData = {}
					for i = #Changes, 2, -1 do
						local blockinformation = Changes[i]
						local child = blockinformation and blockinformation[1]
						if child and child.Parent then
							ModelsToDestroy[#ModelsToDestroy + 1] = child
							RedoData[#RedoData + 1] = {
								GetBlockType(child),
								blockinformation[2],
								blockinformation[3],
								blockinformation[4],
								blockinformation[5],
								child:FindFirstChild("Configuration"),
								child,
							}
						end
					end
					if #ModelsToDestroy <= 0 then
						ActualStack -= 1
						RedoStack[#RedoStack + 1] = { Type = "skip" }
						continue
					end
					local Job = BuildOperations:Destroy(ModelsToDestroy, {
						CreateUndo = false,
						DestroyOnFinish = true,
					})
					local Result = Job:Wait()
					local OkData = {}
					local Items = Result and Result.Items or {}
					for i = 1, #ModelsToDestroy do
						local Item = Items[i]
						if Item and Item.Ok and RedoData[i] then
							OkData[#OkData + 1] = RedoData[i]
						end
					end
					if #OkData <= 0 then return end
					RedoStack[#RedoStack + 1] = { Type = Type, Changes = OkData }
					SelectTargetTable(Changes[1])
					ActualStack -= 1
					CreateBoxOfAllSelectedModels()
					return
				elseif Type == "destroy" then
					local Entries = {}
					local OldModels = {}
					local EntryIndexes = {}
					for i = 2, #Changes do
						local child = Changes[i]
						if child and child[1] then
							Entries[#Entries + 1] = {
								Model = child[1],
								CFrame = child[2],
								Size = child[3],
								Color = child[4],
								Material = child[5],
								IgnoreHitboxes = true,
								ConfigurationsFolder = child[6],
								CreatePreview = false,
							}
							OldModels[#OldModels + 1] = child[7]
							EntryIndexes[#EntryIndexes + 1] = i
						end
					end
					if #Entries <= 0 then
						ActualStack -= 1
						RedoStack[#RedoStack + 1] = { Type = "skip" }
						continue
					end
					DeselectAll()
					local Job = BuildOperations:Build(Entries, {
						CreateUndo = false,
						DestroyOnFinish = true,
					})
					local Result = Job:Wait()
					local Builded = {}
					local BuiltIndexes = {}
					local Replacements = {}
					local Items = Result and Result.Items or {}
					for i = 1, #Entries do
						local Item = Items[i]
						if Item and Item.Ok and Item.Model then
							Builded[#Builded + 1] = Item.Model
							BuiltIndexes[#BuiltIndexes + 1] = EntryIndexes[i]
							if OldModels[i] then
								Replacements[OldModels[i]] = Item.Model
							end
							AddSelectedBlock(Item.Model, true, true)
						end
					end
					if #Builded <= 0 then return end
					if next(Replacements) then
						ReplaceBlockReferences(Replacements)
					end
					ModelsSelection.Flush()
					RedoStack[#RedoStack + 1] = {
						Type = Type,
						Changes = { Changes[1], table.unpack(Builded) },
						SourceIndexes = BuiltIndexes,
					}
					ActualStack -= 1
					CreateBoxOfAllSelectedModels()
					return
				elseif Type == "modification" then
					local Entries = {}
					local Records = {}
					for i = #Changes, 2, -1 do
						local blockinformation = Changes[i]
						local O1 = blockinformation and blockinformation[1]
						if O1 and O1.Parent then
							Records[#Records + 1] = {
								O1,
								O1:GetPivot(),
								O1:GetExtentsSize(),
								O1:GetAttribute("Color"),
								O1:GetAttribute("Material"),
							}
							Entries[#Entries + 1] = {
								Model = O1,
								CFrame = blockinformation[2],
								Size = blockinformation[3],
								Color = blockinformation[4],
								Material = blockinformation[5],
							}
						end
					end
					if #Entries <= 0 then
						ActualStack -= 1
						RedoStack[#RedoStack + 1] = { Type = "skip" }
						continue
					end
					local Job = BuildOperations:Modify(Entries, {
						CreateUndo = false,
						DestroyOnFinish = true,
					})
					local Result = Job:Wait()
					local OkRecords = {}
					local Items = Result and Result.Items or {}
					for i = 1, #Entries do
						local Item = Items[i]
						if Item and Item.Ok and Records[i] then
							OkRecords[#OkRecords + 1] = Records[i]
						end
					end
					if #OkRecords <= 0 then return end
					RedoStack[#RedoStack + 1] = {
						Type = Type,
						Changes = { Changes[1], table.unpack(OkRecords) },
					}
					SelectTargetTable(Changes[1])
					ActualStack -= 1
					CreateBoxOfAllSelectedModels()
					return
				else
					ActualStack -= 1
					RedoStack[#RedoStack + 1] = { Type = "skip" }
					continue
				end
			end
		end)
	end

	local function Redo()
		if FinishActiveDrag then FinishActiveDrag() end
		ToolsQueue:Push(function()
			while #RedoStack > 0 do
				local max = #RedoStack
				local RedoItem = RedoStack[max]
				local Type = RedoItem.Type
				local Changes = RedoItem.Changes
				if Type == "add" then
					local BuildItems = {}
					for i, child in ipairs(Changes) do
						if child and child[1] then
							BuildItems[#BuildItems + 1] = {
								Model = child[1],
								CFrame = child[2],
								Size = child[3],
								Color = child[4],
								Material = child[5],
								IgnoreHitboxes = true,
								ConfigurationsFolder = child[6],
								CreatePreview = false,
								OldReference = child[7],
							}
						end
					end
					if #BuildItems <= 0 then
						RedoStack[max] = nil
						ActualStack += 1
						continue
					end
					DeselectAll()
					local Job = BuildOperations:Build(BuildItems, {
						CreateUndo = false,
						DestroyOnFinish = true,
					})
					local Result = Job:Wait()
					local OkBlocks = {}
					local Replacements = {}
					local Items = Result and Result.Items or {}
					for i = 1, #BuildItems do
						local Item = Items[i]
						if Item and Item.Ok and Item.Model then
							local block = Item.Model
							OkBlocks[#OkBlocks + 1] = block
							local AnteriorReferencia = BuildItems[i].OldReference
							if AnteriorReferencia then
								Replacements[AnteriorReferencia] = block
							end
							AddSelectedBlock(block, true, true)
						end
					end
					if #OkBlocks <= 0 then return end
					if next(Replacements) then
						ReplaceBlockReferences(Replacements)
					end
					ModelsSelection.Flush()
					RedoStack[max] = nil
					ActualStack += 1
					local UndoItem = UndoStack[ActualStack]
					if UndoItem and UndoItem.Type == "add" and UndoItem.Changes then
						local Clean = {}
						for i, Record in ipairs(UndoItem.Changes) do
							if i == 1 then
								Clean[#Clean + 1] = Record
							elseif type(Record) == "table" and Record[1] and Record[1].Parent ~= nil then
								Clean[#Clean + 1] = Record
							end
						end
						UndoItem.Changes = Clean
					end
					CreateBoxOfAllSelectedModels()
					return
				elseif Type == "destroy" then
					local ModelsToDestroy = {}
					local OriginalIndexes = {}
					local SourceIndexes = RedoItem.SourceIndexes
					for i = #Changes, 2, -1 do
						local child = Changes[i]
						if child and child.Parent then
							ModelsToDestroy[#ModelsToDestroy + 1] = child
							OriginalIndexes[#OriginalIndexes + 1] =
								(SourceIndexes and SourceIndexes[i - 1]) or i
						end
					end
					if #ModelsToDestroy <= 0 then
						RedoStack[max] = nil
						ActualStack += 1
						continue
					end
					local Job = BuildOperations:Destroy(ModelsToDestroy, {
						CreateUndo = false,
						DestroyOnFinish = true,
					})
					local Result = Job:Wait()
					local OkIndexes = {}
					local OkCount = 0
					local Items = Result and Result.Items or {}
					for i = 1, #ModelsToDestroy do
						local Item = Items[i]
						if Item and Item.Ok then
							OkCount += 1
							OkIndexes[OriginalIndexes[i]] = true
						end
					end
					if OkCount <= 0 then return end
					RedoStack[max] = nil
					ActualStack += 1
					local UndoItem = UndoStack[ActualStack]
					if UndoItem and UndoItem.Type == "destroy" and UndoItem.Changes then
						local Clean = {}
						for i, Record in ipairs(UndoItem.Changes) do
							if i == 1 or OkIndexes[i] then
								Clean[#Clean + 1] = Record
							end
						end
						UndoItem.Changes = Clean
					end
					SelectTargetTable(Changes[1])
					CreateBoxOfAllSelectedModels()
					return
				elseif Type == "modification" then
					local Entries = {}
					for i = 2, #Changes do
						local blockinformation = Changes[i]
						local Model = blockinformation and blockinformation[1]
						if Model and Model.Parent then
							Entries[#Entries + 1] = {
								Model = Model,
								CFrame = blockinformation[2],
								Size = blockinformation[3],
								Color = blockinformation[4],
								Material = blockinformation[5],
							}
						end
					end
					if #Entries <= 0 then
						RedoStack[max] = nil
						ActualStack += 1
						continue
					end
					local Job = BuildOperations:Modify(Entries, {
						CreateUndo = false,
						DestroyOnFinish = true,
					})
					local Result = Job:Wait()
					local OkModels = {}
					local OkCount = 0
					local Items = Result and Result.Items or {}
					for i = 1, #Entries do
						local Item = Items[i]
						if Item and Item.Ok then
							OkModels[Entries[i].Model] = true
							OkCount += 1
						end
					end
					if OkCount <= 0 then return end
					RedoStack[max] = nil
					ActualStack += 1
					local UndoItem = UndoStack[ActualStack]
					if UndoItem and UndoItem.Type == "modification" and UndoItem.Changes then
						local Clean = {}
						for i, Record in ipairs(UndoItem.Changes) do
							if i == 1 then
								Clean[#Clean + 1] = Record
							elseif type(Record) == "table" and OkModels[Record[1]] then
								Clean[#Clean + 1] = Record
							end
						end
						UndoItem.Changes = Clean
					end
					SelectTargetTable(Changes[1])
					CreateBoxOfAllSelectedModels()
					return
				else
					RedoStack[max] = nil
					ActualStack += 1
					continue
				end
			end
		end)
	end
	local UndoState = false
	local UndoStateAnterior = false
	local RedoState = false
	local RedoStateAnterior = false

	local ActiveDuplicateJob = nil
	local DuplicateQueued = nil
	--[[
	
	todo lo relacionado con acciones con el multiselect
	
	]]
	GlobalJanitor:AddConnection(Events.ConfigurationIsChanged.Event:Connect(function(id)
		if not PlayerCanBuild(Player) then return end
		ToolsWaitObject:SetCalculatePerFrame(Configurations.ReplicationPerFrame)
		if id == "RedoTask" then
			Redo()
		elseif id == "UndoTask" then
			Undo()
		elseif id == "DeleteTask" then
			if FinishActiveDrag then FinishActiveDrag() end
			if not ActualSelectedTargetingColor then return end
			local ModelsToDelete = {}
			for _, child in ipairs(SelectedTargets) do
				if child and child.Parent then
					ModelsToDelete[#ModelsToDelete + 1] = child
				end
			end
			if #ModelsToDelete > 0 then
				ToolsQueue:Push(function()
					local Alive = {}
					for _, child in ipairs(ModelsToDelete) do
						if child and child.Parent then
							Alive[#Alive + 1] = child
						end
					end
					if #Alive <= 0 then return end
					local Job = BuildOperations:Destroy(Alive, {
						CreateUndo = true,
						DestroyOnFinish = true,
					})
					Job:Wait()
					ModelsSelection.Flush()
					CreateBoxOfAllSelectedModels()
				end)
			end
		elseif id == "DuplicateTask" then
			if ActiveDuplicateJob then
				if ActiveDuplicateJob.State == "Running" then
					ActiveDuplicateJob:Cancel()
					return
				end
				ActiveDuplicateJob = nil
			end
			if DuplicateQueued then
				DuplicateQueued = nil
				return
			end
			if FinishActiveDrag then FinishActiveDrag() end
			if not ActualSelectedTargetingColor then return end
			local TableToSelect = {}
			for _, child in ipairs(SelectedTargets) do
				if child and child.Parent then
					TableToSelect[#TableToSelect + 1] = child
				end
			end
			if #TableToSelect <= 0 then return end
			local DuplicateRequest = {}
			DuplicateQueued = DuplicateRequest
			ToolsQueue:Push(function()
				if DuplicateQueued ~= DuplicateRequest then return end
				DuplicateQueued = nil
				DeselectAll()
				local StartOk, StartResult = pcall(function()
					return Duplicator:Start(TableToSelect, { DestroyOnFinish = true })
				end)
				local Job = StartOk and StartResult or nil
				if not Job then
					if not StartOk then
						warn("[OldPiggy] Error al iniciar duplicacion: " .. tostring(StartResult))
					end
					return
				end
				ActiveDuplicateJob = Job
				local ProgressNotification = Notification.Notify(
					"Duplicating 0/" .. #TableToSelect .. " - press Duplicate again to cancel",
					600
				)
				while Job.State == "Running" do
					local Done, Total = Job:GetProgress()
					if ProgressNotification and ProgressNotification.Parent then
						ProgressNotification.TextLabel.Text =
							"Duplicating " .. Done .. "/" .. Total .. " - press Duplicate again to cancel"
					end
					task.wait(0.2)
				end
				if ActiveDuplicateJob == Job then
					ActiveDuplicateJob = nil
				end
				local WaitOk, Result = pcall(function()
					return Job:Wait()
				end)
				if not WaitOk then
					warn("[OldPiggy] Error al esperar la duplicacion: " .. tostring(Result))
					Result = Job.Result
				end
				if ProgressNotification and ProgressNotification.Parent then
					local Text = "Duplicated " .. tostring(Result and Result.Succeeded or 0) .. "/" .. #TableToSelect
					if Result and Result.Cancelled then
						Text ..= " (cancelled)"
					end
					ProgressNotification.TextLabel.Text = Text
					task.delay(3, function()
						if ProgressNotification and ProgressNotification.Parent then
							ProgressNotification:Destroy()
						end
					end)
				end
				if ActiveDuplicateJob == Job then
					ActiveDuplicateJob = nil
				end
				ModelsSelection.Flush()
				CreateBoxOfAllSelectedModels()
			end)
		end
	end),nil,{Destruir = true})

	local function UpdateToolState()
		if not ToolsDisabled then
			if ActualHandleFunc then
				ActualHandleFunc()
			end
			UpdatePropertyMenu()
		end
	end

	GlobalJanitor:AddConnection(OnToolsDisabledStateChanged.Event:Connect(UpdateToolState),nil,{Destruir = true})

	--Actualizar
	GlobalJanitor:AddConnection(
		OnSelectedTargetsChanged.Event:Connect(UpdateToolState),nil,{Destruir = true}
	)

	--add
	do

		local ActualClonedModel
		local ActualClonedModelSize
		local ClonedPreviewBorder

		local function UpdateClonedModel()
			if not ActualClonedModel then return end
			if not PlayerCanBuild(Player) then return end
			for _, Part in ipairs(ActualClonedModel:GetDescendants()) do
				if Part:IsA("BasePart") and (Part.Name == "ColorPart" or Part:HasTag("Colorable")) then
					if ActualBrickColor then
						Part.BrickColor = ActualBrickColor
					end
					if ActualMaterial then
						Part.Material = ActualMaterial
					end
				end
			end
		end

		local function DestroyClonedModel()
			if ActualClonedModel then
				ActualClonedModel:Destroy()
				ActualClonedModel = nil
			end
			if ClonedPreviewBorder then
				ClonedPreviewBorder.Adornee = nil
			end
		end

		local function CreateClonedModel()

			if ActualClonedModel and ActualClonedModel.Parent then
				if ActualClonedModel.Name ~= ActualCreationModel.Name then 
					DestroyClonedModel()
				else
					return ActualClonedModel
				end
			end

			ActualClonedModel = ActualCreationModel:Clone()
			ActualClonedModel.Parent = workspace
			ActualClonedModelSize = ActualClonedModel.PrimaryPart.Size

			UpdateClonedModel()

			AddObjectToExclude(ActualClonedModel,Excluded)

			if not ClonedPreviewBorder then
				ClonedPreviewBorder = Instance.new("SelectionBox")
				ClonedPreviewBorder.Name = "AddPreview"
				ClonedPreviewBorder.Transparency = 0
				ClonedPreviewBorder.LineThickness = 0.01
				ClonedPreviewBorder.Parent = workspace
				GlobalJanitor:AddInstance(ClonedPreviewBorder,nil,{Destruir = true})
			end
			ClonedPreviewBorder.Color3 = Configurations.addBaseColor
			ClonedPreviewBorder.Adornee = ActualClonedModel
			GlobalJanitor:AddInstance(ActualClonedModel,nil,{Destruir = true})

			for i, child in ipairs(ActualClonedModel:GetDescendants()) do
				if child:IsA("BasePart") then
					child.CanCollide = false
				end
			end

			return ActualClonedModel
		end

		GlobalJanitor:AddConnection(Events.MaterialChanged.Event:Connect(UpdateClonedModel),nil,{Destruir = true})
		GlobalJanitor:AddConnection(Events.BrickColorChanged.Event:Connect(UpdateClonedModel),nil,{Destruir = true})

		local function Upd()
			if ActualState == "add" then
				CreateClonedModel()
				if not ActualClonedModel then return end

				local RaycastResult = ActualTarget[2]
				if RaycastResult then
					local FinalCf = ConvertRaycastToCFrame(RaycastResult,ActualClonedModelSize,ActualClonedModel:GetPivot())
					ActualClonedModel:PivotTo(FinalCf * CFrame.Angles(math.rad(RotationOffset.X),math.rad(RotationOffset.Y),math.rad(RotationOffset.Z)))
				end
			end
		end

		GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function()
			if ActualState == "add" then
				TargetingEnabled = true
				ActualTargetingBorderColor = nil
				ActualSelectedTargetingColor = nil
				ActualHandleFunc = nil
				ChangeSelectingStateOfNewBlocks = true
				LocalStateInBox = true
				MultiSelectEnabled = true
				UpdateBox = true
				CreateClonedModel()
				UpdateBorders()
				Upd()
			else
				DestroyClonedModel()
			end
		end),nil,{Destruir = true})	

		GlobalJanitor:AddConnection(ControlsManager.PressingKeysIsChanged.Event:Connect(function(Input)
			if ActualState ~= "add" then return end

			if ControlsManager.CheckIfIsPressingAndNew(Controls.RotateY) then

				local ToAdd = ActualRotationGrid
				if RotationOffset.Y + ToAdd > 360 then
					ToAdd -= RotationOffset.Y
				end

				RotationOffset = Vector3.new(
					RotationOffset.X,
					RotationOffset.Y + ToAdd,
					RotationOffset.Z
				)
				Events.RotationOffsetChanged:Fire()
			elseif ControlsManager.CheckIfIsPressingAndNew(Controls.RotateX) then

				local ToAdd = ActualRotationGrid
				if RotationOffset.X + ToAdd > 360 then
					ToAdd -= RotationOffset.X
				end


				RotationOffset = Vector3.new(
					RotationOffset.X + ToAdd,
					RotationOffset.Y,
					RotationOffset.Z
				)
				Events.RotationOffsetChanged:Fire()
			elseif ControlsManager.CheckIfIsPressingAndNew(Controls.RotateZ) then

				local ToAdd = ActualRotationGrid
				if RotationOffset.Z + ToAdd > 360 then
					ToAdd -= RotationOffset.Z
				end


				RotationOffset = Vector3.new(
					RotationOffset.X,
					RotationOffset.Y,
					RotationOffset.Z + ToAdd
				)
				Events.RotationOffsetChanged:Fire()

				local ToAdd = ActualRotationGrid
				if RotationOffset.X + ToAdd > 360 then
					ToAdd -= RotationOffset.X
				end


				RotationOffset = Vector3.new(
					RotationOffset.X + ToAdd,
					RotationOffset.Y,
					RotationOffset.Z
				)
				Events.RotationOffsetChanged:Fire()
			end
			if ControlsManager.CheckIfIsPressing(Controls.SelectTargetedBlock) then
				local block = ActualTarget[1] :: Model
				if not block then return end
				SetActualCreationModel(GetBlockType(block) or ActualCreationModel)
				SetActualBrickColor(block:GetAttribute("Color"))
				SetActualMaterial(block:GetAttribute("Material"))
				local X,Y,Z = block:GetPivot():ToEulerAnglesXYZ()
				RotationOffset = Vector3.new(
					math.deg(X),
					math.deg(Y),
					math.deg(Z)
				)
			end
		end),nil,{Destruir = true})

		GlobalJanitor:AddConnection(RunService.Heartbeat:Connect(Upd),nil,{Destruir = true})

		local function AddBlockFunc()
			if not ActualClonedModel then return end
			local Model = ActualCreationModel
			local Pos = ActualClonedModel:GetPivot()
			local Color = ActualBrickColor
			local Material = ActualMaterial
			UpdateActualTarget()
			Upd()
			ToolsQueue:Push(function()
				return BuildOperations:Build({
					{
						Model = Model,
						CFrame = Pos,
						Color = Color,
						Material = Material,
					},
				}, {
					CreateUndo = true,
					DestroyOnFinish = true,
					OnFinished = function(Result)
						UpdateActualTarget()
						Upd()
					end,
				})
			end)
		end

		GlobalJanitor:AddConnection(Mouse.Button1Down:Connect(function()
			if ActualState == "add" then
				if Mobile.IsMobile() then return end
				AddBlockFunc()
			end
		end),nil,{Destruir = true})

		GlobalJanitor:AddConnection(Events.ConfigurationIsChanged.Event:Connect(function(ID)
			if ActualState == "add" and ID == "AddBlock" then
				AddBlockFunc()
			end
		end),nil,{Destruir = true})
	end

	--fill
	do
		GlobalJanitor:AddConnection(Mouse.Button1Down:Connect(function()
			local block = ActualTarget[1]
			if ActualState == "recolor" and block then
				local Color = ActualBrickColor
				local Material = ActualMaterial
				ToolsQueue:Push(function()
					if not block or not block.Parent then return end
					local Job = BuildOperations:Modify({
						{
							Model = block,
							Color = Color,
							Material = Material,
						},
					}, { CreateUndo = true, DestroyOnFinish = true })
					Job:Wait()
				end)
			end
		end),nil,{Destruir = true})

		GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function()
			if ActualState == "recolor" then
				TargetingEnabled = true
				ActualSelectedTargetingColor = nil
				ActualTargetingBorderColor = Configurations.addBaseColor
				ActualHandleFunc = nil
				ChangeSelectingStateOfNewBlocks = true
				LocalStateInBox = true
				MultiSelectEnabled = true
				UpdateBox = true
				UpdateBorders()
			end
		end),nil,{Destruir = true})
	end

	--destroy
	do

		GlobalJanitor:AddConnection(Mouse.Button1Down:Connect(function()
			local ActualTargeting = ActualTarget[1]
			if ActualState == "destroy" and ActualTargeting then
				ToolsQueue:Push(function()
					if not ActualTargeting or not ActualTargeting.Parent then return end
					local Job = BuildOperations:Destroy({ ActualTargeting }, {
						CreateUndo = true,
						DestroyOnFinish = true,
					})
					Job:Wait()
				end)
			end
		end),nil,{Destruir = true})

		GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function()
			if ActualState == "destroy" then
				TargetingEnabled = true
				ActualSelectedTargetingColor = nil
				ActualTargetingBorderColor = Configurations.destroyBaseColor
				ActualHandleFunc = nil
				ChangeSelectingStateOfNewBlocks = true
				LocalStateInBox = true
				MultiSelectEnabled = true
				UpdateBox = true
				UpdateBorders()
			end
		end),nil,{Destruir = true})
	end

	--copycolor
	do
		GlobalJanitor:AddConnection(Mouse.Button1Down:Connect(function()
			local actualtargeting = ActualTarget[1]
			if ActualState == "copycolor" and actualtargeting then
				local Color = actualtargeting:GetAttribute("Color")
				local Material = actualtargeting:GetAttribute("Material")
				SetActualBrickColor(Color)
				SetActualMaterial(Material)
			end
		end),nil,{Destruir = true})

		GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function()
			if ActualState == "copycolor" then
				TargetingEnabled = true
				ActualSelectedTargetingColor = nil
				ActualTargetingBorderColor = Configurations.copycolorBaseColor
				ActualHandleFunc = nil
				ChangeSelectingStateOfNewBlocks = true
				LocalStateInBox = true
				MultiSelectEnabled = true
				UpdateBox = true
				UpdateBorders()
			end
		end),nil,{Destruir = true})
	end

	--selection
	do

		GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function()
			if ActualState == "selection" then
				TargetingEnabled = true
				ActualSelectedTargetingColor = Configurations.selectionSelectedColor
				ActualTargetingBorderColor = Configurations.selectionBaseColor
				ActualHandleFunc = nil
				ChangeSelectingStateOfNewBlocks = true
				LocalStateInBox = true
				MultiSelectEnabled = true
				UpdateBox = true
				UpdateBorders()
			end
		end),nil,{Destruir = true})
	end

	--none
	do

		GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function()
			if ActualState == "none" then
				TargetingEnabled = false
				ActualSelectedTargetingColor = nil
				ActualTargetingBorderColor = nil
				ActualHandleFunc = nil
				ChangeSelectingStateOfNewBlocks = true
				LocalStateInBox = true
				MultiSelectEnabled = true
				UpdateBox = true
				UpdateBorders()
			end
		end),nil,{Destruir = true})
	end

	local HandlesNumber = 0

	--Herramientas avanzadas
	do

		--mover
		do	
			local Handles
			local function CreateHandles()
				if not PlayerCanBuild(Player) then return end

				if Handles then
					Handles:Destroy()
					Handles = nil
				end

				if ToolsDisabled then return end

				if #SelectedTargets <= 0 then
					return
				end

				for i, child in ipairs(SelectedTargets) do
					child:SetAttribute("InitialPosition", child:GetPivot())
				end

				local LastTarget = SelectedTargets[#SelectedTargets]
				local InitialCf = LastTarget:GetPivot()

				-- Sesion de alineacion de este gesto; se recrea si cambia la cara o el eje.
				local AlignmentSession = nil
				local AlignmentFace = nil
				local AlignmentAxis = nil
				local AlignmentCenter = nil
				local AlignmentSize = nil
				local AlignmentUseBox = false
				local AlignmentRotation = nil

				-- Destruye la sesion de alineacion y sus visuales; deja el estado limpio.
				local function ResetAlignmentSession()
					if AlignmentSession then
						AlignmentSession:Destroy()
						AlignmentSession = nil
					end
					AlignmentFace = nil
					AlignmentAxis = nil
				end

				local Dragging = false
				local DragTargets = {}
				local DragInitialCFrames = {}
				local PreviousMultiSelectEnabled = MultiSelectEnabled
				local PreviousChangeSelectingStateOfNewBlocks = ChangeSelectingStateOfNewBlocks
				local PreviousAddActualSelectedToExclude = AddActualSelectedToExclude
				local PreviousUpdateBox = UpdateBox

				Handles = Instance.new("Handles")
				Handles.Parent = PlayerGui	
				Handles.Adornee = BoxOfAllSelectedModels
				Handles.Color3 = Configurations.positionHandlesColor
				Handles.Style = Enum.HandlesStyle.Movement

				local HandleJanitor = Janitor.new("position handle janitor")
				GlobalJanitor:AddJanitor(HandleJanitor,nil,{Destruir = true, DestruirTarget = true})
				HandleJanitor:LinkToInstance(Handles,nil,{Destruir = true, DestroyInstance = true})

				HandleJanitor:AddConnection(OnToolsDisabledStateChanged.Event:Connect(function()
					if ToolsDisabled then
						HandleJanitor:Destroy()
					end
				end),nil,{Destruir = true})
				HandleJanitor:AddConnection(Events.WorldStateChanged.Event:Connect(function()
					LocalStateInBox = MoveToolIsLocal
					UpdateBorders()
					CreateBoxOfAllSelectedModels()
				end),nil,{Destruir = true})

				local function UpdateToServer()
					-- Solo se confirman los bloques del arrastre que siguen existiendo.
					local ValidTargets = {}
					local AnchorTarget = nil
					for i, child in ipairs(DragTargets) do
						if child.Parent then
							table.insert(ValidTargets, child)
							if child == LastTarget then
								AnchorTarget = child
							end
						end
					end
					if #ValidTargets <= 0 then return end
					if not AnchorTarget then
						AnchorTarget = ValidTargets[#ValidTargets]
					end
					local AnchorInitial = DragInitialCFrames[AnchorTarget] or InitialCf
					if (AnchorTarget:GetPivot().Position - AnchorInitial.Position).Magnitude <= 0 then
						return
					end
					if HandleJanitor then
						HandleJanitor:Destroy()
						HandleJanitor = nil
					end
					local Entries = {}
					for i, child in ipairs(ValidTargets) do
						local FinalCf = child:GetPivot()
						Entries[#Entries + 1] = {
							Model = child,
							CFrame = FinalCf,
							InitialCFrame = DragInitialCFrames[child] or child:GetAttribute("InitialPosition") or FinalCf,
							InitialSize = nil,
							ColorBefore = child:GetAttribute("Color"),
							MaterialBefore = child:GetAttribute("Material"),
							UndoSize = child:GetExtentsSize(),
						}
					end
					ToolsQueue:Push(function()
						local Job = BuildOperations:Modify(Entries, {
							CreateUndo = false,
							DestroyOnFinish = true,
						})
						local Result = Job:Wait()
						local Items = Result and Result.Items or {}
						local UndoInformation = nil
						local FailedCount = 0
						for i, Entry in ipairs(Entries) do
							local Item = Items[i]
							local Child = Entry.Model
							if Item and Item.Ok then
								if not UndoInformation then
									UndoInformation = CreateUndoObject()
									UndoInformation.Type = "modification"
									UndoInformation.Changes = { ValidTargets }
								end
								table.insert(UndoInformation.Changes, {
									Child,
									Entry.InitialCFrame,
									Entry.UndoSize,
									Entry.ColorBefore,
									Entry.MaterialBefore,
								})
							else
								FailedCount += 1
								if Child and Child.Parent then
									Child:PivotTo(Entry.InitialCFrame)
								end
							end
						end
						if UndoInformation then
							local Ok, Err = pcall(PushUndoObject, UndoInformation)
							if not Ok then
								warn("[OldPiggy] Error al guardar undo de mover: " .. tostring(Err))
							end
						end
						if FailedCount > 0 then
							warn("[OldPiggy] No se pudieron mover " .. FailedCount .. " de " .. #Entries .. " bloques")
						end
						CreateBoxOfAllSelectedModels()
					end)
				end

				local function FinishDrag()
					if not Dragging then return end
					Dragging = false
					if FinishActiveDrag == FinishDrag then
						FinishActiveDrag = nil
					end
					Mobile.SensibilityState(true)
					MultiSelectEnabled = PreviousMultiSelectEnabled
					ChangeSelectingStateOfNewBlocks = PreviousChangeSelectingStateOfNewBlocks
					AddActualSelectedToExclude = PreviousAddActualSelectedToExclude
					UpdateBox = PreviousUpdateBox
					ResetAlignmentSession()
					UIFuncs.CloseExtraInformation()
					UpdateToServer()
				end

				HandleJanitor:AddConnection(Handles.MouseButton1Down:Connect(function()
					PreviousMultiSelectEnabled = MultiSelectEnabled
					PreviousChangeSelectingStateOfNewBlocks = ChangeSelectingStateOfNewBlocks
					PreviousAddActualSelectedToExclude = AddActualSelectedToExclude
					PreviousUpdateBox = UpdateBox
					DragTargets = table.clone(SelectedTargets)
					DragInitialCFrames = {}
					for i, child in ipairs(DragTargets) do
						DragInitialCFrames[child] = child:GetPivot()
					end
					Mobile.SensibilityState(false)
					MultiSelectEnabled = false
					ChangeSelectingStateOfNewBlocks = false
					AddActualSelectedToExclude = true
					ResetAlignmentSession()
					for i, child in ipairs(DragTargets) do
						child:SetAttribute("InitialPosition", DragInitialCFrames[child])
					end
					LastTarget = DragTargets[#DragTargets]
					if LastTarget then
						InitialCf = LastTarget:GetPivot()
					end
					local dat = GetCenter()
					AlignmentCenter = dat.CenterPosition
					AlignmentSize = dat.TotalSize
					AlignmentUseBox = false
					AlignmentRotation = BoxOfAllSelectedModels and BoxOfAllSelectedModels.CFrame.Rotation or InitialCf.Rotation
					if #SelectedTargets > 1 and LocalStateInBox and BoxOfAllSelectedModels then
						AlignmentCenter = BoxOfAllSelectedModels.CFrame.Position
						AlignmentSize = BoxOfAllSelectedModels.Size
						AlignmentRotation = BoxOfAllSelectedModels.CFrame.Rotation
						AlignmentUseBox = true
					end
					Dragging = true
					FinishActiveDrag = FinishDrag
				end),nil,{Destruir = true})

				HandleJanitor:AddConnection(Handles.MouseButton1Up:Connect(function()
					FinishDrag()
				end),nil,{Destruir = true})

				HandleJanitor:AddTask(function()
					if Dragging then
						task.defer(FinishDrag)
					end
				end,nil,{Destruir = true})

				HandleJanitor:AddTask(function()
					ResetAlignmentSession()
				end,nil,{Destruir = true})

				HandleJanitor:AddConnection(Events.ConfigurationIsChanged.Event:Connect(function(confid)
					if confid ~= "Alinear" then return end
					if not Configurations.Alinear then
						ResetAlignmentSession()
					end
				end),nil,{Destruir = true})

				HandleJanitor:AddConnection(Handles.MouseDrag:Connect(function(Face, distance)

					local OffsetX = 0
					local OffsetY = 0
					local OffsetZ = 0

					if ActualToolGridState then
						distance = SnapToGrid(distance, ToolGrid)
					end

					if Configurations.PrecisionMode then
						distance /= 10
					end

					-- Alinear: engancha las caras y el centro de la caja conjunta a partes vecinas.
					if Configurations.Alinear ~= false and AlignmentCenter and AlignmentSize then
						local AxisWorld = Vector3.FromNormalId(Face)
						if MoveToolIsLocal then
							local AxisRotation = AlignmentUseBox and AlignmentRotation or InitialCf.Rotation
							AxisWorld = AxisRotation:VectorToWorldSpace(AxisWorld)
						end
						if AxisWorld.Magnitude > 0 then
							AxisWorld = AxisWorld.Unit
						end

						if AlignmentSession == nil or AlignmentFace ~= Face or AlignmentAxis ~= AxisWorld then
							ResetAlignmentSession()
							AlignmentSession = AlignmentSystem.NewSession({
								OriginCFrame = CFrame.new(AlignmentCenter),
								Axis = AxisWorld,
								Size = AlignmentSize,
								Exclude = function(part)
									if part == BoxOfAllSelectedModels then
										return true
									end
									for _, target in ipairs(SelectedTargets) do
										local node = part
										while node do
											if node == target then
												return true
											end
											node = node.Parent
										end
									end
									return false
								end,
							})
							AlignmentFace = Face
							AlignmentAxis = AxisWorld
						end

						-- Semiextension de la caja conjunta a lo largo del eje de la cara.
						local HalfExtent
						if AlignmentUseBox and AlignmentRotation then
							local localAxis = AlignmentRotation:VectorToObjectSpace(AxisWorld)
							HalfExtent = 0.5 * (
								math.abs(localAxis.X) * AlignmentSize.X
								+ math.abs(localAxis.Y) * AlignmentSize.Y
								+ math.abs(localAxis.Z) * AlignmentSize.Z
							)
						else
							HalfExtent = 0.5 * (
								math.abs(AxisWorld.X) * AlignmentSize.X
								+ math.abs(AxisWorld.Y) * AlignmentSize.Y
								+ math.abs(AxisWorld.Z) * AlignmentSize.Z
							)
						end
						local FrontPos = AlignmentCenter + AxisWorld * (HalfExtent + distance)
						local CenterPos = AlignmentCenter + AxisWorld * distance
						local BackPos = AlignmentCenter + AxisWorld * (distance - HalfExtent)
						local Candidates = { FrontPos, CenterPos, BackPos }

						AlignmentSession:SetCandidates(Candidates)
						local Delta = AlignmentSession:Snap(Candidates)
						if Delta then
							distance += Delta
						end
					end

					if Face == Enum.NormalId.Right then
						OffsetX = distance
					elseif Face == Enum.NormalId.Left then
						OffsetX = -distance
					elseif Face == Enum.NormalId.Top then
						OffsetY = distance
					elseif Face == Enum.NormalId.Bottom then
						OffsetY = -distance
					elseif Face == Enum.NormalId.Back then
						OffsetZ = distance
					elseif Face == Enum.NormalId.Front then
						OffsetZ = -distance
					end

					local CFrameOffset = CFrame.new(OffsetX,OffsetY,OffsetZ)
					if MoveToolIsLocal then
						local NewCframe = CFrame.new(InitialCf.Position)*InitialCf.Rotation*CFrameOffset
						LastTarget:PivotTo(NewCframe)
					else
						local NewCframe = CFrame.new(InitialCf.Position)*CFrameOffset
						LastTarget:PivotTo(NewCframe*InitialCf.Rotation)
					end
					local finalposition = LastTarget:GetPivot().Position
					local VectorDiference = finalposition - InitialCf.Position

					for i, child in ipairs(SelectedTargets) do
						local cf = child:GetAttribute("InitialPosition")
						child:PivotTo(cf+VectorDiference)
					end
					UIFuncs.OpenExtraInformation()
					UIFuncs.SetTextToExtraInformation(
						tostring(finalposition.X/4.5) .. ", " ..
							tostring(finalposition.Y/4.5) .. ", " ..
							tostring(finalposition.Z/4.5)
					)

					CreateBoxOfAllSelectedModels()
				end),nil,{Destruir = true})

			end

			GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function()
				if ActualState == "position" then
					TargetingEnabled = true
					ActualSelectedTargetingColor = Configurations.positionSelectedColor
					ActualTargetingBorderColor = Configurations.positionBaseColor
					ActualHandleFunc = CreateHandles
					ChangeSelectingStateOfNewBlocks = true
					LocalStateInBox = MoveToolIsLocal
					MultiSelectEnabled = true
					UpdateBox = true
					UpdateBorders()
					CreateHandles()
					CreateBoxOfAllSelectedModels()
				else
					if Handles then
						Handles:Destroy()
						Handles = nil
					end
				end
			end),nil,{Destruir = true})
		end

		--redimensionar
		do
			local Handles

			local function CreateHandles()
				if not PlayerCanBuild(Player) then return end

				if Handles then
					Handles:Destroy()
					Handles = nil
				end

				if ToolsDisabled then return end

				local Act = SelectedTargets[#SelectedTargets]
				if not Act then
					return
				end

				for i, child in ipairs(SelectedTargets) do
					child:SetAttribute("InitialScale",GetScale(child))
					child:SetAttribute("InitialSize",child:GetExtentsSize())
					child:SetAttribute("InitialPosition",child:GetPivot())
					child:SetAttribute("InitialWorldExtents",ModelsInformation.GetExtentsInFrame(child,CFrame.new()))
					child:SetAttribute("InitialSnapshotWorldExtents",ModelsInformation.GetSnapshotExtents(child,CFrame.new()))
				end
				local InitialSize = Act:GetExtentsSize()
				local InitialPosition = Act:GetPivot()
				local LastDistance = 0
				local dat = GetCenter()
				local center, sizeBox = dat.CenterPosition, dat.TotalSize

				-- Minimo de InitialSize entre los hijos Resizable seleccionados en un eje.
				local function GetMinResizableInitialSize(Axis: string): number
					local MinSize = math.huge
					for i, child in ipairs(SelectedTargets) do
						if child:HasTag("Resizable") then
							local ChildSize = child:GetAttribute("InitialSize")
							if ChildSize then
								MinSize = math.min(MinSize, ChildSize[Axis])
							end
						end
					end
					if MinSize == math.huge then
						MinSize = InitialSize[Axis]
					end
					return MinSize
				end

				-- Limita distance para que ningun hijo quede por debajo de 0.001 en el eje.
				local function ClampProportionalDistance(Distance: number, AxisInitialSize: number, Axis: string): number
					local MinChildSize = GetMinResizableInitialSize(Axis)
					local MinAxisNewSize = 0.001
					if MinChildSize > 0 then
						MinAxisNewSize = math.max(0.001, AxisInitialSize * 0.001 / MinChildSize)
					end
					return math.max(Distance, MinAxisNewSize - AxisInitialSize)
				end

				-- Escala en ejes mundo desde el snapshot (bloques rotados en grupo).
				local function ResizeInWorldFrame(child, CalculoVector)
					if not PlayerCanBuild(Player) then return end
					local WorldExtents = child:GetAttribute("InitialWorldExtents")
					local SnapshotExtents = child:GetAttribute("InitialSnapshotWorldExtents")
					if WorldExtents and SnapshotExtents
						and SnapshotExtents.X > 0
						and SnapshotExtents.Y > 0
						and SnapshotExtents.Z > 0 then
						local WorldScale = WorldExtents / SnapshotExtents
						ModelsInformation.ResizeModelInFrame(child, WorldScale * CalculoVector, CFrame.new())
						return
					end
					ResizeModel(child, child:GetAttribute("InitialScale") * CalculoVector, true)
				end

				-- Sesion de alineacion de este gesto; se recrea si cambia la cara o el centro.
				local AlignmentSession = nil
				local AlignmentFace = nil
				local AlignmentCenter = nil

				-- Destruye la sesion de alineacion y sus visuales; deja el estado limpio.
				local function ResetAlignmentSession()
					if AlignmentSession then
						AlignmentSession:Destroy()
						AlignmentSession = nil
					end
					AlignmentFace = nil
					AlignmentCenter = nil
				end

				local Dragging = false
				local DragTargets = {}
				local DragInitialCFrames = {}
				local DragInitialSizes = {}
				local PreviousMultiSelectEnabled = MultiSelectEnabled
				local PreviousChangeSelectingStateOfNewBlocks = ChangeSelectingStateOfNewBlocks
				local PreviousAddActualSelectedToExclude = AddActualSelectedToExclude
				local PreviousUpdateBox = UpdateBox
				local FinishDrag

				Handles = Instance.new("Handles")
				Handles.Parent = PlayerGui
				Handles.Adornee = BoxOfAllSelectedModels
				Handles.Color3 = Configurations.resizeHandlesColor

				local HandleJanitor = Janitor.new("position handle janitor")
				GlobalJanitor:AddJanitor(HandleJanitor,nil,{Destruir = true, DestruirTarget = true})
				HandleJanitor:LinkToInstance(Handles,nil,{Destruir = true, DestroyInstance = true})

				HandleJanitor:AddTask(function()
					if Dragging then
						task.defer(FinishDrag)
					end
				end,nil,{Destruir = true})

				HandleJanitor:AddTask(function()
					ResetAlignmentSession()
				end,nil,{Destruir = true})

				HandleJanitor:AddConnection(Events.ConfigurationIsChanged.Event:Connect(function(confid)
					if confid ~= "Alinear" then return end
					if not Configurations.Alinear then
						ResetAlignmentSession()
					end
				end),nil,{Destruir = true})

				HandleJanitor:AddConnection(OnToolsDisabledStateChanged.Event:Connect(function()
					if ToolsDisabled then
						HandleJanitor:Destroy()
					end
				end),nil,{Destruir = true})

				HandleJanitor:AddConnection(Handles.MouseButton1Down:Connect(function()
					PreviousMultiSelectEnabled = MultiSelectEnabled
					PreviousChangeSelectingStateOfNewBlocks = ChangeSelectingStateOfNewBlocks
					PreviousAddActualSelectedToExclude = AddActualSelectedToExclude
					PreviousUpdateBox = UpdateBox
					DragTargets = table.clone(SelectedTargets)
					DragInitialCFrames = {}
					DragInitialSizes = {}
					for i, child in ipairs(DragTargets) do
						DragInitialCFrames[child] = child:GetPivot()
						DragInitialSizes[child] = child:GetExtentsSize()
					end
					Mobile.SensibilityState(false)
					MultiSelectEnabled = false
					AddActualSelectedToExclude = true
					ResetAlignmentSession()

					for i, child in ipairs(DragTargets) do
						child:SetAttribute("InitialScale",GetScale(child))
						child:SetAttribute("InitialSize",DragInitialSizes[child])
						child:SetAttribute("InitialPosition",DragInitialCFrames[child])
						child:SetAttribute("InitialWorldExtents",ModelsInformation.GetExtentsInFrame(child,CFrame.new()))
						child:SetAttribute("InitialSnapshotWorldExtents",ModelsInformation.GetSnapshotExtents(child,CFrame.new()))
					end
					InitialSize = Act:GetExtentsSize()
					InitialPosition = Act:GetPivot()
					LastDistance = 0
					local dat = GetCenter()
					center, sizeBox = dat.CenterPosition, dat.TotalSize
					Dragging = true
					FinishActiveDrag = FinishDrag
				end),nil,{Destruir = true})

				FinishDrag = function()
					if not Dragging then return end
					Dragging = false
					if FinishActiveDrag == FinishDrag then
						FinishActiveDrag = nil
					end
					Mobile.SensibilityState(true)
					ResetAlignmentSession()
					MultiSelectEnabled = PreviousMultiSelectEnabled
					ChangeSelectingStateOfNewBlocks = PreviousChangeSelectingStateOfNewBlocks
					AddActualSelectedToExclude = PreviousAddActualSelectedToExclude
					UpdateBox = PreviousUpdateBox
					UIFuncs.CloseExtraInformation()

					local ValidTargets = {}
					for i, child in ipairs(DragTargets) do
						if child.Parent then
							table.insert(ValidTargets, child)
						end
					end
					if #ValidTargets <= 0 then return end

					if Act and Act.Parent and Act:HasTag("Resizable") then 
						local FinalSizeTarget = Act:GetExtentsSize()
						local DiferenceSize = (FinalSizeTarget - InitialSize).Magnitude
						if DiferenceSize <= 0 then
							return
						end
					end

					HandleJanitor:Cleanup()

					local Entries = {}
					for i, child in ipairs(ValidTargets) do
						local FinalCf = child:GetPivot()
						local FinalSize = child:GetExtentsSize()
						Entries[#Entries + 1] = {
							Model = child,
							CFrame = FinalCf,
							Size = FinalSize,
							InitialCFrame = DragInitialCFrames[child] or child:GetAttribute("InitialPosition"),
							InitialSize = DragInitialSizes[child] or child:GetAttribute("InitialSize"),
							ColorBefore = child:GetAttribute("Color"),
							MaterialBefore = child:GetAttribute("Material"),
						}
					end
					ToolsQueue:Push(function()
						local Job = BuildOperations:Modify(Entries, {
							CreateUndo = false,
							DestroyOnFinish = true,
						})
						local Result = Job:Wait()
						local Items = Result and Result.Items or {}
						local UndoInformation = nil
						local FailedCount = 0
						for i, Entry in ipairs(Entries) do
							local Item = Items[i]
							local Child = Entry.Model
							if Item and Item.Ok then
								if not UndoInformation then
									UndoInformation = CreateUndoObject()
									UndoInformation.Type = "modification"
									UndoInformation.Changes = { ValidTargets }
								end
								table.insert(UndoInformation.Changes, {
									Child,
									Entry.InitialCFrame,
									Entry.InitialSize or Child:GetExtentsSize(),
									Entry.ColorBefore,
									Entry.MaterialBefore,
								})
							else
								FailedCount += 1
								if Child and Child.Parent then
									if Entry.InitialSize and Child:HasTag("Resizable") then
										ModelsInformation.ResizeBlock(Child, Entry.InitialSize)
									end
									if Entry.InitialCFrame then
										Child:PivotTo(Entry.InitialCFrame)
									end
								end
							end
						end
						if UndoInformation then
							local Ok, Err = pcall(PushUndoObject, UndoInformation)
							if not Ok then
								warn("[OldPiggy] Error al guardar undo de redimensionar: " .. tostring(Err))
							end
						end
						if FailedCount > 0 then
							warn("[OldPiggy] No se pudieron redimensionar " .. FailedCount .. " de " .. #Entries .. " bloques")
						end
						CreateBoxOfAllSelectedModels()
					end)
				end

				HandleJanitor:AddConnection(Handles.MouseButton1Up:Connect(function()
					FinishDrag()
				end),nil,{Destruir = true})

				HandleJanitor:AddConnection(Handles.MouseDrag:Connect(function(Face, distance)
					if not PlayerCanBuild(Player) then return end

					if Configurations.PrecisionMode then
						distance /= 10
					end

					distance = math.min(distance,2000)
					if ActualToolGridState then
						distance = SnapToGrid(distance, ToolGrid)
					end

					-- Alinear: engancha la cara estirada y el centro al plano de partes vecinas.
					if Configurations.Alinear ~= false then
						local AxisWorld = Vector3.new(0, 1, 0)
						if #SelectedTargets > 1 then
							-- Varios: el escalado usa ejes mundo; alinear con ejes mundo.
							AxisWorld = Vector3.FromNormalId(Face)
						elseif BoxOfAllSelectedModels then
							AxisWorld = BoxOfAllSelectedModels.CFrame.Rotation:VectorToWorldSpace(Vector3.FromNormalId(Face))
						else
							AxisWorld = Act:GetPivot().Rotation:VectorToWorldSpace(Vector3.FromNormalId(Face))
						end
						if AxisWorld.Magnitude > 0 then
							AxisWorld = AxisWorld.Unit
						end

						if AlignmentSession == nil or AlignmentFace ~= Face or AlignmentCenter ~= center then
							ResetAlignmentSession()
							AlignmentSession = AlignmentSystem.NewSession({
								OriginCFrame = CFrame.new(center),
								Axis = AxisWorld,
								Size = sizeBox,
								Exclude = function(part)
									if part == BoxOfAllSelectedModels then
										return true
									end
									for _, target in ipairs(SelectedTargets) do
										local node = part
										while node do
											if node == target then
												return true
											end
											node = node.Parent
										end
									end
									return false
								end,
							})
							AlignmentFace = Face
							AlignmentCenter = center
						end

						-- Semiextension del box a lo largo del eje de la cara (soporta box rotado).
						local HalfExtent
						if #SelectedTargets > 1 then
							HalfExtent = 0.5 * (
								math.abs(AxisWorld.X) * sizeBox.X
								+ math.abs(AxisWorld.Y) * sizeBox.Y
								+ math.abs(AxisWorld.Z) * sizeBox.Z
							)
						else
							local BoxRotation = BoxOfAllSelectedModels and BoxOfAllSelectedModels.CFrame.Rotation
							if BoxRotation and BoxRotation ~= CFrame.identity then
								local localAxis = BoxRotation:VectorToObjectSpace(AxisWorld)
								local Extents = InitialSize
								HalfExtent = 0.5 * (
									math.abs(localAxis.X) * Extents.X
									+ math.abs(localAxis.Y) * Extents.Y
									+ math.abs(localAxis.Z) * Extents.Z
								)
							else
								HalfExtent = 0.5 * (
									math.abs(AxisWorld.X) * sizeBox.X
									+ math.abs(AxisWorld.Y) * sizeBox.Y
									+ math.abs(AxisWorld.Z) * sizeBox.Z
								)
							end
						end
						local FacePos = center + AxisWorld * (HalfExtent + distance)
						local Candidates
						if Configurations.EstirarEnAmbosEjes then
							Candidates = { FacePos, center - AxisWorld * (HalfExtent + distance) }
						else
							Candidates = { FacePos, center + AxisWorld * (distance / 2) }
						end

						AlignmentSession:SetCandidates(Candidates)
						local Delta, CandidateIndex = AlignmentSession:Snap(Candidates)
						if Delta then
							if Configurations.EstirarEnAmbosEjes then
								-- Cada cara avanza `distance`: la opuesta se aleja al restar el delta.
								if CandidateIndex == 1 then
									distance += Delta
								elseif CandidateIndex == 2 then
									distance -= Delta
								end
							else
								-- La cara avanza `distance` y el centro la mitad: el delta pesa doble.
								if CandidateIndex == 1 then
									distance += Delta
								elseif CandidateIndex == 2 then
									distance += Delta * 2
								end
							end
						end
					end

					if Configurations.EstirarEnAmbosEjes then

						if Configurations.EstirarProporcionalmente then

							local AxisNewSize
							local AxisInitialSize

							if Face == Enum.NormalId.Right then
								AxisInitialSize = sizeBox.X
							elseif Face == Enum.NormalId.Left then
								AxisInitialSize = sizeBox.X
							elseif Face == Enum.NormalId.Top then
								AxisInitialSize = sizeBox.Y
							elseif Face == Enum.NormalId.Bottom then
								AxisInitialSize = sizeBox.Y
							elseif Face == Enum.NormalId.Back then
								AxisInitialSize = sizeBox.Z
							elseif Face == Enum.NormalId.Front then
								AxisInitialSize = sizeBox.Z
							end
							distance = math.max(distance, (0.001 - AxisInitialSize) / 2)
							AxisNewSize = AxisInitialSize + (distance*2)

							local Calculo = (AxisNewSize / AxisInitialSize)
							if Configurations.EstirarProporcionalmenteEnGrupo then

								for _, child in ipairs(SelectedTargets) do
									if child:HasTag("Resizable") then
										ResizeModel(child,child:GetAttribute("InitialScale") * Calculo,true)
									end

									local InitialCFrame = child:GetAttribute("InitialPosition")

									-- Escalar tamaño

									local offset = InitialCFrame.Position - center
									local newOffset = offset * Calculo
									local newPosition = center + newOffset

									-- Mantener rotación original
									child:PivotTo(CFrame.new(newPosition) * InitialCFrame.Rotation)
								end
							else
								for i, child in ipairs(SelectedTargets) do
									if child:HasTag("Resizable") then
										ResizeModel(child,child:GetAttribute("InitialScale") * Calculo,true)
									end
								end
							end
						else
							distance *= 2

							local OffsetX = 0
							local OffsetY = 0
							local OffsetZ = 0

							if Face == Enum.NormalId.Right or Face == Enum.NormalId.Left then
								OffsetX = distance
							elseif Face == Enum.NormalId.Top or Face == Enum.NormalId.Bottom then
								OffsetY = distance
							elseif Face == Enum.NormalId.Back or Face == Enum.NormalId.Front then
								OffsetZ = distance
							end

							if Configurations.EstirarProporcionalmenteEnGrupo then
								local AxisNewSize
								local AxisInitialSize
								local Calculo
								local CalculoVector
								local Axis = ""
								if Face == Enum.NormalId.Right or Face == Enum.NormalId.Left then
									AxisInitialSize = sizeBox.X
									AxisNewSize = math.max(AxisInitialSize + distance, 0.001)
									Calculo = (AxisNewSize / AxisInitialSize)
									CalculoVector = Vector3.new(
										Calculo,
										1,
										1
									)
									Axis = "X"
								elseif Face == Enum.NormalId.Top or Face == Enum.NormalId.Bottom then
									AxisInitialSize = sizeBox.Y
									AxisNewSize = math.max(AxisInitialSize + distance, 0.001)
									Calculo = (AxisNewSize / AxisInitialSize)
									CalculoVector = Vector3.new(
										1,
										Calculo,
										1
									)
									Axis = "Y"
								elseif Face == Enum.NormalId.Back or Face == Enum.NormalId.Front then
									AxisInitialSize = sizeBox.Z
									AxisNewSize = math.max(AxisInitialSize + distance, 0.001)
									Calculo = (AxisNewSize / AxisInitialSize)
									CalculoVector = Vector3.new(
										1,
										1,
										Calculo
									)
									Axis = "Z"
								end

								for i, child in ipairs(SelectedTargets) do
									if child:HasTag("Resizable") then 
										ResizeInWorldFrame(child, CalculoVector)
									end
									local InitialCFrame = child:GetAttribute("InitialPosition")

									local Center = {
										X = InitialCFrame.X,
										Y = InitialCFrame.Y,
										Z = InitialCFrame.Z
									}
									Center[Axis] = center[Axis]
									Center = Vector3.new(Center.X,Center.Y,Center.Z)

									local offset = InitialCFrame.Position - Center
									local newOffset = offset * CalculoVector
									local newPosition = Center + newOffset

									child:PivotTo(CFrame.new(newPosition) * InitialCFrame.Rotation)
								end
							else
								if OffsetX < 0 then OffsetX = math.max(OffsetX, 0.001 - GetMinResizableInitialSize("X")) end
								if OffsetY < 0 then OffsetY = math.max(OffsetY, 0.001 - GetMinResizableInitialSize("Y")) end
								if OffsetZ < 0 then OffsetZ = math.max(OffsetZ, 0.001 - GetMinResizableInitialSize("Z")) end
								for i, child in ipairs(SelectedTargets) do
									if not child:HasTag("Resizable") then continue end
									local realInitialSize = child:GetAttribute("InitialSize")
									ResizeModel(child,realInitialSize + Vector3.new(OffsetX,OffsetY,OffsetZ))
								end
							end
						end
					else

						if Configurations.EstirarProporcionalmente then

							local AxisNewSize
							local AxisInitialSize

							if Configurations.EstirarProporcionalmenteEnGrupo then
								local offset
								if Face == Enum.NormalId.Right then
									AxisInitialSize = sizeBox.X
									AxisNewSize = AxisInitialSize + distance
									offset = Vector3.new(-sizeBox.X/2, 0, 0)
								elseif Face == Enum.NormalId.Left then
									AxisInitialSize = sizeBox.X
									AxisNewSize = AxisInitialSize + distance
									offset = Vector3.new(sizeBox.X/2, 0, 0)
								elseif Face == Enum.NormalId.Top then
									AxisInitialSize = sizeBox.Y
									AxisNewSize = AxisInitialSize + distance
									offset = Vector3.new(0, -sizeBox.Y/2, 0)
								elseif Face == Enum.NormalId.Bottom then
									AxisInitialSize = sizeBox.Y
									AxisNewSize = AxisInitialSize + distance
									offset = Vector3.new(0, sizeBox.Y/2, 0)
								elseif Face == Enum.NormalId.Back then
									AxisInitialSize = sizeBox.Z
									AxisNewSize = AxisInitialSize + distance
									offset = Vector3.new(0, 0, -sizeBox.Z/2)
								elseif Face == Enum.NormalId.Front then
									AxisInitialSize = sizeBox.Z
									AxisNewSize = AxisInitialSize + distance
									offset = Vector3.new(0, 0, sizeBox.Z/2)
								end

								AxisNewSize = math.max(AxisNewSize, 0.001)
								local Calculo = AxisNewSize / AxisInitialSize

								local ThisCenter = center + offset

								for i,child in ipairs(SelectedTargets) do
									if child:HasTag("Resizable") then 
										ResizeModel(child,Calculo*child:GetAttribute("InitialScale"),true)
									end
									local InitialCFrame = child:GetAttribute("InitialPosition")

									local offset = InitialCFrame.Position - ThisCenter
									local newOffset = offset * Calculo
									local newPosition = ThisCenter + newOffset

									-- Mantener rotación original
									child:PivotTo(CFrame.new(newPosition) * InitialCFrame.Rotation)
								end
							else

								local NewPositionX = 0
								local NewPositionY = 0
								local NewPositionZ = 0

								if Face == Enum.NormalId.Right then
									AxisInitialSize = InitialSize.X
									distance = ClampProportionalDistance(distance, AxisInitialSize, "X")
									AxisNewSize = AxisInitialSize + distance
									if AxisNewSize > 0 then
										NewPositionX += distance/2
									else
										NewPositionX += -InitialSize.X/2
									end
								elseif Face == Enum.NormalId.Left then
									AxisInitialSize = InitialSize.X
									distance = ClampProportionalDistance(distance, AxisInitialSize, "X")
									AxisNewSize = AxisInitialSize + distance
									if AxisNewSize > 0 then
										NewPositionX -= distance/2
									else
										NewPositionX -= -InitialSize.X/2
									end
								elseif Face == Enum.NormalId.Top then
									AxisInitialSize = InitialSize.Y
									distance = ClampProportionalDistance(distance, AxisInitialSize, "Y")
									AxisNewSize = AxisInitialSize + distance
									if AxisNewSize > 0 then
										NewPositionY += distance/2
									else
										NewPositionY += -InitialSize.Y/2
									end
								elseif Face == Enum.NormalId.Bottom then
									AxisInitialSize = InitialSize.Y
									distance = ClampProportionalDistance(distance, AxisInitialSize, "Y")
									AxisNewSize = AxisInitialSize + distance
									if AxisNewSize > 0 then
										NewPositionY -= distance/2
									else
										NewPositionY -= -InitialSize.Y/2
									end
								elseif Face == Enum.NormalId.Back then
									AxisInitialSize = InitialSize.Z
									distance = ClampProportionalDistance(distance, AxisInitialSize, "Z")
									AxisNewSize = AxisInitialSize + distance
									if AxisNewSize > 0 then
										NewPositionZ += distance/2
									else
										NewPositionZ += -InitialSize.Z/2
									end
								elseif Face == Enum.NormalId.Front then
									AxisInitialSize = InitialSize.Z
									distance = ClampProportionalDistance(distance, AxisInitialSize, "Z")
									AxisNewSize = AxisInitialSize + distance
									if AxisNewSize > 0 then
										NewPositionZ -= distance/2
									else
										NewPositionZ -= -InitialSize.Z/2
									end
								end

								local Calculo = AxisNewSize / AxisInitialSize

								for i, child in ipairs(SelectedTargets) do
									if child:HasTag("Resizable") then 
										ResizeModel(child,Calculo*child:GetAttribute("InitialScale"),true)
									end
									child:PivotTo(child:GetAttribute("InitialPosition") * CFrame.new(
										Vector3.new(
											NewPositionX,
											NewPositionY,
											NewPositionZ
										)
										))
								end
							end
						else

							if Configurations.EstirarProporcionalmenteEnGrupo then
								local AxisNewSize
								local AxisInitialSize
								local Calculo
								local CalculoVector
								local Axis = ""
								if Face == Enum.NormalId.Right or Face == Enum.NormalId.Left then
									AxisInitialSize = sizeBox.X
									AxisNewSize = math.max(AxisInitialSize + distance, 0.001)
									Calculo = (AxisNewSize / AxisInitialSize)
									CalculoVector = Vector3.new(
										Calculo,
										1,
										1
									)
									Axis = "X"
								elseif Face == Enum.NormalId.Top or Face == Enum.NormalId.Bottom then
									AxisInitialSize = sizeBox.Y
									AxisNewSize = math.max(AxisInitialSize + distance, 0.001)
									Calculo = (AxisNewSize / AxisInitialSize)
									CalculoVector = Vector3.new(
										1,
										Calculo,
										1
									)
									Axis = "Y"
								elseif Face == Enum.NormalId.Back or Face == Enum.NormalId.Front then
									AxisInitialSize = sizeBox.Z
									AxisNewSize = math.max(AxisInitialSize + distance, 0.001)
									Calculo = (AxisNewSize / AxisInitialSize)
									CalculoVector = Vector3.new(
										1,
										1,
										Calculo
									)
									Axis = "Z"
								end
								local offset
								if Face == Enum.NormalId.Right then
									offset = Vector3.new(-sizeBox.X/2, 0, 0)
								elseif Face == Enum.NormalId.Left then
									offset = Vector3.new(sizeBox.X/2, 0, 0)
								elseif Face == Enum.NormalId.Top then
									offset = Vector3.new(0, -sizeBox.Y/2, 0)
								elseif Face == Enum.NormalId.Bottom then
									offset = Vector3.new(0, sizeBox.Y/2, 0)
								elseif Face == Enum.NormalId.Back then
									offset = Vector3.new(0, 0, -sizeBox.Z/2)
								elseif Face == Enum.NormalId.Front then
									offset = Vector3.new(0, 0, sizeBox.Z/2)
								end
								local ThisCenter = center + offset

								for i, child in ipairs(SelectedTargets) do
									if child:HasTag("Resizable") then 
										ResizeInWorldFrame(child, CalculoVector)
									end
									local InitialCFrame = child:GetAttribute("InitialPosition")

									local Center = {
										X = InitialCFrame.X,
										Y = InitialCFrame.Y,
										Z = InitialCFrame.Z
									}
									Center[Axis] = ThisCenter[Axis]
									Center = Vector3.new(Center.X,Center.Y,Center.Z)


									local offset = InitialCFrame.Position - Center
									local newOffset = offset * CalculoVector
									local newPosition = Center + newOffset

									child:PivotTo(CFrame.new(newPosition) * InitialCFrame.Rotation)
								end
							else
								local NewPositionX = 0
								local NewPositionY = 0
								local NewPositionZ = 0
								local OffsetX = 0
								local OffsetY = 0
								local OffsetZ = 0

								if Face == Enum.NormalId.Right then
									OffsetX = math.max(distance,-GetMinResizableInitialSize("X") + 0.001)
									NewPositionX = (OffsetX/2)
								elseif Face == Enum.NormalId.Left then
									OffsetX = math.max(distance,-GetMinResizableInitialSize("X") + 0.001)
									NewPositionX = -(OffsetX/2)
								elseif Face == Enum.NormalId.Top then
									OffsetY = math.max(distance,-GetMinResizableInitialSize("Y") + 0.001)
									NewPositionY = (OffsetY/2)
								elseif Face == Enum.NormalId.Bottom then
									OffsetY = math.max(distance,-GetMinResizableInitialSize("Y") + 0.001)
									NewPositionY = -(OffsetY/2)
								elseif Face == Enum.NormalId.Back then
									OffsetZ = math.max(distance,-GetMinResizableInitialSize("Z") + 0.001)
									NewPositionZ = (OffsetZ/2)
								elseif Face == Enum.NormalId.Front then
									OffsetZ = math.max(distance,-GetMinResizableInitialSize("Z") + 0.001)
									NewPositionZ = -(OffsetZ/2)
								end
								for i, child in ipairs(SelectedTargets) do
									if child:HasTag("Resizable") then 
										ResizeModel(child,child:GetAttribute("InitialSize") + Vector3.new(OffsetX,OffsetY,OffsetZ))
									end
									child:PivotTo(child:GetAttribute("InitialPosition") * CFrame.new(NewPositionX,NewPositionY,NewPositionZ))
								end
							end
						end

					end

					UIFuncs.OpenExtraInformation()
					local finalsize = Act:GetExtentsSize()
					UIFuncs.SetTextToExtraInformation(
						tostring(finalsize.X/4.5) .. ", " ..
							tostring(finalsize.Y/4.5) .. ", " ..
							tostring(finalsize.Z/4.5)
					)

					LastDistance = distance
					CreateBoxOfAllSelectedModels()
				end),nil,{Destruir = true})
			end

			GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function()
				if ActualState == "resize" then
					TargetingEnabled = true
					ActualSelectedTargetingColor = Configurations.resizeSelectedColor
					ActualTargetingBorderColor = Configurations.resizeBaseColor
					ActualHandleFunc = CreateHandles
					ChangeSelectingStateOfNewBlocks = true
					LocalStateInBox = true
					MultiSelectEnabled = true
					UpdateBox = true
					UpdateBorders()
					CreateHandles()
					CreateBoxOfAllSelectedModels()
				else
					if Handles then
						Handles:Destroy()
						Handles = nil
					end
				end
			end),nil,{Destruir = true})
		end

		--Rotar
		do

			local Handles

			local function CreateHandles()
				if not PlayerCanBuild(Player) then return end

				if Handles then
					Handles:Destroy()
					Handles = nil
				end

				if ToolsDisabled then return end

				local Act = SelectedTargets[#SelectedTargets]
				if not Act then
					return
				end
				
				local InitialPivot = Act:GetPivot()
				local dat = GetCenter()
				local Center,_ = dat.CenterPosition, dat.TotalSize
				for i, child in ipairs(SelectedTargets) do
					child:SetAttribute("InitialCFrame",child:GetPivot())
				end

				Handles = Instance.new("ArcHandles")
				Handles.Parent = PlayerGui
				Handles.Adornee = BoxOfAllSelectedModels

				local HandleJanitor = Janitor.new("position handle janitor")
				GlobalJanitor:AddJanitor(HandleJanitor,nil,{Destruir = true, DestruirTarget = true})
				HandleJanitor:LinkToInstance(Handles,nil,{Destruir = true, DestroyInstance = true})

				local Dragging = false
				local DragTargets = {}
				local DragInitialCFrames = {}
				local PreviousMultiSelectEnabled = MultiSelectEnabled
				local PreviousChangeSelectingStateOfNewBlocks = ChangeSelectingStateOfNewBlocks
				local PreviousAddActualSelectedToExclude = AddActualSelectedToExclude
				local PreviousUpdateBox = UpdateBox
				local FinishDrag

				HandleJanitor:AddTask(function()
					if Dragging then
						task.defer(FinishDrag)
					end
				end,nil,{Destruir = true})

				HandleJanitor:AddConnection(OnToolsDisabledStateChanged.Event:Connect(function()
					if ToolsDisabled and HandleJanitor then
						HandleJanitor:Destroy()
					end
				end),nil,{Destruir = true})

				FinishDrag = function()
					if not Dragging then return end
					Dragging = false
					if FinishActiveDrag == FinishDrag then
						FinishActiveDrag = nil
					end
					Mobile.SensibilityState(true)
					UIFuncs.CloseExtraInformation()

					MultiSelectEnabled = PreviousMultiSelectEnabled
					ChangeSelectingStateOfNewBlocks = PreviousChangeSelectingStateOfNewBlocks
					AddActualSelectedToExclude = PreviousAddActualSelectedToExclude
					UpdateBox = PreviousUpdateBox

					local ValidTargets = {}
					for i, child in ipairs(DragTargets) do
						if child.Parent then
							table.insert(ValidTargets, child)
						end
					end
					if #ValidTargets <= 0 then return end

					if Act and Act.Parent then
						local FinalRotationAct = Act:GetPivot().Rotation :: CFrame
						local InitialRotationAct = InitialPivot.Rotation :: CFrame
						local Diference = (Vector3.new(InitialRotationAct:ToEulerAnglesYXZ()) - Vector3.new(FinalRotationAct:ToEulerAnglesYXZ())).Magnitude
						if Diference <= 0 then
							return
						end
					end

					if HandleJanitor then
						HandleJanitor:Destroy()
						HandleJanitor = nil
					end
					local Entries = {}
					for i, child in ipairs(ValidTargets) do
						local FinalCf = child:GetPivot()
						Entries[#Entries + 1] = {
							Model = child,
							CFrame = FinalCf,
							InitialCFrame = DragInitialCFrames[child] or child:GetAttribute("InitialCFrame"),
							InitialSize = nil,
							ColorBefore = child:GetAttribute("Color"),
							MaterialBefore = child:GetAttribute("Material"),
							UndoSize = child:GetExtentsSize(),
						}
					end
					ToolsQueue:Push(function()
						local Job = BuildOperations:Modify(Entries, {
							CreateUndo = false,
							DestroyOnFinish = true,
						})
						local Result = Job:Wait()
						local Items = Result and Result.Items or {}
						local UndoInformation = nil
						local FailedCount = 0
						for i, Entry in ipairs(Entries) do
							local Item = Items[i]
							local Child = Entry.Model
							if Item and Item.Ok then
								if not UndoInformation then
									UndoInformation = CreateUndoObject()
									UndoInformation.Type = "modification"
									UndoInformation.Changes = { ValidTargets }
								end
								table.insert(UndoInformation.Changes, {
									Child,
									Entry.InitialCFrame,
									Entry.UndoSize,
									Entry.ColorBefore,
									Entry.MaterialBefore,
								})
							else
								FailedCount += 1
								if Child and Child.Parent then
									Child:PivotTo(Entry.InitialCFrame)
								end
							end
						end
						if UndoInformation then
							local Ok, Err = pcall(PushUndoObject, UndoInformation)
							if not Ok then
								warn("[OldPiggy] Error al guardar undo de rotar: " .. tostring(Err))
							end
						end
						if FailedCount > 0 then
							warn("[OldPiggy] No se pudieron rotar " .. FailedCount .. " de " .. #Entries .. " bloques")
						end
						CreateBoxOfAllSelectedModels()
					end)
				end

				HandleJanitor:AddConnection(Handles.MouseButton1Up:Connect(function()
					FinishDrag()
				end),nil,{Destruir = true})

				HandleJanitor:AddConnection(Handles.MouseButton1Down:Connect(function()
					PreviousMultiSelectEnabled = MultiSelectEnabled
					PreviousChangeSelectingStateOfNewBlocks = ChangeSelectingStateOfNewBlocks
					PreviousAddActualSelectedToExclude = AddActualSelectedToExclude
					PreviousUpdateBox = UpdateBox
					DragTargets = table.clone(SelectedTargets)
					DragInitialCFrames = {}
					for i, child in ipairs(DragTargets) do
						DragInitialCFrames[child] = child:GetPivot()
					end
					Mobile.SensibilityState(false)
					UpdateBox = false
					MultiSelectEnabled = false
					InitialPivot = DragInitialCFrames[Act] or Act:GetPivot()
					local dat = GetCenter()
					Center,_ = dat.CenterPosition, dat.TotalSize
					for i, child in ipairs(DragTargets) do
						child:SetAttribute("InitialCFrame",DragInitialCFrames[child])
					end
					Dragging = true
					FinishActiveDrag = FinishDrag
				end),nil,{Destruir = true})

				HandleJanitor:AddConnection(Handles.MouseDrag:Connect(function(axis, angle)

					local Vec

					if ActualToolGridState and ActualRotationGrid > 0 then
						angle = SnapToGrid(angle, math.rad(ActualRotationGrid))
					end

					if axis == Enum.Axis.X then
						Vec = Vector3.new(1,0,0)
					elseif axis == Enum.Axis.Y then
						Vec = Vector3.new(0,1,0)
					elseif axis == Enum.Axis.Z then
						Vec = Vector3.new(0,0,1)
					end

					if Configurations.PrecisionMode then
						angle /= 10
					end

					local rotation = CFrame.fromAxisAngle(Vec, angle)

					if Configurations.RotarIndividualmente then
						for _, child in ipairs(SelectedTargets) do
							local InitialCFrame = child:GetAttribute("InitialCFrame")
							local newRotation = rotation * InitialCFrame.Rotation
							child:PivotTo(
								CFrame.new(
									InitialCFrame.Position
								) * newRotation
							)
						end
					else
						local center
						if Configurations.RotarseDesdeCentro then
							center = Center
						else
							center = InitialPivot.Position
						end
						for _, child in ipairs(SelectedTargets) do
							local InitialCFrame = child:GetAttribute("InitialCFrame")

							local offset = InitialCFrame.Position - center
							local rotatedOffset = rotation:VectorToWorldSpace(offset)

							local newPosition = center + rotatedOffset
							local newRotation = rotation * InitialCFrame.Rotation

							child:PivotTo(CFrame.new(newPosition) * newRotation)
						end	
					end

					local orientation = Act:GetPivot() :: CFrame
					local Rotacion = Vector3.new(orientation:ToEulerAnglesXYZ())
					UIFuncs.OpenExtraInformation()
					UIFuncs.SetTextToExtraInformation(
						tostring(math.round(math.deg(Rotacion.X)*1000)/1000) .. ", " ..
							tostring(math.round(math.deg(Rotacion.Y)*1000)/1000) .. ", " ..
							tostring(math.round(math.deg(Rotacion.Z)*1000)/1000)
					)
					CreateBoxOfAllSelectedModels()
				end),nil,{Destruir = true})
			end

			GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function()
				if ActualState == "rote" then
					TargetingEnabled = true
					ActualSelectedTargetingColor = Configurations.roteSelectedColor
					ActualTargetingBorderColor = Configurations.roteBaseColor
					ActualHandleFunc = CreateHandles
					ChangeSelectingStateOfNewBlocks = true
					LocalStateInBox =  false
					MultiSelectEnabled = true
					UpdateBox = true
					UpdateBorders()
					CreateHandles()
					CreateBoxOfAllSelectedModels()
				else
					if Handles then
						Handles:Destroy()
						Handles = nil
					end
				end
			end),nil,{Destruir = true})
		end

	end
end

--Programar tool bar
do 	
	local ToolBar = ScreenGui.ToolBar
	SaveFramesData.RestoreFramePosition(ToolBar,"ToolBar",{
		"Size",
		"Visible",
		"Position",
		"AnchorPoint",
	})
	local ScriptRemover = UIFuncs.AddMenuRemover(ToolBar)
	local conn
	conn = GlobalJanitor:AddConnection(ScriptRemover.MouseButton1Up:Connect(function()
		GlobalJanitor:Destroy()
	end),nil,{Destruir = true})
	UIFuncs.AddMenuResizer(ToolBar)
	UIFuncs.AddMenuDragger(ToolBar)
	GlobalJanitor:AddConnection(UIFuncs.AddMenuMinimizer(ToolBar).MouseButton1Up:Connect(function()
		SetActualState("none")
	end),nil,{Destruir = true})

	local ScrollingFrame = ToolBar:FindFirstChildOfClass("ScrollingFrame")

	local modelsButton = ScrollingFrame:FindFirstChild("models") :: TextButton
	local toolsButton = ScrollingFrame:FindFirstChild("tools") :: TextButton
	local settingsButton = ScrollingFrame:FindFirstChild("settings") :: TextButton
	local materialButton = ScrollingFrame:FindFirstChild("material") :: TextButton
	local colorButton = ScrollingFrame:FindFirstChild("color") :: TextButton
	local nativesettingsButton = ScrollingFrame:FindFirstChild("nativesettings") :: TextButton

	local modelsMenu = ScreenGui:FindFirstChild("objectsmenu") :: Frame
	SaveFramesData.RestoreFramePosition(modelsMenu,"modelsMenu123",{
		"Size",
		"Visible",
		"Position",
		"AnchorPoint",
	})
	local toolsMenu = ScreenGui:FindFirstChild("toolsmenu") :: Frame
	SaveFramesData.RestoreFramePosition(toolsMenu,"toolsMenu123",{
		"Size",
		"Visible",
		"Position",
		"AnchorPoint",
	})
	local settingsMenu = ScreenGui:FindFirstChild("settingsmenu") :: Frame
	SaveFramesData.RestoreFramePosition(settingsMenu,"settingsMenu123",{
		"Size",
		"Visible",
		"Position",
		"AnchorPoint",
	})
	local materialMenu = ScreenGui:FindFirstChild("materialmenu") :: Frame
	SaveFramesData.RestoreFramePosition(materialMenu,"materialMenu123",{
		"Size",
		"Visible",
		"Position",
		"AnchorPoint",
	})
	local colorMenu = ScreenGui:FindFirstChild("colormenu") :: Frame
	SaveFramesData.RestoreFramePosition(colorMenu,"colorMenu123",{
		"Size",
		"Visible",
		"Position",
		"AnchorPoint",
	})
	local nativesettingsMenu = PlayerGui:FindFirstChild("BuildModeGui")
	if nativesettingsMenu then
		nativesettingsMenu = nativesettingsMenu:FindFirstChild("Frame"):FindFirstChild("SettingsMenu")
	else
		nativesettingsButton:Destroy()
	end

	local Menus = GeneralPoolObject:AddArray({
		{modelsMenu,modelsButton},
		{toolsMenu,toolsButton},
		{colorMenu,colorButton},
		{materialMenu,materialButton},
		{settingsMenu,settingsButton},
		{nativesettingsMenu,nativesettingsButton},
	})

	local ActualMenu = nil
	local BlockMenuChange = false

	for i, child in ipairs(Menus) do
		local Menu = child[1]
		if not Menu then continue end

		Menu.Visible = false

		UIFuncs.AddMenuRemover(Menu)
		UIFuncs.AddMenuResizer(Menu)
		UIFuncs.AddMenuDragger(Menu)
	end

	local function SetMenusVisible(ActualMenuFunc,State)
		for i, child in ipairs(Menus) do
			local Menu = child[1]
			if not Menu then continue end

			if Menu == ActualMenuFunc then 
				if ToolBar.Visible then
					local newstate
					if State == nil then
						newstate = not Menu.Visible
					else
						newstate = State
					end
					Menu.Visible = newstate
					if newstate then
						ActualMenu = Menu
					else
						ActualMenu = nil
					end
				else
					Menu.Visible = false
				end
			else
				Menu.Visible = false
			end
		end
	end

	local function ConvertNumberToString(Number)
		if Number == 1 then
			return "One"
		elseif Number == 2 then
			return "Two"
		elseif Number == 3 then
			return "Three"
		elseif Number == 4 then
			return "Four"
		elseif Number == 5 then
			return "Five"
		elseif Number == 6 then
			return "Six"
		elseif Number == 7 then
			return "Seven"
		elseif Number == 8 then-- SIX SEVENNNN 🗣️🔥
			return "Eight"
		elseif Number == 9 then
			return "Nine"
		end
	end
	for i, child in ipairs(Menus) do
		local Menu = child[1]
		if not Menu then continue end
		local Button = child[2]
		GlobalJanitor:AddConnection(Menu.Changed:Connect(function(propertie)
			if propertie == "Visible" then
				local state = Menu.Visible

				if Menu == toolsMenu then
					if state then
						BlockMenuChange = true
					else
						task.delay(0.1,function()
							BlockMenuChange = false
						end)
					end
				end

				if state then
					ActualMenu = Menu
				elseif ActualMenu == Menu then
					ActualMenu = nil
				end
			end
		end),nil,{Destruir = true})
		GlobalJanitor:AddConnection(Button.MouseButton1Up:Connect(function()
			SetMenusVisible(Menu)
		end),nil,{Destruir = true})

		local numbertostring = ConvertNumberToString(Button.LayoutOrder)

		GlobalJanitor:AddConnection(UserInputService.InputBegan:Connect(function(input,gameprocessedevent)

			if gameprocessedevent or BlockMenuChange then return end

			if input.KeyCode == Enum.KeyCode[numbertostring] then
				SetMenusVisible(Menu)
			end
		end),nil,{Destruir = true})
	end

	--Boton de modelos
	local ViewPortFrame = modelsButton:FindFirstChildOfClass("ViewportFrame")
	local Camera = ViewPortFrame:FindFirstChildOfClass("Camera") or Instance.new("Camera",ViewPortFrame)
	ViewPortFrame.CurrentCamera = Camera
	Camera.FieldOfView = 10
	local function Update()
		local ModelClon = ActualCreationModel:Clone()
		local oldmodel = ViewPortFrame:FindFirstChildOfClass("Model")
		if oldmodel then
			oldmodel:Destroy()
		end
		ModelClon.Parent = ViewPortFrame

		local HasNoTransparentParts = false
		local descendants = ModelClon:GetDescendants()
		for i, child in ipairs(descendants) do
			if child:IsA("BasePart") and child.Transparency < 1 then
				HasNoTransparentParts = true
				break
			end
		end

		if HasNoTransparentParts then
			for i, child in ipairs(descendants) do
				if child:IsA("BasePart") and child.Transparency >= 1 then
					child:Destroy()
				end
			end
		end

		table.clear(descendants)

		ModelClon.PrimaryPart = nil
		ModelClon:PivotTo(CFrame.new())
		local center,size = ModelClon:GetBoundingBox()
		local Offset = center:Inverse()
		local CF = CFrame.new()
		ModelClon:PivotTo((CF*Offset) * CFrame.Angles(0,math.rad(-90),0))
		ApuntaCamaraToItem(ViewPortFrame,ViewPortFrame:FindFirstChildOfClass("Camera"),ModelClon)

		for i, child in ipairs(ModelClon:GetDescendants()) do
			if child:IsA("BasePart") and (child.Name == "ColorPart" or child:HasTag("Colorable")) then
				child.BrickColor = ActualBrickColor
				child.Material = ActualMaterial
			end
		end

	end
	GlobalJanitor:AddConnection(Events.ModelChanged.Event:Connect(Update),nil,{Destruir = true})
	GlobalJanitor:AddConnection(Events.MaterialChanged.Event:Connect(Update),nil,{Destruir = true})
	GlobalJanitor:AddConnection(Events.BrickColorChanged.Event:Connect(Update),nil,{Destruir = true})
	Update()

	--Boton de tools
	local toolsMenuScrollingFrame = toolsMenu.ScrollingFrame
	for i, child in ipairs(toolsMenuScrollingFrame:GetChildren()) do
		if child:IsA("ImageButton") then
			local function Set()
				SetActualState(child.Name)
				toolsMenu.Visible = false
			end
			GlobalJanitor:AddConnection(child.MouseButton1Up:Connect(Set),nil,{Destruir = true})

			local numbertostring = ConvertNumberToString(child.LayoutOrder)

			GlobalJanitor:AddConnection(UserInputService.InputBegan:Connect(function(input,gameprocessedevent)

				if gameprocessedevent or ActualMenu ~= toolsMenu then return end

				if input.KeyCode == Enum.KeyCode[numbertostring] then
					Set()
				end
			end),nil,{Destruir = true})
		end
	end
	GlobalJanitor:AddConnection(Events.StateChanged.Event:Connect(function(State)
		for i, child in ipairs(toolsButton:GetChildren()) do
			if child:IsA("ImageLabel") then
				child.Visible = State == child.Name
			end
		end
	end),nil,{Destruir = true})


	--boton de color
	local Frame = colorButton.Frame
	GlobalJanitor:AddConnection(Events.BrickColorChanged.Event:Connect(function(Color)
		Frame.BackgroundColor3 = Color.Color
	end),nil,{Destruir = true})
	Frame.BackgroundColor3 = ActualBrickColor.Color

	--boton de material
	local ViewPortFrame = materialButton:FindFirstChildOfClass("ViewportFrame")
	local Camera = ViewPortFrame:FindFirstChildOfClass("Camera") or Instance.new("Camera",ViewPortFrame)
	ViewPortFrame.CurrentCamera = Camera
	Camera.FieldOfView = 10
	local Model = ViewPortFrame:FindFirstChildOfClass("Model")
	local Ball = Model:FindFirstChildOfClass("Part")
	ApuntaCamaraToItem(ViewPortFrame,Camera,Model)
	local function Update2()
		Ball.Color = ActualBrickColor.Color
		Ball.Material = ActualMaterial
	end
	Update2()

	GlobalJanitor:AddConnection(Events.MaterialChanged.Event:Connect(Update2),nil,{Destruir = true})
	GlobalJanitor:AddConnection(Events.BrickColorChanged.Event:Connect(Update2),nil,{Destruir = true})

end

SetActualState(ActualState)
SetActualCreationModel(ActualCreationModel)
SetActualMaterial(ActualMaterial)
SetActualBrickColor(ActualBrickColor)

--Menu de seleccion de bloques
do 
	local objectsmenu = ScreenGui.objectsmenu
	local ScrollingFrame = objectsmenu.ScrollingFrame
	local Menus = objectsmenu.Menus :: Folder

	local ExampleMenuButton = ScrollingFrame.ExampleMenuButton :: TextButton
	local ExampleMenuFrame = Menus.ExampleMenuFrame :: Frame
	local ExampleModelButton = ExampleMenuFrame.ScrollingFrame.ExampleModelButton :: TextButton

	ExampleMenuButton.Parent = nil
	ExampleMenuFrame.Parent = nil
	ExampleModelButton.Parent = nil

	local ModelsTable = GeneralPoolObject:GetArray()

	local function ButtonClicked(MenuFrame)
		for i, Menu in ipairs(Menus:GetChildren()) do
			Menu.Visible = false
		end
		MenuFrame.Visible = true
	end

	local function CreateModelButton(ObjectFolder:Folder,MenuFrame,Model:Model)

		local newbutton = ExampleModelButton:Clone()
		newbutton.Parent = MenuFrame:FindFirstChildOfClass("ScrollingFrame")
		newbutton.Name = ObjectFolder.Name
		newbutton.LayoutOrder = ObjectFolder:GetAttribute("Order") or Model:GetAttribute("Order") or newbutton.LayoutOrder

		local ViewportFrame = newbutton:FindFirstChildOfClass("ViewportFrame")

		local Camera = ViewportFrame:FindFirstChildOfClass("Camera") or Instance.new("Camera")
		Camera.Parent = ViewportFrame

		ViewportFrame.CurrentCamera = Camera

		local BlockType = GetBlockType(Model)

		local ModelClon = Model:Clone()
		ModelClon.Parent = ViewportFrame

		local HasNoTransparentParts = false
		local descendants = ModelClon:GetDescendants()
		for i, child in ipairs(descendants) do
			if child:IsA("BasePart") and child.Transparency < 1 then
				HasNoTransparentParts = true
				break
			end
		end

		if HasNoTransparentParts then
			for i, child in ipairs(descendants) do
				if child:IsA("BasePart") and child.Transparency >= 1 then
					child:Destroy()
				end
			end
		end

		table.clear(descendants)

		ModelClon.PrimaryPart = nil
		ModelClon:PivotTo(CFrame.new())
		local center,size = ModelClon:GetBoundingBox()
		local Offset = center:Inverse()
		local CF = CFrame.new()
		ModelClon:PivotTo((CF*Offset) * CFrame.Angles(0,math.rad(-90),0))
		ApuntaCamaraToItem(ViewportFrame,ViewportFrame:FindFirstChildOfClass("Camera"),ModelClon)

		local TextLabel = newbutton:FindFirstChildOfClass("TextLabel")
		local FriendlyName = ObjectFolder:GetAttribute("FriendlyName") or Model:GetAttribute("FriendlyName") or ObjectFolder.Name
		TextLabel.Text = FriendlyName
		TextLabel.ZIndex = 100

		GlobalJanitor:AddConnection(newbutton.MouseButton1Up:Connect(function()
			SetActualCreationModel(Model)
		end),nil,{Destruir = true})

		local clon = newbutton:Clone()
		local ModelClon2 = clon:FindFirstChildOfClass("ViewportFrame"):FindFirstChildOfClass("Model")
		GlobalJanitor:AddConnection(clon.MouseButton1Up:Connect(function()
			SetActualCreationModel(Model)
		end),nil,{Destruir = true})

		UIFuncs.SetExtraInformationMessage(TextLabel,FriendlyName)
		UIFuncs.SetExtraInformationMessage(clon.TextLabel,FriendlyName)
		ModelsTable[FriendlyName] = clon

	end

	local function CreateMenu(MenuInstance:Folder)

		local RealTable = MenuInstance:GetChildren()

		local MenuFrame = ExampleMenuFrame:Clone()
		MenuFrame.Name = MenuInstance:GetAttribute("FriendlyName") or MenuInstance.Name
		MenuFrame.Parent = Menus
		MenuFrame.Visible = false

		local newbutton = ExampleMenuButton:Clone()
		newbutton.Parent = ScrollingFrame
		newbutton.Name = MenuInstance.Name

		GlobalJanitor:AddConnection(newbutton.MouseButton1Up:Connect(function()
			ButtonClicked(MenuFrame)
		end),nil,{Destruir = true})
		ButtonClicked(MenuFrame)

		local ModelFolder = RealTable[1]
		local Model = ModelFolder:FindFirstChildOfClass("Model")
		if not Model then
			warn("No se encontro el modelo en "..MenuInstance.Name)
		else

			local ViewportFrame = newbutton:FindFirstChildOfClass("ViewportFrame")

			local Camera = ViewportFrame:FindFirstChildOfClass("Camera") or Instance.new("Camera")
			Camera.Parent = ViewportFrame

			ViewportFrame.CurrentCamera = Camera

			local ModelClon = Model:Clone()
			ModelClon.Parent = ViewportFrame

			local HasNoTransparentParts = false
			local descendants = ModelClon:GetDescendants()
			for i, child in ipairs(descendants) do
				if child:IsA("BasePart") and child.Transparency < 1 then
					HasNoTransparentParts = true
					break
				end
			end

			if HasNoTransparentParts then
				for i, child in ipairs(descendants) do
					if child:IsA("BasePart") and child.Transparency >= 1 then
						child:Destroy()
					end
				end
			end
			table.clear(descendants)

			ModelClon.PrimaryPart = nil
			ModelClon:PivotTo(CFrame.new())
			local center,size = ModelClon:GetBoundingBox()
			local Offset = center:Inverse()
			local CF = CFrame.new()
			ModelClon:PivotTo((CF*Offset) * CFrame.Angles(0,math.rad(-90),0))
			ApuntaCamaraToItem(ViewportFrame,ViewportFrame:FindFirstChildOfClass("Camera"),ModelClon)

			local TextLabel = newbutton:FindFirstChildOfClass("TextLabel")
			TextLabel.Text = MenuInstance.Name
			TextLabel.ZIndex = 100
			UIFuncs.SetExtraInformationMessage(TextLabel,TextLabel.Text)
		end

		local WaitFuncObject = WaitFunc.new(25)
		for i, ObjectFolder:Folder in ipairs(RealTable) do
			local Model = ObjectFolder:FindFirstChildOfClass("Model")
			if not Model then
				warn("No se encontro el modelo en "..ObjectFolder.Name)
				continue
			end

			CreateModelButton(ObjectFolder,MenuFrame,Model)
			WaitFuncObject:Wait()
		end

	end


	local RealTable = BlocksFolder:GetChildren()
	for i, MenuInstance:Folder in ipairs(RealTable) do
		CreateMenu(MenuInstance)
	end

	local SearcherMenu = ExampleMenuFrame:Clone()
	SearcherMenu.Name = "Search"
	SearcherMenu.Parent = Menus
	SearcherMenu.Visible = false

	local Searcher = objectsmenu.Searcher.TextBox
	local ScrollingFrame = SearcherMenu.ScrollingFrame
	for name, button in pairs(ModelsTable) do
		button.Parent = ScrollingFrame
	end
	local function SearchFunc()
		local text = string.lower(Searcher.Text)
		if text == "" then
			for name, button in pairs(ModelsTable) do
				button.Visible = true
			end
		else
			for name, button in pairs(ModelsTable) do
				name = string.lower(tostring(name))
				local found = string.find(name, text, 1, true)
				button.Visible = found and true or false
			end
		end
		ButtonClicked(SearcherMenu)
	end
	GlobalJanitor:AddConnection(Searcher.FocusLost:Connect(SearchFunc),nil,{Destruir = true})
	GlobalJanitor:AddConnection(Searcher.Changed:Connect(function(p)
		if p == "Text" then
			SearchFunc()
		end
	end),nil,{Destruir = true})

end

--Menu de material
do
	local materialmenu = ScreenGui:FindFirstChild("materialmenu")
	local ScrollingFrame = materialmenu:FindFirstChildOfClass("ScrollingFrame")
	local ExampleMaterialButton = ScrollingFrame:FindFirstChildOfClass("TextButton")

	ExampleMaterialButton.Parent = nil

	local Materiales = Enum.Material:GetEnumItems()
	local MaterialsTable = GeneralPoolObject:GetArray()
	local WaitFuncObject = WaitFunc.new(25)
	for i, material in ipairs(Materiales) do
		WaitFuncObject:Wait()
		local MaterialName = material.Name
		local newbutton = ExampleMaterialButton:Clone()
		newbutton.Parent = ScrollingFrame
		newbutton.Name = MaterialName

		local TextLabel = newbutton:FindFirstChildOfClass("TextLabel")
		TextLabel.Text = MaterialName
		TextLabel.ZIndex = 100
		UIFuncs.SetExtraInformationMessage(TextLabel,TextLabel.Text)

		local ViewPortFrame = newbutton:FindFirstChildOfClass("ViewportFrame")
		local Camera = ViewPortFrame:FindFirstChildOfClass("Camera") or Instance.new("Camera")
		Camera.Parent = ViewPortFrame
		ViewPortFrame.CurrentCamera = Camera

		local Model = ViewPortFrame:FindFirstChildOfClass("Model") or Instance.new("Model")
		Model.Parent = ViewPortFrame
		Model:PivotTo(CFrame.new())

		local Part = Model:FindFirstChildOfClass("Part") or Instance.new("Part")
		Part.Parent = Model
		Part.Material = material
		Part.Color = ActualBrickColor.Color
		Part.Size = Vector3.new(2,2,2)
		Part.Anchored = true

		ApuntaCamaraToItem(ViewPortFrame,Camera,Model)

		GlobalJanitor:AddConnection(newbutton.MouseButton1Up:Connect(function()
			SetActualMaterial(material)
		end),nil,{Destruir = true})
		GlobalJanitor:AddConnection(Events.BrickColorChanged.Event:Connect(function(Color)
			Part.BrickColor = Color
		end),nil,{Destruir = true})

		MaterialsTable[string.lower(MaterialName)] = newbutton
	end

	local searcher = materialmenu.Searcher.TextBox
	local function SearchFunc()
		local text = string.lower(searcher.Text)
		if text == "" then
			for name, button in pairs(MaterialsTable) do
				button.Visible = true
			end
		else
			for name, button in pairs(MaterialsTable) do
				name = string.lower(tostring(name))
				local found = string.find(name, text, 1, true)
				button.Visible = found and true or false
			end
		end
	end
	GlobalJanitor:AddConnection(searcher.FocusLost:Connect(SearchFunc),nil,{Destruir = true})
	GlobalJanitor:AddConnection(searcher.Changed:Connect(function(p)
		if p == "Text" then
			SearchFunc()
		end
	end),nil,{Destruir = true})

end

--Menu de color
do
	local colormenu = ScreenGui:FindFirstChild("colormenu")
	local ScrollingFrame = colormenu:FindFirstChildOfClass("ScrollingFrame")
	local ExampleColorButton = ScrollingFrame:FindFirstChildOfClass("TextButton")

	ExampleColorButton.Parent = nil

	local WaitFuncObject = WaitFunc.new(25)
	for i, brickColor in pairs(brickColors) do
		local BrickColorName = brickColor.Name
		local newbutton = ExampleColorButton:Clone()
		newbutton.Parent = ScrollingFrame
		newbutton.Name = BrickColorName

		local TextLabel = newbutton:FindFirstChildOfClass("TextLabel")
		TextLabel.Text = BrickColorName
		TextLabel.ZIndex = 100
		UIFuncs.SetExtraInformationMessage(TextLabel,TextLabel.Text)

		local ViewPortFrame = newbutton:FindFirstChildOfClass("ViewportFrame")
		local Camera = ViewPortFrame:FindFirstChildOfClass("Camera") or Instance.new("Camera")
		Camera.Parent = ViewPortFrame
		ViewPortFrame.CurrentCamera = Camera

		local Model = ViewPortFrame:FindFirstChildOfClass("Model") or Instance.new("Model")
		Model.Parent = ViewPortFrame
		Model:PivotTo(CFrame.new())

		local Part = Model:FindFirstChildOfClass("Part") or Instance.new("Part")
		Part.Parent = Model
		Part.Material = ActualMaterial
		Part.BrickColor = brickColor
		Part.Size = Vector3.new(2,2,2)
		Part.Anchored = true

		ApuntaCamaraToItem(ViewPortFrame,Camera,Model)

		GlobalJanitor:AddConnection(newbutton.MouseButton1Up:Connect(function()
			SetActualBrickColor(brickColor)
		end),nil,{Destruir = true})
		GlobalJanitor:AddConnection(Events.MaterialChanged.Event:Connect(function(Material)
			Part.Material = Material
		end),nil,{Destruir = true})

		Buttons[string.lower(BrickColorName)] = newbutton

		WaitFuncObject:Wait()
	end

	local button = colormenu.ColorSelector
	GlobalJanitor:AddConnection(button.MouseButton1Up:Connect(function()
		local conn = ColorSelector.Open()
		conn.SetFirstColor(ActualBrickColor.Color)
		conn.ColorJanitor:AddConnection(conn.OnColorChanged.Event:Connect(function(Color)
			SetActualBrickColor(getClosestBrickColor(Color),true)
		end),nil,{})
		conn.ColorJanitor:AddConnection(colormenu.Changed:Connect(function(Property)
			if Property == "Visible" then
				conn.CloseConfirmando()
			end
		end),nil,{})
	end),nil,{Destruir = true})

	GlobalJanitor:AddConnection(Events.BrickColorChanged.Event:Connect(function()
		button.BackgroundColor3 = ActualBrickColor.Color
	end),nil,{Destruir = true})

	local Searcher = colormenu.Searcher.TextBox


	local searcher = colormenu.Searcher.TextBox
	local function SearchFunc()
		local text = string.lower(Searcher.Text)
		if text == "" then
			for Name, button in pairs(Buttons) do
				button.Visible = true
			end
		else
			for Name, button in pairs(Buttons) do
				button.Visible = string.find(tostring(Name),text,1,true) and true or false
			end
		end
	end
	GlobalJanitor:AddConnection(searcher.FocusLost:Connect(SearchFunc),nil,{Destruir = true})
	GlobalJanitor:AddConnection(searcher.Changed:Connect(function(p)
		if p == "Text" then
			SearchFunc()
		end
	end),nil,{Destruir = true})

end

--Menu de configuraciones, y tambien forma de ahorrar lineas de codigo en UI EZZ
do

	--Tools menu
	do
		local Page = ConfigurationsFuncs.GetPage("Tools")





		--[[
		
			Texto para la add tool
		
		]]

		local IgnoreInvisibleBlocksConn = ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Add tool configurations"
		)

		--ActualRotacionOffset

		local RotationOffsetConn = ConfigurationsFuncs.CreateVector3Setting(
			Page,
			"Rotation offset",
			"Determine the angle at which the block to be created is facing"
		)

		GlobalJanitor:AddConnection(
			RotationOffsetConn.OnVector3Changed.Event:Connect(function(NewVector3)
				RotationOffset = NewVector3
				Events.RotationOffsetChanged:Fire(NewVector3)
			end),nil,{Destruir = true}
		)
		RotationOffsetConn.Update(RotationOffset)

		GlobalJanitor:AddConnection(
			Events.RotationOffsetChanged.Event:Connect(function()
				RotationOffsetConn.Update(RotationOffset)
			end),nil,{Destruir = true}
		)

		--add tool changes rotation

		local AddtoolChangesRotation = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Add tool modifies the rotation of the model?",
			"",
			{
				"add",
			}
		)

		GlobalJanitor:AddConnection(
			AddtoolChangesRotation.StateChanged.Event:Connect(function(State)
				Configurations.AddToolsRoteTheModel = State
			end),nil,{Destruir = true}
		)
		AddtoolChangesRotation.SetState(Configurations.AddToolsRoteTheModel)

		--ignore invisible blocks

		local IgnoreInvisibleBlocksConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Ignore invisible blocks?",
			"The add tool and the destroy tool ignore invisible blocks.",
			{
				"add",
				"rote",
				"selection",
				"resize",
				"position",
				"recolor",
				"copycolor",
				"destroy",
			}
		)

		GlobalJanitor:AddConnection(
			IgnoreInvisibleBlocksConn.StateChanged.Event:Connect(function(State)
				IgnoreInvisibleBlocks = State
			end),nil,{Destruir = true}
		)
		IgnoreInvisibleBlocksConn.SetState(IgnoreInvisibleBlocks)

		--ignore piggy hitboxs

		local IgnoreModelsHitboxsConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Ignore Models Hitboxs?",
			"The add tool analyzes if there is any block that prevents the block from being created correctly, and if it finds one, it creates it in a distant position and moves it to the position it was pointing to.",
			{
				"add",
			}
		)

		GlobalJanitor:AddConnection(
			IgnoreModelsHitboxsConn.StateChanged.Event:Connect(function(State)
				IgnorePiggyHitboxs = State
			end),nil,{Destruir = true}
		)
		IgnoreModelsHitboxsConn.SetState(IgnorePiggyHitboxs)





		--[[
		
			configuraciones para la move tool
		
		]]

		local IgnoreInvisibleBlocksConn = ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Move tool configurations"
		)

		--movetoolstate
		local MoveToolStateConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Move tool is in local state?",
			"If true, the object's rotation will be taken into account; otherwise, it will be ignored.",
			{
				"position",
			}
		)

		GlobalJanitor:AddConnection(
			MoveToolStateConn.StateChanged.Event:Connect(function(State)
				MoveToolIsLocal = State
				Events.WorldStateChanged:Fire(State)
			end),nil,{Destruir = true}
		)
		MoveToolStateConn.SetState(MoveToolIsLocal)


		--[[
		
			configuraciones para la Resize tool
		
		]]

		local IgnoreInvisibleBlocksConn = ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Resize tool configurations"
		)

		--resize changes position
		local ResizeChangesPositionConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Resize in group mode?",
			"This allows you to stretch as a group when you activate proportional mode.",
			{
				"resize",
			}
		)

		GlobalJanitor:AddConnection(
			ResizeChangesPositionConn.StateChanged.Event:Connect(function(State)
				Configurations.EstirarProporcionalmenteEnGrupo = State
			end),nil,{Destruir = true}
		)
		ResizeChangesPositionConn.SetState(Configurations.EstirarProporcionalmenteEnGrupo)

		--resizear en ambos ejes
		local ResizeEnAmbosEjesConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Do you stretch on both axes?",
			"This allows you to stretch the block on the current axis and on the opposite axis.",
			{
				"resize",
			}
		)

		GlobalJanitor:AddConnection(
			ResizeEnAmbosEjesConn.StateChanged.Event:Connect(function(State)
				Configurations.EstirarEnAmbosEjes = State
			end),nil,{Destruir = true}
		)
		ResizeEnAmbosEjesConn.SetState(Configurations.EstirarEnAmbosEjes)

		--resizear en ambos ejes
		local ResizeProporcionalmente = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Stretch proportionally?",
			"By stretching the entire block proportionally, the size of the selected block will grow proportionally.",
			{
				"resize",
			}
		)

		GlobalJanitor:AddConnection(
			ResizeProporcionalmente.StateChanged.Event:Connect(function(State)
				Configurations.EstirarProporcionalmente = State
			end),nil,{Destruir = true}
		)
		ResizeProporcionalmente.SetState(Configurations.EstirarProporcionalmente)





		--[[
		
			configuraciones para la Rote tool
		
		]]

		local IgnoreInvisibleBlocksConn = ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Rote tool configurations"
		)

		--rotar desde el centro

		local RotateFromTheCenterConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Does it rotate from the center?",
			"If true, the rotation tool will rotate from the center.",
			{
				"rote",
			}
		)

		GlobalJanitor:AddConnection(
			RotateFromTheCenterConn.StateChanged.Event:Connect(function(State)
				Configurations.RotarseDesdeCentro = State
			end),nil,{Destruir = true}
		)
		RotateFromTheCenterConn.SetState(Configurations.RotarseDesdeCentro)		

		--Rotar cada elemento individualmente

		local RotateIndividualmenteConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Rotate each element individually?",
			"If true, the rotation tool will rotate each element individually in its own rotation.",
			{
				"rote",
			}
		)

		GlobalJanitor:AddConnection(
			RotateIndividualmenteConn.StateChanged.Event:Connect(function(State)
				Configurations.RotarIndividualmente = State
			end),nil,{Destruir = true}
		)
		RotateIndividualmenteConn.SetState(Configurations.RotarIndividualmente)	

		--ActualRotation

		local RotationConn = ConfigurationsFuncs.CreateSliderSetting(
			Page,
			"Rotation",
			"Set the rotation grid to Add and rotation tool",
			{
				"rote",
			},
			nil,
			2
		)

		RotationConn.Divisor = 10
		RotationConn.MinNumber = 0
		RotationConn.MaxNumber = 90
		local RotationTextBox = RotationConn.TextBox :: TextBox
		GlobalJanitor:AddConnection(
			RotationConn.NumberChanged.Event:Connect(function()
				ActualRotationGrid = RotationConn.Number
				RotationTextBox.Text = ActualRotationGrid
			end),nil,{Destruir = true}
		)
		GlobalJanitor:AddConnection(
			RotationTextBox.FocusLost:Connect(function()
				RotationConn.Update(tonumber(RotationTextBox.Text),true)
			end),nil,{Destruir = true}
		)
		RotationConn.Update(ActualRotationGrid)





		--[[
		
			configuraciones para el multiselector
		
		]]

		local IgnoreInvisibleBlocksConn = ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Multi selector configurations"
		)

		--Multi selector box
		local MultiSelectorBoxEnabledConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Is multiselector box enabled?",
			"If true, And the multi-selector is activated, clicking will create the multi selection box.",
			{
				"selection",
			}
		)

		GlobalJanitor:AddConnection(
			MultiSelectorBoxEnabledConn.StateChanged.Event:Connect(function(State)
				Configurations.MultiSelectorBoxEnabled = State
			end),nil,{Destruir = true}
		)
		MultiSelectorBoxEnabledConn.SetState(Configurations.MultiSelectorBoxEnabled)	

		--Multi selector box
		local MultiSelectorEnabledConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Is multi selection enabled?",
			"If multi selection is enabled, clicking on any object will select or deselect it.",
			{
				"selection",
			}
		)

		GlobalJanitor:AddConnection(
			MultiSelectorEnabledConn.StateChanged.Event:Connect(function(State)
				Configurations.MultiSelectionEnabled = State
			end),nil,{Destruir = true}
		)
		MultiSelectorEnabledConn.SetState(Configurations.MultiSelectionEnabled)	

		--MultiSelectorDistanceLimitConn
		local MultiSelectorDistanceLimitConn = ConfigurationsFuncs.CreateSliderSetting(
			Page,
			"Multi selector distance limit",
			"the maximum distance in studs that the multi selector will look to find blocks",
			{
				"selection",
				"position",
				"resize",
				"rote",
			}
		)

		MultiSelectorDistanceLimitConn.Divisor = 1
		MultiSelectorDistanceLimitConn.MinNumber = 100
		MultiSelectorDistanceLimitConn.MaxNumber = 1000
		local ReplicateionSpeedTextBox = MultiSelectorDistanceLimitConn.TextBox :: TextBox
		GlobalJanitor:AddConnection(
			MultiSelectorDistanceLimitConn.NumberChanged.Event:Connect(function()
				Configurations.MultiSelectorDistanceLimit = MultiSelectorDistanceLimitConn.Number*4.5
				ReplicateionSpeedTextBox.Text = MultiSelectorDistanceLimitConn.Number
			end),nil,{Destruir = true}
		)
		GlobalJanitor:AddConnection(
			ReplicateionSpeedTextBox.FocusLost:Connect(function()
				local number = tonumber(ReplicateionSpeedTextBox.Text) or (Configurations.MultiSelectorDistanceLimit/4.5)
				MultiSelectorDistanceLimitConn.Update(number,true)
			end),nil,{Destruir = true}
		)
		MultiSelectorDistanceLimitConn.Update(Configurations.MultiSelectorDistanceLimit/4.5,true)




		--[[
		
			configuraciones para la configuraciones generales
		
		]]

		local IgnoreInvisibleBlocksConn = ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"General configurations"
		)

		--toolgridstate

		local IgnoreToolGridConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Is Toolgrid taken into account?",
			"If true, the toolgrid and rotation grid will be taken into account in the tools."
		)

		GlobalJanitor:AddConnection(
			IgnoreToolGridConn.StateChanged.Event:Connect(function(State)
				ActualToolGridState = State
			end),nil,{Destruir = true}
		)
		IgnoreToolGridConn.SetState(ActualToolGridState)	

		--funcion de alineacion
		local SymetricFunctionConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Alinear",
			"Aligns moved and resized faces with nearby blocks.",
			{
				"position",
				"resize",
			},
			nil,
			5
		)

		GlobalJanitor:AddConnection(
			SymetricFunctionConn.StateChanged.Event:Connect(function(State)
				Configurations.Alinear = State
				Events.ConfigurationIsChanged:Fire("Alinear")
			end),nil,{Destruir = true}
		)
		SymetricFunctionConn.SetState(Configurations.Alinear)

		--funcion de precision
		local FuncionDePrecisionConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Precision mode?",
			"The movement, resizing, and other functions will be much smaller when moving",
			{
				"position",
				"resize",
				"rote",
			},
			nil,
			5
		)

		GlobalJanitor:AddConnection(
			FuncionDePrecisionConn.StateChanged.Event:Connect(function(State)
				Configurations.PrecisionMode = State
			end),nil,{Destruir = true}
		)
		FuncionDePrecisionConn.SetState(Configurations.PrecisionMode)

		--toolgrid

		local ToolGridConn = ConfigurationsFuncs.CreateSliderSetting(
			Page,
			"ToolGrid",
			"Set el toolgrid to all tools",
			{
				"position",
				"resize",
				"add",
			},
			nil,
			2
		)

		ToolGridConn.Divisor = 10
		ToolGridConn.MinNumber = 0
		ToolGridConn.MaxNumber = 100
		local TextBoxToolGrid = ToolGridConn.TextBox :: TextBox
		GlobalJanitor:AddConnection(
			ToolGridConn.NumberChanged.Event:Connect(function()
				ToolGrid = ToolGridConn.Number*4.5
				TextBoxToolGrid.Text = ToolGrid
			end),nil,{Destruir = true}
		)
		GlobalJanitor:AddConnection(
			TextBoxToolGrid.FocusLost:Connect(function()
				ToolGridConn.Update(tonumber(TextBoxToolGrid.Text),true)
			end)	,nil,{Destruir = true}
		)
		ToolGridConn.Update(ToolGrid)





		--[[
		
			configuraciones para la configuraciones generales
		
		]]

		local IgnoreInvisibleBlocksConn = ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Buttons for compability"
		)		

		--add block
		local AddBlockConn = ConfigurationsFuncs.CreateButtonSetting(
			Page,
			"Add block",
			"Create a block",
			{
				"add",
			},
			true,
			0
		)
		GlobalJanitor:AddConnection(
			AddBlockConn.ButtonClicked.Event:Connect(function()
				Events.ConfigurationIsChanged:Fire("AddBlock")
			end),nil,{Destruir = true}
		)

		--Duplicate
		local DuplicateButtonConn = ConfigurationsFuncs.CreateButtonSetting(
			Page,
			"Duplicate",
			"Duplicate the actual selection!",
			{
				"selection",
			}
		)
		GlobalJanitor:AddConnection(
			DuplicateButtonConn.ButtonClicked.Event:Connect(function()
				Events.ConfigurationIsChanged:Fire("DuplicateTask")
			end),nil,{Destruir = true}
		)	

		--delete
		local DeleteButtonConn = ConfigurationsFuncs.CreateButtonSetting(
			Page,
			"Delete",
			"Delete the actual selection!",
			{
				"selection",
			}
		)
		GlobalJanitor:AddConnection(
			DeleteButtonConn.ButtonClicked.Event:Connect(function()
				Events.ConfigurationIsChanged:Fire("DeleteTask")
			end),nil,{Destruir = true}
		)

		--Undo
		local UndoButtonConn = ConfigurationsFuncs.CreateButtonSetting(
			Page,
			"Undo",
			"Undo the actual selection!",
			{
				"selection",
			}
		)
		GlobalJanitor:AddConnection(
			UndoButtonConn.ButtonClicked.Event:Connect(function()
				Events.ConfigurationIsChanged:Fire("UndoTask")
			end),nil,{Destruir = true}
		)

		--Redo
		local RedoButtonConn = ConfigurationsFuncs.CreateButtonSetting(
			Page,
			"Redo",
			"Redo the actual selection!",
			{
				"selection",
			}
		)
		GlobalJanitor:AddConnection(
			RedoButtonConn.ButtonClicked.Event:Connect(function()
				Events.ConfigurationIsChanged:Fire("RedoTask")
			end),nil,{Destruir = true}
		)





		--[[
		
			Configuraciones para links
		
		]]

		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Links, i still don't understand the purpose of limits lol"
		)		

		--Remove links limits
		local RemoveLimitsConn = ConfigurationsFuncs.CreateButtonSetting(
			Page,
			"Remove links limits",
			"By pressing this button, the limits of all the links in piggy will be removed (it does not work with not gate, having 2 or more connections it does not work correctly :C)"
		)

		local function RemoveLinkLimitFunc(Link)
			if Link and Link.Parent then

				local ConfigurationsFolder = Link:FindFirstChild("Configuration")
				if not ConfigurationsFolder then return end

				local LinkConfiguration = ConfigurationsFolder:FindFirstChild("Link")
				if not LinkConfiguration then return end

				local Attribute = LinkConfiguration:GetAttribute("MaxLinks")
				if Attribute == nil then return end

				LinkConfiguration:SetAttribute("MaxLinks", math.huge)

			end
		end

		local RemoveLinksLimitWaitObject = WaitFunc.new(250)
		local function buttonfunc()
			Notification.Notify("Removing limits... \n Please wait", 3)
			for i, child in ipairs(BuildModel:GetChildren()) do
				RemoveLinksLimitWaitObject:Wait()
				RemoveLinkLimitFunc(child)
			end
			Notification.Notify("Limits removed!", 3)
		end
		GlobalJanitor:AddConnection(
			RemoveLimitsConn.ButtonClicked.Event:Connect(buttonfunc),nil,{Destruir = true}
		)	
		if Configurations.RemoveAutomaticallyLinksLimits then
			buttonfunc()
		end

		--Remover limites de links automaticamente
		local automaticallyremovelimitsConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Remove links limits automatically",
			"If you have this option enabled, when you place a link with connection limit then it will be removed automatically"
		)

		local JanitorRemoveLimit = Janitor.new("Remove links limits janitor")
		GlobalJanitor:AddJanitor(JanitorRemoveLimit,nil,{Destruir = true, DestruirTarget = true})
		GlobalJanitor:AddConnection(
			automaticallyremovelimitsConn.StateChanged.Event:Connect(function(State)
				Configurations.RemoveAutomaticallyLinksLimits = State
				JanitorRemoveLimit:Cleanup()
				if State then
					JanitorRemoveLimit:AddConnection(
						BuildModel.ChildAdded:Connect(function(Child)
							task.wait(1)
							if Child then
								RemoveLinkLimitFunc(Child)
							end
						end),nil,{Destruir = true}
					)
				end
			end),nil,{Destruir = true}
		)
		automaticallyremovelimitsConn.SetState(Configurations.RemoveAutomaticallyLinksLimits)	

		--Copiar configurations
		local CopyConfigurationsConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Copy configurations?",
			"If you have this option enabled, when you duplicate a model with configurations, the configurations will be copied to the new model"
		)

		GlobalJanitor:AddConnection(
			CopyConfigurationsConn.StateChanged.Event:Connect(function(State)
				Configurations.CopiarConfiguracionesAlDuplicar = State
			end),nil,{Destruir = true}
		)
		CopyConfigurationsConn.SetState(Configurations.CopiarConfiguracionesAlDuplicar)	

		--Copiar conexiones
		local CopyConnectionsConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Copy connections?",
			"If you have this option enabled, when you duplicate a link with connections, the connections will be copied to the new link"
		)

		GlobalJanitor:AddConnection(
			CopyConnectionsConn.StateChanged.Event:Connect(function(State)
				Configurations.CopiarConexionesAlDuplicar = State
			end),nil,{Destruir = true}
		)
		CopyConnectionsConn.SetState(Configurations.CopiarConexionesAlDuplicar)	

		--Copiar conexiones internas a internas
		local CopyInternalConnectionsConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"internal to internal?",
			"If you have this option activated, and you copy a group of links, all connections between that group will be copied"
		)

		GlobalJanitor:AddConnection(
			CopyInternalConnectionsConn.StateChanged.Event:Connect(function(State)
				Configurations.CopiarConexionesDeInteriorAInterior = State
			end),nil,{Destruir = true}
		)
		CopyInternalConnectionsConn.SetState(Configurations.CopiarConexionesDeInteriorAInterior)	

		--Copiar conexiones externas a internas
		local CopyExternalToInternalConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"external to internal?",
			"If you duplicate a group of links while you have this option activated, all connections outside the group will be reconnected to the links in the group"
		)

		GlobalJanitor:AddConnection(
			CopyExternalToInternalConn.StateChanged.Event:Connect(function(State)
				Configurations.CopiarConexionesDeExteriorAinterior = State
			end),nil,{Destruir = true}
		)
		CopyExternalToInternalConn.SetState(Configurations.CopiarConexionesDeExteriorAinterior)	

		--Copiar conexiones internas a externas
		local CopyInternalToExternalConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"internal to external?",
			"If you duplicate a link group while you have this option activated, all connections within the group that connected outside the group will be reconnected"
		)

		GlobalJanitor:AddConnection(
			CopyInternalToExternalConn.StateChanged.Event:Connect(function(State)
				Configurations.CopiarConexionesDeInteriorAExterior = State
			end),nil,{Destruir = true}
		)
		CopyInternalToExternalConn.SetState(Configurations.CopiarConexionesDeInteriorAExterior)	


		local EstadosAnteriores = GeneralPoolObject:GetArray()
		GlobalJanitor:AddConnection(
			ControlsManager.PressingKeysIsChanged.Event:Connect(function()


				--resizear de ambos ejes
				if 
					ControlsManager.CheckIfIsPressing(Controls.ResizeBothSides) 
				then
					if EstadosAnteriores.resizeBothSides == nil then
						EstadosAnteriores.resizeBothSides = Configurations.EstirarEnAmbosEjes
					end
					ResizeEnAmbosEjesConn.SetState(not EstadosAnteriores.resizeBothSides)
				elseif EstadosAnteriores.resizeBothSides ~= nil then
					ResizeEnAmbosEjesConn.SetState(EstadosAnteriores.resizeBothSides)
					EstadosAnteriores.resizeBothSides = nil
				end

				--resizear proporcionalmente
				if 
					ControlsManager.CheckIfIsPressing(Controls.ResizeProportionally)
					and not BoxDragActive
				then
					if EstadosAnteriores.ResizeProportionally == nil then
						EstadosAnteriores.ResizeProportionally = Configurations.EstirarProporcionalmente
					end
					ResizeProporcionalmente.SetState(not EstadosAnteriores.ResizeProportionally)
				elseif EstadosAnteriores.ResizeProportionally ~= nil then
					ResizeProporcionalmente.SetState(EstadosAnteriores.ResizeProportionally)
					EstadosAnteriores.ResizeProportionally = nil
				end


				--Quitar toolgrid
				if 
					ControlsManager.CheckIfIsPressing(Controls.RemoveToolgrid)
				then
					if EstadosAnteriores.RemoveToolgrid == nil then
						EstadosAnteriores.RemoveToolgrid = ActualToolGridState
					end
					IgnoreToolGridConn.SetState(not EstadosAnteriores.RemoveToolgrid)
				elseif EstadosAnteriores.RemoveToolgrid ~= nil then
					IgnoreToolGridConn.SetState(EstadosAnteriores.RemoveToolgrid)
					EstadosAnteriores.RemoveToolgrid = nil
				end


				--Activar multi selection box
				if 
					ControlsManager.CheckIfIsPressing(Controls.MultiSelectBox)
				then
					if EstadosAnteriores.MultiSelectBox == nil then
						EstadosAnteriores.MultiSelectBox = Configurations.MultiSelectorBoxEnabled
					end
					MultiSelectorBoxEnabledConn.SetState(not EstadosAnteriores.MultiSelectBox)
				elseif EstadosAnteriores.MultiSelectBox ~= nil then
					MultiSelectorBoxEnabledConn.SetState(EstadosAnteriores.MultiSelectBox)
					EstadosAnteriores.MultiSelectBox = nil
				end


				--Activar multi selection
				if 
					ControlsManager.CheckIfIsPressing(Controls.MultiSelect)
				then
					SetTextOfSelectedTargerts()
					if EstadosAnteriores.MultiSelect == nil then
						EstadosAnteriores.MultiSelect = Configurations.MultiSelectionEnabled
					end
					MultiSelectorEnabledConn.SetState(not EstadosAnteriores.MultiSelect)
				elseif EstadosAnteriores.MultiSelect ~= nil then
					UIFuncs.CloseExtraInformation()
					MultiSelectorEnabledConn.SetState(EstadosAnteriores.MultiSelect)
					EstadosAnteriores.MultiSelect = nil
				end

				--alternar Alinear (temporal; ignorar si Ctrl o Undo esta pulsado)
				local UndoShortcutHeld = ControlsManager.CheckIfIsPressing(Controls.Undo)
					or ControlsManager.CheckIfIsPressing({Enum.KeyCode.LeftControl})
					or ControlsManager.CheckIfIsPressing({Enum.KeyCode.RightControl})
				if 
					ControlsManager.CheckIfIsPressing(Controls.ChangeMovementToCursor) and not UndoShortcutHeld
				then
					if EstadosAnteriores.ChangeMovementToCursor == nil then
						EstadosAnteriores.ChangeMovementToCursor = Configurations.Alinear
					end
					SymetricFunctionConn.SetState(not EstadosAnteriores.ChangeMovementToCursor)
				elseif EstadosAnteriores.ChangeMovementToCursor ~= nil then
					SymetricFunctionConn.SetState(EstadosAnteriores.ChangeMovementToCursor)
					EstadosAnteriores.ChangeMovementToCursor = nil
				end

				--Rotar desde el centro
				if 
					ControlsManager.CheckIfIsPressing(Controls.RotateFromTheCenter)
				then
					if EstadosAnteriores.RotateFromTheCenter == nil then
						EstadosAnteriores.RotateFromTheCenter = Configurations.RotarseDesdeCentro
					end
					RotateFromTheCenterConn.SetState(not EstadosAnteriores.RotateFromTheCenter)
				elseif EstadosAnteriores.RotateFromTheCenter ~= nil then
					RotateFromTheCenterConn.SetState(EstadosAnteriores.RotateFromTheCenter)
					EstadosAnteriores.RotateFromTheCenter = nil
				end

				--Rotar individualmente
				if 
					ControlsManager.CheckIfIsPressing(Controls.RotateIndividually)
					and not BoxDragActive
				then
					if EstadosAnteriores.RotateIndividually == nil then
						EstadosAnteriores.RotateIndividually = Configurations.RotarIndividualmente
					end
					RotateIndividualmenteConn.SetState(not EstadosAnteriores.RotateIndividually)
				elseif EstadosAnteriores.RotateIndividually ~= nil then
					RotateIndividualmenteConn.SetState(EstadosAnteriores.RotateIndividually)
					EstadosAnteriores.RotateIndividually = nil
				end

				--Redo
				if 
					ControlsManager.CheckIfIsPressingAndNew(Controls.Redo)
				then
					RedoButtonConn.ArtificialClick()
				end

				--Undo
				if 
					ControlsManager.CheckIfIsPressingAndNew(Controls.Undo)
				then
					UndoButtonConn.ArtificialClick()
				end

				--Duplicate
				if 
					ControlsManager.CheckIfIsPressingAndNew(Controls.Duplicate)
				then
					DuplicateButtonConn.ArtificialClick()
				end

				--Delete
				if 
					ControlsManager.CheckIfIsPressingAndNew(Controls.Delete)
				then
					DeleteButtonConn.ArtificialClick()
				end

			end),nil,{Destruir = true}
		)
	end

	--Keys menu
	do
		local Page = ConfigurationsFuncs.GetPage("Keys")
		local AccessButton = ConfigurationsFuncs.GetTag("Keys")

		if Mobile.IsMobile() then
			Page.Visible = false
			AccessButton.Visible = false
		else
			Page.Visible = true
			AccessButton.Visible = true


		--[[
		
			Explicador de backspadce
		
		]]
			ConfigurationsFuncs.CreateTextSetting(
				Page,
				"Press Backspace to remove the keybind"
			)

		--[[
		
			Separador
		
		]]
			ConfigurationsFuncs.CreateSeparatorSetting(
				Page,
				"Resize keybinds"
			)

		--[[
		
			Redimensionar de forma proporcional
		
		]]
			local ResizeProportionallyConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Resize in proportional mode",
				"The resizing tool will resize on all axes."
			)
			GlobalJanitor:AddConnection(ResizeProportionallyConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.ResizeProportionally = NewKeys
			end),nil,{Destruir = true})
			ResizeProportionallyConn.Update(Controls.ResizeProportionally)

		--[[
		
			Redimensionar de ambos lados
		
		]]
			local ResizeBothSidesConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Resize both sides",
				"The resizing tool will also resize on the opposite axis."
			)
			GlobalJanitor:AddConnection(ResizeBothSidesConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.ResizeBothSides = NewKeys
			end),nil,{Destruir = true})
			ResizeBothSidesConn.Update(Controls.ResizeBothSides)

		--[[
		
			Separador
		
		]]
			ConfigurationsFuncs.CreateSeparatorSetting(
				Page,
				"Rotate keybinds"
			)

		--[[
		
			Rotar en eje Y
		
		]]
			local RotateYConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Rotate around the Y axis",
				""
			)
			GlobalJanitor:AddConnection(RotateYConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.RotateY = NewKeys
			end),nil,{Destruir = true})
			RotateYConn.Update(Controls.RotateY)

		--[[
		
			Rotar en eje X
		
		]]
			local RotateXConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Rotate around the X axis",
				""
			)
			GlobalJanitor:AddConnection(RotateXConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.RotateX = NewKeys
			end),nil,{Destruir = true})
			RotateXConn.Update(Controls.RotateX)

		--[[
		
			Rotar en eje Z
		
		]]
			local RotateZConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Rotate around the Z axis",
				""
			)
			GlobalJanitor:AddConnection(RotateZConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.RotateZ = NewKeys
			end),nil,{Destruir = true})
			RotateZConn.Update(Controls.RotateZ)

		--[[
		
			rotar individeualmente
		
		]]
			local RotateIndividuallyConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Rotate individually",
				""
			)
			GlobalJanitor:AddConnection(RotateIndividuallyConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.RotateIndividually = NewKeys
			end),nil,{Destruir = true})
			RotateIndividuallyConn.Update(Controls.RotateIndividually)

		--[[
		
			rotar desde centro
		
		]]
			local RotarCenterConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Rotate from the center",
				""
			)
			GlobalJanitor:AddConnection(RotarCenterConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.RotateFromTheCenter = NewKeys
			end),nil,{Destruir = true})
			RotarCenterConn.Update(Controls.RotateFromTheCenter)

		--[[
		
			Separador
		
		]]
			ConfigurationsFuncs.CreateSeparatorSetting(
				Page,
				"Extra"
			)

		--[[
		
			duplicar
		
		]]
			local DuplicarConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Duplicate",
				"If you activate this combination while there is a selection, all the selected blocks will be cloned"
			)
			GlobalJanitor:AddConnection(DuplicarConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.Duplicate = NewKeys
			end),nil,{Destruir = true})
			DuplicarConn.Update(Controls.Duplicate)

		--[[
		
			duplicar
		
		]]
			local SelectTargetedBlockConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Select Targeted Block",
				"If you activate this combination while you have the add tool, you will copy the clicked block"
			)
			GlobalJanitor:AddConnection(SelectTargetedBlockConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.SelectTargetedBlock = NewKeys
			end),nil,{Destruir = true})
			SelectTargetedBlockConn.Update(Controls.SelectTargetedBlock)

		--[[
		
			eliminar
		
		]]
			local DeleteConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Delete",
				"If you activate this combination while there is a selection, all selected blocks will be deleted"
			)
			GlobalJanitor:AddConnection(DeleteConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.Delete = NewKeys
			end),nil,{Destruir = true})
			DeleteConn.Update(Controls.Delete)

		--[[
		
			DisableToolGrid
		
		]]
			local DisableToolGrid = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Disable tool grid",
				"If you activate this combination, the toolgrid will be deactivated"
			)
			GlobalJanitor:AddConnection(DisableToolGrid.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.RemoveToolgrid = NewKeys
			end),nil,{Destruir = true})
			DisableToolGrid.Update(Controls.RemoveToolgrid)

		--[[
		
			move tool configurations
		
		]]
			ConfigurationsFuncs.CreateSeparatorSetting(
				Page,
				"Move tool keys"
			)

		--[[
		
			Alinear
		
		]]
			local BlockToCursorConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Alinear",
				"If you press this combination, the move tool's alignment is toggled."
			)
			GlobalJanitor:AddConnection(BlockToCursorConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.ChangeMovementToCursor = NewKeys
			end),nil,{Destruir = true})
			BlockToCursorConn.Update(Controls.ChangeMovementToCursor)

		--[[
		
			multi selector configuraciones
		
		]]
			ConfigurationsFuncs.CreateSeparatorSetting(
				Page,
				"Multi selector controls"
			)

		--[[
		
			multi selector box
		
		]]
			local MultiSelectorBoxConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Multi Selector box",
				"If you activate this combination and then click, a box will be created that will select everything that is in the"
			)
			GlobalJanitor:AddConnection(MultiSelectorBoxConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.MultiSelectBox = NewKeys
			end),nil,{Destruir = true})
			MultiSelectorBoxConn.Update(Controls.MultiSelectBox)

		--[[
		
			multi selector box: modo replace con Alt
		
		]]
			local MultiSelectorBoxReplaceConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Multi Selector box: replace mode",
				"If held while dragging the selection box, the box replaces the selection instead of adding"
			)
			GlobalJanitor:AddConnection(MultiSelectorBoxReplaceConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.MultiSelectBoxReplace = NewKeys
			end),nil,{Destruir = true})
			MultiSelectorBoxReplaceConn.Update(Controls.MultiSelectBoxReplace)

		--[[
		
			multi selector
		
		]]
			local MultiSelector = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Multi Selector",
				"If the key combination is activated and you click a block, it will be added to the selection"
			)
			GlobalJanitor:AddConnection(MultiSelector.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.MultiSelect = NewKeys
			end),nil,{Destruir = true})
			MultiSelector.Update(Controls.MultiSelect)

		--[[
		
			Separador
		
		]]
			ConfigurationsFuncs.CreateSeparatorSetting(
				Page,
				"undo and redo"
			)

		--[[
		
			undo controles
		
		]]
			local UndoConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Undo",
				""
			)
			GlobalJanitor:AddConnection(UndoConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.Undo = NewKeys
			end),nil,{Destruir = true})
			UndoConn.Update(Controls.Undo)

		--[[
		
			undo controles
		
		]]
			local RedoConn = ConfigurationsFuncs.CreateKeybindSetting(
				Page,
				"Redo",
				""
			)
			GlobalJanitor:AddConnection(RedoConn.OnControlChanged.Event:Connect(function(NewKeys)
				Controls.Redo = NewKeys
			end),nil,{Destruir = true})
			RedoConn.Update(Controls.Redo)
		end

	end

	--Customize menu
	do
		local Page = ConfigurationsFuncs.GetPage("Customize")

		--[[
		
			Disable piggy menu
		
		]]
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Disable piggy menu"
		)

		--Piggy tools
		if not RunService:IsStudio() then
			local BuildModeActiveValue = ReplicatedStorage:WaitForChild("BuildModeActive")
			local PiggyBuildToolsConn = ConfigurationsFuncs.CreateBooleanSetting(
				Page,
				"Piggy build tools UI",
				""
			)

			GlobalJanitor:AddConnection(
				PiggyBuildToolsConn.StateChanged.Event:Connect(function(State)
					Configurations.BuildToolsEnabled = State
					BuildModeActiveValue.Value = State
				end),nil,{Destruir = true}
			)
			PiggyBuildToolsConn.SetState(Configurations.BuildToolsEnabled)

			GlobalJanitor:AddConnection(BuildModeActiveValue.Changed:Connect(function(Value)
				Configurations.BuildToolsEnabled = Value
				PiggyBuildToolsConn.SetState(Value)
			end),nil,{Destruir = true})
		end

		--[[
		
			Separator Colors
		
		]]
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Color"
		)

		local TableToCheck = GeneralPoolObject:GetArray()

		local function CreateColorConfiguration(TagName,Text,Description,PropertyName)
			local ColorConn = ConfigurationsFuncs.CreateColor3Setting(
				Page,
				Text,
				Description
			)

			GlobalJanitor:AddConnection(ColorConn.OnColorChanged.Event:Connect(function(Color)
				Configurations[TagName] = Color
				for i, child in ipairs(CollectionService:GetTagged(TagName)) do
					if not child then continue end
					child[PropertyName] = Color
				end
			end),nil,{Destruir = true})
			ColorConn.SetColor(Configurations[TagName])

			table.insert(TableToCheck,{
				TagName,
				PropertyName
			})
		end

		local function CreateTransparencyConfiguration(TagName,Text,Description,PropertyName)
			local TransparencyConn = ConfigurationsFuncs.CreateSliderSetting(
				Page,
				Text,
				Description
			)

			TransparencyConn.Divisor = 1000
			TransparencyConn.MinNumber = 0
			TransparencyConn.MaxNumber = 1
			local function Transparency1Upd()
				local trans = Configurations[TagName]
				for i, child in ipairs(CollectionService:GetTagged(TagName)) do
					if not child then continue end
					child[PropertyName] = trans
				end
			end
			local TextBoxTransparency1 = TransparencyConn.TextBox :: TextBox
			GlobalJanitor:AddConnection(TransparencyConn.NumberChanged.Event:Connect(function()
				Configurations[TagName] = TransparencyConn.Number
				TextBoxTransparency1.Text = Configurations[TagName]
				Transparency1Upd()
			end),nil,{Destruir = true})
			GlobalJanitor:AddConnection(TextBoxTransparency1.FocusLost:Connect(function()
				TransparencyConn.Update(tonumber(TextBoxTransparency1.Text),true)
			end),nil,{Destruir = true})
			TransparencyConn.Update(Configurations[TagName])

			table.insert(TableToCheck,{
				TagName,
				PropertyName
			})
		end

		--[[
			Color 1
		]]
		CreateColorConfiguration(
			"UIColor1",
			"Base color",
			"",
			"BackgroundColor3"
		)

		--[[
			Color 2
		]]
		CreateColorConfiguration(
			"UIColor2",
			"Darkening color",
			"",
			"BackgroundColor3"
		)

		--[[
			Color 2
		]]
		CreateColorConfiguration(
			"BarColor",
			"bar color",
			"",
			"BackgroundColor3"
		)

		--[[
			Color 2
		]]
		CreateColorConfiguration(
			"NotificationColor",
			"Notifications colors",
			"",
			"BackgroundColor3"
		)
		--[[
		
			Separator Transparencys
		
		]]
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Transparencys"
		)

		--[[
			Transparency 1
		]]
		CreateTransparencyConfiguration(
			"UITransparency1",
			"Base transparency",
			"",
			"BackgroundTransparency"
		)

		--[[
			Transparency 2
		]]
		CreateTransparencyConfiguration(
			"UITransparency2",
			"Darkening transparencys",
			"",
			"BackgroundTransparency"
		)

		--[[
			transparency bars
		]]
		CreateTransparencyConfiguration(
			"BarTransparency",
			"Bar transparency",
			"",
			"ScrollBarImageTransparency"
		)

		--[[
			notification background transparency
		]]
		CreateTransparencyConfiguration(
			"NotificationTransparency",
			"Notification transparency",
			"",
			"BackgroundTransparency"
		)

		--notifications settings

		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Notification settings"
		)


		local NotificationMinDurationConn = ConfigurationsFuncs.CreateSliderSetting(
			Page,
			"Notification min duration",
			"Set a min notification time"
		)

		NotificationMinDurationConn.Divisor = 10
		NotificationMinDurationConn.MinNumber = 0
		NotificationMinDurationConn.MaxNumber = 60
		local TextBoxTransparency1 = NotificationMinDurationConn.TextBox :: TextBox
		GlobalJanitor:AddConnection(NotificationMinDurationConn.NumberChanged.Event:Connect(function()
			Configurations["NotificationMinLifetime"] = NotificationMinDurationConn.Number
			TextBoxTransparency1.Text = Configurations["NotificationMinLifetime"]
		end),nil,{Destruir = true})
		GlobalJanitor:AddConnection(TextBoxTransparency1.FocusLost:Connect(function()
			NotificationMinDurationConn.Update(tonumber(TextBoxTransparency1.Text),true)
		end),nil,{Destruir = true})
		NotificationMinDurationConn.Update(Configurations["NotificationMinLifetime"])

		local NotificationSoundIdConn = ConfigurationsFuncs.createTextBoxSetting(
			Page,
			"Notification sound id",
			"Put the sound id you want to use"
		)
		GlobalJanitor:AddConnection(
			NotificationSoundIdConn.TextBox.FocusLost:Connect(function()
				local Number = tonumber(NotificationSoundIdConn.TextBox.Text)
				if not Number then 
					Notification.Notify("Invalid sound id",3)
					return
				end
				Configurations.NotificationSound = Number
				Notification.Notify("Sound assigned!",3)
			end),nil,{Destruir = true}
		)
		NotificationSoundIdConn.TextBox.Text = Configurations.NotificationSound

		GlobalJanitor:AddConnection(
			ScreenGui.DescendantAdded:Connect(function(Child)
				for i, Information in ipairs(TableToCheck) do
					if Child:HasTag(Information[1]) then
						Child[Information[2]] = Configurations[Information[1]]
					end
				end
			end),nil,{Destruir = true}
		)

		--tools
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Tools colors"
		)

		local function ConfigureToolColor(Name,Description,Tag)

			local ColorConnEzz = ConfigurationsFuncs.CreateColor3Setting(
				Page,
				Name,
				Description
			)

			GlobalJanitor:AddConnection(ColorConnEzz.OnColorChanged.Event:Connect(function(Color)
				Configurations[Tag] = Color
				if OnSelectionColorChanged then
					OnSelectionColorChanged(Tag, Color)
				end
			end),nil,{Destruir = true})

			ColorConnEzz.SetColor(Configurations[Tag])
		end

		--Add
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Add tool"
		)
		ConfigureToolColor(
			"Add base color",
			"",
			"addBaseColor"
		)

		--Copy
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Copy color tool"
		)
		ConfigureToolColor(
			"Copy color base color",
			"",
			"copycolorBaseColor"
		)

		--destroy
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Destroy tool"
		)
		ConfigureToolColor(
			"destroy base color",
			"",
			"destroyBaseColor"
		)

		--Position
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Position tool"
		)
		ConfigureToolColor(
			"Position base color",
			"",
			"positionBaseColor"
		)
		ConfigureToolColor(
			"Position selected color",
			"",
			"positionSelectedColor"
		)
		ConfigureToolColor(
			"Position handles color",
			"",
			"positionHandlesColor"
		)

		--resize
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Resize tool"
		)
		ConfigureToolColor(
			"Resize base color",
			"",
			"resizeBaseColor"
		)
		ConfigureToolColor(
			"Resize selected color",
			"",
			"resizeSelectedColor"
		)
		ConfigureToolColor(
			"Resize handles color",
			"",
			"resizeHandlesColor"
		)

		--selection
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Selection tool"
		)
		ConfigureToolColor(
			"Selection base color",
			"",
			"selectionBaseColor"
		)
		ConfigureToolColor(
			"Selection selected color",
			"",
			"selectionSelectedColor"
		)

		--rote
		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Rote tool"
		)
		ConfigureToolColor(
			"Rote base color",
			"",
			"roteBaseColor"
		)
		ConfigureToolColor(
			"Rote selected color",
			"",
			"roteSelectedColor"
		)


	end


	local NotificationMenu
	do
		NotificationMenu = ConfigurationsFuncs.CreateMenu(
			"Notifications logs",
			""
		)
		local Page = NotificationMenu.Scroll
		NotificationMenu.Instance.Visible = false
		NotificationMenu.SetDestroyMode(false)
		SaveFramesData.RestoreFramePosition(NotificationMenu.Instance,"NotificationMenu",{
			"Position",
			"Size",
			"AnchorPoint",
			"Visible",
		})

		local NotificationsTable = {}
		local ActualOrder = 10000*10000

		GlobalJanitor:AddConnection(
			Notification.OnNotificationLaunched.Event:Connect(function(Text,TextColor)
				local text = ConfigurationsFuncs.CreateTextSetting(
					Page,
					Text
				)
				ActualOrder -= 1
				text.Instance.Label.TextColor3 = TextColor or text.Instance.Label.TextColor3
				text.Instance.LayoutOrder = ActualOrder

				NotificationsTable[#NotificationsTable+1] = text.Instance
				local ToRemove = #NotificationsTable-Configurations.MaxNotificationLog
				if ToRemove > 0 then
					for i = 1, ToRemove do
						local NotificationToRemove = NotificationsTable[1]
						table.remove(NotificationsTable,1)
						NotificationToRemove:Destroy()
					end
				end
			end),nil,{Destruir = true}
		)
	end

	--Map information
	local MapInfo
	do
		if not RunService:IsStudio() then
			MapInfo = ConfigurationsFuncs.CreateMenu(
				"Map information",
				""
			)
			local Page = MapInfo.Scroll
			MapInfo.Instance.Visible = false
			MapInfo.SetDestroyMode(false)
			SaveFramesData.RestoreFramePosition(MapInfo.Instance,"MapInfo",{
				"Position",
				"Size",
				"AnchorPoint",
				"Visible",
			})

			local RatingValue = ReplicatedStorage:FindFirstChild("Rating")
			local OwnerUsernameValue = ReplicatedStorage:FindFirstChild("OwnerUsername")
			local AnteriorLikesValue = RatingValue.Value

			local Values = {
				{
					"Actual likes: ",
					RatingValue,
					function(NewValue)
						if Configurations.NotificacionAlPlayerLikear then

							if NewValue > AnteriorLikesValue then
								Notification.Notify(
									"A player Liked the game, new likes: " .. tostring(NewValue),
									5,
									Color3.new(0.666667, 1, 0.498039)
								)
							else
								Notification.Notify(
									"A player unliked the game, new likes: " .. tostring(NewValue),
									5,
									Color3.new(1, 0.203922, 0.203922)
								)
							end

						end
						AnteriorLikesValue = NewValue
					end,
				},
				{
					"Map owner: ",
					OwnerUsernameValue
				},
				{
					"Actual map slot: ",
					ReplicatedStorage:FindFirstChild("CurrentMapSlot")
				},
				{
					"Actual Map Name: ",
					ReplicatedStorage:FindFirstChild("CurrentMapName")
				},
				{
					"Discoverable state: ",
					ReplicatedStorage:FindFirstChild("Discoverable")
				},
				{
					"Actual privacy mode: ",
					ReplicatedStorage:FindFirstChild("ServerPrivacyMode")
				},
			}

			for i, v in ipairs(Values) do
				local Text = v[1]
				local Value = v[2] :: NumberValue
				local Func = v[3]
				local TextConn = ConfigurationsFuncs.CreateTextSetting(
					Page,
					Text .. tostring(Value.Value)
				)
				GlobalJanitor:AddConnection(Value.Changed:Connect(function(ValueNew)
					TextConn.SetText(Text .. tostring(ValueNew))
					if Func then
						Func(ValueNew)
					end
				end),nil,{Destruir = true})
			end

			local Text = "Players in server: "
			local PlayersInServerConn = ConfigurationsFuncs.CreateTextSetting(
				Page,
				Text .. tostring(#Players:GetChildren())
			)
			local AnteriorValueOwner = (Players:FindFirstChild(OwnerUsernameValue.Value) ~= nil)
			local OwnerIsInServer = ConfigurationsFuncs.CreateTextSetting(
				Page,
				"Owner is in server: " .. tostring(AnteriorValueOwner)
			)
			local function GetPLayersInServer()
				task.wait(0.1)
				PlayersInServerConn.SetText(Text .. tostring(#Players:GetChildren()))
				local ValueOwner = (Players:FindFirstChild(OwnerUsernameValue.Value) ~= nil)
				if ValueOwner ~= AnteriorValueOwner then
					if ValueOwner then
						Notification.Notify(
							"Owner joined the server",
							5,
							Color3.new(0.666667, 1, 0.498039)
						)
					else
						Notification.Notify(
							"Owner left the server",
							5,
							Color3.new(1, 0.203922, 0.203922)
						)
					end
				end
				AnteriorValueOwner = ValueOwner
				OwnerIsInServer.SetText("Owner is in server: " .. tostring(ValueOwner))
			end
			GlobalJanitor:AddConnection(Players.PlayerAdded:Connect(function(Player)
				GetPLayersInServer()
				if Configurations.NOtificacionAlPlayerEntrar then
					Notification.Notify(
						tostring(Player.Name) .. " joined the server, new players: " .. tostring(#Players:GetPlayers()),
						5,
						Color3.new(0.666667, 1, 0.498039)
					)
				end
			end),nil,{Destruir = true})
			GlobalJanitor:AddConnection(Players.PlayerRemoving:Connect(function(Player)
				GetPLayersInServer()
				if Configurations.NOtificacionAlPlayerEntrar then
					Notification.Notify(
						tostring(Player.Name) .. " left the server, new players: " .. tostring(#Players:GetPlayers()),
						5,
						Color3.new(1, 0.203922, 0.203922)
					)
				end
			end),nil,{Destruir = true})

			local GetNotificationByPlayers = ConfigurationsFuncs.CreateBooleanSetting(
				Page,
				"Get Notification for Players?",
				"If you want to get a notification when a player joins or leaves the server, you can enable this option"
			)

			GlobalJanitor:AddConnection(
				GetNotificationByPlayers.StateChanged.Event:Connect(function(State)
					Configurations.NOtificacionAlPlayerEntrar = State
				end),nil,{Destruir = true}
			)
			GetNotificationByPlayers.SetState(Configurations.NOtificacionAlPlayerEntrar)	

			local GetNotificationByPlayers = ConfigurationsFuncs.CreateBooleanSetting(
				Page,
				"Get Notification for likes?",
				"If you want to get a notification when a player likes or dislikes the map, you can enable this option"
			)

			GlobalJanitor:AddConnection(
				GetNotificationByPlayers.StateChanged.Event:Connect(function(State)
					Configurations.NotificacionAlPlayerLikear = State
				end),nil,{Destruir = true}
			)
			GetNotificationByPlayers.SetState(Configurations.NotificacionAlPlayerLikear)

			table.clear(Values)
		end
	end

	--ban
	local banMenu
	do
		banMenu = ConfigurationsFuncs.CreateMenu(
			"Ban",
			""
		)
		local Page = banMenu.Scroll
		banMenu.Instance.Visible = false
		banMenu.SetDestroyMode(false)
		SaveFramesData.RestoreFramePosition(banMenu.Instance,"banMenu",{
			"Position",
			"Size",
			"AnchorPoint",
			"Visible",
		})

		local BanJanitor = Janitor.new("ban janitor")
		GlobalJanitor:AddJanitor(BanJanitor,nil,{Destruir = true, DestruirTarget = true})

		local minimodule = GeneralPoolObject:GetArray()

		function minimodule.UpdatePlayersBanned()
			BanJanitor:Cleanup()
			for i, child in ipairs(Configurations.BannedPlayers) do
				local inf = ConfigurationsFuncs.CreateButtonSetting(
					Page,
					tostring(Players:GetNameFromUserIdAsync(child)),
					"Press to remove"	
				)
				BanJanitor:AddInstance(inf.Instance,nil,{})
				BanJanitor:AddConnection(inf.ButtonClicked.Event:Connect(function()
					minimodule.RemovePlayerFromBan(child)
				end),nil,{})
				inf.Button.Value.Text = "Unban"
				local realplayer = Players:GetPlayerByUserId(child)
				if realplayer then
					RemotesSimplificados.KickPlayer(realplayer)
				end
			end
		end

		function minimodule.AddPlayerToBan(Player:number)
			local index = table.find(Configurations.BannedPlayers,Player)
			if not index then
				table.insert(Configurations.BannedPlayers,Player)
				minimodule.UpdatePlayersBanned()
			end
		end

		function minimodule.RemovePlayerFromBan(Player:number)
			local index = table.find(Configurations.BannedPlayers,Player)
			if index then
				table.remove(Configurations.BannedPlayers,index)
				minimodule.UpdatePlayersBanned()
			end
		end

		GlobalJanitor:AddConnection(Events.OnPlayerBanned.Event:Connect(function(PlayerTargeted)
			minimodule.AddPlayerToBan(PlayerTargeted.UserId)
		end),nil,{Destruir = true})

		local BanBox = ConfigurationsFuncs.createTextBoxSetting(
			Page,
			"Ban player",
			"Type player name or id"
		)
		local realtextbox = BanBox.TextBox
		GlobalJanitor:AddConnection(realtextbox.FocusLost:Connect(function()
			local InformacionDada = realtextbox.Text
			local ID
			local number = tonumber(InformacionDada)
			if tonumber(number) then
				if Players:GetNameFromUserIdAsync(tonumber(number)) ~= nil then
					ID = tonumber(number)
				end
			else
				ID = Players:GetUserIdFromNameAsync(InformacionDada)

			end
			if ID then
				minimodule.AddPlayerToBan(ID)
			end
		end),nil,{Destruir = true})
		GlobalJanitor:AddConnection(Players.PlayerAdded:Connect(function(Player)
			if table.find(Configurations.BannedPlayers,Player.UserId) then
				RemotesSimplificados.KickPlayer(Player)
			end
		end),nil,{Destruir = true})

		ConfigurationsFuncs.CreateSeparatorSetting(Page,"Banned players")
		minimodule.UpdatePlayersBanned()

	end

	--notes
	local NotesMenu
	do
		NotesMenu = ConfigurationsFuncs.CreateMenu(
			"Notes",
			""
		)
		local Page = NotesMenu.Scroll
		NotesMenu.Instance.Visible = false
		SaveFramesData.RestoreFramePosition(NotesMenu.Instance,"NotesMenu",{
			"Position",
			"Size",
			"AnchorPoint",
			"Visible",
		})
		NotesMenu.SetDestroyMode(false)

		local WaypointsJanitor = Janitor.new("notes janitor")
		GlobalJanitor:AddJanitor(WaypointsJanitor,nil,{Destruir = true, DestruirTarget = true})

		local minimodule = GeneralPoolObject:GetArray()

		function minimodule.UpdateWaypoints()
			WaypointsJanitor:Cleanup()
			for Name, child in pairs(Configurations.Notes) do
				local Text = child.Text

				local NoteTextBoxConn = ConfigurationsFuncs.createTextBoxSetting(
					Page,
					Name,
					""		
				)
				NoteTextBoxConn.TextBox.Text = Text
				WaypointsJanitor:AddInstance(NoteTextBoxConn.Instance,nil,{})
				WaypointsJanitor:AddConnection(
					NoteTextBoxConn.TextBox.FocusLost:Connect(function()
						Configurations.Notes[Name].Text = NoteTextBoxConn.TextBox.Text
					end),nil,{}
				)
				local Button = ConfigurationsFuncs.Examples.ButtonExample.Folder.Button:Clone()
				Button.Parent = NoteTextBoxConn.TextBox.Parent
				WaypointsJanitor:AddConnection(
					Button.MouseButton1Up:Connect(function()
						minimodule.RemoveWaypoint(Name)
					end),nil,{}
				)
				Button.Value.Text = "Remove"
			end
		end

		function minimodule.AddWaypoint(Name:string)
			if Configurations.Notes[Name] then return end

			Configurations.Notes[Name] = {
				Text = ""
			}
			minimodule.UpdateWaypoints()
		end

		function minimodule.RemoveWaypoint(Name:string)
			if not Configurations.Notes[Name] then return end
			Configurations.Notes[Name] = nil
			minimodule.UpdateWaypoints()
		end

		local AddWaypointButton = ConfigurationsFuncs.createTextBoxSetting(
			Page,
			"Add note",
			"Put a name to create a note!"
		)
		GlobalJanitor:AddConnection(AddWaypointButton.TextBox.FocusLost:Connect(function()
			minimodule.AddWaypoint(AddWaypointButton.TextBox.Text)
		end),nil,{Destruir = true})
		ConfigurationsFuncs.CreateSeparatorSetting(Page,"Notes")

		minimodule.UpdateWaypoints()
	end

	--Waypoints
	local WaypointsMenu
	do
		WaypointsMenu = ConfigurationsFuncs.CreateMenu(
			"Waypoints",
			""
		)
		local Page = WaypointsMenu.Scroll
		WaypointsMenu.Instance.Visible = false
		WaypointsMenu.SetDestroyMode(false)
		SaveFramesData.RestoreFramePosition(WaypointsMenu.Instance,"WaypointsMenu",{
			"Position",
			"Size",
			"AnchorPoint",
			"Visible",
		})

		local WaypointsJanitor = Janitor.new("Waypoints janitor")
		GlobalJanitor:AddJanitor(WaypointsJanitor,nil,{Destruir = true, DestruirTarget = true})

		local minimodule = GeneralPoolObject:GetArray()

		function minimodule.UpdateWaypoints()
			WaypointsJanitor:Cleanup()
			for Name, child in pairs(Configurations.Waypoints) do
				local Position = child.Position

				local inf = ConfigurationsFuncs.CreateButtonSetting(
					Page,
					Name,
					""		
				)
				WaypointsJanitor:AddInstance(inf.Instance,nil,{})
				WaypointsJanitor:AddConnection(
					inf.ButtonClicked.Event:Connect(function()
						minimodule.RemoveWaypoint(Name)
					end),nil,{}
				)

				local NormalButton = inf.Button
				NormalButton.Value.Text = "Delete"

				local button2 = NormalButton:Clone()
				button2.Value.Text = "Teleport!"
				button2.Parent = NormalButton.Parent
				WaypointsJanitor:AddConnection(
					button2.MouseButton1Up:Connect(function()
						local Character = Player.Character
						if Character then
							Character:PivotTo(
								CFrame.new(Position.Position) * Character:GetPivot().Rotation
							)
						end
					end),nil,{}
				)
			end
		end

		function minimodule.AddWaypoint(Name:string)
			if Configurations.Waypoints[Name] then return end

			local character = Player.Character
			if not character then return end

			Configurations.Waypoints[Name] = {
				Position = character:GetPivot()
			}
			minimodule.UpdateWaypoints()
		end

		function minimodule.RemoveWaypoint(Name:string)
			if not Configurations.Waypoints[Name] then return end
			Configurations.Waypoints[Name] = nil
			minimodule.UpdateWaypoints()
		end

		local AddWaypointButton = ConfigurationsFuncs.createTextBoxSetting(
			Page,
			"Add waypoint",
			"Put name to set a waypoint in your character position!"
		)
		GlobalJanitor:AddConnection(AddWaypointButton.TextBox.FocusLost:Connect(function()
			minimodule.AddWaypoint(AddWaypointButton.TextBox.Text)
		end),nil,{Destruir = true})
		ConfigurationsFuncs.CreateSeparatorSetting(Page,"Waypoints")

		minimodule.UpdateWaypoints()
	end

	--Extra configurations
	do
		local Page = ConfigurationsFuncs.GetPage("Extra")


		--anti afk ez

		local AntiafkStateConn = ConfigurationsFuncs.CreateBooleanSetting(
			Page,
			"Anti afk",
			"It prevents the game from kicking you out for leaving the game without interacting for more than 20 minutes."
		)
		local AntiAfkJanitor = Janitor.new("antiafk janitor")
		GlobalJanitor:AddJanitor(AntiAfkJanitor,nil,{Destruir = true, DestruirTarget = true})

		GlobalJanitor:AddConnection(
			AntiafkStateConn.StateChanged.Event:Connect(function(State)
				Configurations.AntiAfkState = State
				AntiAfkJanitor:Cleanup()
				if State then
					AntiAfkJanitor:AddConnection(
						Player.Idled:Connect(function()
							-- Simula un clic derecho (más confiable que keys raras)
							VirtualUser:Button2Down(Vector2.new(0,0), PlayerCamera.CFrame)
							task.wait(0.1)
							VirtualUser:Button2Up(Vector2.new(0,0), PlayerCamera.CFrame)
						end),nil,{}
					)
				end
			end),nil,{Destruir = true}
		)
		AntiafkStateConn.SetState(Configurations.AntiAfkState)

		--replication speed
		local ReplicationSpeedConn = ConfigurationsFuncs.CreateSliderSetting(
			Page,
			"Replication speed per second",
			"The speed with which you transfer information from the client to the server"
		)

		ReplicationSpeedConn.Divisor = 1
		ReplicationSpeedConn.MinNumber = 1
		ReplicationSpeedConn.MaxNumber = 300
		local ReplicateionSpeedTextBox = ReplicationSpeedConn.TextBox :: TextBox
		GlobalJanitor:AddConnection(
			ReplicationSpeedConn.NumberChanged.Event:Connect(function()
				Configurations.ReplicationPerFrame = ReplicationSpeedConn.Number/60
				ReplicateionSpeedTextBox.Text = ReplicationSpeedConn.Number
			end),nil,{Destruir = true}
		)
		GlobalJanitor:AddConnection(
			ReplicateionSpeedTextBox.FocusLost:Connect(function()
				local number = tonumber(ReplicateionSpeedTextBox.Text) or Configurations.ReplicationPerFrame*60
				ReplicationSpeedConn.Update(number,true)
			end),nil,{Destruir = true}
		)
		ReplicationSpeedConn.Update(Configurations.ReplicationPerFrame*60,true	)

		--frame budget percent
		local FrameBudgetPercentSetting = ConfigurationsFuncs.CreateSliderSetting(
			Page,
			"Frame budget percent",
			"Percentage of each frame used by build, duplicate and delete batches (5-60)"
		)

		FrameBudgetPercentSetting.Divisor = 1
		FrameBudgetPercentSetting.MinNumber = 5
		FrameBudgetPercentSetting.MaxNumber = 60
		local FrameBudgetPercentTextBox = FrameBudgetPercentSetting.TextBox :: TextBox
		GlobalJanitor:AddConnection(
			FrameBudgetPercentSetting.NumberChanged.Event:Connect(function()
				local Percent = math.clamp(FrameBudgetPercentSetting.Number, 5, 60)
				Configurations.FrameBudgetPercent = Percent
				FrameBudgetPercentTextBox.Text = Percent
				FrameBudget:SetPercent(Percent)
			end),nil,{Destruir = true}
		)
		GlobalJanitor:AddConnection(
			FrameBudgetPercentTextBox.FocusLost:Connect(function()
				local number = tonumber(FrameBudgetPercentTextBox.Text) or Configurations.FrameBudgetPercent
				FrameBudgetPercentSetting.Update(number,true)
			end),nil,{Destruir = true}
		)
		FrameBudgetPercentSetting.Update(Configurations.FrameBudgetPercent,true)

		--max notification log
		local MaxNotificationLogSetting = ConfigurationsFuncs.CreateSliderSetting(
			Page,
			"Max notification log",
			"The maximum number of notifications that can be logged at the same time"
		)

		MaxNotificationLogSetting.Divisor = 1
		MaxNotificationLogSetting.MinNumber = 1
		MaxNotificationLogSetting.MaxNumber = 1000
		local NotificationLogTextBox = MaxNotificationLogSetting.TextBox :: TextBox
		GlobalJanitor:AddConnection(
			MaxNotificationLogSetting.NumberChanged.Event:Connect(function()
				Configurations.MaxNotificationLog = MaxNotificationLogSetting.Number
				NotificationLogTextBox.Text = MaxNotificationLogSetting.Number
			end),nil,{Destruir = true}
		)
		GlobalJanitor:AddConnection(
			NotificationLogTextBox.FocusLost:Connect(function()
				local number = tonumber(NotificationLogTextBox.Text) or Configurations.MaxNotificationLog
				MaxNotificationLogSetting.Update(number,true)
			end),nil,{Destruir = true}
		)
		MaxNotificationLogSetting.Update(Configurations.MaxNotificationLog,true)

		local RespawnButtonConn = ConfigurationsFuncs.CreateButtonSetting(
			Page,
			"Respawn",
			""
		)
		GlobalJanitor:AddConnection(
			RespawnButtonConn.ButtonClicked.Event:Connect(function()
				local Character = Player.Character
				if not Character then return end
				local Humanoid = Character:FindFirstChildOfClass("Humanoid")
				if not Humanoid then return end
				Humanoid.Health = 0
			end),nil,{Destruir = true}
		)



		ConfigurationsFuncs.CreateSeparatorSetting(
			Page,
			"Extra menus"
		)

		local function AddMenuButton(Menu,Name,Description)
			if not Menu then return end
			local MenuInstance = Menu.Instance
			local button = ConfigurationsFuncs.CreateButtonSetting(Page,Name,Description)

			Menu.FrameJanitor:AddConnection(
				button.ButtonClicked.Event:Connect(function()
					MenuInstance.Visible = not MenuInstance.Visible
				end),nil,{Destruir = true}
			)

			button.Instance.Folder.Button.Value.Text = "Open"
		end
		AddMenuButton(banMenu,"Banned players")
		AddMenuButton(NotesMenu,"Notes")
		AddMenuButton(WaypointsMenu,"Waypoints")
		AddMenuButton(MapInfo,"Map information")
		AddMenuButton(NotificationMenu,"Notifications logs")
	end

	--script information
	do
		local Page = ConfigurationsFuncs.GetPage("Script information")

		local CopyLoxirrConn = ConfigurationsFuncs.CreateButtonSetting(
			Page,
			"Creator DM!",
			"Click to copy DM"
		)
		GlobalJanitor:AddConnection(CopyLoxirrConn.ButtonClicked.Event:Connect(function()
			toClipBoard("loxirr1")
		end),nil,{Destruir = true})

		local CopyDiscordConn = ConfigurationsFuncs.CreateButtonSetting(
			Page,
			"Discord server!",
			"click to copy invitation"
		)
		GlobalJanitor:AddConnection(CopyDiscordConn.ButtonClicked.Event:Connect(function()
			toClipBoard("https://discord.gg/GmDz2NXMR9")
		end),nil,{Destruir = true})

		local Changes = {

			{
				"loxirr/devselfer-Creator",
				{
					"Basically the designer of almost everything",
				}
			},

			{
				"guest 666-Tester",
				{
					"Testing",
				}
			},

			{
				"Nap-Tester",
				{
					"Testing my script on mobile devices",
				}
			},

			{
				"un_sipote_con_esquizofrenia-Tester",
				{
					"Testing my script and ideas of UI",
				}
			},

		}

		for _, Data in ipairs(Changes) do
			local Name = Data[1]
			local Contributions = Data[2]
			ConfigurationsFuncs.CreateSeparatorSetting(
				Page,
				"Contributor: " .. Name .. " / " .. #Contributions .. " contributions"
			)
			for _, Text in ipairs(Contributions) do
				ConfigurationsFuncs.CreateTextSetting(
					Page,
					Text
				)
			end
		end

		table.clear(Changes)

	end
end

ScreenGui.Enabled = true
Notification.Notify("Script inyected!",10,Color3.new(0, 1, 0.0313725))
print("inyected finished")