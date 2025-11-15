local tbThing = GameMain:GetMod("ThingHelper"):GetThing("Cg20_Building");

function tbThing:OnPutDown()
	self.it:RemoveBtnData("设定", nil, "bind.luaclass:GetTable():UseCotrolPad()", "调节室温", nil);
	self.it:AddBtnData("设定", nil, "bind.luaclass:GetTable():UseCotrolPad()", "调节室温", nil);
end

function tbThing:UseCotrolPad()
	local xWindow = GameMain:GetMod("Windows"):GetWindow("C20Window");
	xWindow:Show();
	xWindow:PadGetData(self);
end

function tbThing:OnStep(dt)
	xlua.private_accessible(CS.XiaWorld.AreaRoom)
	if self.it.AtRoom ~= nil then
		if self.it.AtRoom.UpdateDataFlag > 0 then
			self.it.AtRoom.UpdateDataFlag = 0
			self.it.AtRoom:DoUpdateData()
		end
		if not self.it.AtRoom.AwalyConnect then
			local num1 = string.find(self.it.FromMod,"C20T")
			if num1~=nil then
				local str1 = string.sub(self.it.FromMod,num1+4,string.len(self.it.FromMod)+1)
				self:C20GetPadData(str1)
			end
		end
	end
end

function tbThing:C20GetPadData(PadWenDu)
	self.WenDu = PadWenDu;
	xlua.private_accessible(CS.XiaWorld.AreaRoom)
	local it = self.it
	if (it.AtRoom ~= nil) then
		it.AtRoom.AwalyConnect = true
		it.AtRoom.m_fTemperature = PadWenDu
		it.AtRoom.m_fTemperatureOffset = 0
		it.AtRoom.m_fTemperatureWall = 0
	end
	local str1 = math.floor(self.WenDu)
	--print(str1);
	local num1 = string.find(self.it.FromMod,"C20T");
	if num1~=nil then		
		self.it.FromMod=string.sub(self.it.FromMod,1,num1-1);	
		self.it.FromMod=self.it.FromMod.."C20T"..str1;	
	else
		self.it.FromMod=self.it.FromMod.."C20T"..str1;	
	end
	--print(self.it.FromMod);		
end
