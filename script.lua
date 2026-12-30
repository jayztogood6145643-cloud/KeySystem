--[[
    ================================================================
    [ OYB OFFICIAL | ROBLOX DEVELOPER ]
    Website: https://oybofficial.com/
    Builder: https://oybofficial.com/keysystem
    YouTube: https://youtube.com/@OYBOfficial
    Discord: https://discord.gg/kT55J724BK
    ================================================================
]]
local Config = {
    -- [1] PlatoBoost Settings
    ServiceId       = 0, -- Your PlatoBoost Service ID
    PlatoSecret     = "Token", -- Your PlatoBoost Secret Key

    -- [2] Anti-Bypass / Global Secret Variable
    Secret          = "Code", -- This makes the script ONLY run from the key script. Even if they copy the original obfuscated script to bypass the key, they won't be able to!
    
    -- [3] Scripts & Links
    MainScriptURL   = "Link", -- The raw URL of your main script
    
    -- [4] Social Media Settings (Set to true to show, false to hide)
    ShowDiscord     = false,
    DiscordURL      = "https://discord.gg/kT55J724BK",
    
    ShowInstagram   = false,
    InstagramURL    = "https://www.instagram.com/oyb0i/",
    
    ShowYoutube     = false,
    YoutubeURL      = "https://www.youtube.com/channel/UCAlXXV1Hbvf7WbfXARuVtiQ",

    -- [5] File System
    KeyFileName     = "Mykey.txt", -- The name of the file where the valid key will be saved for auto-login

    -- [6] GUI Management
    OldGuiName      = "", -- Name of the old GUI to destroy if it's already open
    MainGuiName     = "", -- Name of the main script's GUI to check if it's already executing

    -- [7] Hub Information & UI Text
    HubName         = "Test", -- The main title shown at the top of the GUI
    HubDescription  = "Test" -- The text shown below the title
}

-------------------------------------------------------------------------------
--! LIBRARIES (JSON & CRYPTOGRAPHY) - DO NOT MODIFY
-------------------------------------------------------------------------------
local a=2^32;local b=a-1;local function c(d,e)local f,g=0,1;while d~=0 or e~=0 do local h,i=d%2,e%2;local j=(h+i)%2;f=f+j*g;d=math.floor(d/2)e=math.floor(e/2)g=g*2 end;return f%a end;local function k(d,e,l,...)local m;if e then d=d%a;e=e%a;m=c(d,e)if l then m=k(m,l,...)end;return m elseif d then return d%a else return 0 end end;local function n(d,e,l,...)local m;if e then d=d%a;e=e%a;m=(d+e-c(d,e))/2;if l then m=n(m,l,...)end;return m elseif d then return d%a else return b end end;local function o(p)return b-p end;local function q(d,r)if r<0 then return lshift(d,-r)end;return math.floor(d%2^32/2^r)end;local function s(p,r)if r>31 or r<-31 then return 0 end;return q(p%a,r)end;local function lshift(d,r)if r<0 then return s(d,-r)end;return d*2^r%2^32 end;local function t(p,r)p=p%a;r=r%32;local u=n(p,2^r-1)return s(p,r)+lshift(u,32-r)end;local v={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(x)return string.gsub(x,".",function(l)return string.format("%02x",string.byte(l))end)end;local function y(z,A)local x=""for B=1,A do local C=z%256;x=string.char(C)..x;z=(z-C)/256 end;return x end;local function D(x,B)local A=0;for B=B,B+3 do A=A*256+string.byte(x,B)end;return A end;local function E(F,G)local H=64-(G+9)%64;G=y(8*G,8)F=F.."\128"..string.rep("\0",H)..G;assert(#F%64==0)return F end;local function I(J)J[1]=0x6a09e667;J[2]=0xbb67ae85;J[3]=0x3c6ef372;J[4]=0xa54ff53a;J[5]=0x510e527f;J[6]=0x9b05688c;J[7]=0x1f83d9ab;J[8]=0x5be0cd19;return J end;local function K(F,B,J)local L={}for M=1,16 do L[M]=D(F,B+(M-1)*4)end;for M=17,64 do local N=L[M-15]local O=k(t(N,7),t(N,18),s(N,3))N=L[M-2]L[M]=(L[M-16]+O+L[M-7]+k(t(N,17),t(N,19),s(N,10)))%a end;local d,e,l,P,Q,R,S,T=J[1],J[2],J[3],J[4],J[5],J[6],J[7],J[8]for B=1,64 do local O=k(t(d,2),t(d,13),t(d,22))local U=k(n(d,e),n(d,l),n(e,l))local V=(O+U)%a;local W=k(t(Q,6),t(Q,11),t(Q,25))local X=k(n(Q,R),n(o(Q),S))local Y=(T+W+X+v[B]+L[B])%a;T=S;S=R;R=Q;Q=(P+Y)%a;P=l;l=e;e=d;d=(Y+V)%a end;J[1]=(J[1]+d)%a;J[2]=(J[2]+e)%a;J[3]=(J[3]+l)%a;J[4]=(J[4]+P)%a;J[5]=(J[5]+Q)%a;J[6]=(J[6]+R)%a;J[7]=(J[7]+S)%a;J[8]=(J[8]+T)%a end;local function Z(F)F=E(F,#F)local J=I({})for B=1,#F,64 do K(F,B,J)end;return w(y(J[1],4)..y(J[2],4)..y(J[3],4)..y(J[4],4)..y(J[5],4)..y(J[6],4)..y(J[7],4)..y(J[8],4))end;local e;local l={["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}local P={["/"]="/"}for Q,R in pairs(l)do P[R]=Q end;local S=function(T)return"\\"..(l[T]or string.format("u%04x",T:byte()))end;local B=function(M)return"null"end;local v=function(M,z)local _={}z=z or{}if z[M]then error("circular reference")end;z[M]=true;if rawget(M,1)~=nil or next(M)==nil then local A=0;for Q in pairs(M)do if type(Q)~="number"then error("invalid table: mixed or invalid key types")end;A=A+1 end;if A~=#M then error("invalid table: sparse array")end;for a0,R in ipairs(M)do table.insert(_,e(R,z))end;z[M]=nil;return"["..table.concat(_,",").."]"else for Q,R in pairs(M)do if type(Q)~="string"then error("invalid table: mixed or invalid key types")end;table.insert(_,e(Q,z)..":"..e(R,z))end;z[M]=nil;return"{"..table.concat(_,",").."}"end end;local g=function(M)return'"'..M:gsub('[%z\1-\31\\\"]',S)..'"'end;local a1=function(M)if M~=M or M<=-math.huge or M>=math.huge then error("unexpected number value '"..tostring(M).."'")end;return string.format("%.14g",M)end;local j={["nil"]=B,["table"]=v,["string"]=g,["number"]=a1,["boolean"]=tostring}e=function(M,z)local x=type(M)local a2=j[x]if a2 then return a2(M,z)end;error("unexpected type '"..x.."'")end;local a3=function(M)return e(M)end;local a4;local N=function(...)local _={}for a0=1,select("#",...)do _[select(a0,...)]=true end;return _ end;local L=N(" ","\t","\r","\n")local p=N(" ","\t","\r","\n","]","}",",")local a5=N("\\","/",'"',"b","f","n","r","t","u")local m=N("true","false","null")local a6={["true"]=true,["false"]=false,["null"]=nil}local a7=function(a8,a9,aa,ab)for a0=a9,#a8 do if aa[a8:sub(a0,a0)]~=ab then return a0 end end;return#a8+1 end;local ac=function(a8,a9,J)local ad=1;local ae=1;for a0=1,a9-1 do ae=ae+1;if a8:sub(a0,a0)=="\n"then ad=ad+1;ae=1 end end;error(string.format("%s at line %d col %d",J,ad,ae))end;local af=function(A)local a2=math.floor;if A<=0x7f then return string.char(A)elseif A<=0x7ff then return string.char(a2(A/64)+192,A%64+128)elseif A<=0xffff then return string.char(a2(A/4096)+224,a2(A%4096/64)+128,A%64+128)elseif A<=0x10ffff then return string.char(a2(A/262144)+240,a2(A%262144/4096)+128,a2(A%4096/64)+128,A%64+128)end;error(string.format("invalid unicode codepoint '%x'",A))end;local ag=function(ah)local ai=tonumber(ah:sub(1,4),16)local aj=tonumber(ah:sub(7,10),16)if aj then return af((ai-0xd800)*0x400+aj-0xdc00+0x10000)else return af(ai)end end;local ak=function(a8,a0)local _=""local al=a0+1;local Q=al;while al<=#a8 do local am=a8:byte(al)if am<32 then ac(a8,al,"control character in string")elseif am==92 then _=_..a8:sub(Q,al-1)al=al+1;local T=a8:sub(al,al)if T=="u"then local an=a8:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",al+1)or a8:match("^%x%x%x%x",al+1)or ac(a8,al-1,"invalid unicode escape in string")_=_..ag(an)al=al+#an else if not a5[T]then ac(a8,al-1,"invalid escape char '"..T.."' in string")end;_=_..P[T]end;Q=al+1 elseif am==34 then _=_..a8:sub(Q,al-1)return _,al+1 end;al=al+1 end;ac(a8,a0,"expected closing quote for string")end;local ao=function(a8,a0)local am=a7(a8,a0,p)local ah=a8:sub(a0,am-1)local A=tonumber(ah)if not A then ac(a8,a0,"invalid number '"..ah.."'")end;return A,am end;local ap=function(a8,a0)local am=a7(a8,a0,p)local aq=a8:sub(a0,am-1)if not m[aq]then ac(a8,a0,"invalid literal '"..aq.."'")end;return a6[aq],am end;local ar=function(a8,a0)local _={}local A=1;a0=a0+1;while 1 do local am;a0=a7(a8,a0,L,true)if a8:sub(a0,a0)=="]"then a0=a0+1;break end;am,a0=a4(a8,a0)_[A]=am;A=A+1;a0=a7(a8,a0,L,true)local as=a8:sub(a0,a0)a0=a0+1;if as=="]"then break end;if as~=","then ac(a8,a0,"expected ']' or ','")end end;return _,a0 end;local at=function(a8,a0)local _={}a0=a0+1;while 1 do local au,M;a0=a7(a8,a0,L,true)if a8:sub(a0,a0)=="}"then a0=a0+1;break end;if a8:sub(a0,a0)~='"'then ac(a8,a0,"expected string for key")end;au,a0=a4(a8,a0)a0=a7(a8,a0,L,true)if a8:sub(a0,a0)~=":"then ac(a8,a0,"expected ':' after key")end;a0=a7(a8,a0+1,L,true)M,a0=a4(a8,a0)_[au]=M;a0=a7(a8,a0,L,true)local as=a8:sub(a0,a0)a0=a0+1;if as=="}"then break end;if as~=","then ac(a8,a0,"expected '}' or ','")end end;return _,a0 end;local av={['"']=ak,["0"]=ao,["1"]=ao,["2"]=ao,["3"]=ao,["4"]=ao,["5"]=ao,["6"]=ao,["7"]=ao,["8"]=ao,["9"]=ao,["-"]=ao,["t"]=ap,["f"]=ap,["n"]=ap,["["]=ar,["{"]=at}a4=function(a8,a9)local as=a8:sub(a9,a9)local a2=av[as]if a2 then return a2(a8,a9)end;ac(a8,a9,"unexpected character '"..as.."'")end;local aw=function(a8)if type(a8)~="string"then error("expected argument of type string, got "..type(a8))end;local _,a9=a4(a8,a7(a8,1,L,true))a9=a7(a8,a9,L,true)if a9<=#a8 then ac(a8,a9,"trailing garbage")end;return _ end;
local lEncode, lDecode, lDigest = a3, aw, Z;

-------------------------------------------------------------------------------
--! CORE FUNCTIONS (REQUESTS & VERIFICATION)
-------------------------------------------------------------------------------

local useNonce = true 

local function safeRequest(options)
    local req = request or http_request or syn_request or (http and http.request )
    if not req then return nil, "HTTP requests not supported" end
    local success, response = pcall(function() return req(options) end)
    if success and type(response) == "table" then 
        return response 
    else 
       
        return nil, "Connection Error: " .. tostring(response or "Unknown") 
    end
end

local fSetClipboard = setclipboard or toclipboard or function() end
local fStringChar, fToString, fOsTime, fMathRandom, fMathFloor = string.char, tostring, os.time, math.random, math.floor
local fGetHwid = gethwid or function() return game:GetService("RbxAnalyticsService"):GetClientId() end

local cachedLink, cachedTime = "", 0
local host = "https://api.platoboost.com"

local function checkConnectivity( )
    local response, err = safeRequest({Url = host .. "/public/connectivity", Method = "GET"})
    if not response or (response.StatusCode ~= 200 and response.StatusCode ~= 429) then
        host = "https://api.platoboost.net"
        local fallbackResponse, fallbackErr = safeRequest({Url = host .. "/public/connectivity", Method = "GET"})
        if not fallbackResponse then
            return false 
        end
    end
    return true
end

local function generateNonce()
    local str = ""
    for _ = 1, 16 do str = str .. fStringChar(fMathFloor(fMathRandom() * (122 - 97 + 1)) + 97) end
    return str
end

local function cacheLink()
    local isConnected = checkConnectivity()
    if not isConnected then
        return false, "Delta/Network Error! Use VPN or change Executor."
    end
    
    if cachedTime + (10*60) < fOsTime() then
        local response, err = safeRequest({
            Url = host .. "/public/start",
            Method = "POST",
            Body = lEncode({service = Config.ServiceId, identifier = lDigest(fGetHwid())}),
            Headers = {["Content-Type"] = "application/json"}
        })
        if response and response.StatusCode == 200 then
            local decoded = lDecode(response.Body)
            if decoded.success then
                cachedLink = decoded.data.url
                cachedTime = fOsTime()
                return true, cachedLink
            end
        end
        return false, err or "Server Unreachable"
    end
    return true, cachedLink
end

local function redeemKey(key)
    local nonce = generateNonce()
    local body = {identifier = lDigest(fGetHwid()), key = key}
    if useNonce then body.nonce = nonce end
    
    local response, err = safeRequest({
        Url = host .. "/public/redeem/" .. fToString(Config.ServiceId),
        Method = "POST",
        Body = lEncode(body),
        Headers = {["Content-Type"] = "application/json"}
    })
    
    if response and response.StatusCode == 200 then
        local decoded = lDecode(response.Body)
        if decoded.success and decoded.data.valid then
            if useNonce then
                if decoded.data.hash == lDigest("true" .. "-" .. nonce .. "-" .. Config.PlatoSecret) then 
                    if writefile then writefile(Config.KeyFileName, key) end
                    return true, "Success" 
                end
                return false, "Integrity Check Failed"
            end
            if writefile then writefile(Config.KeyFileName, key) end
            return true, "Success"
        end
        return false, decoded.message or "Invalid Key"
    end
    return false, err or "Server Error"
end

-------------------------------------------------------------------------------
--! GUI & MAIN SCRIPT EXECUTION
-------------------------------------------------------------------------------

local function StartMainScript()
    local player = game:GetService("Players").LocalPlayer
    local pGui = player:WaitForChild("PlayerGui")
    
    if pGui:FindFirstChild(Config.OldGuiName) then 
        pGui[Config.OldGuiName]:Destroy() 
        task.wait(0.1)
    end
    
    _G[Config.Secret] = true 
    
    loadstring(game:HttpGet(Config.MainScriptURL))()
end

local function CreateGUI()
    local player = game:GetService("Players").LocalPlayer
    local coreGui = game:GetService("CoreGui")
    local targetParent = pcall(function() return coreGui end) and coreGui or player:WaitForChild("PlayerGui")
    
    if targetParent:FindFirstChild("OYB_KeySystem") then targetParent.OYB_KeySystem:Destroy() end

    local ScreenGui = Instance.new("ScreenGui", targetParent)
    ScreenGui.Name = "OYB_KeySystem"
    ScreenGui.ResetOnSpawn = false

    local MainFrame = Instance.new("Frame", ScreenGui)
    MainFrame.Size = UDim2.new(0, 340, 0, 420)
    MainFrame.Position = UDim2.new(0.5, -170, 0.5, -210)
    MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    MainFrame.Active = true;
    MainFrame.Draggable = true
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 15)
    
    local mainStroke = Instance.new("UIStroke", MainFrame)
    mainStroke.Thickness = 2;
    mainStroke.Color = Color3.fromRGB(40, 40, 40)

    local CloseBtn = Instance.new("TextButton", MainFrame)
    CloseBtn.Size = UDim2.new(0, 30, 0, 30)
    CloseBtn.Position = UDim2.new(1, -35, 0, 10)
    CloseBtn.BackgroundTransparency = 1
    CloseBtn.Text = "X"
    CloseBtn.TextColor3 = Color3.fromRGB(255, 50, 50)
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.TextSize = 18
    CloseBtn.ZIndex = 10
    CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

    local Title = Instance.new("TextLabel", MainFrame)
    Title.Size = UDim2.new(1, 0, 0, 50)
    Title.Text = Config.HubName
    Title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Title.TextColor3 = Color3.fromRGB(0, 170, 255)
    Title.Font = Enum.Font.GothamBold;
    Title.TextSize = 16
    Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 15)

    local PromoText = Instance.new("TextLabel", MainFrame)
    PromoText.Size = UDim2.new(0.9, 0, 0, 50)
    PromoText.Position = UDim2.new(0.05, 0, 0, 50)
    PromoText.BackgroundTransparency = 1
    PromoText.Text = Config.HubDescription
    PromoText.TextColor3 = Color3.fromRGB(0, 170, 255)
    PromoText.Font = Enum.Font.GothamBold;
    PromoText.TextSize = 14
    PromoText.TextWrapped = true

    local function AddRainbowStroke(parent)
        local stroke = Instance.new("UIStroke", parent)
        stroke.Thickness = 2
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        task.spawn(function()
            while task.wait() do
                local hue = tick() % 5 / 5
                stroke.Color = Color3.fromHSV(hue, 1, 1)
            end
        end)
    end

    local currentYOffset = 105

    if Config.ShowDiscord then
        local DiscordBtn = Instance.new("TextButton", MainFrame)
        DiscordBtn.Size = UDim2.new(0.85, 0, 0, 35)
        DiscordBtn.Position = UDim2.new(0.075, 0, 0, currentYOffset)
        DiscordBtn.Text = "      JOIN DISCORD"
        DiscordBtn.Font = "GothamBold";
        DiscordBtn.TextSize = 14
        DiscordBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
        DiscordBtn.TextColor3 = Color3.new(1, 1, 1)
        Instance.new("UICorner", DiscordBtn)
        AddRainbowStroke(DiscordBtn)

        local DiscordIcon = Instance.new("ImageLabel", DiscordBtn)
        DiscordIcon.Size = UDim2.new(0, 20, 0, 20)
        DiscordIcon.Position = UDim2.new(0.1, 0, 0.5, -10)
        DiscordIcon.BackgroundTransparency = 1
        DiscordIcon.Image = "rbxassetid://18505728201"
        
        DiscordBtn.MouseButton1Click:Connect(function()
            fSetClipboard(Config.DiscordURL)
            local Status = MainFrame:FindFirstChild("StatusLabel")
            if Status then 
                Status.Text = "Discord Link Copied!"
                Status.TextColor3 = Color3.fromRGB(88, 101, 242)
            end
            local inviteCode = string.match(Config.DiscordURL, "discord%.gg/([%w-]+)")
            if syn and syn.request and inviteCode then
                syn.request({Url = "http://localhost:1111/discord?invite=" .. inviteCode, Method = "GET"})
            end
        end)
        
        currentYOffset = currentYOffset + 45
    end

    if Config.ShowInstagram then
        local InstaBtn = Instance.new("TextButton", MainFrame)
        InstaBtn.Size = UDim2.new(0.85, 0, 0, 35)
        InstaBtn.Position = UDim2.new(0.075, 0, 0, currentYOffset)
        InstaBtn.Text = "      FOLLOW INSTAGRAM"
        InstaBtn.Font = "GothamBold";
        InstaBtn.TextSize = 14
        InstaBtn.BackgroundColor3 = Color3.fromRGB(225, 48, 108)
        InstaBtn.TextColor3 = Color3.new(1, 1, 1)
        Instance.new("UICorner", InstaBtn)
        AddRainbowStroke(InstaBtn)

        local InstaIcon = Instance.new("ImageLabel", InstaBtn)
        InstaIcon.Size = UDim2.new(0, 20, 0, 20)
        InstaIcon.Position = UDim2.new(0.1, 0, 0.5, -10)
        InstaIcon.BackgroundTransparency = 1
        InstaIcon.Image = "rbxassetid://18355586382"
        
        InstaBtn.MouseButton1Click:Connect(function()
            fSetClipboard(Config.InstagramURL)
            local Status = MainFrame:FindFirstChild("StatusLabel")
            if Status then 
                Status.Text = "Instagram Link Copied!"
                Status.TextColor3 = Color3.fromRGB(225, 48, 108)
            end
        end)
        
        currentYOffset = currentYOffset + 45
    end
    
    if Config.ShowYoutube then
        local YTBtn = Instance.new("TextButton", MainFrame)
        YTBtn.Size = UDim2.new(0.85, 0, 0, 35)
        YTBtn.Position = UDim2.new(0.075, 0, 0, currentYOffset)
        YTBtn.Text = "      SUBSCRIBE YOUTUBE"
        YTBtn.Font = "GothamBold";
        YTBtn.TextSize = 14
        YTBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        YTBtn.TextColor3 = Color3.new(1, 1, 1)
        Instance.new("UICorner", YTBtn)
        AddRainbowStroke(YTBtn)

        local YTIcon = Instance.new("ImageLabel", YTBtn)
        YTIcon.Size = UDim2.new(0, 20, 0, 20)
        YTIcon.Position = UDim2.new(0.1, 0, 0.5, -10)
        YTIcon.BackgroundTransparency = 1
        YTIcon.Image = "rbxassetid://82532989017804"
        
        YTBtn.MouseButton1Click:Connect(function()
            fSetClipboard(Config.YoutubeURL)
            local Status = MainFrame:FindFirstChild("StatusLabel")
            if Status then
                Status.Text = "YouTube Link Copied!"
                Status.TextColor3 = Color3.fromRGB(255, 0, 0)
            end
        end)
        
        currentYOffset = currentYOffset + 45
    end

    local KeyInput = Instance.new("TextBox", MainFrame)
    KeyInput.Size = UDim2.new(0.85, 0, 0, 40)
    KeyInput.Position = UDim2.new(0.075, 0, 0, currentYOffset + 15)
    KeyInput.PlaceholderText = "Enter Key..."
    KeyInput.Text = ""
    KeyInput.Font = Enum.Font.GothamSemibold;
    KeyInput.TextSize = 14
    KeyInput.BackgroundColor3 = Color3.fromRGB(25, 25, 25);
    KeyInput.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", KeyInput)

    local VerifyBtn = Instance.new("TextButton", MainFrame)
    VerifyBtn.Size = UDim2.new(0.4, 0, 0, 40)
    VerifyBtn.Position = UDim2.new(0.075, 0, 0, currentYOffset + 65)
    VerifyBtn.Text = "VERIFY"
    VerifyBtn.Font = "GothamBold";
    VerifyBtn.TextSize = 14
    VerifyBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255);
    VerifyBtn.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", VerifyBtn)

    local GetKeyBtn = Instance.new("TextButton", MainFrame)
    GetKeyBtn.Size = UDim2.new(0.4, 0, 0, 40)
    GetKeyBtn.Position = UDim2.new(0.525, 0, 0, currentYOffset + 65)
    GetKeyBtn.Text = "GET KEY"
    GetKeyBtn.Font = "GothamBold";
    GetKeyBtn.TextSize = 14
    GetKeyBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35);
    GetKeyBtn.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", GetKeyBtn)

    local Status = Instance.new("TextLabel", MainFrame)
    Status.Name = "StatusLabel"
    Status.Size = UDim2.new(1, 0, 0, 30)
    Status.Position = UDim2.new(0, 0, 0, currentYOffset + 115)
    Status.BackgroundTransparency = 1
    Status.Text = "Waiting for input..."
    Status.TextColor3 = Color3.fromRGB(150, 150, 150)
    Status.Font = Enum.Font.Gotham;
    Status.TextSize = 12
    
    MainFrame.Size = UDim2.new(0, 340, 0, currentYOffset + 160)

    VerifyBtn.MouseButton1Click:Connect(function()
        local key = KeyInput.Text
        if key == "" then Status.Text = "Enter a key!"; return end
        Status.Text = "Verifying..."
        local success, msg = redeemKey(key)
        if success then
            Status.Text = "Success! Loading..."
            Status.TextColor3 = Color3.fromRGB(0, 255, 100)
            task.wait(0.5)
            ScreenGui:Destroy()
            StartMainScript()
        else
            Status.Text = msg
            Status.TextColor3 = Color3.fromRGB(255, 50, 50)
        end
    end)

    GetKeyBtn.MouseButton1Click:Connect(function()
        Status.Text = "Getting Link..."
        local success, link = cacheLink()
        if success then
            fSetClipboard(link)
            Status.Text = "Link Copied!"
            Status.TextColor3 = Color3.fromRGB(0, 170, 255)
        else
            Status.Text = tostring(link) 
            Status.TextColor3 = Color3.fromRGB(255, 100, 100)
        end
    end)

    if isfile and isfile(Config.KeyFileName) then
        local savedKey = readfile(Config.KeyFileName)
        if savedKey ~= "" then
            Status.Text = "Found saved key, verifying..."
            task.spawn(function()
                local success, msg = redeemKey(savedKey)
                if success then
                    Status.Text = "Auto-login success!"
                    Status.TextColor3 = Color3.fromRGB(0, 255, 100)
                    task.wait(0.5)
                    ScreenGui:Destroy()
                    StartMainScript()
                else
                    Status.Text = "Saved key expired or invalid."
                    Status.TextColor3 = Color3.fromRGB(255, 150, 0)
                end
            end)
        end
    end
end

local player = game:GetService("Players").LocalPlayer
local pGui = player:WaitForChild("PlayerGui")

if pGui:FindFirstChild(Config.MainGuiName) then
    StartMainScript() 
    return
end

CreateGUI()
--[[ 555 SCRAPZ — FP Combat Hub + Recolorable Cham ESP + Resize Handle + Unload ]]
local DISCORD_INVITE = "https://discord.gg/vM8qztVKp3"
local REQUIRED_KEY = "777"

if getgenv().V_555_CLEAN then
	pcall(getgenv().V_555_CLEAN)
	getgenv().V_555_CLEAN = nil
end
if getgenv().V_555_HUB then
	pcall(function() getgenv().V_555_HUB:Destroy() end)
	getgenv().V_555_HUB = nil
end

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local Run = game:GetService("RunService")
local Tween = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local GuiService = game:GetService("GuiService")
local LP = Players.LocalPlayer

local unpack = table.unpack or unpack
local pack = table.pack or function(...) return { n = select("#", ...), ... } end
local nc = newcclosure or function(f) return f end

local UI_THEMES = {
	{
		name = "Crimson",
		bg = Color3.fromRGB(12, 13, 17),
		panel = Color3.fromRGB(20, 22, 28),
		panel2 = Color3.fromRGB(30, 33, 42),
		border = Color3.fromRGB(52, 57, 72),
		accent = Color3.fromRGB(228, 46, 66),
		accent2 = Color3.fromRGB(255, 104, 120),
		text = Color3.fromRGB(246, 248, 252),
		sub = Color3.fromRGB(168, 175, 190),
		off = Color3.fromRGB(62, 67, 82),
		ok = Color3.fromRGB(68, 212, 126),
		warn = Color3.fromRGB(246, 188, 66),
	},
	{
		name = "Ocean",
		bg = Color3.fromRGB(10, 15, 22),
		panel = Color3.fromRGB(16, 24, 35),
		panel2 = Color3.fromRGB(24, 35, 50),
		border = Color3.fromRGB(42, 62, 86),
		accent = Color3.fromRGB(38, 148, 242),
		accent2 = Color3.fromRGB(105, 188, 255),
		text = Color3.fromRGB(244, 249, 255),
		sub = Color3.fromRGB(156, 178, 204),
		off = Color3.fromRGB(52, 68, 88),
		ok = Color3.fromRGB(64, 214, 156),
		warn = Color3.fromRGB(246, 190, 72),
	},
	{
		name = "Emerald",
		bg = Color3.fromRGB(10, 18, 15),
		panel = Color3.fromRGB(16, 28, 23),
		panel2 = Color3.fromRGB(24, 40, 33),
		border = Color3.fromRGB(44, 74, 60),
		accent = Color3.fromRGB(34, 196, 126),
		accent2 = Color3.fromRGB(102, 236, 176),
		text = Color3.fromRGB(244, 252, 248),
		sub = Color3.fromRGB(158, 188, 174),
		off = Color3.fromRGB(54, 76, 66),
		ok = Color3.fromRGB(92, 228, 134),
		warn = Color3.fromRGB(246, 192, 68),
	},
	{
		name = "Violet",
		bg = Color3.fromRGB(14, 11, 20),
		panel = Color3.fromRGB(22, 18, 32),
		panel2 = Color3.fromRGB(33, 27, 46),
		border = Color3.fromRGB(60, 50, 82),
		accent = Color3.fromRGB(156, 76, 246),
		accent2 = Color3.fromRGB(196, 138, 255),
		text = Color3.fromRGB(248, 245, 255),
		sub = Color3.fromRGB(174, 164, 198),
		off = Color3.fromRGB(68, 58, 88),
		ok = Color3.fromRGB(76, 216, 148),
		warn = Color3.fromRGB(248, 190, 74),
	},
}

local COL = {}
for k, v in pairs(UI_THEMES[1]) do
	COL[k] = v
end

local F = Enum.Font

local ESP_PRESETS = {
	{ name = "Crimson", color = Color3.fromRGB(235, 52, 78) },
	{ name = "Cyan",    color = Color3.fromRGB(56, 216, 240) },
	{ name = "Lime",    color = Color3.fromRGB(72, 224, 128) },
	{ name = "Gold",    color = Color3.fromRGB(248, 196, 64) },
	{ name = "Violet",  color = Color3.fromRGB(178, 102, 255) },
}

local MIN_W, MIN_H = 400, 320
local MAX_W, MAX_H = 920, 680

local function new(c, p)
	local i = Instance.new(c)
	for k, v in pairs(p) do if k ~= "Parent" then i[k] = v end end
	i.Parent = p.Parent
	return i
end
local function corner(p, r) new("UICorner", { CornerRadius = UDim.new(0, r or 8), Parent = p }) end
local function stroke(p, c, t) return new("UIStroke", { Color = c or COL.border, Thickness = t or 1, Parent = p }) end

local function bindPress(btn, cb)
	btn.MouseButton1Click:Connect(cb)
	if UIS.TouchEnabled then
		btn.TouchTap:Connect(cb)
	end
end

local function copyDiscord(silent)
	local copied = false
	for _, fn in ipairs({ setclipboard, toclipboard, set_clipboard }) do
		if type(fn) == "function" then
			copied = pcall(fn, DISCORD_INVITE)
			if copied then break end
		end
	end
	if not silent then
		print("[555 SCRAPZ] Join Discord for key (easy keysystem • est. 3 min): " .. DISCORD_INVITE)
	end
	return copied
end

local function attachResponsiveScale(frame, getBaseSize, trackConn)
	local scale = Instance.new("UIScale")
	scale.Parent = frame
	local function update()
		local cam = workspace.CurrentCamera
		local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
		local inset = GuiService:GetGuiInset()
		local availW = math.max(280, vp.X - 24)
		local availH = math.max(240, vp.Y - inset.Y - 24)
		local bw, bh = getBaseSize()
		scale.Scale = math.clamp(math.min(availW / bw, availH / bh, 1), 0.55, 1.05)
	end
	update()
	local cam = workspace.CurrentCamera
	if cam then
		trackConn(cam:GetPropertyChangedSignal("ViewportSize"):Connect(update))
	end
	return scale, update
end

local function findFightRemotes()
	local Fight = RS:FindFirstChild("Fight")
	if not Fight then return nil, {} end
	local remotes = {}
	for _, d in ipairs(Fight:GetDescendants()) do
		if d:IsA("RemoteEvent") or d:IsA("UnreliableRemoteEvent") then
			remotes[#remotes + 1] = d
		end
	end
	local ctl = Fight:FindFirstChild("Ctl")
	if not ctl then
		for _, r in ipairs(remotes) do
			local n = r.Name:lower()
			if n:find("ctl") or n:find("input") then
				ctl = r
				break
			end
		end
	end
	return ctl or remotes[1], remotes
end

local function getGuiParent()
	return (gethui and gethui()) or LP:FindFirstChild("PlayerGui") or game:GetService("CoreGui")
end

local function showLockedKeyGate()
	local cleanupBag = {}
	local unlocked = false
	local cursorUnlocked = false
	local prevMouseIcon = UIS.MouseIconEnabled

	local function setCursorUnlocked(state)
		cursorUnlocked = state
		pcall(function()
			if state then
				prevMouseIcon = UIS.MouseIconEnabled
				UIS.MouseIconEnabled = true
				UIS.MouseBehavior = Enum.MouseBehavior.Default
			else
				UIS.MouseIconEnabled = prevMouseIcon
				UIS.MouseBehavior = Enum.MouseBehavior.LockCenter
			end
		end)
	end

	local function trackConn(conn)
		cleanupBag[#cleanupBag + 1] = function() pcall(function() conn:Disconnect() end) end
		return conn
	end

	local function unloadAll()
		unlocked = true
		if cursorUnlocked then
			setCursorUnlocked(false)
		end
		for i = #cleanupBag, 1, -1 do
			pcall(cleanupBag[i])
		end
		table.clear(cleanupBag)
		getgenv().V_555_HUB = nil
		getgenv().V_555_CLEAN = nil
	end

	getgenv().V_555_CLEAN = unloadAll

	copyDiscord(false)
	local parentGui = getGuiParent()

	local blur = Instance.new("BlurEffect")
	blur.Name = "V_555_BLUR"
	blur.Size = 26
	blur.Parent = Lighting
	cleanupBag[#cleanupBag + 1] = function() pcall(function() blur:Destroy() end) end

	local GateGui = new("ScreenGui", {
		Name = "V_555_GATE",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 2147483647,
		Parent = parentGui,
	})
	cleanupBag[#cleanupBag + 1] = function() pcall(function() GateGui:Destroy() end) end

	local Backdrop = new("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BackgroundTransparency = 0.48,
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		Active = true,
		Parent = GateGui,
	})

	local Card = new("Frame", {
		Size = UDim2.fromOffset(510, 365),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		BackgroundColor3 = COL.bg,
		BorderSizePixel = 0,
		Active = true,
		Parent = Backdrop,
	})
	corner(Card, 16)
	stroke(Card, COL.accent, 2)
	attachResponsiveScale(Card, function() return 510, 365 end, trackConn)

	new("TextLabel", { Size = UDim2.new(1,-36,0,34), Position = UDim2.fromOffset(18,16), BackgroundTransparency = 1,
		Font = F.GothamBlack, Text = "555 SCRAPZ // KEY SYSTEM", TextSize = 26, TextColor3 = COL.text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card })
	new("TextLabel", { Size = UDim2.new(1,-36,0,26), Position = UDim2.fromOffset(18,50), BackgroundTransparency = 1,
		Font = F.GothamBold, Text = "Easy keysystem • Estimate: 3 minutes • Join Discord for key", TextSize = 15, TextColor3 = COL.ok, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card })

	local InviteBox = new("TextBox", {
		Size = UDim2.new(1,-36,0,46), Position = UDim2.fromOffset(18,86),
		BackgroundColor3 = COL.panel, Font = F.Code, Text = DISCORD_INVITE,
		TextEditable = false, ClearTextOnFocus = false, TextSize = 15, TextColor3 = COL.text, Parent = Card
	})
	corner(InviteBox, 10)
	stroke(InviteBox, COL.border, 1.2)

	local Input = new("TextBox", { Size = UDim2.new(1,-36,0,52), Position = UDim2.fromOffset(18,144), BackgroundColor3 = COL.panel2,
		Font = F.Code, Text = "", PlaceholderText = "Enter key from Discord...", TextSize = 17, TextColor3 = COL.text, ClearTextOnFocus = false, Parent = Card })
	corner(Input, 10)
	stroke(Input, COL.border, 1.2)

	local Msg = new("TextLabel", {
		Size = UDim2.new(1,-36,0,44), Position = UDim2.fromOffset(18,204), BackgroundTransparency = 1,
		Font = F.GothamBold,
		Text = "Invite copied to clipboard. Screen locked until verified.",
		TextSize = 14, TextColor3 = COL.warn, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, Parent = Card
	})

	local CopyBtn = new("TextButton", { Size = UDim2.new(0.5,-24,0,54), Position = UDim2.fromOffset(18,288), BackgroundColor3 = COL.panel2,
		Font = F.GothamBlack, Text = "COPY DISCORD", TextSize = 15, TextColor3 = COL.text, Parent = Card })
	corner(CopyBtn, 10)
	stroke(CopyBtn, COL.border, 1.2)

	local VerifyBtn = new("TextButton", { Size = UDim2.new(0.5,-24,0,54), Position = UDim2.new(0.5,6,0,288), BackgroundColor3 = COL.accent,
		Font = F.GothamBlack, Text = "VERIFY KEY", TextSize = 15, TextColor3 = COL.text, Parent = Card })
	corner(VerifyBtn, 10)

	local lockLoop = task.spawn(function()
		while not unlocked do
			task.wait(0.25)
			if unlocked then break end
			if GateGui.Parent ~= parentGui then pcall(function() GateGui.Parent = parentGui end) end
			if blur.Parent ~= Lighting then pcall(function() blur.Parent = Lighting end) end
			GateGui.Enabled = true
			Backdrop.Visible = true
			Card.Visible = true
			Card.AnchorPoint = Vector2.new(0.5, 0.5)
			Card.Position = UDim2.fromScale(0.5, 0.5)
		end
	end)
	cleanupBag[#cleanupBag + 1] = function() pcall(task.cancel, lockLoop) end

	bindPress(CopyBtn, function()
		copyDiscord(true)
		Msg.Text = "Copied " .. DISCORD_INVITE .. " — grab key and verify."
		Msg.TextColor3 = COL.ok
	end)

	local function mountHub()
		local alive = true
		local function trackHubConn(conn)
			cleanupBag[#cleanupBag + 1] = function() pcall(function() conn:Disconnect() end) end
			return conn
		end
		local function trackThread(th)
			cleanupBag[#cleanupBag + 1] = function() pcall(task.cancel, th) end
			return th
		end
		cleanupBag[#cleanupBag + 1] = function() alive = false end

		local Ctl, FightRemotes = findFightRemotes()
		local ActiveRemote = Ctl

		local Features = {
			Bypass = false,
			AutoPunch = false,
			HeavyPunch = false,
			AutoDodge = false,
			AntiKO = false,
			InfStamina = false,
			ReduceStamina = false,
			Invis = false,
			ThirdPerson = false,
			ChamESP = false,
			FPLock = false,
			InfJump = false,
		}
		local Cfg = {
			Interval = 0.06,
			Multiplier = 2,
			HeavyCharge = 2.5,
			DodgeRadius = 11,
			DodgeSpeed = 18,
			DodgeCooldown = 0.45,
			StaminaReduction = 0.75,
			ThirdPersonDist = 11,
			LockSmooth = 0.28,
			LockRange = 28,
			FOV = 85,
			WalkSpeed = 14,
			ArgMode = "mirror",
			PresetIdx = 1,
			ThemeIdx = 1,
			ESPColor = ESP_PRESETS[1].color,
		}
		local LastArgs = {}
		local CUSTOM = ""
		local firingDepth = 0
		local lastDodgeTime = 0
		local dodgeFlip = 1
		local chamMap = {}
		local savedTransparency = {}
		local lastStaminaVal = nil
		local lastFatigueVal = nil
		local activePageName = "FIGHT"

		local themeListeners = {}
		local function onThemeChange(fn)
			themeListeners[#themeListeners + 1] = fn
		end

		local function restoreCharacterParts()
			for inst, prev in pairs(savedTransparency) do
				if inst and inst.Parent then
					pcall(function()
						if inst:IsA("BasePart") then
							inst.LocalTransparencyModifier = prev
						elseif inst:IsA("Decal") then
							inst.Transparency = prev
						end
					end)
				end
				savedTransparency[inst] = nil
			end
		end
		cleanupBag[#cleanupBag + 1] = restoreCharacterParts

		local function syncInvis()
			local char = LP.Character
			if not Features.Invis or not char then
				restoreCharacterParts()
				return
			end
			for _, d in ipairs(char:GetDescendants()) do
				if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" then
					if savedTransparency[d] == nil then
						savedTransparency[d] = d.LocalTransparencyModifier
					end
					pcall(function() d.LocalTransparencyModifier = 1 end)
				elseif d:IsA("Decal") then
					if savedTransparency[d] == nil then
						savedTransparency[d] = d.Transparency
					end
					pcall(function() d.Transparency = 1 end)
				end
			end
		end
		cleanupBag[#cleanupBag + 1] = function() Features.Invis = false; restoreCharacterParts() end

		local function syncCameraMode()
			pcall(function()
				if Features.ThirdPerson then
					LP.CameraMode = Enum.CameraMode.Classic
					LP.CameraMinZoomDistance = math.max(3, Cfg.ThirdPersonDist * 0.5)
					LP.CameraMaxZoomDistance = math.max(6, Cfg.ThirdPersonDist)
				else
					LP.CameraMinZoomDistance = 0.5
					LP.CameraMaxZoomDistance = 128
				end
			end)
		end
		cleanupBag[#cleanupBag + 1] = function()
			Features.ThirdPerson = false
			pcall(function()
				LP.CameraMinZoomDistance = 0.5
				LP.CameraMaxZoomDistance = 128
			end)
		end

		local function clearChams()
			for plr, hl in pairs(chamMap) do
				pcall(function() hl:Destroy() end)
				chamMap[plr] = nil
			end
		end
		cleanupBag[#cleanupBag + 1] = clearChams

		local function syncChams()
			if not Features.ChamESP then
				clearChams()
				return
			end
			for plr, hl in pairs(chamMap) do
				if (not plr.Parent) or (not plr.Character) then
					pcall(function() hl:Destroy() end)
					chamMap[plr] = nil
				end
			end
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= LP and plr.Character then
					local hl = chamMap[plr]
					if not hl or not hl.Parent then
						hl = Instance.new("Highlight")
						hl.Name = "SCRAPZ_555_CHAM"
						hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						hl.Adornee = plr.Character
						hl.Parent = getGuiParent()
						chamMap[plr] = hl
					elseif hl.Adornee ~= plr.Character then
						hl.Adornee = plr.Character
					end
					hl.FillColor = Cfg.ESPColor
					hl.OutlineColor = COL.text
					hl.FillTransparency = 0.45
					hl.OutlineTransparency = 0.1
				end
			end
		end

		local function applyStaminaReduction(hum, isPunchAction)
			if Features.InfStamina or not Features.ReduceStamina then
				lastStaminaVal = nil
				lastFatigueVal = nil
				return
			end
			local speed = hum and hum.WalkSpeed or Cfg.WalkSpeed
			local speedFactor = math.clamp((speed - 14) / 22, 0.35, 1)
			local actionBoost = isPunchAction and 1.18 or 1.0
			local keepRatio = math.clamp(Cfg.StaminaReduction * math.max(speedFactor, isPunchAction and 0.65 or 0.35) * actionBoost, 0.15, 0.96)

			pcall(function()
				local stam = LP:GetAttribute("SB_Stamina")
				if type(stam) == "number" then
					if type(lastStaminaVal) == "number" and stam < lastStaminaVal then
						local loss = lastStaminaVal - stam
						local restored = stam + (loss * keepRatio)
						LP:SetAttribute("SB_Stamina", math.clamp(restored, 0, 100))
						stam = LP:GetAttribute("SB_Stamina")
					end
					lastStaminaVal = stam
				end

				local fat = LP:GetAttribute("SB_Fatigue")
				if type(fat) == "number" then
					if type(lastFatigueVal) == "number" and fat > lastFatigueVal then
						local gain = fat - lastFatigueVal
						local reduced = fat - (gain * keepRatio)
						LP:SetAttribute("SB_Fatigue", math.max(0, reduced))
						fat = LP:GetAttribute("SB_Fatigue")
					end
					lastFatigueVal = fat
				end
			end)
		end

		local function getClosestTarget()
			local cam = workspace.CurrentCamera
			local char = LP.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if not cam or not root then return nil end

			local bestPart, bestScore = nil, math.huge
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= LP and plr.Character then
					local hum = plr.Character:FindFirstChildOfClass("Humanoid")
					local head = plr.Character:FindFirstChild("Head") or plr.Character:FindFirstChild("HumanoidRootPart")
					if hum and hum.Health > 0 and head then
						local dist = (head.Position - cam.CFrame.Position).Magnitude
						if dist <= Cfg.LockRange then
							local dir = (head.Position - cam.CFrame.Position).Unit
							local angle = math.deg(math.acos(math.clamp(cam.CFrame.LookVector:Dot(dir), -1, 1)))
							if angle <= 55 then
								local score = dist + angle * 0.35
								if score < bestScore then
									bestScore = score
									bestPart = head
								end
							end
						end
					end
				end
			end
			return bestPart
		end

		local function parseCustomArgs()
			local list = {}
			for piece in CUSTOM:gmatch("[^,]+") do
				piece = piece:match("^%s*(.-)%s*$")
				if piece ~= "" then
					local n = tonumber(piece)
					if n then list[#list + 1] = n
					elseif piece == "true" then list[#list + 1] = true
					elseif piece == "false" then list[#list + 1] = false
					else list[#list + 1] = (piece:gsub("^['\"]", ""):gsub("['\"]$", "")) end
				end
			end
			return pack(unpack(list))
		end

		local function shape(target)
			if Cfg.ArgMode == "custom" and CUSTOM ~= "" then return parseCustomArgs() end
			local base = target and LastArgs[target]
			local out = pack()
			if base then
				for i = 1, base.n do out[i] = base[i] end
				out.n = base.n
			end
			if Features.HeavyPunch and out.n > 0 then
				for i = 1, out.n do
					if type(out[i]) == "number" then out[i] = Cfg.HeavyCharge end
				end
			end
			return out
		end

		local function fireRemote(rem, args)
			if not rem or not args or args.n == 0 then return false end
			if not (rem:IsA("RemoteEvent") or rem:IsA("UnreliableRemoteEvent")) then return false end
			firingDepth += 1
			local ok = pcall(rem.FireServer, rem, unpack(args, 1, args.n))
			firingDepth = math.max(0, firingDepth - 1)
			if ok and Features.ReduceStamina and not Features.InfStamina then
				local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
				task.defer(function()
					if alive then applyStaminaReduction(hum, true) end
				end)
			end
			return ok
		end

		local function fire()
			local target = ActiveRemote or Ctl
			if not target then return end
			local a = shape(target)
			if a.n == 0 then return end
			fireRemote(target, a)
		end

		local function tryHandDodge()
			local now = os.clock()
			if now - lastDodgeTime < Cfg.DodgeCooldown then return end
			local char = LP.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if not root then return end

			local handNames = { "RightHand", "LeftHand", "RightLowerArm", "LeftLowerArm", "Right Arm", "Left Arm" }
			local threatPos

			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= LP and plr.Character then
					local eRoot = plr.Character:FindFirstChild("HumanoidRootPart")
					if eRoot and (eRoot.Position - root.Position).Magnitude <= Cfg.DodgeRadius then
						for _, hName in ipairs(handNames) do
							local hand = plr.Character:FindFirstChild(hName)
							if hand and hand:IsA("BasePart") then
								local vel = hand.AssemblyLinearVelocity
								local toMe = (root.Position - hand.Position)
								if toMe.Magnitude <= Cfg.DodgeRadius and vel.Magnitude >= 16 then
									if vel.Unit:Dot(toMe.Unit) > 0.45 then
										threatPos = hand.Position
										break
									end
								end
							end
						end
					end
				end
				if threatPos then break end
			end

			if not threatPos then return end
			lastDodgeTime = now

			local rightVec = root.CFrame.RightVector
			local side = (rightVec:Dot((threatPos - root.Position).Unit) >= 0) and -1 or 1
			if side == 0 then side = dodgeFlip end
			dodgeFlip = -side

			local dodgeVel = (rightVec * side * Cfg.DodgeSpeed) + Vector3.new(0, 12, 0)
			pcall(function()
				root.AssemblyLinearVelocity = Vector3.new(dodgeVel.X, math.max(root.AssemblyLinearVelocity.Y, dodgeVel.Y), dodgeVel.Z)
			end)
		end

		trackHubConn(LP.CharacterAdded:Connect(function(char)
			table.clear(savedTransparency)
			lastStaminaVal = nil
			lastFatigueVal = nil
			task.defer(function()
				if not alive then return end
				if Features.Invis then syncInvis() end
				if Features.ThirdPerson then syncCameraMode() end
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then hum.WalkSpeed = Cfg.WalkSpeed end
			end)
		end))

		local Screen = new("ScreenGui", { Name = "V_555_HUB", ResetOnSpawn = false, IgnoreGuiInset = true, Parent = parentGui })
		getgenv().V_555_HUB = Screen
		cleanupBag[#cleanupBag + 1] = function() pcall(function() Screen:Destroy() end) end

		local curW, curH = 600, 450
		local Main = new("Frame", {
			Size = UDim2.fromOffset(curW, curH),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundColor3 = COL.bg,
			BorderSizePixel = 0,
			Parent = Screen,
		})
		corner(Main, 14)
		local mainStroke = stroke(Main, COL.border, 1.2)
		local _, refreshScale = attachResponsiveScale(Main, function() return curW, curH end, trackHubConn)

		local Head = new("Frame", { Size = UDim2.new(1,0,0,54), BackgroundColor3 = COL.panel, BorderSizePixel = 0, Parent = Main })
		corner(Head, 14)
		local headLine = new("Frame", { Size = UDim2.new(1,0,0,1), Position = UDim2.new(0,0,1,-1), BackgroundColor3 = COL.border, BorderSizePixel = 0, Parent = Head })
		local titleLbl = new("TextLabel", { Size = UDim2.fromOffset(220,24), Position = UDim2.fromOffset(16,8), BackgroundTransparency = 1,
			Font = F.GothamBlack, Text = "555 SCRAPZ", TextSize = 19, TextColor3 = COL.text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Head })
		local subLbl = new("TextLabel", { Size = UDim2.fromOffset(340,16), Position = UDim2.fromOffset(16,32), BackgroundTransparency = 1,
			Font = F.GothamMedium, Text = "RightShift hide • , cursor • Drag corner to resize", TextSize = 11, TextColor3 = COL.sub, TextXAlignment = Enum.TextXAlignment.Left, Parent = Head })

		local Status = new("TextLabel", { Size = UDim2.fromOffset(132,26), Position = UDim2.new(1,-214,0,14), BackgroundColor3 = COL.panel2,
			Font = F.Code, Text = "READY", TextSize = 11, TextColor3 = COL.ok, Parent = Head })
		corner(Status, 8)

		local UnloadTop = new("TextButton", { Size = UDim2.fromOffset(70,30), Position = UDim2.new(1,-76,0,12), BackgroundColor3 = COL.accent,
			Text = "UNLOAD", Font = F.GothamBold, TextSize = 11, TextColor3 = COL.text, AutoButtonColor = false, Parent = Head })
		corner(UnloadTop, 8)
		bindPress(UnloadTop, unloadAll)

		local drag, ds, sp
		trackHubConn(Head.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				drag, ds, sp = true, i.Position, Main.Position
			end
		end))
		trackHubConn(UIS.InputChanged:Connect(function(i)
			if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - ds
				Main.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
			end
		end))
		trackHubConn(UIS.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end
		end))

		local Nav = new("Frame", { Size = UDim2.fromOffset(146, curH - 114), Position = UDim2.fromOffset(12, 64), BackgroundColor3 = COL.panel, BorderSizePixel = 0, Parent = Main })
		corner(Nav, 12)
		local navStroke = stroke(Nav, COL.border, 1)
		new("UIListLayout", { Padding = UDim.new(0, 7), Parent = Nav })
		new("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = Nav })

		local Body = new("Frame", { Size = UDim2.new(1, -176, 0, curH - 114), Position = UDim2.fromOffset(164, 64), BackgroundColor3 = COL.panel, BorderSizePixel = 0, Parent = Main })
		corner(Body, 12)
		local bodyStroke = stroke(Body, COL.border, 1)

		local Footer = new("Frame", { Size = UDim2.new(1, -54, 0, 34), Position = UDim2.fromOffset(12, curH - 42), BackgroundTransparency = 1, Parent = Main })
		new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), Parent = Footer })
		local footerBtns = {}
		local function footBtn(txt, isAccent, cb)
			local b = new("TextButton", { Size = UDim2.new(0.333, -5, 1, 0), BackgroundColor3 = isAccent and COL.accent or COL.panel2, Font = F.GothamBold,
				Text = txt, TextSize = 11, TextColor3 = COL.text, AutoButtonColor = false, Parent = Footer })
			corner(b, 8)
			local st = stroke(b, COL.border, 1)
			footerBtns[#footerBtns + 1] = { btn = b, stroke = st, accent = isAccent }
			bindPress(b, cb)
		end

		local ResizeGrip = new("TextButton", {
			Size = UDim2.fromOffset(26, 26),
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -6, 1, -6),
			BackgroundColor3 = COL.panel2,
			Text = "◢",
			Font = F.GothamBold,
			TextSize = 14,
			TextColor3 = COL.sub,
			AutoButtonColor = false,
			ZIndex = 10,
			Parent = Main,
		})
		corner(ResizeGrip, 6)
		local gripStroke = stroke(ResizeGrip, COL.border, 1)

		local function applyFrameLayout()
			Main.Size = UDim2.fromOffset(curW, curH)
			local innerH = math.max(160, curH - 114)
			Nav.Size = UDim2.fromOffset(146, innerH)
			Body.Size = UDim2.new(1, -176, 0, innerH)
			Footer.Position = UDim2.fromOffset(12, curH - 42)
			refreshScale()
		end

		local resizing, rsStart, rsW, rsH = false, Vector2.zero, curW, curH
		trackHubConn(ResizeGrip.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				resizing, rsStart, rsW, rsH = true, i.Position, curW, curH
			end
		end))
		trackHubConn(UIS.InputChanged:Connect(function(i)
			if resizing and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - rsStart
				curW = math.clamp(math.floor(rsW + d.X), MIN_W, MAX_W)
				curH = math.clamp(math.floor(rsH + d.Y), MIN_H, MAX_H)
				applyFrameLayout()
			end
		end))
		trackHubConn(UIS.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then resizing = false end
		end))

		local Pages, NavBtns = {}, {}
		local function selectPage(name)
			activePageName = name
			for n, pg in pairs(Pages) do
				pg.Visible = (n == name)
				local active = (n == name)
				Tween:Create(NavBtns[n], TweenInfo.new(0.14), { BackgroundColor3 = active and COL.accent or COL.panel2 }):Play()
				for _, ch in ipairs(NavBtns[n]:GetChildren()) do
					if ch:IsA("TextLabel") then ch.TextColor3 = active and COL.text or COL.sub end
				end
			end
		end

		local function page(name, subtitle)
			local p = new("ScrollingFrame", { Size = UDim2.new(1, -16, 1, -16), Position = UDim2.fromOffset(8, 8), BackgroundTransparency = 1,
				BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = COL.accent, CanvasSize = UDim2.new(0,0,0,0),
				AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false, Parent = Body })
			new("UIListLayout", { Padding = UDim.new(0, 7), Parent = p })
			onThemeChange(function()
				p.ScrollBarImageColor3 = COL.accent
			end)
			Pages[name] = p

			local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = COL.panel2, Text = "", AutoButtonColor = false, Parent = Nav })
			corner(b, 9)
			local t1 = new("TextLabel", { Size = UDim2.new(1,-12,0,18), Position = UDim2.fromOffset(10,5), BackgroundTransparency = 1,
				Font = F.GothamBold, Text = name, TextSize = 12, TextColor3 = COL.sub, TextXAlignment = Enum.TextXAlignment.Left, Parent = b })
			local t2 = new("TextLabel", { Size = UDim2.new(1,-12,0,14), Position = UDim2.fromOffset(10,24), BackgroundTransparency = 1,
				Font = F.GothamMedium, Text = subtitle, TextSize = 10, TextColor3 = COL.sub, TextXAlignment = Enum.TextXAlignment.Left, Parent = b })
			NavBtns[name] = b
			onThemeChange(function()
				local active = (activePageName == name)
				b.BackgroundColor3 = active and COL.accent or COL.panel2
				t1.TextColor3 = active and COL.text or COL.sub
				t2.TextColor3 = active and COL.text or COL.sub
			end)

			bindPress(b, function() selectPage(name) end)
			return p
		end

		local function section(p, title)
			local lbl = new("TextLabel", { Size = UDim2.new(1, -8, 0, 20), BackgroundTransparency = 1, Font = F.GothamBold,
				Text = title, TextSize = 11, TextColor3 = COL.accent2, TextXAlignment = Enum.TextXAlignment.Left, Parent = p })
			onThemeChange(function()
				lbl.TextColor3 = COL.accent2
			end)
			return lbl
		end

		local function toggle(p, t, def, cb)
			local row = new("TextButton", { Size = UDim2.new(1, -8, 0, 40), BackgroundColor3 = COL.panel2, Text = "", AutoButtonColor = false, Parent = p })
			corner(row, 9)
			local stStroke = stroke(row, COL.border, 1)
			local lbl = new("TextLabel", { Size = UDim2.new(1, -64, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1,
				Font = F.GothamBold, Text = t, TextSize = 12, TextColor3 = COL.text, TextXAlignment = Enum.TextXAlignment.Left, Parent = row })
			local tr = new("Frame", { Size = UDim2.fromOffset(40, 22), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
				BackgroundColor3 = COL.off, BorderSizePixel = 0, Parent = row })
			corner(tr, 11)
			local kn = new("Frame", { Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = COL.text, BorderSizePixel = 0, Parent = tr })
			corner(kn, 9)
			local st = def
			local function draw()
				Tween:Create(tr, TweenInfo.new(0.13), { BackgroundColor3 = st and COL.ok or COL.off }):Play()
				Tween:Create(kn, TweenInfo.new(0.13), { Position = UDim2.fromOffset(st and 20 or 2, 2) }):Play()
				cb(st)
			end
			onThemeChange(function()
				row.BackgroundColor3 = COL.panel2
				stStroke.Color = COL.border
				lbl.TextColor3 = COL.text
				kn.BackgroundColor3 = COL.text
				tr.BackgroundColor3 = st and COL.ok or COL.off
			end)
			bindPress(row, function() st = not st; draw() end)
			draw()
		end

		local function slider(p, t, min, max, def, step, cb)
			local row = new("Frame", { Size = UDim2.new(1, -8, 0, 44), BackgroundColor3 = COL.panel2, BorderSizePixel = 0, Parent = p })
			corner(row, 9)
			local stStroke = stroke(row, COL.border, 1)
			local fmt = (step >= 1) and "%.0f" or "%.2f"
			local curVal = def
			local lbl = new("TextLabel", { Size = UDim2.new(1, -24, 0, 18), Position = UDim2.fromOffset(12, 4), BackgroundTransparency = 1,
				Font = F.GothamBold, Text = t .. "  [" .. string.format(fmt, def) .. "]", TextSize = 12, TextColor3 = COL.text,
				TextXAlignment = Enum.TextXAlignment.Left, Parent = row })
			local tr = new("Frame", { Size = UDim2.new(1, -24, 0, 8), Position = UDim2.fromOffset(12, 28), BackgroundColor3 = COL.panel, BorderSizePixel = 0, Parent = row })
			corner(tr, 4)
			local fl = new("Frame", { Size = UDim2.new((def-min)/(max-min), 0, 1, 0), BackgroundColor3 = COL.accent, BorderSizePixel = 0, Parent = tr })
			corner(fl, 4)
			local held = false
			local function setVisual(v)
				v = math.clamp(math.floor(v/step + 0.5)*step, min, max)
				curVal = v
				fl.Size = UDim2.new((v-min)/(max-min), 0, 1, 0)
				lbl.Text = t .. "  [" .. string.format(fmt, v) .. "]"
				return v
			end
			local function set(v)
				cb(setVisual(v))
			end
			onThemeChange(function()
				row.BackgroundColor3 = COL.panel2
				stStroke.Color = COL.border
				lbl.TextColor3 = COL.text
				tr.BackgroundColor3 = COL.panel
				fl.BackgroundColor3 = COL.accent
			end)
			trackHubConn(tr.InputBegan:Connect(function(i)
				if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
					held = true; set(min + (i.Position.X - tr.AbsolutePosition.X)/tr.AbsoluteSize.X*(max-min))
				end
			end))
			trackHubConn(UIS.InputChanged:Connect(function(i)
				if held and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
					set(min + (i.Position.X - tr.AbsolutePosition.X)/tr.AbsoluteSize.X*(max-min))
				end
			end))
			trackHubConn(UIS.InputEnded:Connect(function(i)
				if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then held = false end
			end))
			cb(def)
			return setVisual
		end

		local pc = page("FIGHT", "Punches & stamina")
		section(pc, "STAMINA & SURVIVAL")
		toggle(pc, "Anti-KO", false, function(v) Features.AntiKO = v end)
		toggle(pc, "Infinite Stamina", false, function(v) Features.InfStamina = v end)
		toggle(pc, "Reduce Punch & Speed Stamina", false, function(v) Features.ReduceStamina = v end)
		slider(pc, "Stamina Drain Reduction", 0.1, 0.95, 0.75, 0.05, function(v) Cfg.StaminaReduction = v end)
		section(pc, "PUNCHES")
		toggle(pc, "Auto Punch [F]", false, function(v) Features.AutoPunch = v end)
		slider(pc, "Punch Interval", 0.02, 0.4, 0.06, 0.01, function(v) Cfg.Interval = v end)
		toggle(pc, "Heavy Punch", false, function(v) Features.HeavyPunch = v end)
		slider(pc, "Heavy Power", 1, 10, 2.5, 0.5, function(v) Cfg.HeavyCharge = v end)
		toggle(pc, "Replay Multiplier", false, function(v) Features.Bypass = v end)
		slider(pc, "Multiplier", 1, 5, 2, 1, function(v) Cfg.Multiplier = v end)
		section(pc, "AUTO DODGE")
		toggle(pc, "Dodge Incoming Hands", false, function(v) Features.AutoDodge = v end)
		slider(pc, "Dodge Range", 6, 20, 11, 1, function(v) Cfg.DodgeRadius = v end)
		slider(pc, "Dodge Power", 8, 35, 18, 1, function(v) Cfg.DodgeSpeed = v end)

		local pv = page("VISUALS", "ESP, view & invis")
		section(pv, "INVIS & VIEW")
		toggle(pv, "Invis", false, function(v) Features.Invis = v; syncInvis() end)
		toggle(pv, "Third-Person View", false, function(v) Features.ThirdPerson = v; syncCameraMode() end)
		slider(pv, "Third-Person Distance", 4, 24, 11, 1, function(v) Cfg.ThirdPersonDist = v; syncCameraMode() end)
		section(pv, "CHAM ESP")
		toggle(pv, "Cham ESP", false, function(v) Features.ChamESP = v; syncChams() end)

		local presetBtn = new("TextButton", { Size = UDim2.new(1, -8, 0, 36), BackgroundColor3 = COL.panel2, Font = F.GothamBold,
			Text = "ESP PRESET: " .. ESP_PRESETS[1].name, TextSize = 11, TextColor3 = COL.text, AutoButtonColor = false, Parent = pv })
		corner(presetBtn, 8)
		local presetStroke = stroke(presetBtn, COL.border, 1)
		onThemeChange(function()
			presetBtn.BackgroundColor3 = COL.panel2
			presetStroke.Color = COL.border
			presetBtn.TextColor3 = COL.text
		end)

		local updatingRGB = false
		local setR, setG, setB
		local function applyRGBFromSliders(r, g, b)
			if updatingRGB then return end
			Cfg.ESPColor = Color3.fromRGB(r, g, b)
			presetBtn.Text = string.format("ESP COLOR: RGB (%d, %d, %d)", r, g, b)
			syncChams()
		end
		setR = slider(pv, "ESP Red", 0, 255, ESP_PRESETS[1].color.R * 255, 1, function(v)
			applyRGBFromSliders(v, math.floor(Cfg.ESPColor.G * 255 + 0.5), math.floor(Cfg.ESPColor.B * 255 + 0.5))
		end)
		setG = slider(pv, "ESP Green", 0, 255, ESP_PRESETS[1].color.G * 255, 1, function(v)
			applyRGBFromSliders(math.floor(Cfg.ESPColor.R * 255 + 0.5), v, math.floor(Cfg.ESPColor.B * 255 + 0.5))
		end)
		setB = slider(pv, "ESP Blue", 0, 255, ESP_PRESETS[1].color.B * 255, 1, function(v)
			applyRGBFromSliders(math.floor(Cfg.ESPColor.R * 255 + 0.5), math.floor(Cfg.ESPColor.G * 255 + 0.5), v)
		end)

		bindPress(presetBtn, function()
			Cfg.PresetIdx = (Cfg.PresetIdx % #ESP_PRESETS) + 1
			local p = ESP_PRESETS[Cfg.PresetIdx]
			Cfg.ESPColor = p.color
			updatingRGB = true
			setR(math.floor(p.color.R * 255 + 0.5))
			setG(math.floor(p.color.G * 255 + 0.5))
			setB(math.floor(p.color.B * 255 + 0.5))
			updatingRGB = false
			presetBtn.Text = "ESP PRESET: " .. p.name
			syncChams()
		end)

		section(pv, "HEAD LOCK")
		toggle(pv, "FP Head Lock", false, function(v) Features.FPLock = v end)
		slider(pv, "Lock Smooth", 0.05, 1, 0.28, 0.05, function(v) Cfg.LockSmooth = v end)
		slider(pv, "Lock Range", 10, 60, 28, 1, function(v) Cfg.LockRange = v end)

		local pp = page("PLAYER", "Speed, FOV & args")
		section(pp, "PLAYER")
		slider(pp, "FOV", 65, 120, 85, 1, function(v) Cfg.FOV = v end)
		slider(pp, "Walk Speed", 4, 36, 14, 1, function(v) Cfg.WalkSpeed = v end)
		toggle(pp, "Infinite Jump", false, function(v) Features.InfJump = v end)
		section(pp, "CUSTOM PUNCH ARGS")
		local tb = new("TextBox", { Size = UDim2.new(1, -8, 0, 38), BackgroundColor3 = COL.bg, Font = F.Code,
			Text = "", PlaceholderText = 'Optional override, e.g. "straight", true', TextSize = 11, TextColor3 = COL.text,
			ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, Parent = pp })
		corner(tb, 8)
		local tbStroke = stroke(tb, COL.border, 1)
		onThemeChange(function()
			tb.BackgroundColor3 = COL.bg
			tb.TextColor3 = COL.text
			tbStroke.Color = COL.border
		end)
		trackHubConn(tb:GetPropertyChangedSignal("Text"):Connect(function()
			CUSTOM = tb.Text:match("^%s*(.-)%s*$") or ""
			Cfg.ArgMode = (CUSTOM ~= "") and "custom" or "mirror"
		end))

		local ps = page("SETTINGS", "Preset UI themes")
		section(ps, "UI THEME PRESETS (PRESETS ONLY)")
		local themeStatus = new("TextLabel", { Size = UDim2.new(1, -8, 0, 22), BackgroundTransparency = 1, Font = F.GothamBold,
			Text = "Active Theme: " .. UI_THEMES[1].name, TextSize = 11, TextColor3 = COL.text, TextXAlignment = Enum.TextXAlignment.Left, Parent = ps })
		onThemeChange(function()
			themeStatus.Text = "Active Theme: " .. UI_THEMES[Cfg.ThemeIdx].name
			themeStatus.TextColor3 = COL.text
		end)

		local function applyTheme(idx)
			local preset = UI_THEMES[idx]
			if not preset then return end
			Cfg.ThemeIdx = idx
			for k, v in pairs(preset) do
				COL[k] = v
			end
			Main.BackgroundColor3 = COL.bg
			mainStroke.Color = COL.border
			Head.BackgroundColor3 = COL.panel
			headLine.BackgroundColor3 = COL.border
			titleLbl.TextColor3 = COL.text
			subLbl.TextColor3 = COL.sub
			Status.BackgroundColor3 = COL.panel2
			UnloadTop.BackgroundColor3 = COL.accent
			UnloadTop.TextColor3 = COL.text
			Nav.BackgroundColor3 = COL.panel
			navStroke.Color = COL.border
			Body.BackgroundColor3 = COL.panel
			bodyStroke.Color = COL.border
			ResizeGrip.BackgroundColor3 = COL.panel2
			ResizeGrip.TextColor3 = COL.sub
			gripStroke.Color = COL.border
			for _, item in ipairs(footerBtns) do
				item.btn.BackgroundColor3 = item.accent and COL.accent or COL.panel2
				item.btn.TextColor3 = COL.text
				item.stroke.Color = COL.border
			end
			for _, fn in ipairs(themeListeners) do
				pcall(fn)
			end
		end

		for idx, th in ipairs(UI_THEMES) do
			local btn = new("TextButton", { Size = UDim2.new(1, -8, 0, 38), BackgroundColor3 = COL.panel2, Font = F.GothamBold,
				Text = "Theme: " .. th.name, TextSize = 12, TextColor3 = COL.text, AutoButtonColor = false, Parent = ps })
			corner(btn, 8)
			local bStroke = stroke(btn, COL.border, 1)
			onThemeChange(function()
				btn.BackgroundColor3 = (Cfg.ThemeIdx == idx) and COL.accent or COL.panel2
				btn.TextColor3 = COL.text
				bStroke.Color = COL.border
			end)
			bindPress(btn, function()
				applyTheme(idx)
			end)
		end

		footBtn("FIRE PUNCH", true, fire)
		footBtn("COPY DISCORD", false, function() copyDiscord(true) end)
		footBtn("UNLOAD", false, unloadAll)

		local remoteSet = {}
		for _, r in ipairs(FightRemotes) do remoteSet[r] = true end

		local function record(self, ...)
			if not alive or firingDepth > 0 then return end
			local a = pack(...)
			LastArgs[self] = a
			if Features.ReduceStamina and not Features.InfStamina then
				local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
				task.defer(function()
					if alive then applyStaminaReduction(hum, true) end
				end)
			end
			if Features.Bypass and self == (ActiveRemote or Ctl) and a.n > 0 then
				for _ = 2, math.max(1, Cfg.Multiplier) do
					task.delay(0.012, function()
						if not alive then return end
						fireRemote(self, shape(self))
					end)
				end
			end
		end

		if type(hookmetamethod) == "function" then
			pcall(function()
				local old
				old = hookmetamethod(game, "__namecall", nc(function(self, ...)
					local m = getnamecallmethod and getnamecallmethod()
					if alive and m == "FireServer" and remoteSet[self] and firingDepth == 0 then
						if not (checkcaller and checkcaller()) then pcall(record, self, ...) end
					end
					return old(self, ...)
				end))
			end)
		elseif type(hookfunction) == "function" then
			local targetFn = Ctl and Ctl.FireServer
			if not targetFn then
				local probe = Instance.new("UnreliableRemoteEvent")
				targetFn = probe.FireServer
				probe:Destroy()
			end
			pcall(function()
				local old
				old = hookfunction(targetFn, nc(function(self, ...)
					if alive and firingDepth == 0 and remoteSet[self] and not (checkcaller and checkcaller()) then
						pcall(record, self, ...)
					end
					return old(self, ...)
				end))
			end)
		end

		trackThread(task.spawn(function()
			while alive do
				local waitTime = Features.AutoPunch and math.max(0.02, Cfg.Interval) or 0.15
				task.wait(waitTime)
				if alive and Features.AutoPunch and LP.Character then fire() end
			end
		end))

		trackThread(task.spawn(function()
			while alive do
				task.wait(0.6)
				if alive then
					if Features.ChamESP then syncChams() end
					if Features.Invis then syncInvis() end
				end
			end
		end))

		trackHubConn(Run.RenderStepped:Connect(function()
			if not alive then return end
			if cursorUnlocked then
				pcall(function()
					UIS.MouseIconEnabled = true
					UIS.MouseBehavior = Enum.MouseBehavior.Default
				end)
			end
			local cam = workspace.CurrentCamera
			if cam then
				if math.abs(cam.FieldOfView - Cfg.FOV) > 0.2 then
					pcall(function() cam.FieldOfView = Cfg.FOV end)
				end
				if Features.FPLock then
					local targetPart = getClosestTarget()
					if targetPart then
						local desired = CFrame.lookAt(cam.CFrame.Position, targetPart.Position)
						cam.CFrame = cam.CFrame:Lerp(desired, Cfg.LockSmooth)
					end
				end
			end

			local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
			if hum and hum.WalkSpeed ~= Cfg.WalkSpeed then
				pcall(function() hum.WalkSpeed = Cfg.WalkSpeed end)
			end

			if Features.InfStamina then
				pcall(function()
					LP:SetAttribute("SB_Stamina", 100)
					LP:SetAttribute("SB_Fatigue", 0)
				end)
				lastStaminaVal = 100
				lastFatigueVal = 0
			elseif Features.ReduceStamina then
				applyStaminaReduction(hum, false)
			end

			if Features.AntiKO then
				pcall(function()
					LP:SetAttribute("SB_Down", false)
					LP:SetAttribute("SB_CollapseUntil", 0)
					if hum and hum.MaxHealth > 0 and hum.Health < hum.MaxHealth then
						hum.Health = hum.MaxHealth
					end
				end)
			end

			if Features.AutoDodge then
				tryHandDodge()
			end
		end))

		trackHubConn(UIS.JumpRequest:Connect(function()
			if not alive or not Features.InfJump or not LP.Character then return end
			local h = LP.Character:FindFirstChildOfClass("Humanoid")
			if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
		end))

		trackThread(task.spawn(function()
			while alive do
				task.wait(0.4)
				local target = ActiveRemote or Ctl
				if not target then
					Status.Text = "NO REMOTE"; Status.TextColor3 = COL.warn
				elseif not LastArgs[target] then
					Status.Text = "PUNCH TO ARM"; Status.TextColor3 = COL.warn
				else
					Status.Text = cursorUnlocked and "CURSOR FREE" or "ARMED"
					Status.TextColor3 = cursorUnlocked and COL.warn or COL.ok
				end
			end
		end))

		trackHubConn(UIS.InputBegan:Connect(function(i, g)
			if not alive then return end
			if i.KeyCode == Enum.KeyCode.Comma then
				setCursorUnlocked(not cursorUnlocked)
				return
			end
			if g then return end
			if i.KeyCode == Enum.KeyCode.RightShift then Main.Visible = not Main.Visible end
			if i.KeyCode == Enum.KeyCode.F then fire() end
		end))

		local openBtn = new("TextButton", { Size = UDim2.fromOffset(46, 46), Position = UDim2.new(0, 14, 0.5, -23), BackgroundColor3 = COL.accent,
			Text = "5", Font = F.GothamBlack, TextSize = 18, TextColor3 = COL.text, AutoButtonColor = false, Parent = Screen })
		corner(openBtn, 23)
		local openStroke = stroke(openBtn, COL.text, 1)
		onThemeChange(function()
			openBtn.BackgroundColor3 = COL.accent
			openBtn.TextColor3 = COL.text
			openStroke.Color = COL.text
		end)
		bindPress(openBtn, function() Main.Visible = not Main.Visible end)

		applyTheme(1)
		selectPage("FIGHT")
	end

	bindPress(VerifyBtn, function()
		local entered = (Input.Text:match("^%s*(.-)%s*$") or "")
		if entered == REQUIRED_KEY then
			unlocked = true
			pcall(function() blur:Destroy() end)
			pcall(function() GateGui:Destroy() end)
			mountHub()
		else
			Msg.Text = "Invalid key. Join Discord (easy keysystem • ~3 min) to get your key."
			Msg.TextColor3 = COL.accent2
		end
	end)
end

local ok, err = xpcall(showLockedKeyGate, function(e) return tostring(e) .. "\n" .. debug.traceback() end)
if not ok then warn("[555] FATAL\n" .. err) end
