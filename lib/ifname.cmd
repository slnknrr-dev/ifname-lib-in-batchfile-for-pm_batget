@rem ifname: library; public: .ifn.load .ifn.reg.cls .ifn.load.cls .ifn.load.net .ifn.load.net.val .ifn.load.live .ifn.load.head .ifn.build .ifn.build.gone .ifn.kind .ifn.kind.xp .ifn.kind.word .ifn.assign .ifn.assign.line .ifn.assign.one .ifn.assign.free .ifn.of.win .ifn.of.lx .ifn.of.cmp .ifn.clean
@for %%L in (:.ifn.load :.ifn.reg.cls :.ifn.load.cls :.ifn.load.net :.ifn.load.net.val :.ifn.load.live :.ifn.load.head :.ifn.build :.ifn.build.gone :.ifn.kind :.ifn.kind.xp :.ifn.kind.word :.ifn.assign :.ifn.assign.line :.ifn.assign.one :.ifn.assign.free :.ifn.of.win :.ifn.of.lx :.ifn.of.cmp :.ifn.clean) do @if "%~1" == "%%L" (@shift /1&@goto %%L)
@goto ifname

@rem ifname([-a]): N in env:ERRORLEVEL
@rem   listPseudoInterfaceNames(showAbsent)
:ifname
@call :.ifn.load
@for /l %%I in (1,1,%.ifn.n%) do @call :ifname.row %%I %1
@call :.ifn.clean
@set "ERRORLEVEL=0"&@goto .std.err.out
  :ifname.row
@for %%F in (lx win guid live pnp) do @call set ".ifn.r.%%F=%%.ifn.%%F[%~1]%%"
@set ".ifn.r.st=absent"
  @if defined .ifn.r.live (@set ".ifn.r.st=present")
  @if NOT defined .ifn.r.live @if /i NOT "%~2" == "-a" (@goto ifname.row.end)
@set ".ifn.r.lx=%.ifn.r.lx%        "
  @if NOT defined .ifn.r.win (@set ".ifn.r.win=-")
  @if NOT defined .ifn.r.pnp (@set ".ifn.r.pnp=-")
@set ".ifn.r.win=%.ifn.r.win:^=^^%"
@set ".ifn.r.win=%.ifn.r.win:&=^&%"
@set ".ifn.r.pnp=%.ifn.r.pnp:^=^^%"
@set ".ifn.r.pnp=%.ifn.r.pnp:&=^&%"
@echo(%.ifn.r.lx:~0,8%%.ifn.r.st%  %.ifn.r.guid%  %.ifn.r.win%  [%.ifn.r.pnp%]
  :ifname.row.end
@for /f "delims==" %%V in ('@set .ifn.r. 2^>NUL') do @set "%%V="
@goto :eof

@rem ifn.load(): void in env:.ifn.n .ifn.lx[i] .ifn.win[i] .ifn.guid[i] .ifn.kind[i] .ifn.live[i] .ifn.pnp[i]
@rem   loadDeterministicInterfaceNames()
:.ifn
  :.ifn.load
@for /f "delims==" %%V in ('@set .ifn. 2^>NUL') do @set "%%V="
@set ".ifn.mid=%COMPUTERNAME%"
@for /f "tokens=1,2*" %%A in ('@call "%WinDir%\System32\reg.exe" query "HKLM\SOFTWARE\Microsoft\Cryptography" /v MachineGuid 2^>NUL') do @if /i "%%A" == "MachineGuid" @set ".ifn.mid=%%C"
@set ".ifn.dbf=%BANIX_DB%"
  @if NOT defined .ifn.dbf (@set ".ifn.dbf=%~dp0..\..\.ini\banix.db")
@call "%~dp0..\..\.balib\bdb\bdb.cmd" :.bdb.load "%.ifn.dbf%" "ifname.%.ifn.mid%." ".ifn.db."
@set ".ifn.cls=HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e972-e325-11ce-bfc1-08002be10318}"
@set ".ifn.net=HKLM\SYSTEM\CurrentControlSet\Control\Network\{4D36E972-E325-11CE-BFC1-08002BE10318}"
@set ".ifn.keys="
@call :.ifn.reg.cls NetCfgInstanceId
@call :.ifn.reg.cls *IfType
@call :.ifn.reg.cls Characteristics
@call :.ifn.reg.cls DriverDesc
@for %%V in (Name PnPInstanceId) do @for /f "tokens=1,2*" %%A in ('@call "%WinDir%\System32\reg.exe" query "%.ifn.net%" /s /v %%V 2^>NUL') do @set ".ifn.a=%%A"&@set ".ifn.b=%%B"&@set ".ifn.c=%%C"&@set ".ifn.want=%%V"&@call :.ifn.load.net
@set ".ifn.dash="
@for /f "tokens=1-3*" %%A in ('@call "%WinDir%\System32\netsh.exe" interface show interface 2^>NUL') do @set ".ifn.a=%%A"&@set ".ifn.c=%%D"&@call :.ifn.load.live
@for /f "delims=" %%L in ('@call "%WinDir%\System32\netsh.exe" interface ip show config 2^>NUL') do @set ".ifn.c=%%L"&@call :.ifn.load.head
@set ".ifn.n=0"&@set ".ifn.new="
@for /f "tokens=1* delims==" %%A in ('@set ".ifn.db.{" 2^>NUL') do @set ".ifn.tk.%%B=1"
@for %%K in (%.ifn.keys%) do @call :.ifn.build %%K
@for /f "tokens=1* delims==" %%A in ('@set ".ifn.db.{" 2^>NUL') do @set ".ifn.a=%%A"&@set ".ifn.dn=%%B"&@call :.ifn.build.gone
  @if defined .ifn.new (@call :.ifn.assign)
@for %%V in (a b c want key dash g t k ch it pn ds w nm lv dn new keys cls net) do @set ".ifn.%%V="
@for %%P in (.ifn.tk. .ifn.u. .ifn.lv. .ifn.k. .ifn.g.) do @for /f "delims==" %%V in ('@set %%P 2^>NUL') do @set "%%V="
@goto :eof
  :.ifn.reg.cls
@set ".ifn.want=%~1"
@for /f "tokens=1,2*" %%A in ('@call "%WinDir%\System32\reg.exe" query "%.ifn.cls%" /s /v "%~1" 2^>NUL') do @set ".ifn.a=%%A"&@set ".ifn.b=%%B"&@set ".ifn.c=%%C"&@call :.ifn.load.cls
@goto :eof
  :.ifn.load.cls
  @if "%.ifn.a:~0,5%" == "HKEY_" (@for %%K in ("%.ifn.a%") do @set ".ifn.key=%%~nxK"&@goto :eof)
  @if /i NOT "%.ifn.a%" == "%.ifn.want%" (@goto :eof)
  @if /i "%.ifn.want%" == "NetCfgInstanceId" (@set ".ifn.keys=%.ifn.keys% %.ifn.key%"&@set ".ifn.k.%.ifn.key%.guid=%.ifn.c%"&@goto :eof)
  @if /i "%.ifn.want%" == "DriverDesc" (@set ".ifn.k.%.ifn.key%.desc=%.ifn.c%"&@goto :eof)
@set /a ".ifn.k.%.ifn.key%.%.ifn.want:~-6%=%.ifn.c%"
@goto :eof
  :.ifn.load.net
  @if NOT "%.ifn.a:~0,5%" == "HKEY_" (@goto .ifn.load.net.val)
@set ".ifn.key="
  @if /i NOT "%.ifn.a:~-11%" == "\Connection" (@goto :eof)
@set ".ifn.a=%.ifn.a:~0,-11%"
@for %%K in ("%.ifn.a%") do @set ".ifn.key=%%~nxK"
@goto :eof
  :.ifn.load.net.val
  @if NOT defined .ifn.key (@goto :eof)
  @if /i NOT "%.ifn.a%" == "%.ifn.want%" (@goto :eof)
@set ".ifn.g.%.ifn.key%.%.ifn.want%=%.ifn.c%"
@goto :eof
  :.ifn.load.live
  @if "%.ifn.a:~0,3%" == "---" (@set ".ifn.dash=1"&@goto :eof)
  @if NOT defined .ifn.dash (@goto :eof)
  @if NOT defined .ifn.c (@goto :eof)
@set ".ifn.lv.%.ifn.c%=1"
@goto :eof
  :.ifn.load.head
@set ".ifn.c=%.ifn.c:"={q}%"
@set ".ifn.t=%.ifn.c:*{q}=%"
  @if "%.ifn.t%" == "%.ifn.c%" (@goto :eof)
  @if "%.ifn.c:~0,1%" == " " (@goto :eof)
@set ".ifn.lv.%.ifn.t:~0,-3%=1"
@goto :eof

@rem ifn.build(classKey): void in env:.ifn.<field>[i] .ifn.new
@rem   describeAdapterAndRecallItsName(classSubkey)
:.ifn.build
@call set ".ifn.g=%%.ifn.k.%~1.guid%%"
@call set ".ifn.nm=%%.ifn.g.%.ifn.g%.Name%%"
  @if NOT defined .ifn.nm (@goto :eof)
@call set ".ifn.pn=%%.ifn.g.%.ifn.g%.PnPInstanceId%%"
@call set ".ifn.it=%%.ifn.k.%~1.IfType%%"
@call set ".ifn.ch=%%.ifn.k.%~1.istics%%"
@call set ".ifn.ds=%%.ifn.k.%~1.desc%%"
@call set ".ifn.lv=%%.ifn.lv.%.ifn.nm%%%"
@call set ".ifn.dn=%%.ifn.db.%.ifn.g%%%"
  @if NOT defined .ifn.dn @if NOT defined .ifn.lv (@goto :eof)
@call :.ifn.kind
@set /a ".ifn.n+=1"
@set ".ifn.guid[%.ifn.n%]=%.ifn.g%"
@set ".ifn.win[%.ifn.n%]=%.ifn.nm%"
@set ".ifn.pnp[%.ifn.n%]=%.ifn.pn%"
@set ".ifn.kind[%.ifn.n%]=%.ifn.w%"
@set ".ifn.live[%.ifn.n%]=%.ifn.lv%"
@set ".ifn.lx[%.ifn.n%]=%.ifn.dn%"
  @if NOT defined .ifn.dn (@set ".ifn.new=%.ifn.new% %.ifn.n%")
@set ".ifn.u.%.ifn.g%=1"
@goto :eof
  :.ifn.build.gone
@set ".ifn.g=%.ifn.a:~8%"
@call set ".ifn.t=%%.ifn.u.%.ifn.g%%%"
  @if defined .ifn.t (@goto :eof)
@set /a ".ifn.n+=1"
@set ".ifn.guid[%.ifn.n%]=%.ifn.g%"
@set ".ifn.lx[%.ifn.n%]=%.ifn.dn%"
@call set ".ifn.win[%.ifn.n%]=%%.ifn.g.%.ifn.g%.Name%%"
@call set ".ifn.pnp[%.ifn.n%]=%%.ifn.g.%.ifn.g%.PnPInstanceId%%"
@for /f "delims=0123456789" %%W in ("%.ifn.dn%") do @set ".ifn.kind[%.ifn.n%]=%%W"
@goto :eof

@rem ifn.kind(): S in env:.ifn.w
@rem   linuxKindFromIfTypeCharacteristicsAndBus(ifTypeIn.ifn.it, characteristicsIn.ifn.ch, pnpIn.ifn.pn)
:.ifn.kind
  @if NOT defined .ifn.ch (@set ".ifn.ch=0")
@set /a ".ifn.t=%.ifn.ch%&4"
  @if NOT defined .ifn.it (@call :.ifn.kind.xp)
@set ".ifn.w=net"
  @if "%.ifn.it%" == "24" (@set ".ifn.w=lo"&@goto :eof)
  @if "%.ifn.it%" == "23" (@set ".ifn.w=ppp"&@goto :eof)
  @if "%.ifn.it%" == "131" (@set ".ifn.w=tun"&@goto :eof)
  @if "%.ifn.it%" == "53" (@set ".ifn.w=tun"&@goto :eof)
  @if "%.ifn.it%" == "71" (@set ".ifn.w=p2p"&@if "%.ifn.t%" == "4" @set ".ifn.w=wlan")
  @if "%.ifn.it%" == "71" (@goto :eof)
  @if NOT "%.ifn.it%" == "6" (@goto :eof)
  @if /i "%.ifn.pn:~0,4%" == "BTH\" (@set ".ifn.w=bnep"&@goto :eof)
  @if "%.ifn.t%" == "4" (@set ".ifn.w=eth") else (@set ".ifn.w=tap")
@goto :eof
  :.ifn.kind.xp
@set ".ifn.it=6"
@for %%W in (wireless wi-fi wifi wlan 802.11) do @call :.ifn.kind.word %%W
@goto :eof
  :.ifn.kind.word
@call set ".ifn.k=%%.ifn.ds:%~1=%%"
  @if NOT "%.ifn.k%" == "%.ifn.ds%" (@set ".ifn.it=71")
@set ".ifn.k="
@goto :eof

@rem ifn.assign(): void in env:.ifn.lx[i] and database
@rem   numberNewPresentInterfacesInBusOrder(indexesIn.ifn.new)
:.ifn.assign
@set ".ifn.o=%TEMP%\ifname.%random%%random%.tmp"
@>"%.ifn.o%" (
  @for %%I in (%.ifn.new%) do @call :.ifn.assign.line %%I
)
@for /f "usebackq tokens=1,3 delims=|" %%A in (`@call "%WinDir%\System32\sort.exe" "%.ifn.o%"`) do @call :.ifn.assign.one %%A %%B
@del "%.ifn.o%" >NUL 2>NUL
@call "%~dp0..\..\.balib\bdb\bdb.cmd" :.bdb.save "%.ifn.dbf%" "ifname.%.ifn.mid%." ".ifn.db."
@set ".ifn.o="
@goto :eof
  :.ifn.assign.line
@for %%F in (kind pnp) do @call set ".ifn.a.%%F=%%.ifn.%%F[%~1]%%"
@for /f "delims=" %%P in ("%.ifn.a.pnp%|") do @echo(%.ifn.a.kind%^|%%P%~1
@set ".ifn.a.kind="&@set ".ifn.a.pnp="
@goto :eof
  :.ifn.assign.one
@call set ".ifn.t=%%.ifn.db.next.%~1%%"
  @if NOT defined .ifn.t (@set ".ifn.t=0")
  :.ifn.assign.free
@call set ".ifn.k=%%.ifn.tk.%~1%.ifn.t%%%"
  @if defined .ifn.k (@set /a ".ifn.t+=1"&@goto .ifn.assign.free)
@set ".ifn.tk.%~1%.ifn.t%=1"
@set ".ifn.lx[%~2]=%~1%.ifn.t%"
@call set ".ifn.db.%%.ifn.guid[%~2]%%=%~1%.ifn.t%"
@set /a ".ifn.db.next.%~1=%.ifn.t%+1"
@set ".ifn.t="
@goto :eof

@rem ifn.ofWin(windowsName): S in env:.ifn.r
@rem   linuxNameOfConnection(connectionName)
:.ifn.of.win
@set ".ifn.r="&@set ".ifn.q=%~1"
@for /l %%I in (1,1,%.ifn.n%) do @if NOT defined .ifn.r @call :.ifn.of.cmp %%I win lx
@set ".ifn.q="
@goto :eof

@rem ifn.ofLinux(linuxName): S in env:.ifn.r
@rem   connectionOfLinuxName(linuxName)
:.ifn.of.lx
@set ".ifn.r="&@set ".ifn.q=%~1"
@for /l %%I in (1,1,%.ifn.n%) do @if NOT defined .ifn.r @call :.ifn.of.cmp %%I lx win
@set ".ifn.q="
@goto :eof
  :.ifn.of.cmp
@call set ".ifn.t=%%.ifn.%~2[%~1]%%"
  @if /i "%.ifn.t%" == "%.ifn.q%" (@call set ".ifn.r=%%.ifn.%~3[%~1]%%")
@set ".ifn.t="
@goto :eof

@rem ifn.clean(): void
@rem   removeNameTable()
:.ifn.clean
@for /f "delims==" %%V in ('@set .ifn. 2^>NUL') do @set "%%V="
@goto :eof

@rem std.errOut(): N in env:ERRORLEVEL
@rem   returnFrozenErrorLevel()
:.std.err.out
  @set "ERRORLEVEL="&@call "%WinDir%\System32\cmd.exe" /D /K @exit /B %ERRORLEVEL%
