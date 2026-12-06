-- ===== CONFIG (whitelist en archivo aparte, no ofuscado) =====
local WL_URL = "https://raw.githubusercontent.com/mellegaestacochinadacalla-gif/Dkkdkdk/refs/heads/main/whitelist.lua"
local WL_CONFIG
do
	local ok, cfg = pcall(function()
		local txt = game:HttpGet(WL_URL .. "?t=" .. os.time())
		return loadstring(txt)()
	end)
	if ok and type(cfg) == "table" then
		WL_CONFIG = cfg
	else
		WL_CONFIG = {enabled = true, whitelist = {}}
	end
end
-- ===============================================================
local A=[[/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAA0JCgsKCA0LCgsODg0PEyAVExISEyccHhcgLikxMC4pLSwzOko+MzZGNywtQFdBRkxOUlNSMj5aYVpQYEpRUk//2wBDAQ4ODhMREyYVFSZPNS01T09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0//wAARCABgAGADASIAAhEBAxEB/8QAGwAAAQUBAQAAAAAAAAAAAAAABAACAwUGAQf/xAA1EAACAQMDAgQEBAQHAAAAAAABAgMABBEFEiExQQYTIlEUYXGBQlKRoQcVMrEjM4LB0eHw/8QAGAEBAQEBAQAAAAAAAAAAAAAAAAIBAwT/xAAcEQEBAQEBAQEBAQAAAAAAAAAAAQIRAyESQWH/2gAMAwEAAhEDEQA/APMKVKlQTqsZjQ5y27DA1s9HsIZ7EAtLACRlkU5P0PbnFYdMbxnHXv0r0Pw4YntQofZIANyK+D9cA0itXo5r+xnuDbQXEckyg5QdRg4NMbHsKLuEtYsTssayEbTJgBj9+9VU1/bISDMnHsc0SG1m3E9qSF5FY6KBC0iuQCh/Wtk2o2siMplGDx0NZXUoMXRaFgQe4rLOx089zOu2dD3EUSOY4TvbuR0FXWl+FLm8gM0n+EmMgsOT9qtPCnhsMq3d2uAeVRh+9bK62W9i+0YAWknIz03+9dk48jNmBqDW7nAXOSPlT0t447qPB/GMU24lZtReRSc5JriSF7qLP5xx96567+nr8r5zwvZ9V9KlUot5dqttwHUsvPUA4/vXV4UakqwYdRVxZ6nLboDZOsMhGHyud33PT7UILeNYQXAJ7mo1kRCyIvHue9BaTXk05zLIzn5nNDNKQMk8VF5ihevShpZWYY7UBazEjrTjJuoWMFUye9NaXbQXmn6/e6eQEmYp+RjkVoH8TxX+kzq5Mc+3AXqGz7VgPMLNzRUZyuBQSz2ZOZQSMjtTLJFdkLH1K4zRbSlotpHOKAiyl9GAcBmGanU66+W5m/fsdtbVZYQ5A4BJpyK0XpOcA5XuBkc1LYNi1xTbptkZx7VTkDmmY+ndnHWolyzcdabSHHSgmckAA/euDqABTBy2TXc4H1oHvIcYqInNInNcoFRFq3rxQ9PhOJVPNBbBwSAaGOPjocfnFQtOc5HQU63bfexHH4h1o2TtK0kOzbmuXjdF7moYw4BZR9aJjRJhubk4oWWAaVOddrlfam0YVKlSoFSpdKVAq6OtcomxhE13HEzBS7hct0H1oHLGCg/9mlbMsc6B+MMCCewq6u9JntEkdlzEj7FfI9RxkcdRx71SXK4OT1+VZZ1WdfmuWxwDkEr3p0QbaSmcE8VFCxUHHcVaaMInZVlGVyM4rJPtXvXcZgCa0nCLK0Z2t0YjANDFGBxtNeseILdL6wtp7URPDbyLJ8PtGHQcbf07V51fxKbiXyYXVmYyoi/hjOTgj5YFU5BLbT7q5cLHEwz3bgCrS18PtcK6K+GAJMzAiMY6Ae5J/Sq342Vd2ZH3BQFOelSNqU3no7NuURCPb26f80Blhor75UvGWCdf8tJCCG98jrjGKr7mAR7WR4Zlc43ICMH25xUaTybocE5jyBj2pgDMAoJ2M/70CO8uIgqhgdvpGM1otG0sXweCFhJbNMpk3YDLtGf3yQfnWdPq3Fzhwf6verK31WSxEvkSbpJcFnU45/3oNJ4n1JGC2YYMUAYjHqQY6HHeshdEMMggioZ53mbczMx7lup+p71Fk4xk49qCWE8URazeRK2OueKERgtOZw3196n+utsuJGksdcubX+lg6ZyUcZH/AFTtX1u3v1L+SIZjGYzIvPpPas0s7KMdaaWycsc/Kqc5BVtbpcyKPMGFYF2PHFX+m+EJ9Xe5W0kjxu3IxzgL8+OKq9Pazjs8yTRrKzDOTzivS9C8QaBp+jQQjVLNZCu5xuOdx9+KMV0v8O42dpI5trAoQCfYEEffisZfWPw0Mkf8tuISrtzONrH6dsCvS28V6KHydWtj/rOP7VSeJNa0nULJkTUrR8AlFGSQcjnPbjIxQealGOVfIfrzUZBUkGrHUWtyI3hkRmHBAPUVWscnNYrs5/rlKlSrUv/Z]]
local B=[[/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAsICAoIBwsKCQoNDAsNERwSEQ8PESIZGhQcKSQrKigkJyctMkA3LTA9MCcnOEw5PUNFSElIKzZPVU5GVEBHSEX/2wBDAQwNDREPESESEiFFLicuRUVFRUVFRUVFRUVFRUVFRUVFRUVFRUVFRUVFRUVFRUVFRUVFRUVFRUVFRUVFRUVFRUX/wAARCABgAGADASIAAhEBAxEB/8QAGwAAAQUBAQAAAAAAAAAAAAAABQADBAYHAgH/xAA5EAACAQMDAgQCCAUDBQAAAAABAgMEBREAEiExQQYTIlEUYQcVIzJxgZGxM1JicqFCgpIkc8HR8f/EABkBAQADAQEAAAAAAAAAAAAAAAABAgMEBf/EACMRAQEBAAICAQMFAAAAAAAAAAABAhEhAxIxBFHwFEFhgZH/2gAMAwEAAhEDEQA/ANc0tLS0C01NVQwOqSyBWZWYA9SF6/pnTugF/X4240NtktUlVFJukadZTGsQHByRzzuHGeefbQPnxPQO6/Cs1RGJPKkkjUkIxAIHTkksowOmeempdqu1NeaU1NGXMW4qGdCm7HcZ6j56q0NxpKWCRo7BNE++LzGIwEdmB9G72YhsD3Bxp9L/AD2qmqah/Dxo6ZKhFd1wuVJw8hwB0/znQW/UW4XOjtVMaivqI4Ihxuc9T7AdSfkNVi8/SLZ6GKnaiq46tmnVZEjUsdhzkjtnprMrzeqy+17Vda+WP3IwfTEv8q/+++rZzdC/1/0qUsbFbfQSzjs8zeWD+XJ/bT3hfxhevEd08lbfSpSR+qaUM/oHYD3J9vx1lLE7gARk54PfRmxeIJ/DFx82jZKxZIftEZmVVJ25GPcYAzjV9Zk6g3bXE38F/wC0/tqo2P6Rrfc5kp62NqGdyApZt0bH23dvzGrdN/Bf+0/trOyz5HelpaWoC0G+tbgskoa1yMoclDkrlOx6Hnrxx20Z1w88cckcbuqvKSEUnliBk4/LnQBJr6yxCWe2OI0IIeQ4Ctg46jjHIJ7Hpnrp2pu0DSQxy0Msp3xsMpkKTjB/LJ/Q6MMqupDAMp6gjI1CuddTU9OYpZAZZ1ZYolyWkOOwXk9Rkjp8tBj30g0lFZ/Es6QfZxNGk5TbwjMWGFHtxn5ZOq7HKsiBkIZScAjR28eF7rJFK1xWdqZC3whlJUEk8gF9xQZ+6GPq1VLXb655JYEVk2FWk3LkR88Ej3OMY99Xnk46qfWmbpUsreSrYJ5fB/QaJwwTyWrzxKjlFQOqMfMXcPSTxjnHv7Z0ybOjJBVyTLL8SN0EZRladt+0r8sdfw0Vq5FhHwUJDBW3Sv3lccfoMn8yfbVJu610t68Tmrp9GdktdxoDV11PFJXRSYETy79gHRtvbPzz069taZN/Bf8AtP7aoPgfwxa5kgvFHX3BponIOUESn3UjB3L+BI1fpv4L/wBp/bU35Ud6WlpagLTFXRw10PlVCblBDAglSpHQgjkH5jT+gt7qbxRSrU0XkSUar9ohiZpFP83DDI+QGR89RbxORI+oKJ8fEiaqx0FTM8i/8Scf41Dr/DiZE1sVIHU58pTsXP8AMpHKN8wCD0IOuF8W00FG0tfH5Tr5eBGwdZQ7BQyHjIywznkfpoxNXRxqfK2zSAj7NHXd1+Z1GdTU9s/CbLLxQIV99CGklsord/pLzOsa4/qxuB/Lr7DVG8W2SCkvzUNMiRmaFJIRkhN5LZgY55VthI9iPw1qcvxUtZTNETHTL6pM4BfIOBg8jHB/+ay7xvKlx8XstM0Uhhlp4G847YwwDkhm7D1dex+emp0nF4qFVU9PHPBcJvSaSlkkSNo2UI2MAZYktg+2ByAMnQ2RaOiggiqPO8iarVpQTmVURQG6Dr6zxq3D6P6tK74lIaZCgVklFWzqSMks4ZTu68e2PfQ+1WKC52Kqu1xp3qWh6bJjEAXO+RjgE4AZffgapmX27a25memrUDK1vp2SAwKY1IiIAKDHA444+WnZv4L/ANp/bWT2Dw74qtV7FTSUgpIwCr/FSb0VCR2U+ojHb/zrTLfVS1tmjqJwgeWMt6OhBzg4ycZGDjPGca1YJ+lpqmqoayHzaeRZI9zLuX3UkEfkQRoVP4hWltS1ksJdnneJY0/lV2BY/IKpY/hoId08a01KZY7fC1bJG5jZwdkSuOq7z1I74zjuRoHNV3u7wtLU1UyU+CxjoacrEB3zIxXcPwONE7lZLbLelrLTHm5Ry/aoiCSHJ6tIhIAPH3hzkd9QfEV1uVyagt6UyRRTS5aZJBJHOR0VGxjsWO4ZAXODjnHyZ1Ze/wDPyr5s+wQLSLnSJAFpmpd3mUyvEU2Nghhs5wD6WBBx7dRp+vs1M7hYrHRySBdhleEDJxywHAwPcnr0HGvKS6UC1IWirIpnjRyp+GkSKYgZdUlJO98DOSDnXT1j3SGlrIaip+EaQw03wkYaprnHLbQ3pRBg8n+XPHfy/wBP9R7yft+fZ0e+PV3FItvhdIZpKWQK0iwUtUV3IASBtO5d2MdO3Py16fBFy3fFQSrNLI4mLyzrLvbkhuY159R76jVsZMFZHUSXCgrqKlaqWKsqY5ldOhG5OUJOB1HXvzrqe+3CrittpMopqaWJIzJEwO5QApb1FSy57jC/39Ndvi8W8dbtv91lrUveRW33GrvtVBZlkamiplJnkojtwgUoqkncuCehBJ9J4HXTNx8MV0UFZYLRcZIEqoY5YGqW3KdjfaAEDKnmLnnjRK1WKqo7CKhopKa8K7sxp3B8z1YXcudrLtC8dhjGDqxwU4mkgramDy6tYim3fuCAkEgduw5+WuvMvHfyyv8ADMbT4N8a26tX465z1VAxPnw01ewdxjsWxjnHcHGedRahvHtruciWi21VLbAxWKmyJ1VM9yS3J68HWx65kXdGwHUgjVkK74W/6SWroyeJJZKhPx81lf8AyAf92olCq1MFxaTlKWCoRRjo0kkjN/hU/U6kqPg5JawcfB3GRZf+3LtLH8iyt/t1Do4qkUtwpIYJW+spHVJVXKp9o6PuPbCjIz1zgaBu029bhUR/EeaklIvntIARiTeWQ/1DaScex0Oo4Ku709WkMlYKmjHn0s00LqpYA+mRWbZl1YjaAMK3OOmrPeLjJHWxWqmMsW6IMWhAMj5JARM8DoSWPCgfPIiUHhcw3KSoaorqTahKCOrMqZZiWJLjls4zxjGPnoK74P8ADn17GlVc1uVJFSgwx0JlcQqCMEKWO7GODjAwcAnnRjxN4bb4OGloJqVKWM5p6J43DIwByYnjIYZzyORz21U/FNzvlgusdLYqmWYTZjeCHJRmwHDIo5QlScheMgkAZ1Wn+kXxEoanplipZ3OHkjiYzMfmzljoFVT3fwncac11tWGJ5fMEDZVZijdWOSzcngk++NaX4ivtDXWamqlaVPSvnQniLDLnbIcDdjPKhgcHOsiudj8Ry22a93eOp8pXUM9UW3kt0IB7dP8AGtRoYaWSlqKW6T0lJaIq2MTxvIQaiTyI/szn/SGIbvnHYaCPDTWu8QQ1FyrrnVyqgBp6SQRwU+ONiAHBx0zk599W+2TVFqNDS1FRJV0NUuynnmXEsbYyEc/6sqDg9cjnOdT7dRVVNVVLzzR/DvhYaeNcLCoyAB+IwTx1+QGht2p4W8Y2OSZPNDpMiK3IR1Curgdjwwz8xoLHpaWloB0NGxr7kk0e6lqlRuejHbsYfoq/rriRIvD3h6byHOylid1aZt2TyfUe/J0U1xNDHUQvDMiyRSKVdHGQwPUEaCmw2+KovkdHeqipqrlPEJJEjcCOKIc7CQB6WcZIHXaoOQOTVPWXK4IZrZHRxUIO2HzgxMwBxkYwFU9jzxzjQynsE5ufm2qT6vggDxefjzXmBx6cNxtXAx7Yxk86slsoVtlspqJHZ1p41jDN1IAxoKEvhuqq7z9ZUFDX25onAhCzR7FbBV/S2cL7MByD93RuSzeJ5JvM+tqcLn7mCD/yUD9tWzS0FD8ReG6q6Uq090askiH3WhcTqDkE5G1GHTGckddD2oY0dr7cvOS31tWVWmCh2ELcswA5O7ZGDjJ2g9jrQa+jauVIHYCmJzMveQdl/A9/lx315Pb0qK6lmcLspgSo/qOAP0Gf8e2gqlwSvlopr2ZKpZluCGmRS6kUwdVwI+MlhuJBGTn8NF7TUQ3XxBPcqQSTUppkRJpI2UK24kqm4DgjaTj2HPsZqqOGsQJOm5QcgZx2x+xI/PT4AUAKMAcADQLS0tLQf//Z]]
local c="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local m={}for i=1,64 do m[c:sub(i,i)]=i-1 end
local function img(s,name)
local o,v,n={},0,0
for ch in s:gmatch("[%w%+/]")do v=v*64+m[ch]n=n+6
if n>=8 then n=n-8 local x=math.floor(v/2^n)v=v-x*2^n o[#o+1]=string.char(x)end end
local r=""
pcall(function()writefile(name,table.concat(o))r=getcustomasset(name)end)
return r end
local logo=img(A,"trc_logo.jpg")
local ico=img(B,"trc_char.jpg")
local LP=game.Players.LocalPlayer
local TIKTOK="greenstickgigurealanmong"
local function isWL(c)
	if type(c)~="table" or type(c.whitelist)~="table" then return false end
	for _,v in ipairs(c.whitelist) do
		if tostring(v)==tostring(LP.UserId) or string.lower(tostring(v))==string.lower(LP.Name) then return true end
	end
	return false
end
local function showDenied()
	local par=(gethui and gethui()) or LP:WaitForChild("PlayerGui")
	pcall(function() local o=par:FindFirstChild("TRC_Denied") if o then o:Destroy() end end)
	local function mk(cl,p,pr) local o=Instance.new(cl) for k,v in pairs(p) do o[k]=v end o.Parent=pr return o end
	local g=mk("ScreenGui",{Name="TRC_Denied",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=999},par)
	mk("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.45,BorderSizePixel=0},g)
	local card=mk("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.new(0,440,0,340),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0},g)
	local vp=g.AbsoluteSize
	mk("UIScale",{Scale=math.clamp(math.min(vp.X/520,vp.Y/420),0.5,1.3)},card)
	mk("UICorner",{CornerRadius=UDim.new(0,30)},card)
	mk("UIStroke",{Color=Color3.new(1,1,1),Transparency=0.1,Thickness=2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},card)
	mk("UIGradient",{Color=ColorSequence.new(Color3.fromRGB(24,24,28),Color3.fromRGB(4,4,5)),Rotation=90},card)
	local lg=mk("Frame",{Size=UDim2.new(0,84,0,84),Position=UDim2.new(0.5,-42,0,28),BackgroundColor3=Color3.fromRGB(235,235,238),BorderSizePixel=0},card)
	mk("UICorner",{CornerRadius=UDim.new(0,22)},lg)
	if logo~="" then
		local im=mk("ImageLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Image=logo,ScaleType=Enum.ScaleType.Crop},lg)
		mk("UICorner",{CornerRadius=UDim.new(0,22)},im)
	else
		mk("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="TRC",Font=Enum.Font.GothamBold,TextSize=26,TextColor3=Color3.fromRGB(15,15,18)},lg)
	end
	local function tx(y,h,t,sz,col,f)
		return mk("TextLabel",{Position=UDim2.new(0,0,0,y),Size=UDim2.new(1,0,0,h),BackgroundTransparency=1,Text=t,Font=f or Enum.Font.GothamMedium,TextSize=sz,TextColor3=col,TextWrapped=true},card)
	end
	tx(130,32,"N O   W H I T E L I S T",24,Color3.fromRGB(240,240,245),Enum.Font.GothamBold)
	tx(170,20,"T R C   S E R V I C E",12,Color3.fromRGB(110,110,120))
	tx(204,40,"You are not whitelisted to use this script.\nContact the creator to get access.",13,Color3.fromRGB(150,150,160))
	tx(252,16,"TikTok: "..TIKTOK,11,Color3.fromRGB(110,110,120))
	local btn=mk("TextButton",{Size=UDim2.new(0,300,0,46),Position=UDim2.new(0.5,-150,0,278),BackgroundColor3=Color3.new(1,1,1),Text="Copy creator's TikTok user",Font=Enum.Font.GothamBold,TextSize=14,TextColor3=Color3.fromRGB(20,20,24),AutoButtonColor=false,BorderSizePixel=0},card)
	mk("UICorner",{CornerRadius=UDim.new(0,12)},btn)
	mk("UIGradient",{Color=ColorSequence.new(Color3.fromRGB(215,218,226),Color3.fromRGB(150,155,168)),Rotation=90},btn)
	btn.MouseButton1Click:Connect(function()
		local ok=pcall(function() (setclipboard or toclipboard or set_clipboard)(TIKTOK) end)
		btn.Text=ok and "Copied!" or "Clipboard not supported"
		task.delay(2,function() if btn.Parent then btn.Text="Copy creator's TikTok user" end end)
	end)
	local x=mk("TextButton",{Size=UDim2.new(0,36,0,36),Position=UDim2.new(1,-46,0,10),BackgroundTransparency=1,Text="x",Font=Enum.Font.GothamBold,TextSize=20,TextColor3=Color3.fromRGB(150,150,160)},card)
	x.MouseButton1Click:Connect(function() g:Destroy() end)
end
if not WL_CONFIG then warn("TRC: could not load whitelist") showDenied() return end
if WL_CONFIG.enabled==false then warn("TRC: desactivado por el dueno") return end
if not isWL(WL_CONFIG) then showDenied() return end
task.spawn(function()
	while true do
		task.wait(30)
		local ok,cfg=pcall(function()
			local txt=game:HttpGet(WL_URL.."?t="..os.time())
			return loadstring(txt)()
		end)
		local c=(ok and type(cfg)=="table") and cfg or nil
		if c then shared.TRC_CFG=c end
		if c and (c.enabled==false or not isWL(c)) then
			pcall(function()
				local g=(gethui and gethui() or LP.PlayerGui):FindFirstChild("TRC_Service")
				if g then g:Destroy() end
				for _,o in ipairs(workspace:GetDescendants()) do
					if o.Name=="TRC_ESP" or o.Name=="TRC_ESP_Name" then o:Destroy() end
				end
			end)
			break
		end
	end
end)
local src=game:HttpGet("https://raw.githubusercontent.com/mellegaestacochinadacalla-gif/Dkkdkdk/refs/heads/main/TRC_SERVICE_GUI.lua")
src=src:gsub("Enum%.Font%.MontserratSemiBold","Enum.Font.GothamSemibold")
:gsub("Enum%.Font%.MontserratBold","Enum.Font.GothamBold")
:gsub("Enum%.Font%.MontserratMedium","Enum.Font.GothamMedium")
:gsub("Enum%.Font%.Montserrat","Enum.Font.Gotham")
:gsub("UDim2%.new%(0, 94, 0, 94%)","UDim2.new(0, 56, 0, 56)")
:gsub("UDim2%.new%(0, 100, 0, 100%)","UDim2.new(0, 62, 0, 62)")
:gsub("corner%(Float, 24%)","corner(Float, 16)")
:gsub("Position = UDim2%.new%(0, 143, 0%.455, 0%)","Position = UDim2.new(0, 60, 0.45, 0)")
:gsub("gradient%(LCard, Color3%.fromRGB%(24, 24, 28%), Color3%.fromRGB%(4, 4, 5%), 90%)","do local LBg = frame(LCard, {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = C.white}) corner(LBg, 36) gradient(LBg, Color3.fromRGB(24, 24, 28), Color3.fromRGB(4, 4, 5), 90) LCard.BackgroundTransparency = 1 end")
if logo~="" then src=src:gsub('LogoId%s*=%s*""',function()return 'LogoId = "'..logo..'"'end)end
if ico~="" then src=src:gsub('label%(tile, {Size = UDim2%.new%(1, 0, 1, 0%), Text = string%.upper[^\n]*',function()return 'do local I=Instance.new("ImageLabel",tile) I.Size=UDim2.new(1,0,1,0) I.BackgroundTransparency=1 I.ScaleType=Enum.ScaleType.Crop I.Image="'..ico..'" Instance.new("UICorner",I).CornerRadius=UDim.new(0,14) end'end)end
src=src:gsub('{Display = "Tails Doll", Args',function()return '{Display = "Creamdoll", Args = {"creamdoll", "CreamDoll", "Creamdoll", "Cream Doll", "cream doll"}},\n{Display = "Tails Doll", Args'end,1)
local OTHER=[==[
do
local function feat(k) local c=shared.TRC_CFG if not c then return true end if c.enabled==false then return false end return c[k]~=false end
titles.Other = {"Other", "Extra tools"}
local function iconOther(parent)
local img = iconWrapper(parent)
local l = label(img, {Size = UDim2.new(1, 8, 1, 0), Position = UDim2.new(0, -4, 0, 0), Text = "...", Font = F.bold, TextSize = 18, TextXAlignment = Enum.TextXAlignment.Center, TextColor3 = C.sub})
img:GetPropertyChangedSignal("ImageColor3"):Connect(function() l.TextColor3 = img.ImageColor3 end)
return img
end
local OtherPage = addTab("Other", 4, iconOther)

local tpCard = card(OtherPage, 1, "TELEPORT")
local selRow = row(tpCard, 1, 64)
label(selRow, {Position = UDim2.new(0, 20, 0, 0), Size = UDim2.new(0.4, 0, 1, 0), Text = "Selected player", Font = F.semi, TextSize = 13, TextColor3 = C.sub})
local selLabel = label(selRow, {Position = UDim2.new(0.4, 0, 0, 0), Size = UDim2.new(0.6, -20, 1, 0), Text = "None", Font = F.bold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd})

local listRow = row(tpCard, 2, 220)
local plist = new("ScrollingFrame", {
Size = UDim2.new(1, -20, 1, -20), Position = UDim2.new(0, 10, 0, 10), BackgroundTransparency = 1, BorderSizePixel = 0,
ScrollBarThickness = 3, ScrollBarImageColor3 = Color3.fromRGB(200, 200, 205), AutomaticCanvasSize = Enum.AutomaticSize.Y,
CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y,
}, listRow)
new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.Name}, plist)

local selectedPlayer
local pBtns = {}
local function refreshSel()
for p, d in pairs(pBtns) do
local on = (p == selectedPlayer)
tween(d.btn, 0.15, {BackgroundColor3 = on and Color3.fromRGB(58, 58, 66) or Color3.fromRGB(30, 30, 35)})
d.stroke.Transparency = on and 0.2 or 0.92
end
selLabel.Text = selectedPlayer and (selectedPlayer.DisplayName .. " (@" .. selectedPlayer.Name .. ")") or "None"
end
local function addPlayerBtn(p)
if p == LocalPlayer or pBtns[p] then return end
local b = new("TextButton", {Name = string.lower(p.Name), Size = UDim2.new(1, -6, 0, 44), BackgroundColor3 = Color3.fromRGB(30, 30, 35), Text = "", AutoButtonColor = false}, plist)
corner(b, 12)
local st = stroke(b, C.white, 0.92, 1)
label(b, {Position = UDim2.new(0, 16, 0, 0), Size = UDim2.new(1, -32, 1, 0), Text = p.DisplayName .. " (@" .. p.Name .. ")", Font = F.semi, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd})
b.MouseButton1Click:Connect(function() selectedPlayer = p; refreshSel() end)
pBtns[p] = {btn = b, stroke = st}
end
for _, p in ipairs(Players:GetPlayers()) do addPlayerBtn(p) end
connect(Players.PlayerAdded, addPlayerBtn)
connect(Players.PlayerRemoving, function(p)
if pBtns[p] then pBtns[p].btn:Destroy(); pBtns[p] = nil end
if selectedPlayer == p then selectedPlayer = nil; refreshSel() end
end)

local goRow = settingRow(tpCard, 3, "Teleport", "Go to the selected player", 76)
lightButton(goRow, "Teleport", UDim2.new(0, 110, 0, 42), UDim2.new(1, -125, 0.5, -21), function()
if not selectedPlayer then toast("Select a player first") return end
local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
local tHRP = selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
if not myHRP then toast("Your character was not found") return end
if not tHRP then toast(selectedPlayer.DisplayName .. " has no character right now") return end
myHRP.CFrame = tHRP.CFrame * CFrame.new(0, 0, 3)
toast("Teleported to " .. selectedPlayer.DisplayName)
end)

do
local visCard = card(OtherPage, 2, "VISUAL / AIM")

-- ESP
local espOn = false
local espObjs = {}
local function espClear(p)
if espObjs[p] then
for _, o in ipairs(espObjs[p]) do pcall(function() o:Destroy() end) end
espObjs[p] = nil
end
end
local function espApply(p)
if p == LocalPlayer then return end
espClear(p)
local ch = p.Character
if not espOn or not ch then return end
local list = {}
local h = new("Highlight", {Name = "TRC_ESP", FillColor = Color3.fromRGB(255, 60, 60), FillTransparency = 0.6, OutlineColor = C.white, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop}, ch)
list[#list + 1] = h
local head = ch:FindFirstChild("Head")
if head then
local bb = new("BillboardGui", {Name = "TRC_ESP_Name", Size = UDim2.new(0, 160, 0, 20), StudsOffset = Vector3.new(0, 2.5, 0), AlwaysOnTop = true}, head)
label(bb, {Size = UDim2.new(1, 0, 1, 0), Text = p.DisplayName, Font = F.bold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, TextStrokeTransparency = 0.4})
list[#list + 1] = bb
end
espObjs[p] = list
end
local function espHook(p)
if p == LocalPlayer then return end
connect(p.CharacterAdded, function() task.wait(0.6); espApply(p) end)
espApply(p)
end
for _, p in ipairs(Players:GetPlayers()) do espHook(p) end
connect(Players.PlayerAdded, espHook)
connect(Players.PlayerRemoving, espClear)
local espRow = settingRow(visCard, 1, "ESP", "See all players through walls", 76)
toggle(espRow, false, function(on)
espOn = on
for _, p in ipairs(Players:GetPlayers()) do espApply(p) end
end)

-- Aim assist (apunta la camara al jugador elegido en la lista de arriba)
local aimOn = false
local aimRow = settingRow(visCard, 2, "Aim assist", "Aims the camera at the selected player", 76)
local aimTg
aimTg = toggle(aimRow, false, function(on)
if on and not selectedPlayer then
toast("Select a player first (list above)")
aimTg.Set(false, true)
return
end
aimOn = on
end)
connect(RunService.RenderStepped, function()
if not (aimOn and feat("aim")) then return end
local cam = workspace.CurrentCamera
local ch = selectedPlayer and selectedPlayer.Character
local head = ch and (ch:FindFirstChild("Head") or ch:FindFirstChild("HumanoidRootPart"))
if cam and head then
cam.CFrame = cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position, head.Position), 0.45)
end
end)

-- Quitar cooldown (experimental: solo cambia valores locales)
local miscCard = card(OtherPage, 3, "COOLDOWN")
local cdOn = false

-- Capa 1: poner en 0 cualquier valor/atributo de cooldown, en cada frame (no cada 0.15s)
local function cdName(n)
	n = string.lower(n)
	return n:find("cooldown") or n:find("cd_") or (n:find("^cd$"))
end
local function zeroCd(root)
	local objs = root:GetDescendants()
	objs[#objs + 1] = root
	for _, o in ipairs(objs) do
		if (o:IsA("NumberValue") or o:IsA("IntValue")) and cdName(o.Name) then
			pcall(function() if o.Value ~= 0 then o.Value = 0 end end)
		end
		pcall(function()
			for k, v in pairs(o:GetAttributes()) do
				if type(v) == "number" and v ~= 0 and cdName(k) then o:SetAttribute(k, 0) end
			end
		end)
	end
end

-- Capa 2: escuchar el remote real del juego y reaccionar al instante
pcall(function()
	local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("remotes")
	local abCd = remotes and remotes:FindFirstChild("abilityCooldowns")
	if abCd and abCd:IsA("RemoteEvent") then
		connect(abCd.OnClientEvent, function()
			if cdOn and feat("nocooldown") then
				task.defer(function()
					pcall(zeroCd, LocalPlayer)
					if LocalPlayer.Character then pcall(zeroCd, LocalPlayer.Character) end
				end)
			end
		end)
	end
end)

-- Capa 3: forzar en 0/listo cualquier barra o texto de cooldown en la UI (cosmetico, para que se vea disponible)
local function fixCooldownUI()
	local pg = LocalPlayer:FindFirstChild("PlayerGui")
	if not pg then return end
	for _, d in ipairs(pg:GetDescendants()) do
		local n = string.lower(d.Name)
		if n:find("cooldown") then
			pcall(function()
				if d:IsA("Frame") or d:IsA("ImageLabel") then
					if d.Size.X.Scale < 1 and d.Size.X.Scale > 0 then d.Size = UDim2.new(1, d.Size.X.Offset, d.Size.Y.Scale, d.Size.Y.Offset) end
				elseif d:IsA("TextLabel") then
					if tonumber(d.Text) then d.Text = "" end
				end
			end)
		end
	end
end

task.spawn(function()
	while Gui.Parent do
		if cdOn and feat("nocooldown") then
			pcall(function() zeroCd(LocalPlayer) end)
			if LocalPlayer.Character then pcall(function() zeroCd(LocalPlayer.Character) end) end
			pcall(fixCooldownUI)
		end
		task.wait(0.1)
	end
end)
local miscCard = card(OtherPage, 3, "COOLDOWN")
local cdOn = false

-- Capa 1: poner en 0 cualquier valor/atributo de cooldown, en cada frame (no cada 0.15s)
local function cdName(n)
	n = string.lower(n)
	return n:find("cooldown") or n:find("cd_") or (n:find("^cd$"))
end
local function zeroCd(root)
	local objs = root:GetDescendants()
	objs[#objs + 1] = root
	for _, o in ipairs(objs) do
		if (o:IsA("NumberValue") or o:IsA("IntValue")) and cdName(o.Name) then
			pcall(function() if o.Value ~= 0 then o.Value = 0 end end)
		end
		pcall(function()
			for k, v in pairs(o:GetAttributes()) do
				if type(v) == "number" and v ~= 0 and cdName(k) then o:SetAttribute(k, 0) end
			end
		end)
	end
end

-- Capa 2: escuchar el remote real del juego y reaccionar al instante
pcall(function()
	local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("remotes")
	local abCd = remotes and remotes:FindFirstChild("abilityCooldowns")
	if abCd and abCd:IsA("RemoteEvent") then
		connect(abCd.OnClientEvent, function()
			if cdOn and feat("nocooldown") then
				task.defer(function()
					pcall(zeroCd, LocalPlayer)
					if LocalPlayer.Character then pcall(zeroCd, LocalPlayer.Character) end
				end)
			end
		end)
	end
end)

-- Capa 3: forzar en 0/listo cualquier barra o texto de cooldown en la UI (cosmetico, para que se vea disponible)
local function fixCooldownUI()
	local pg = LocalPlayer:FindFirstChild("PlayerGui")
	if not pg then return end
	for _, d in ipairs(pg:GetDescendants()) do
		local n = string.lower(d.Name)
		if n:find("cooldown") then
			pcall(function()
				if d:IsA("Frame") or d:IsA("ImageLabel") then
					if d.Size.X.Scale < 1 and d.Size.X.Scale > 0 then d.Size = UDim2.new(1, d.Size.X.Offset, d.Size.Y.Scale, d.Size.Y.Offset) end
				elseif d:IsA("TextLabel") then
					if tonumber(d.Text) then d.Text = "" end
				end
			end)
		end
	end
end

task.spawn(function()
	while Gui.Parent do
		if cdOn and feat("nocooldown") then
			pcall(function() zeroCd(LocalPlayer) end)
			if LocalPlayer.Character then pcall(function() zeroCd(LocalPlayer.Character) end) end
			pcall(fixCooldownUI)
		end
		task.wait(0.1)
	end
end)
local cdRow = settingRow(miscCard, 1, "No cooldown", "Experimental - may not work on every ability", 76)
toggle(cdRow, false, function(on) cdOn = on; toast(on and "No cooldown: ON" or "No cooldown: OFF") end)

local forceRow = settingRow(miscCard, 2, "Force last ability", "Fires the last ability recorded in Ability Copy, bypassing any local wait", 76)
lightButton(forceRow, "Force", UDim2.new(0, 110, 0, 42), UDim2.new(1, -125, 0.5, -21), function()
	local lib = shared.TRC_AbilityLib
	local ch = shared.TRC_LastChar
	local list = lib and ch and lib[ch]
	if not list or #list == 0 then
		toast("No recorded abilities yet. Use Ability Copy tab first.")
		return
	end
	local last = list[#list]
	local ok = pcall(function() last.remote:FireServer(table.unpack(last.args, 1, last.args.n)) end)
	toast(ok and ("Forced: " .. ch) or "Could not fire that ability")
end)

end
do
local mvCard = card(OtherPage, 4, "MOVEMENT")

-- No stun
local stunOn = false
local lastSpeed = 16
local function stunName(n)
n = string.lower(n)
return n:find("stun") or n:find("frozen") or n:find("freeze") or n:find("paraly")
end
local function clearStun()
local ch = LocalPlayer.Character
if not ch then return end
local hum = ch:FindFirstChildOfClass("Humanoid")
local hrp = ch:FindFirstChild("HumanoidRootPart")
local stunned = false
local objs = ch:GetDescendants()
objs[#objs + 1] = ch
objs[#objs + 1] = LocalPlayer
for _, o in ipairs(objs) do
if o:IsA("BoolValue") and stunName(o.Name) and o.Value then
stunned = true
pcall(function() o.Value = false end)
elseif (o:IsA("NumberValue") or o:IsA("IntValue")) and stunName(o.Name) and o.Value ~= 0 then
stunned = true
pcall(function() o.Value = 0 end)
end
pcall(function()
for k, v in pairs(o:GetAttributes()) do
if stunName(k) then
if v == true then stunned = true; o:SetAttribute(k, false)
elseif type(v) == "number" and v ~= 0 then stunned = true; o:SetAttribute(k, 0) end
end
end
end)
end
if hum then
if hum.PlatformStand then stunned = true; hum.PlatformStand = false end
if hum.WalkSpeed > 0 then lastSpeed = hum.WalkSpeed else stunned = true; hum.WalkSpeed = lastSpeed end
end
if stunned and hrp and hrp.Anchored then hrp.Anchored = false end
end
task.spawn(function()
while Gui.Parent do
if stunOn and feat("nostun") then pcall(clearStun) end
task.wait(0.1)
end
end)
local stunRow = settingRow(mvCard, 1, "No stun", "Removes stun, freeze and paralysis effects", 76)
toggle(stunRow, false, function(on) stunOn = on; toast(on and "No stun: ON" or "No stun: OFF") end)

-- No jump cooldown
local jumpOn = false
local function jumpCdName(n)
n = string.lower(n)
return n:find("jump") and (n:find("cool") or n:find("delay") or n:find("debounce"))
end
local function zeroJump(root)
local objs = root:GetDescendants()
objs[#objs + 1] = root
for _, o in ipairs(objs) do
if jumpCdName(o.Name) then
if o:IsA("BoolValue") then pcall(function() o.Value = false end)
elseif o:IsA("NumberValue") or o:IsA("IntValue") then pcall(function() o.Value = 0 end) end
end
pcall(function()
for k, v in pairs(o:GetAttributes()) do
if jumpCdName(k) then
if v == true then o:SetAttribute(k, false)
elseif type(v) == "number" then o:SetAttribute(k, 0) end
end
end
end)
end
end
task.spawn(function()
while Gui.Parent do
if jumpOn and feat("nojump") then
pcall(function() zeroJump(LocalPlayer) end)
if LocalPlayer.Character then pcall(function() zeroJump(LocalPlayer.Character) end) end
end
task.wait(0.25)
end
end)
connect(UserInputService.JumpRequest, function()
if not (jumpOn and feat("nojump")) then return end
local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
if hum and hum.Health > 0 and hum.FloorMaterial ~= Enum.Material.Air then
hum.Jump = true
hum:ChangeState(Enum.HumanoidStateType.Jumping)
end
end)
local jumpRow = settingRow(mvCard, 2, "No jump cooldown", "Jump again as soon as you touch the ground", 76)
toggle(jumpRow, false, function(on) jumpOn = on; toast(on and "No jump cooldown: ON" or "No jump cooldown: OFF") end)

end
do
local feCard = card(OtherPage, 5, "FE - OTHERS SEE IT")
local feNote = row(feCard, 1, 70)
pill(feNote, "NOTE", UDim2.new(0, 64, 0, 25), UDim2.new(0, 18, 0.5, -12))
label(feNote, {Position = UDim2.new(0, 96, 0, 0), Size = UDim2.new(1, -112, 1, 0), Text = "These move YOUR character, so everyone in the server sees them.", Font = F.med, TextSize = 12, TextColor3 = C.dim, TextWrapped = true})

local function getHum()
local ch = LocalPlayer.Character
return ch and ch:FindFirstChildOfClass("Humanoid")
end
local function getHrp()
local ch = LocalPlayer.Character
return ch and ch:FindFirstChild("HumanoidRootPart")
end

-- Velocidad
local speedOn, desiredSpeed, origSpeed = false, 32, nil
local speedRow = settingRow(feCard, 2, "Custom speed", "Run faster", 76)
toggle(speedRow, false, function(on)
speedOn = on
local hum = getHum()
if on then origSpeed = hum and hum.WalkSpeed
elseif hum and origSpeed then hum.WalkSpeed = origSpeed end
end)
slider(feCard, 3, "Speed", 16, 150, 32, function(v) desiredSpeed = v end)

-- Salto
local jumpPOn, desiredJump = false, 100
local jumpPRow = settingRow(feCard, 4, "Custom jump", "Jump higher", 76)
toggle(jumpPRow, false, function(on) jumpPOn = on end)
slider(feCard, 5, "Jump power", 50, 250, 100, function(v) desiredJump = v end)

connect(RunService.Heartbeat, function()
local hum = getHum()
if not hum then return end
if speedOn then hum.WalkSpeed = desiredSpeed end
if jumpPOn then
if hum.UseJumpPower then hum.JumpPower = desiredJump
else hum.JumpHeight = desiredJump ^ 2 / (2 * workspace.Gravity) end
end
end)

-- Fly (botones arriba/abajo en pantalla)
local flyOn, flySpeed, flyUp, flyDown = false, 60, false, false
local bv, bg
local function flyStop()
if bv then bv:Destroy(); bv = nil end
if bg then bg:Destroy(); bg = nil end
local hum = getHum()
if hum then hum.AutoRotate = true end
end
local function flyStart()
local hrp = getHrp()
if not hrp then return end
bv = new("BodyVelocity", {MaxForce = Vector3.new(1e9, 1e9, 1e9), Velocity = Vector3.new()}, hrp)
bg = new("BodyGyro", {MaxTorque = Vector3.new(1e9, 1e9, 1e9), P = 9e4, CFrame = hrp.CFrame}, hrp)
local hum = getHum()
if hum then hum.AutoRotate = false end
end
local function flyBtn(text, yOff, setter)
local b = new("TextButton", {
Size = UDim2.new(0, 64, 0, 64), Position = UDim2.new(1, -90, 0.5, yOff), BackgroundColor3 = Color3.fromRGB(30, 30, 35),
Text = text, Font = F.bold, TextSize = 24, TextColor3 = C.white, AutoButtonColor = false, Visible = false, ZIndex = 35,
}, Gui)
corner(b, 32)
stroke(b, C.white, 0.5, 1.5)
b.MouseButton1Down:Connect(function() setter(true) end)
b.MouseButton1Up:Connect(function() setter(false) end)
b.MouseLeave:Connect(function() setter(false) end)
return b
end
local upBtn = flyBtn("^", -80, function(v) flyUp = v end)
local downBtn = flyBtn("v", 0, function(v) flyDown = v end)
local flyRow = settingRow(feCard, 6, "Fly", "Use the joystick + up/down buttons", 76)
toggle(flyRow, false, function(on)
flyOn = on
upBtn.Visible, downBtn.Visible = on, on
if on then flyStart() else flyStop() end
end)
slider(feCard, 7, "Fly speed", 20, 200, 60, function(v) flySpeed = v end)
connect(RunService.Heartbeat, function()
if not flyOn then return end
local hrp, hum, cam = getHrp(), getHum(), workspace.CurrentCamera
if not (hrp and hum and cam) then return end
if not (bv and bv.Parent) then flyStart() end
if not (bv and bg) then return end
local vy = (flyUp and 1 or 0) - (flyDown and 1 or 0)
bv.Velocity = hum.MoveDirection * flySpeed + Vector3.new(0, vy * flySpeed, 0)
bg.CFrame = CFrame.new(hrp.Position, hrp.Position + cam.CFrame.LookVector)
end)

-- Noclip
local noclipOn = false
local noclipSaved = {}
connect(RunService.Stepped, function()
local ch = LocalPlayer.Character
if not ch then return end
if noclipOn then
for _, p in ipairs(ch:GetDescendants()) do
if p:IsA("BasePart") and p.CanCollide then
noclipSaved[p] = true
p.CanCollide = false
end
end
end
end)
local noclipRow = settingRow(feCard, 8, "Noclip", "Walk through walls", 76)
toggle(noclipRow, false, function(on)
noclipOn = on
if not on then
for p in pairs(noclipSaved) do pcall(function() p.CanCollide = true end) end
noclipSaved = {}
end
end)

-- Spin
local spinOn = false
connect(RunService.Heartbeat, function()
if not spinOn then return end
local hrp = getHrp()
if hrp then hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(14), 0) end
end)
local spinRow = settingRow(feCard, 9, "Spin", "Spin your character", 76)
toggle(spinRow, false, function(on) spinOn = on end)

end
do
local abCard = card(OtherPage, 6, "ABILITY COPY")
local abNote = row(abCard, 1, 85)
pill(abNote, "HOW", UDim2.new(0, 64, 0, 25), UDim2.new(0, 18, 0.5, -12))
label(abNote, {Position = UDim2.new(0, 96, 0, 0), Size = UDim2.new(1, -112, 1, 0), Text = "1) Turn on Record. 2) Press Change on a character and use its abilities. 3) Change to another one and press the saved abilities.", Font = F.med, TextSize = 12, TextColor3 = C.dim, TextWrapped = true})
local abRecRow = settingRow(abCard, 2, "Record abilities", "Saves what you use under the last Change character", 76)

local abListRow = row(abCard, 3, 230)
local abEmpty = label(abListRow, {Size = UDim2.new(1, 0, 1, 0), Text = "No abilities saved yet", Font = F.med, TextSize = 13, TextColor3 = C.sub, TextXAlignment = Enum.TextXAlignment.Center})
local abScroll = new("ScrollingFrame", {
Size = UDim2.new(1, -20, 1, -20), Position = UDim2.new(0, 10, 0, 10), BackgroundTransparency = 1, BorderSizePixel = 0,
ScrollBarThickness = 3, ScrollBarImageColor3 = Color3.fromRGB(200, 200, 205), AutomaticCanvasSize = Enum.AutomaticSize.Y,
CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y,
}, abListRow)
new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, abScroll)

local abRecorded, abCount, abTotal = {}, {}, 0
local abRecOn, abHooked = false, false
local ABIL = {abilities = true}
local abLib = shared.TRC_AbilityLib or {}
shared.TRC_AbilityLib = abLib

local function abSig(args)
local t = {}
for i = 1, args.n do t[#t + 1] = typeof(args[i]) .. ":" .. tostring(args[i]) end
return table.concat(t, "|")
end

local function abOnRecord(remote, args)
local ch = shared.TRC_LastChar or "Unknown"
local sig = abSig(args)
local key = ch .. "|" .. remote.Name .. "|" .. sig
if abRecorded[key] then return end
abRecorded[key] = true
abLib[ch] = abLib[ch] or {}
table.insert(abLib[ch], {remote = remote, args = args, sig = sig})
abCount[ch] = (abCount[ch] or 0) + 1
abTotal += 1
abEmpty.Visible = false
local short = sig
if #short > 34 then short = string.sub(short, 1, 34) .. ".." end
local b = new("TextButton", {Size = UDim2.new(1, -6, 0, 44), BackgroundColor3 = Color3.fromRGB(30, 30, 35), Text = "", AutoButtonColor = false, LayoutOrder = abTotal}, abScroll)
corner(b, 12)
stroke(b, C.white, 0.92, 1)
label(b, {Position = UDim2.new(0, 16, 0, 0), Size = UDim2.new(1, -90, 1, 0), Text = ch .. "  #" .. abCount[ch] .. "   " .. short, Font = F.semi, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd})
label(b, {Position = UDim2.new(1, -66, 0, 0), Size = UDim2.new(0, 54, 1, 0), Text = "USE", Font = F.bold, TextSize = 12, TextColor3 = C.dim, TextXAlignment = Enum.TextXAlignment.Right})
b.MouseButton1Click:Connect(function()
local ok = pcall(function() remote:FireServer(table.unpack(args, 1, args.n)) end)
toast(ok and ("Used: " .. ch .. " #" .. abCount[ch]) or "Could not use that ability")
end)
end

local function abSetupHook()
if abHooked then return true end
if not (hookmetamethod and getnamecallmethod and newcclosure) then return false end
local old
old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
local m = getnamecallmethod()
if abRecOn and m == "FireServer" and typeof(self) == "Instance" and ABIL[self.Name] and not (checkcaller and checkcaller()) then
local args = table.pack(...)
task.defer(function() pcall(abOnRecord, self, args) end)
end
return old(self, ...)
end))
abHooked = true
return true
end

local abRecTg
abRecTg = toggle(abRecRow, false, function(on)
if on then
local ok, res = pcall(abSetupHook)
if not (ok and res) then
toast("Your executor can't record abilities")
abRecTg.Set(false, true)
return
end
end
abRecOn = on
toast(on and "Recording abilities: ON" or "Recording abilities: OFF")
end)

local abClearRow = settingRow(abCard, 4, "Clear saved", "Delete all saved abilities", 76)
lightButton(abClearRow, "Clear", UDim2.new(0, 110, 0, 42), UDim2.new(1, -125, 0.5, -21), function()
for _, c in ipairs(abScroll:GetChildren()) do
if c:IsA("TextButton") then c:Destroy() end
end
abRecorded, abCount, abTotal = {}, {}, 0
abEmpty.Visible = true
toast("Saved abilities cleared")
end, true)

end
local fillCard = card(OtherPage, 7, "SCRIPTS")
for i = 1, 3 do
local r = settingRow(fillCard, i, "Script " .. i, "Placeholder - coming soon", 76)
lightButton(r, "Soon", UDim2.new(0, 110, 0, 42), UDim2.new(1, -125, 0.5, -21), function() toast("Script " .. i .. " - coming soon") end, true)
end

end

]==]
do local a='local fpsCard = card(FxPage, 1, "FPS COUNTER")'
local i,j=src:find(a,1,true)
if i then src=src:sub(1,i-1)..OTHER..src:sub(i) end end
src=src:gsub("executions %+= 1",function()return 'executions += 1 shared.TRC_LastChar = data.Display'end,1)
local f,e=loadstring(src)
if not f then warn(e)return end
local ok,e2=pcall(f)
if not ok then warn(e2)end
