echo off
setlocal EnableDelayedExpansion
set filename=Magnetar.Engine
set version=v1.2
REM DO NOT FORGET TO MODIFY THE VERSION REG VALUE WHEN CHANGING THE VERSION!!!!!!!!!!!!!!!!!!!!!!!
reg add HKCU\Console /v VirtualTerminalLevel /t REG_DWORD /d 1 /f > nul
REG ADD HKCU\Software\!filename! /f
reg add HKCU\Software\!filename!\!version! /f
reg add HKCU\Software\!filename!\custom_materials /f
REG ADD HKCU\Software\!filename!\!version! /v version /t REG_SZ /d "!version!" /f
REG ADD HKCU\Software\!filename!\!version! /v made_by /t REG_SZ /d "Team Sc4r4bb" /f
chcp 65001
title !version!
cls

:setup
set gx=
set gy=
set gxb=
set gyb=
set sx=0
set sy=0
set r=0
set g=
set b=
set cursoricon=█
set oldposid=
set oldposmaterial=
set selectedmaterial=
set currentposid=%sx%%sy%
set registryPath=ADD HKCU\Software\!filename!\!version!
set creatorsName=
echo what is the width? (only input numbers)
set /p gx=
set /a gxb=%gx% - 1
echo what is the height? (only input numbers)
set /p gy=
set /a gyb=%gy% - 1
:: Material Setup :::::
for /f %%a in ('echo prompt $E^| cmd') do set "ESC=%%a"
set dirt=%ESC%[38;2;137;81;41m▒%ESC%[0m
set mid11=%dirt%
set wood=[38;2;60;44;14m▒[0m
set mid12=%wood%
set grass=[102m[32m▓[0m
set mid13=%grass%
set leaves=[32m░[0m
set mid14=%leaves%
set rainbow=
set oakwood=[38;2;136;108;80m▓[0m
set mid15=%oakwood%
set sand=[38;2;194;178;128m▒[0m
set mid16=%sand%
set clay=[38;2;122;139;176m▓[0m
set mid17=%clay%
:: Minerals Materials
set stone=[90m▓[0m
set mid21=%stone%
set emerald=[100m[38;2;20;126;52m▒[0m
set mid22=%emerald%
set diamond=[100m[38;2;0;195;255m▒[0m
set mid23=%diamond%
set ruby=[100m[38;2;224;17;95m░[0m
set mid24=%ruby%
set ore=[100m[33m░[0m
set mid25=%ore%
set gold=[100m[38;2;255;215;0m▓[0m
set mid26=%gold%
set gravel=[38;2;68;69;69m▓[0m
set mid27=%gravel%
set coal=[38;2;58;49;40m░[0m
set mid28=%coal%
:: Construction Materials
set planks=[40m[33m░[0m
set mid31=%planks%
set steel=[38;2;224;229;229m█[0m
set mid32=%steel%
set copper=[38;2;184;115;51m░[0m
set mid33=%copper%
set rust=[100m[38;2;183;65;14m░[0m
set mid34=%rust%
set glass=░
set mid35=%glass%
set concrete=[38;2;149;165;166m█[0m
set mid36=%concrete%
:: Miscellaneous Materials
set ice=[38;2;19;96;132m▓[0m
set mid41=%ice%
set water=[34m▒[0m
set mid42=%water%
set lava=[38;2;229;101;32m▒[0m
set mid43=%lava%
set cloud=[38;2;221;221;255m░[0m
set mid44=%cloud%
set air= 
set mid45=%air%
set snow=[38;2;236;242;255m▓[0m
set mid46=%snow%

:: Material Editor :::::::
set material_editor_color_r=0
set material_editor_color_g=0
set material_editor_color_b=0
set material_editor_base_r=0
set material_editor_base_g=0
set material_editor_base_b=0
set material_editor_name=
set material_editor_base_example=░▒▓
set material_editor_base=
set material_editor_load_name=

:: Grid Slots:::::
cls
echo Do you want to skip Autosave Loading?
echo type Y for yes
echo type N for no
choice /C YN /n
if %errorlevel% equ 1 goto gridsetupblank
if %errorlevel% equ 2 goto gridsetup

:gridsetup
set /a gxb=%gx%-1
set /a gyb=%gy%-1
title loading...
for /l %%y in (0, 1, %gyb%) do (

  for /l %%x in (0, 1, %gxb%) do (

    if not exist "HKCU\Software\!filename!\!version!\b%%xs%%y" (REG ADD HKCU\Software\!filename!\!version! /v b%%xs%%y /t REG_SZ /d "░" /f >nul && echo Missing b%%xs%%y && echo Creating b%%xs%%y save value in: HKCU\Software\!filename!\!version!)
    echo %%xs%%y
    set b%%xs%%y=!glass!
    for /f "tokens=3 delims= " %%a in ('reg query HKCU\Software\!filename!\!version! /v b%%xs%%y') do (set b%%xs%%y=%%a) && cls && echo loading b%%xs%%y from: HKCU\Software\!filename!\!version!

  )

)
title done
goto rendering

:gridsetupblank
for /l %%y in (0, 1, %gyb%) do (

  for /l %%x in (0, 1, %gxb%) do (

    set b%%xs%%y=░

  )

)
goto rendering


:rendering
set /a gxb=%gx%-1
set /a gyb=%gy%-1
cls
set /a r=%random% %%255
set /a g=%random% %%255
set /a b=%random% %%255
set rainbow=[38;2;%r%;%g%;%b%m█

for /l %%y in (0, 1, %gyb%) do (

  set line%%y=
  for /l %%x in (0, 1, %gxb%) do (

    set line%%y=!line%%y! !b%%xs%%y!

  )

  echo !line%%y!

)

:input
echo Version:%version%
echo Move (WASD) or Material
echo  ╔══════════════╗
echo  ║Block Selector║
echo  ║              ║
echo  ║ 1- Natural   ║    
echo  ║              ║
echo  ║ 2- Minerals  ║   
echo  ║              ║
echo  ║ 3- Const     ║
echo  ║              ║
echo  ║ 4- Misc      ║ 
echo  ║              ║
echo  ║ 5-           ║  
echo  ║              ║
echo  ║ 6-           ║ 
echo  ║              ║
echo  ║ 7-           ║  
echo  ║              ║
echo  ║ 8-           ║  
echo  ╚══════════════╝
set currentposid=%sx%%sy%
choice /C WASDEQO123456789RC /N

:: Materials:::::
if %errorlevel% equ 1 goto movement
if %errorlevel% equ 2 goto movement
if %errorlevel% equ 3 goto movement
if %errorlevel% equ 4 goto movement
if %errorlevel% equ 5 goto save
if %ERRORLEVEL% EQU 6 set oldposmaterial=%rainbow%
if %errorlevel% equ 7 set oldposmaterial=%selectedmaterial%
if %errorlevel% equ 7 REG ADD HKCU\Software\!filename!\!version! /v b%%xs%%y /t REG_SZ /d !selectedmaterial! /f >nul
if %ERRORLEVEL% EQU 8 goto natural
if %ERRORLEVEL% EQU 9 goto minerals
if %ERRORLEVEL% EQU 10 goto construction
if %ERRORLEVEL% EQU 11 goto miscellaneous
if %ERRORLEVEL% EQU 12 goto rendering
if %ERRORLEVEL% EQU 13 goto rendering
if %ERRORLEVEL% EQU 14 goto rendering
if %ERRORLEVEL% EQU 15 goto rendering
if %errorlevel% equ 16 goto rendering
if %errorlevel% equ 17 (

  echo Quick Search/Custom Material
  set /p sMId=
  set selectedmaterial=!sMId!

)
if %errorlevel% equ 18 goto material_editor
goto rendering

:: Selection Screens
:natural
cls
rem wood, grass, leaves
echo  ╔══════════════╗
echo  ║Block Selector║
echo  ║              ║
echo  ║ 1- Dirt      ║    
echo  ║              ║
echo  ║ 2- Wood      ║   
echo  ║              ║
echo  ║ 3- Grass     ║
echo  ║              ║
echo  ║ 4- Leaves    ║ 
echo  ║              ║
echo  ║ 5- Oak Wood  ║  
echo  ║              ║
echo  ║ 6- Sand      ║ 
echo  ║              ║
echo  ║ 7- Clay      ║  
echo  ║              ║
echo  ║ 8-           ║
echo  ║              ║
echo  ║ 9-           ║
echo  ║              ║
echo  ║ 0- Back      ║  
echo  ╚══════════════╝
choice /C 1234567890
if %errorlevel% equ 1 set selectedmaterial=%dirt%
if %errorlevel% equ 2 set selectedmaterial=%wood%
if %errorlevel% equ 3 set selectedmaterial=%grass%
if %errorlevel% equ 4 set selectedmaterial=%leaves%
if %errorlevel% equ 5 set selectedmaterial=%oakwood%
if %errorlevel% equ 6 set selectedmaterial=%sand%
if %errorlevel% equ 7 set selectedmaterial=%clay%
if %errorlevel% equ 8 set selectedmaterial=%empty%
if %errorlevel% equ 9 set selectedmaterial=%empty%
if %errorlevel% equ 10 goto rendering
goto natural

:minerals
cls
rem rock, emerald, precious stuff
echo  ╔══════════════╗
echo  ║Block Selector║
echo  ║              ║
echo  ║ 1- Stone     ║    
echo  ║              ║
echo  ║ 2- Emerald   ║   
echo  ║              ║
echo  ║ 3- Diamond   ║
echo  ║              ║
echo  ║ 4- Ruby      ║ 
echo  ║              ║
echo  ║ 5- Ore       ║  
echo  ║              ║
echo  ║ 6- Gold      ║ 
echo  ║              ║
echo  ║ 7- Gravel    ║  
echo  ║              ║
echo  ║ 8- Coal      ║
echo  ║              ║
echo  ║ 9-           ║
echo  ║              ║
echo  ║ 0- Back      ║  
echo  ╚══════════════╝
choice /C 1234567890
if %errorlevel% equ 1 set selectedmaterial=%stone%
if %errorlevel% equ 2 set selectedmaterial=%emerald%
if %errorlevel% equ 3 set selectedmaterial=%diamond%
if %errorlevel% equ 4 set selectedmaterial=%ruby%
if %errorlevel% equ 5 set selectedmaterial=%ore%
if %errorlevel% equ 6 set selectedmaterial=%gold%
if %errorlevel% equ 7 set selectedmaterial=%gravel%
if %errorlevel% equ 8 set selectedmaterial=%coal%
if %errorlevel% equ 9 set selectedmaterial=%empty%
if %errorlevel% equ 10 goto rendering
goto minerals

:construction
cls
rem planks, metal
echo  ╔══════════════╗
echo  ║Block Selector║
echo  ║              ║
echo  ║ 1- Planks    ║    
echo  ║              ║
echo  ║ 2- Steel     ║   
echo  ║              ║
echo  ║ 3- Copper    ║
echo  ║              ║
echo  ║ 4- Rust      ║ 
echo  ║              ║
echo  ║ 5- Glass     ║  
echo  ║              ║
echo  ║ 6- Concrete  ║ 
echo  ║              ║
echo  ║ 7-           ║  
echo  ║              ║
echo  ║ 8-           ║
echo  ║              ║
echo  ║ 9-           ║
echo  ║              ║
echo  ║ 0- Back      ║  
echo  ╚══════════════╝
choice /C 1234567890
if %errorlevel% equ 1 set selectedmaterial=%planks%
if %errorlevel% equ 2 set selectedmaterial=%steel%
if %errorlevel% equ 3 set selectedmaterial=%copper%
if %errorlevel% equ 4 set selectedmaterial=%rust%
if %errorlevel% equ 5 set selectedmaterial=%glass%
if %errorlevel% equ 6 set selectedmaterial=%concrete%
if %errorlevel% equ 7 set selectedmaterial=%empty%
if %errorlevel% equ 8 set selectedmaterial=%empty%
if %errorlevel% equ 9 set selectedmaterial=%empty%
if %errorlevel% equ 10 goto rendering
goto construction

:miscellaneous
cls
rem water, lava, ice
echo  ╔══════════════╗
echo  ║Block Selector║
echo  ║              ║
echo  ║ 1- Ice       ║    
echo  ║              ║
echo  ║ 2- Water     ║   
echo  ║              ║
echo  ║ 3- Lava      ║
echo  ║              ║
echo  ║ 4- Cloud     ║ 
echo  ║              ║
echo  ║ 5- Air       ║  
echo  ║              ║
echo  ║ 6- Snow      ║ 
echo  ║              ║
echo  ║ 7-           ║  
echo  ║              ║
echo  ║ 8-           ║
echo  ║              ║
echo  ║ 9-           ║
echo  ║              ║
echo  ║ 0- Back      ║  
echo  ╚══════════════╝
choice /C 1234567890
if %errorlevel% equ 1 set selectedmaterial=%ice%
if %errorlevel% equ 2 set selectedmaterial=%water%
if %errorlevel% equ 3 set selectedmaterial=%lava%
if %errorlevel% equ 4 set selectedmaterial=%cloud%
if %errorlevel% equ 5 set selectedmaterial=%air%
if %errorlevel% equ 6 set selectedmaterial=%snow%
if %errorlevel% equ 7 set selectedmaterial=%empty%
if %errorlevel% equ 8 set selectedmaterial=%empty%
if %errorlevel% equ 9 set selectedmaterial=%empty%
if %errorlevel% equ 10 goto rendering
goto miscellaneous


:: Movements :::::
:movement
if %errorlevel% equ 1 set /a sy-=1 && goto boundaries
if %errorlevel% equ 2 set /a sx-=1 && goto boundaries
if %errorlevel% equ 3 set /a sy+=1 && goto boundaries
if %errorlevel% equ 4 set /a sx+=1 && goto boundaries

:: Unbounding :::::
:boundaries
set /a nbline=%size%-1
if %sx% GTR %gxb% set sx=%gxb%
if %sx% LSS 0 set sx=0
if %sy% GTR %gyb% set sy=%gyb%
if %sy% LSS 0 set sy=0
goto cursorrender

:cursorrender
set b%oldposid%=%oldposmaterial%
set currentposid=%sx%s%sy%
set oldposid=%currentposid%
set oldposmaterial=!b%currentposid%!
set b%currentposid%=%cursoricon%
goto rendering

:save
echo Too late :/ Feature removed.
goto rendering

:material_editor
cls
echo ╔═══════════╗
echo ║Select one ║
echo ║           ║
echo ║           ║
echo ║[1] Create ║
echo ║[2] Load   ║
echo ╚═══════════╝
choice /C 12

if %errorlevel% equ 1 goto material_editor_base
if %errorlevel% equ 2 goto material_editor_load

:material_editor_base
cls
echo Material Bases:
echo !material_editor_base_example!
echo Press "C" to input a custom base (all ASCII characters work).
choice /C 123C
if %errorlevel% equ 1 set material_editor_base=░
if %errorlevel% equ 2 set material_editor_base=▒
if %errorlevel% equ 3 set material_editor_base=▓
if %errorlevel% equ 4 set /p material_editor_base=Enter: 

:material_editor_base_color
cls
echo Preview: [48;2;%material_editor_base_r%;%material_editor_base_g%;%material_editor_base_b%m%material_editor_base%[0m
echo Select the material's base color.
echo R: %material_editor_base_r%
echo G: %material_editor_base_g%
echo B: %material_editor_base_b%
echo Press "B" to return to the previous step.
echo Press "O" the select the color.
choice /C QAWSEDOB

if %errorlevel% equ 1 set /a material_editor_base_r+=1
if %errorlevel% equ 2 set /a material_editor_base_r-=1
if %errorlevel% equ 3 set /a material_editor_base_g+=1
if %errorlevel% equ 4 set /a material_editor_base_g-=1
if %errorlevel% equ 5 set /a material_editor_base_b+=1
if %errorlevel% equ 6 set /a material_editor_base_b-=1
if %errorlevel% equ 7 goto material_editor_color
if %errorlevel% equ 8 goto material_editor_base
goto material_editor_base_color

:material_editor_color
cls
echo Preview: [48;2;%material_editor_base_r%;%material_editor_base_g%;%material_editor_base_b%m[38;2;%material_editor_color_r%;%material_editor_color_g%;%material_editor_color_b%m%material_editor_base%[0m
echo Select the material's layer color.
echo R: %material_editor_color_r%
echo G: %material_editor_color_g%
echo B: %material_editor_color_b%
echo Press "B" to return to the previous step.
echo Press "O" the select the color.
choice /C QAWSEDOB

if %errorlevel% equ 1 set /a material_editor_color_r+=1
if %errorlevel% equ 2 set /a material_editor_color_r-=1
if %errorlevel% equ 3 set /a material_editor_color_g+=1
if %errorlevel% equ 4 set /a material_editor_color_g-=1
if %errorlevel% equ 5 set /a material_editor_color_b+=1
if %errorlevel% equ 6 set /a material_editor_color_b-=1
if %errorlevel% equ 7 set selectedmaterial=[48;2;%material_editor_base_r%;%material_editor_base_g%;%material_editor_base_b%m[38;2;%material_editor_color_r%;%material_editor_color_g%;%material_editor_color_b%m%material_editor_base%[0m
if %errorlevel% equ 7 goto material_editor_name
if %errorlevel% equ 8 goto material_editor_base_color
goto material_editor_color

:material_editor_name
cls
echo Please input a name:
set /p material_editor_name=HKCU\Software\!filename!\:
reg add HKCU\Software\!filename!\custom_materials /v !material_editor_name! /t REG_SZ /d "[48;2;%material_editor_base_r%;%material_editor_base_g%;%material_editor_base_b%m[38;2;%material_editor_color_r%;%material_editor_color_g%;%material_editor_color_b%m%material_editor_base%[0m"
goto rendering

:material_editor_load
cls
echo Input the material's name:
set /p material_editor_load_name=
for /f "tokens=3 delims= " %%a in ('reg query HKCU\Software\!filename!\custom_materials /v !material_editor_load_name!') do set selectedmaterial=%%a
echo Preview: %selectedmaterial%
echo Is it the right one?
echo.
echo [1] yes
echo [2] no
echo.
choice /C 12

if %errorlevel% equ 1 goto rendering
if %errorlevel% equ 2 goto material_editor_load