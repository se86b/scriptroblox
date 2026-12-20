local _a="https://raw.githubusercontent.com/se86b/scriptroblox/main/scripts.json"
local _b=game.PlaceId
local _c=game.GameId
local _d=_a.."?t="..tostring(tick())
local _e=game.HttpGet
local function _f(u)
 if _e then local ok,r=pcall(_e,game,u) if ok and type(r)=="string" and #r>0 then return r end end
 local ok,r=pcall(function() return game:HttpGet(u) end)
 if ok and type(r)=="string" and #r>0 then return r end
 return nil
end
local _g=_f(_d)
if not _g or #_g==0 then warn("loader: failed to fetch scripts.json") return end
local _h=nil
pcall(function() local d=game:GetService("HttpService"):JSONDecode(_g) _h=d.scripts or {} end)
if not _h then warn("loader: invalid scripts.json") return end
local _i={} local _j={}
for _,s in ipairs(_h) do
 if s.available and s.loadstring then
  if s.placeIds then for _,p in ipairs(s.placeIds) do _i["place_"..tostring(p)]=s end end
  if s.placeId then _i["place_"..tostring(s.placeId)]=s end
  if s.universeId then _i["universe_"..tostring(s.universeId)]=s end
  table.insert(_j,s)
 end
end
local _k=_i["place_"..tostring(_b)]
if not _k and _c and _c>0 then _k=_i["universe_"..tostring(_c)] end
if not _k and _c and _c>0 then
 local r=_f("https://games.roblox.com/v1/games?universeIds="..tostring(_c))
 if r then
  local ok,d=pcall(function() return game:GetService("HttpService"):JSONDecode(r) end)
  if ok and d and d.data and d.data[1] and d.data[1].rootPlaceId then _k=_i["place_"..tostring(d.data[1].rootPlaceId)] end
 end
end
if _k then
 local u=_k.loadstring:match("https?://[^'\"]+")
 local c=_f(u.."?t="..tostring(tick()))
 if c and #c>0 then
  local fn,e=loadstring(c)
  if fn then fn() else warn("loader: failed to compile ".._k.name.." - "..tostring(e)) end
 else warn("loader: failed to download ".._k.name) end
 return
end
local _l=game:GetService("CoreGui")
local _m=game:GetService("TweenService")
local _n=game:GetService("UserInputService")
for _,c in ipairs(_l:GetChildren()) do if c.Name=="loader_unsupported" then c:Destroy() end end
local _o=Instance.new("ScreenGui",_l)
_o.Name="loader_unsupported" _o.ResetOnSpawn=false _o.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
_o.DisplayOrder=999 _o.IgnoreGuiInset=true
local _p=Instance.new("Frame",_o)
_p.Size=UDim2.fromScale(1,1) _p.BackgroundColor3=Color3.fromRGB(0,0,0)
_p.BackgroundTransparency=.55 _p.BorderSizePixel=0
local _q=Instance.new("Frame",_o)
_q.Size=UDim2.fromOffset(280,0) _q.AutomaticSize=Enum.AutomaticSize.Y
_q.AnchorPoint=Vector2.new(.5,.5) _q.Position=UDim2.fromScale(.5,.5)
_q.BackgroundColor3=Color3.fromRGB(245,250,255) _q.BorderSizePixel=0
local _r=Instance.new("UIStroke",_q)
_r.Color=Color3.fromRGB(30,144,255) _r.Thickness=1.5
local _s=Instance.new("UICorner",_q) _s.CornerRadius=UDim.new(0,6)
local _t=Instance.new("UIPadding",_q)
_t.PaddingLeft=UDim.new(0,14) _t.PaddingRight=UDim.new(0,14)
_t.PaddingTop=UDim.new(0,12) _t.PaddingBottom=UDim.new(0,12)
local _u=Instance.new("UIListLayout",_q)
_u.Padding=UDim.new(0,7) _u.SortOrder=Enum.SortOrder.LayoutOrder
local _v=Instance.new("TextLabel",_q)
_v.LayoutOrder=1 _v.Size=UDim2.fromOffset(0,15) _v.AutomaticSize=Enum.AutomaticSize.X
_v.BackgroundTransparency=1 _v.Text="game not supported" _v.Font=Enum.Font.GothamMedium
_v.TextSize=11 _v.TextColor3=Color3.fromRGB(20,90,160)
_v.TextXAlignment=Enum.TextXAlignment.Left
local _w=Instance.new("TextLabel",_q)
_w.LayoutOrder=2 _w.Size=UDim2.new(1,0,0,12) _w.BackgroundTransparency=1
_w.Text="this place isn't on our supported list yet." _w.Font=Enum.Font.Gotham
_w.TextSize=9 _w.TextColor3=Color3.fromRGB(100,120,140)
_w.TextXAlignment=Enum.TextXAlignment.Left
local _x=Instance.new("Frame",_q)
_x.LayoutOrder=3 _x.Size=UDim2.new(1,0,0,22)
_x.BackgroundColor3=Color3.fromRGB(225,240,255) _x.BorderSizePixel=0
local _y=Instance.new("UICorner",_x) _y.CornerRadius=UDim.new(0,4)
local _z=Instance.new("TextLabel",_x)
_z.Size=UDim2.fromScale(1,1) _z.BackgroundTransparency=1
_z.Text="placeId: "..tostring(_b) _z.Font=Enum.Font.Code
_z.TextSize=9 _z.TextColor3=Color3.fromRGB(30,100,170)
_z.TextXAlignment=Enum.TextXAlignment.Center
local _A=Instance.new("Frame",_q)
_A.LayoutOrder=4 _A.Size=UDim2.new(1,0,0,1)
_A.BackgroundColor3=Color3.fromRGB(200,220,240) _A.BorderSizePixel=0
local _B=Instance.new("TextLabel",_q)
_B.LayoutOrder=5 _B.Size=UDim2.fromOffset(0,10) _B.AutomaticSize=Enum.AutomaticSize.X
_B.BackgroundTransparency=1 _B.Text="supported" _B.Font=Enum.Font.GothamMedium
_B.TextSize=9 _B.TextColor3=Color3.fromRGB(90,110,130)
_B.TextXAlignment=Enum.TextXAlignment.Left
local _C=Instance.new("Frame",_q)
_C.LayoutOrder=6 _C.Size=UDim2.new(1,0,0,0) _C.AutomaticSize=Enum.AutomaticSize.Y
_C.BackgroundTransparency=1
local _D=Instance.new("UIListLayout",_C)
_D.Padding=UDim.new(0,4)
local _E=0
for _,s in ipairs(_j) do
 _E=_E+1
 local _F=Instance.new("Frame",_C)
 _F.Size=UDim2.new(1,0,0,14) _F.BackgroundTransparency=1
 local _G=Instance.new("Frame",_F)
 _G.Size=UDim2.fromOffset(3,3) _G.AnchorPoint=Vector2.new(0,.5)
 _G.Position=UDim2.new(0,1,.5,0) _G.BackgroundColor3=Color3.fromRGB(30,144,255)
 _G.BorderSizePixel=0
 local _H=Instance.new("UICorner",_G) _H.CornerRadius=UDim.new(1,0)
 local _I=Instance.new("TextLabel",_F)
 _I.Size=UDim2.new(1,-70,1,0) _I.Position=UDim2.fromOffset(10,0)
 _I.BackgroundTransparency=1 _I.Text=s.name _I.Font=Enum.Font.Gotham
 _I.TextSize=9 _I.TextColor3=Color3.fromRGB(40,60,80)
 _I.TextXAlignment=Enum.TextXAlignment.Left _I.TextTruncate=Enum.TextTruncate.AtEnd
 local _J=Instance.new("TextLabel",_F)
 _J.Size=UDim2.new(0,60,1,0) _J.Position=UDim2.new(1,-60,0,0)
 _J.BackgroundTransparency=1 _J.Text=s.game _J.Font=Enum.Font.Gotham
 _J.TextSize=8 _J.TextColor3=Color3.fromRGB(120,140,160)
 _J.TextXAlignment=Enum.TextXAlignment.Right _J.TextTruncate=Enum.TextTruncate.AtEnd
end
if _E==0 then
 local _K=Instance.new("TextLabel",_C)
 _K.Size=UDim2.new(1,0,0,13) _K.BackgroundTransparency=1
 _K.Text="no scripts available yet" _K.Font=Enum.Font.Gotham
 _K.TextSize=9 _K.TextColor3=Color3.fromRGB(120,140,160)
 _K.TextXAlignment=Enum.TextXAlignment.Left
end
local _L=Instance.new("Frame",_q)
_L.LayoutOrder=7 _L.Size=UDim2.new(1,0,0,11) _L.BackgroundTransparency=1
local _M=Instance.new("TextLabel",_L)
_M.Size=UDim2.fromScale(1,1) _M.BackgroundTransparency=1
_M.Text="FurmixHub · auto-close in 6s" _M.Font=Enum.Font.Gotham
_M.TextSize=8 _M.TextColor3=Color3.fromRGB(130,150,170)
_M.TextXAlignment=Enum.TextXAlignment.Center
_q.BackgroundTransparency=1 _r.Transparency=1 _p.BackgroundTransparency=1
_m:Create(_p,TweenInfo.new(.25),{BackgroundTransparency=.55}):Play()
_m:Create(_q,TweenInfo.new(.25),{BackgroundTransparency=0}):Play()
_m:Create(_r,TweenInfo.new(.25),{Transparency=0}):Play()
_n.InputBegan:Connect(function(i,p)
 if p then return end
 if i.KeyCode==Enum.KeyCode.Escape or i.UserInputType==Enum.UserInputType.MouseButton2 then
  _m:Create(_p,TweenInfo.new(.2),{BackgroundTransparency=1}):Play()
  _m:Create(_q,TweenInfo.new(.2),{BackgroundTransparency=1}):Play()
  _m:Create(_r,TweenInfo.new(.2),{Transparency=1}):Play()
  task.delay(.22,function() _o:Destroy() end)
 end
end)
task.delay(6,function()
 if _o.Parent then
  _m:Create(_p,TweenInfo.new(.25),{BackgroundTransparency=1}):Play()
  _m:Create(_q,TweenInfo.new(.25),{BackgroundTransparency=1}):Play()
  _m:Create(_r,TweenInfo.new(.25),{Transparency=1}):Play()
  task.delay(.27,function() if _o.Parent then _o:Destroy() end end)
 end
end)
