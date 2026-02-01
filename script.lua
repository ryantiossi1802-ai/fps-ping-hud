local p=game:GetService("Players").LocalPlayer
local r=game:GetService("RunService")
local s=game:GetService("Stats")

local g=Instance.new("ScreenGui",p:WaitForChild("PlayerGui"))
g.Name="StatsHUD"
g.ResetOnSpawn=false

local h=Instance.new("Frame",g)
h.Size=UDim2.fromScale(0.18,0.1)
h.Position=UDim2.fromScale(0.02,0.08)
h.BackgroundTransparency=0.9
h.BorderSizePixel=0

local f=Instance.new("TextLabel",h)
f.Size=UDim2.fromScale(1,0.5)
f.BackgroundTransparency=1
f.Font=Enum.Font.SourceSans
f.TextScaled=true
f.TextXAlignment=Enum.TextXAlignment.Left
f.Text="fps: --"

local p2=Instance.new("TextLabel",h)
p2.Size=UDim2.fromScale(1,0.5)
p2.Position=UDim2.fromScale(0,0.5)
p2.BackgroundTransparency=1
p2.Font=Enum.Font.SourceSans
p2.TextScaled=true
p2.TextXAlignment=Enum.TextXAlignment.Left
p2.Text="ping: -- ms"

local fps,fr,last=0,0,os.clock()
r.RenderStepped:Connect(function()
	fr+=1
	if os.clock()-last>=1 then
		fps=fr
		fr=0
		last=os.clock()
	end
end)

local function fc(v)
	return v>=50 and Color3.fromRGB(0,255,0)
	or v>=30 and Color3.fromRGB(255,200,0)
	or Color3.fromRGB(255,0,0)
end

local function pc(v)
	return v<=80 and Color3.fromRGB(0,255,0)
	or v<=150 and Color3.fromRGB(255,200,0)
	or Color3.fromRGB(255,0,0)
end

task.spawn(function()
	while task.wait(.25) do
		f.Text="fps: "..fps
		f.TextColor3=fc(fps)

		local ping=math.floor(s.Network.ServerStatsItem["Data Ping"]:GetValue())
		p2.Text="ping: "..ping.." ms"
		p2.TextColor3=pc(ping)
	end
end)
