-- Notificacion inicial desactivada
local H=game:GetService("HttpService") local T=game:GetService("TeleportService") local lp=game:GetService("Players").LocalPlayer
local C=Color3.new local bg=C(.025,.025,.03) local panel=C(.055,.05,.045) local card=C(.04,.04,.04) local line=C(.42,.31,.19) local text=C(.92,.89,.82) local sub=C(.58,.55,.49) local accent=C(.82,.61,.29) local green=C(.28,.78,.43) local red=C(.78,.29,.24) local gold=C(1,.72,.31) local purple=C(.68,.48,.82)
local sp=task and task.spawn or spawn local sl=task and task.wait or wait
local function nt(t,x) end -- Notificaciones desactivadas
local function corner(o,r) local c=Instance.new("UICorner") c.CornerRadius=UDim.new(0,r or 8) c.Parent=o end
local function stroke(o,col,t) local s=Instance.new("UIStroke") s.Color=col s.Thickness=t or 1 s.Parent=o end
local g=Instance.new("ScreenGui") g.Parent=lp.PlayerGui g.Name="BarterosWindStyle" g.ResetOnSpawn=false g.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
local win=Instance.new("Frame") win.Parent=g win.Size=UDim2.new(.94,0,.76,0) win.Position=UDim2.new(.5,0,.5,0) win.AnchorPoint=Vector2.new(.5,.5) win.BackgroundColor3=bg win.BorderSizePixel=0 corner(win,3) stroke(win,line,1)
local top=Instance.new("Frame") top.Parent=win top.Size=UDim2.new(1,0,0,40) top.BackgroundColor3=panel top.BorderSizePixel=0 corner(top,3)
local accentBar=Instance.new("Frame") accentBar.Parent=top accentBar.Size=UDim2.new(0,3,1,-12) accentBar.Position=UDim2.new(0,7,0,6) accentBar.BackgroundColor3=accent accentBar.BorderSizePixel=0
local title=Instance.new("TextLabel") title.Parent=top title.Size=UDim2.new(.4,0,1,0) title.Position=UDim2.new(0,17,0,0) title.BackgroundTransparency=1 title.TextColor3=text title.Text="LIVE ITEMS" title.TextSize=12 title.Font=Enum.Font.Code title.TextXAlignment=Enum.TextXAlignment.Left
local subtitle=Instance.new("TextLabel") subtitle.Parent=top subtitle.Size=UDim2.new(.25,0,1,0) subtitle.Position=UDim2.new(.4,0,0,0) subtitle.BackgroundTransparency=1 subtitle.TextColor3=sub subtitle.Text="| BARTEROS" subtitle.TextSize=9 subtitle.Font=Enum.Font.Code subtitle.TextXAlignment=Enum.TextXAlignment.Left
local st=Instance.new("TextLabel") st.Parent=top st.Size=UDim2.new(0,65,1,0) st.Position=UDim2.new(1,-148,0,0) st.BackgroundTransparency=1 st.TextColor3=sub st.Text="OFFLINE" st.TextSize=8 st.Font=Enum.Font.Code st.TextXAlignment=Enum.TextXAlignment.Right
local dot=Instance.new("Frame") dot.Parent=top dot.Size=UDim2.new(0,8,0,8) dot.Position=UDim2.new(1,-75,0,16) dot.BackgroundColor3=red dot.BorderSizePixel=0 corner(dot,8)
local function headBtn(txt,x,w)
 local b=Instance.new("TextButton") b.Parent=top b.Size=UDim2.new(0,w,0,25) b.Position=UDim2.new(1,x,0,7) b.BackgroundColor3=panel b.BorderSizePixel=0 b.TextColor3=text b.Text=txt b.TextSize=9 b.Font=Enum.Font.Code return b
end
local jb=headBtn("JOIN",-64,34)
local rf=headBtn("REFRESH",-27,24)
local head=Instance.new("Frame") head.Parent=win head.Size=UDim2.new(1,-16,0,22) head.Position=UDim2.new(0,8,0,46) head.BackgroundColor3=panel head.BorderSizePixel=0
local function column(txt,x,w)
 local l=Instance.new("TextLabel") l.Parent=head l.Size=UDim2.new(w,0,1,0) l.Position=UDim2.new(x,0,0,0) l.BackgroundTransparency=1 l.TextColor3=sub l.Text=txt l.TextSize=8 l.Font=Enum.Font.Code l.TextXAlignment=Enum.TextXAlignment.Left return l
end
column("ITEM",.015,.23) column("RARITY",.255,.13) column("PLAYER",.40,.18) column("JOB ID",.59,.29) column("HACE",.89,.08) column("TP",.97,.03)
local fd=Instance.new("ScrollingFrame") fd.Parent=win fd.Size=UDim2.new(1,-16,1,-78) fd.Position=UDim2.new(0,8,0,72) fd.BackgroundTransparency=1 fd.BorderSizePixel=0 fd.Active=true fd.ScrollingEnabled=true fd.ScrollingDirection=Enum.ScrollingDirection.Y fd.ScrollBarThickness=4 fd.ScrollBarImageColor3=accent fd.CanvasSize=UDim2.new(0,0,0,0)
local items,rows,cache={},{},{}
local chosen,gen,state=nil,0,"OFF"

local function joinServer(e)
 if type(e)~="table" then nt("BARTEROS","Selecciona un servidor primero") return end
 local placeId=tonumber(e.pl) or game.PlaceId
 local serverId=tostring(e.live or e.id or "")
 if serverId=="" or #serverId<8 then
  nt("BARTEROS","ID de servidor no valido")
  return
 end
 if not placeId or placeId<=0 then
  nt("BARTEROS","PlaceId no valido")
  return
 end
 nt("BARTEROS","Conectando al servidor...")
 local ok,err=pcall(function()
  T:TeleportToPlaceInstance(placeId,serverId,lp)
 end)
 if not ok then
  nt("BARTEROS","No se pudo iniciar: "..tostring(err))
 end
end

pcall(function()
 T.TeleportInitFailed:Connect(function(player,result,message)
  if player==lp then
   nt("BARTEROS","Fallo al entrar: "..tostring(message or result))
  end
 end)
end)
local ch="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/" local B={} for i=1,#ch do B[ch:sub(i,i)]=i-1 end
local function dec(s)
 s=tostring(s or ""):gsub("[^%w%+%=%/]","") local r=#s%4 if r==2 then s=s.."==" elseif r==3 then s=s.."=" elseif r==1 then s=s.."===" end
 local o={} local i=1 while i<=#s and s:sub(i,i)~="=" do local n=(B[s:sub(i,i)] or 0)*262144+(B[s:sub(i+1,i+1)] or 0)*4096+(B[s:sub(i+2,i+2)] or 0)*64+(B[s:sub(i+3,i+3)] or 0)
  o[#o+1]=string.char(math.floor(n/65536)%256) if s:sub(i+1,i+1)~="=" then o[#o+1]=string.char(math.floor(n/256)%256) if s:sub(i+2,i+2)~="=" then o[#o+1]=string.char(n%256) end end i=i+4 end return table.concat(o)
end
local function jid(s)
 s=tostring(s or "") if s:match("^%x+-%x+-%x+-%x+-%x+$") then return s end
 local b=dec(s) if #b>=16 then local h={} for i=1,16 do h[i]=string.format("%02x",string.byte(b,i)) end local x=table.concat(h) return x:sub(1,8).."-"..x:sub(9,12).."-"..x:sub(13,16).."-"..x:sub(17,20).."-"..x:sub(21,32) end
 b=dec(s:reverse()) if #b>=16 then local h={} for i=1,16 do h[i]=string.format("%02x",string.byte(b,i)) end local x=table.concat(h) return x:sub(1,8).."-"..x:sub(9,12).."-"..x:sub(13,16).."-"..x:sub(17,20).."-"..x:sub(21,32) end
end
local function jd(s) local o,d=pcall(function() return H:JSONDecode(s) end) if o and type(d)=="table" then return d end end
local function je(t) local o,b=pcall(function() return H:JSONEncode(t) end) if o then return b end end
local function rq(u,b)
 local f=(type(getgenv)=="function" and getgenv().request) or (type(syn)=="table" and syn.request) or http_request or request
 if type(f)~="function" then return nil end
 local q={Url=u,Method=b and "POST" or "GET",Headers={["Content-Type"]="application/json"}} if b then q.Body=b end
 local o,r=pcall(f,q) if not o then return nil end
 if type(r)=="table" then return r.Body or r.body end if type(r)=="string" then return r end
end
local function on(o,n,f) local o2,e=pcall(function() return o[n] end) if not o2 or not e then return end if type(e)=="function" then pcall(e,f) elseif (type(e)=="table" or type(e)=="userdata") and type(e.Connect)=="function" then pcall(e.Connect,e,f) end end
local function draw()
 for _,r in ipairs(rows) do pcall(function() r:Destroy() end) end rows={}
 local n=0
 for _,e in ipairs(items) do if n<120 and cache[tostring(e.who):lower()] then
  local y=n*30
  local r=Instance.new("Frame") r.Parent=fd r.Size=UDim2.new(1,-4,0,28) r.Position=UDim2.new(0,0,0,y) r.BackgroundColor3=(n%2==0 and card or panel) r.BackgroundTransparency=.06 r.BorderSizePixel=0 rows[#rows+1]=r
  local rar=tostring(e.rar or "")
  local rarityColor=(rar:lower():find("leg",1,true) and gold) or (rar:lower():find("omega",1,true) and purple) or accent
  local function cell(txt,x,w,col,sz)
   local l=Instance.new("TextLabel") l.Parent=r l.Size=UDim2.new(w,0,1,0) l.Position=UDim2.new(x,0,0,0) l.BackgroundTransparency=1 l.TextColor3=col or text l.Text=tostring(txt or "") l.TextSize=sz or 8 l.Font=Enum.Font.Code l.TextXAlignment=Enum.TextXAlignment.Left l.TextTruncate=Enum.TextTruncate.AtEnd return l
  end
  cell(e.name,.015,.23,text,10)
  cell(rar,.255,.13,rarityColor,9)
  local onlineDot=Instance.new("Frame") onlineDot.Parent=r onlineDot.Size=UDim2.new(0,6,0,6) onlineDot.Position=UDim2.new(.385,0,.5,-3) onlineDot.BackgroundColor3=green onlineDot.BorderSizePixel=0 corner(onlineDot,6)
  cell(e.who,.40,.18,text,9)
  cell(tostring(e.live or e.id or ""),.59,.29,green,8)
  local age=math.max(0,os.time()-(e.addedAt or os.time()))
  local mins=math.floor(age/60) local secs=age%60
  local ageLabel=cell((mins>0 and (mins.." minuto"..(mins==1 and "" or "s").." ") or "")..secs.." segundo"..(secs==1 and "" or "s"),.89,.08,sub,8)
  e._ageLabel=ageLabel
  local btn=Instance.new("TextButton") btn.Parent=r btn.Size=UDim2.new(.03,0,0,19) btn.Position=UDim2.new(.97,0,0,4) btn.BackgroundColor3=panel btn.BorderSizePixel=0 btn.TextColor3=accent btn.Text="TP" btn.TextSize=8 btn.Font=Enum.Font.Code
  btn.MouseButton1Click:Connect(function() chosen=e joinServer(e) end)
  n=n+1
 end end
 dot.BackgroundColor3=state=="ON" and green or red
 st.Text=state=="ON" and "ONLINE" or "OFFLINE"
 fd.CanvasSize=UDim2.new(0,0,0,math.max(n*30,1))
end
sp(function()
 while g.Parent do
  sl(1)
  for _,e in ipairs(items) do
   if e._ageLabel and e._ageLabel.Parent then
    local age=math.max(0,os.time()-(e.addedAt or os.time()))
    local mins=math.floor(age/60) local secs=age%60
    e._ageLabel.Text=(mins>0 and (mins.." minuto"..(mins==1 and "" or "s").." ") or "")..secs.." segundo"..(secs==1 and "" or "s")
   end
  end
 end
end)
local function check()
 local names,need={},{}
 for _,e in ipairs(items) do local w=tostring(e.who or ""):lower() if w~="" and not need[w] then need[w]=true names[#names+1]=tostring(e.who) end end
 if #names==0 then return end
 sp(function()
  local raw=rq("https://users.roblox.com/v1/usernames/users",je({usernames=names,excludeBannedUsers=true})) if not raw then return end
  local p=jd(raw) if not p or type(p.data)~="table" then return end
  local byId,ids={},{}
  for _,u in ipairs(p.data) do if type(u)=="table" then local nm=tostring(u.name or ""):lower() byId[tonumber(u.id)]=nm ids[#ids+1]=tonumber(u.id) end end
  raw=rq("https://presence.roblox.com/v1/presence/users",je({userIds=ids})) if not raw then return end
  p=jd(raw) if not p or type(p.userPresences)~="table" then return end
  for _,pr in ipairs(p.userPresences) do local nm=byId[tonumber(pr.userId)] if nm then local jid2=tostring(pr.gameId or "") local ok=(#jid2>=8 and not jid2:find("^00000000%-0000%-0000%-0000%-000000000000$")) cache[nm]=ok for _,e in ipairs(items) do if tostring(e.who):lower()==nm then e.live=jid2 e.pl=tonumber(pr.placeId) or e.pl end end end end
  pcall(draw)
 end)
end
local function add(r)
 local sv=tostring(r.server or "") local rar=tostring(r.rarity or "") local low=sv:lower() local rr=rar:lower()
 if low:find("plus",1,true) or rr:find("air",1,true) or rr:find("drop",1,true) or rr:find("aidrop",1,true) then return end
 local id=jid(r.jobId) if not id then return end
 local pl=tonumber(sv:match("%((%d+)%)")) or game.PlaceId
 local key=tostring(r.item):lower().."|"..low.."|"..id for _,e in ipairs(items) do if e.key==key then return end end
 if #items>=24 then table.remove(items,1) end
 items[#items+1]={key=key,name=tostring(r.item),rar=rar,server=sv,who=tostring(r.target or ""),id=id,pl=pl,addedAt=os.time()}
 local good=rr:find("leg",1,true) or rr:find("omega",1,true) or rr:find("myth",1,true) or rr:find("god",1,true) or rr:find("secret",1,true)
 if good then nt(rr:find("leg",1,true) and "LEGENDARIO" or "ARMA BUENA",tostring(r.item).." ["..rar.."] | "..tostring(r.target)) end
end
local function handle(m)
 local p
 if type(m)=="string" then p=jd(m)
 elseif type(m)=="table" then if type(m.data)=="table" then p=m else local s=m.message or m.Message or m.data if type(s)=="string" then p=jd(s) elseif type(s)=="table" then p=s end end
 elseif type(m)=="userdata" then local o,s=pcall(function() return m.message or m.Message or m.data end) if o and type(s)=="string" then p=jd(s) end end
 if not p then return end
 local d=p.data or p local a,c=d.attributes,d.columns if type(a)~="table" or type(c)~="table" then return end
 for _,v in pairs(c) do if type(v)=="table" then local r={} for i,k in pairs(a) do r[k]=v[i] end add(r) end end
 pcall(draw) sp(check)
end
local function connect()
 gen=gen+1 local my=gen local W=(type(syn)=="table" and (syn.WebSocket or syn.websocket or syn.Websocket)) or WebSocket
 local ws
 if type(W)=="function" then local o,x=pcall(W,"wss://api.boblox-script.com/block-spin/items-snipe/ws") if o then ws=x end
 elseif type(W)=="table" then for _,k in ipairs({"connect","Connect","new","New"}) do if type(W[k])=="function" then local o,x=pcall(W[k],"wss://api.boblox-script.com/block-spin/items-snipe/ws") if o and x then ws=x break end end end end
 if not ws then state="OFF" pcall(draw) sp(function() sl(2) connect() end) return end
 state="ON" pcall(draw)
 on(ws,"OnMessage",function(a,b) if my~=gen then return end local m=(type(a)=="string" or type(a)=="table" or type(a)=="userdata") and a or b handle(m) end)
 on(ws,"OnClose",function() if my~=gen then return end sp(function() sl(2) connect() end) end)
end
jb.MouseButton1Click:Connect(function()
 if chosen then
  joinServer(chosen)
 else
  nt("BARTEROS","Toca JOIN en un objeto primero")
 end
end)
rf.MouseButton1Click:Connect(function() gen=gen+1 items={} rows={} cache={} chosen=nil nt("BARTEROS","Refrescando") pcall(draw) sp(function() sl(.2) connect() end) end)
nt("BARTEROS","LISTO") pcall(draw) connect()