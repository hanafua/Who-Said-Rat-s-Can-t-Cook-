//Maya ASCII 2027 scene
//Name: TrashBin.ma
//Last modified: Sat, Nov 07, 2026 04:25:41 PM
//Codeset: 1252
requires maya "2027";
requires "mtoa" "5.6.2";
requires -nodeType "UsdDefaultSettings" -dataType "pxrUsdStageData" "mayaUsdPlugin" "0.37.0";
currentUnit -l centimeter -a degree -t film;
fileInfo "application" "maya";
fileInfo "product" "Maya 2027";
fileInfo "version" "2027";
fileInfo "cutIdentifier" "202607171511-52c21617ee";
fileInfo "osv" "Windows 11 Home v2009 (Build: 26200)";
fileInfo "UUID" "02EFF450-4CF7-2CB6-72FD-AEB0461AC810";
createNode transform -s -n "persp";
	rename -uid "77522E0C-4DAA-0679-2EA4-FDB558CD5A78";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 2.6704591362339172e-13 2.1630925558886851 5.6152750186866456 ;
	setAttr ".r" -type "double3" -15.000000000004032 360.00000000000159 1.9568458747294239e-16 ;
	setAttr ".rpt" -type "double3" 6.2459391757207893e-19 -9.7248436575740032e-19 -3.648454947169445e-19 ;
createNode camera -s -n "perspShape" -p "persp";
	rename -uid "98BF5D9E-4C02-DC9D-BF1B-D5A327DCDA38";
	setAttr -k off ".v" no;
	setAttr ".fl" 34.999999999999979;
	setAttr ".coi" 5.8133604732982418;
	setAttr ".imn" -type "string" "persp";
	setAttr ".den" -type "string" "persp_depth";
	setAttr ".man" -type "string" "persp_mask";
	setAttr ".tp" -type "double3" -1.8140587922800411e-15 0.65848414935250754 0 ;
	setAttr ".hc" -type "string" "viewSet -p %camera";
createNode transform -s -n "top";
	rename -uid "54B37E26-4281-FF65-569B-BA9F3CE4F8B4";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 1000.1 0 ;
	setAttr ".r" -type "double3" -90 0 0 ;
createNode camera -s -n "topShape" -p "top";
	rename -uid "049AFB9A-4CCE-33DF-B4FE-BFBED506EDBD";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "top";
	setAttr ".den" -type "string" "top_depth";
	setAttr ".man" -type "string" "top_mask";
	setAttr ".hc" -type "string" "viewSet -t %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "front";
	rename -uid "ED85635E-4BCC-F8E0-EC55-9E8B0CCC7AD5";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 0 0 1000.1 ;
createNode camera -s -n "frontShape" -p "front";
	rename -uid "BF4FB111-4A3E-36E6-434B-898B7C5CBCFE";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "front";
	setAttr ".den" -type "string" "front_depth";
	setAttr ".man" -type "string" "front_mask";
	setAttr ".hc" -type "string" "viewSet -f %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -s -n "side";
	rename -uid "EE64D11D-4143-DDA2-1F02-7BA4B0F9BCF0";
	setAttr ".v" no;
	setAttr ".t" -type "double3" 1000.1 0 0 ;
	setAttr ".r" -type "double3" 0 90 0 ;
createNode camera -s -n "sideShape" -p "side";
	rename -uid "658877DC-41DD-695B-BE62-D4B2B6348859";
	setAttr -k off ".v" no;
	setAttr ".rnd" no;
	setAttr ".coi" 1000.1;
	setAttr ".ow" 30;
	setAttr ".imn" -type "string" "side";
	setAttr ".den" -type "string" "side_depth";
	setAttr ".man" -type "string" "side_mask";
	setAttr ".hc" -type "string" "viewSet -s %camera";
	setAttr ".o" yes;
	setAttr ".ai_translator" -type "string" "orthographic";
createNode transform -n "WasteBin";
	rename -uid "B0E8D3D8-47ED-687A-91ED-54A7F2009028";
	setAttr ".t" -type "double3" 0 0.65 0 ;
	setAttr ".s" -type "double3" 3.0596566624916783 1.3081675804692672 3.0596566624916783 ;
createNode mesh -n "WasteBinShape" -p "WasteBin";
	rename -uid "00940568-4F23-DDDC-6182-8195EDE8DD96";
	setAttr -k off ".v";
	setAttr ".vir" yes;
	setAttr ".vif" yes;
	setAttr ".pv" -type "double2" 0.47716370224952698 0.32674142718315125 ;
	setAttr ".uvst[0].uvsn" -type "string" "map1";
	setAttr ".cuvs" -type "string" "map1";
	setAttr ".dcc" -type "string" "Ambient+Diffuse";
	setAttr ".covm[0]"  0 1 1;
	setAttr ".cdvm[0]"  0 1 1;
	setAttr ".dr" 1;
createNode lightLinker -s -n "lightLinker1";
	rename -uid "CD497458-453C-958D-6E22-A19D89886FDC";
	setAttr -s 2 ".lnk";
	setAttr -s 2 ".slnk";
createNode UsdDefaultSettings -n "UsdDefaultRenderSettings";
	rename -uid "5A6DD989-475C-848E-9707-7985256375D8";
	setAttr ".srl" -type "string" "#usda 1.0\n(\n    renderSettingsPrimPath = \"/Render/SceneRenderSettings\"\n)\n\ndef Scope \"Render\"\n{\n    def RenderSettings \"SceneRenderSettings\"\n    {\n        custom string adskUsd:externalCamera = \"|persp\" (\n            displayName = \"External Camera\"\n        )\n        rel products = </Render/BeautyProduct>\n    }\n\n    def RenderVar \"color\"\n    {\n        uniform string sourceName = \"color\"\n    }\n\n    def RenderProduct \"BeautyProduct\"\n    {\n        rel orderedVars = </Render/color>\n        token productName = \"./default.png\"\n    }\n}\n\n";
	setAttr ".ssl" -type "string" "#usda 1.0\n\n";
	setAttr ".asp" -type "string" "UsdDefaultRenderSettings,/Render/SceneRenderSettings";
lockNode -l 1 ;
createNode shapeEditorManager -n "shapeEditorManager";
	rename -uid "B7363394-4602-2C23-90CC-36AC8F28B523";
createNode poseInterpolatorManager -n "poseInterpolatorManager";
	rename -uid "5110EC85-4F79-0267-0C49-3A8DF92AE277";
createNode displayLayerManager -n "layerManager";
	rename -uid "1D36799A-423E-9774-F706-38BDD8F1A185";
createNode displayLayer -n "defaultLayer";
	rename -uid "D3D9905C-4C76-69C0-08A9-FCB53890CF90";
	setAttr ".ufem" -type "stringArray" 0  ;
createNode renderLayerManager -n "renderLayerManager";
	rename -uid "5F273941-4EA3-550B-FE92-BF98834305B6";
createNode renderLayer -n "defaultRenderLayer";
	rename -uid "321DE926-4F75-AE77-EBFF-2C8E5E7539C5";
	setAttr ".g" yes;
createNode polyCube -n "polyCube1";
	rename -uid "3F00B392-4124-36CF-1028-B7AC3A3C804D";
	setAttr ".cuv" 4;
createNode polySplit -n "polySplit1";
	rename -uid "88CDCFED-4AF1-40D2-A645-8296B8659E50";
	setAttr -s 5 ".e[0:4]"  0.5 0.5 0.5 0.5 0.5;
	setAttr -s 5 ".d[0:4]"  -2147483648 -2147483647 -2147483646 -2147483645 -2147483648;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polySplit -n "polySplit2";
	rename -uid "E35D51CF-4BCB-1577-2722-19BBC7FBCA4D";
	setAttr -s 7 ".e[0:6]"  0.5 0.5 0.5 0.5 0.5 0.5 0.5;
	setAttr -s 7 ".d[0:6]"  -2147483642 -2147483638 -2147483629 -2147483637 -2147483641 -2147483631 
		-2147483642;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polySplit -n "polySplit3";
	rename -uid "DA7279D1-4590-AB5A-5F6B-D6B48D534990";
	setAttr -s 9 ".e[0:8]"  0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5;
	setAttr -s 9 ".d[0:8]"  -2147483644 -2147483622 -2147483640 -2147483630 -2147483639 -2147483619 
		-2147483643 -2147483632 -2147483644;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polySplit -n "polySplit4";
	rename -uid "6EF3EF78-4943-9BE0-C53C-DEA21EBF6800";
	setAttr -s 9 ".e[0:8]"  0.1 0.1 0.89999998 0.89999998 0.89999998
		 0.89999998 0.1 0.1 0.1;
	setAttr -s 9 ".d[0:8]"  -2147483640 -2147483622 -2147483616 -2147483609 -2147483610 -2147483611 
		-2147483639 -2147483630 -2147483640;
	setAttr ".sma" 180;
	setAttr ".m2015" yes;
createNode polyExtrudeFace -n "polyExtrudeFace1";
	rename -uid "F8944723-4BA5-B031-CB89-3DB57D7B2142";
	setAttr ".ics" -type "componentList" 3 "f[1]" "f[7]" "f[14:15]";
	setAttr ".ix" -type "matrix" 3.0596566624916783 0 0 0 0 1.3081675804692672 0 0 0 0 3.0596566624916783 0
		 0 0.65000000000000002 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 0 1.3040838 0 ;
	setAttr ".rs" 50461;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -1.4951352221394711 1.3040837902346336 -1.4951352221394711 ;
	setAttr ".cbx" -type "double3" 1.4951352221394711 1.3040837902346336 1.4951352221394711 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak1";
	rename -uid "7E7F8AEF-469A-1766-AA2A-B9AB8B4888AB";
	setAttr ".uopa" yes;
	setAttr -s 8 ".tk";
	setAttr ".tk[2]" -type "float3" 0.011338897 0 -0.011338897 ;
	setAttr ".tk[3]" -type "float3" -0.011338897 0 -0.011338897 ;
	setAttr ".tk[4]" -type "float3" 0.011338897 0 0.011338897 ;
	setAttr ".tk[5]" -type "float3" -0.011338897 0 0.011338897 ;
	setAttr ".tk[9]" -type "float3" 0 0 -0.011338897 ;
	setAttr ".tk[10]" -type "float3" 0 0 0.011338897 ;
	setAttr ".tk[12]" -type "float3" 0.011338897 0 0 ;
	setAttr ".tk[16]" -type "float3" -0.011338897 0 0 ;
createNode polyExtrudeFace -n "polyExtrudeFace2";
	rename -uid "21F644A8-425B-7549-3503-0FA94FD1FCD2";
	setAttr ".ics" -type "componentList" 3 "f[1]" "f[7]" "f[14:15]";
	setAttr ".ix" -type "matrix" 3.0596566624916783 0 0 0 0 1.3081675804692672 0 0 0 0 3.0596566624916783 0
		 0 0.65000000000000002 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 0 0.79902989 0 ;
	setAttr ".rs" 45692;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -1.4137619315425416 0.79902988572746647 -1.4137619315425416 ;
	setAttr ".cbx" -type "double3" 1.4137619315425416 0.79902988572746647 1.4137619315425416 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak2";
	rename -uid "3305D6E8-4F91-D8F2-9A9A-DDAE9F7AC6A2";
	setAttr ".uopa" yes;
	setAttr -s 42 ".tk[0:41]" -type "float3"  0 -0.0046623927 0 0 -0.0046623927
		 0 0 -0.41247562 0 0 -0.41247562 0 0 -0.41247562 0 0 -0.41247562 0 0 -0.0046623927
		 0 0 -0.0046623927 0 0 -0.0046623927 0 0 -0.41247562 0 0 -0.41247562 0 0 -0.0046623927
		 0 0 -0.41247562 0 0 -0.0046623927 0 0 -0.0046623927 0 0 -0.0046623927 0 0 -0.41247562
		 0 0 -0.20856905 0 0 -0.20856905 0 0 -0.20856905 0 0 -0.20856905 0 0 -0.20856905 0
		 0 -0.20856905 0 0 -0.20856905 0 0 -0.20856905 0 0 -0.3920849 0 0 -0.3920849 0 0 -0.3920849
		 0 0 -0.3920849 0 0 -0.3920849 0 0 -0.3920849 0 0 -0.3920849 0 0 -0.3920849 0 0.026595535
		 -0.38607737 -0.026595535 0 -0.38607737 -0.026595535 0 -0.38607737 0 0.026595535 -0.38607737
		 0 -0.026595535 -0.38607737 0 -0.026595535 -0.38607737 -0.026595535 0 -0.38607737
		 0.026595535 -0.026595535 -0.38607737 0.026595535 0.026595535 -0.38607737 0.026595535;
createNode polyExtrudeFace -n "polyExtrudeFace3";
	rename -uid "37366EEC-485A-1AEC-EDB6-859165BDE07F";
	setAttr ".ics" -type "componentList" 3 "f[1]" "f[7]" "f[14:15]";
	setAttr ".ix" -type "matrix" 3.0596566624916783 0 0 0 0 1.3081675804692672 0 0 0 0 3.0596566624916783 0
		 0 0.65000000000000002 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 0 0.79902989 0 ;
	setAttr ".rs" 60967;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -1.1136757018523198 0.79902988572746647 -1.1136757018523198 ;
	setAttr ".cbx" -type "double3" 1.1136757018523198 0.79902988572746647 1.1136757018523198 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak3";
	rename -uid "FEB58EFA-4099-B15D-9F49-5B9FB689BAF5";
	setAttr ".uopa" yes;
	setAttr -s 8 ".tk";
	setAttr ".tk[41]" -type "float3" 0.098078355 0 -0.098078355 ;
	setAttr ".tk[42]" -type "float3" 0 0 -0.098078355 ;
	setAttr ".tk[44]" -type "float3" 0.098078355 0 0 ;
	setAttr ".tk[45]" -type "float3" -0.098078355 0 0 ;
	setAttr ".tk[46]" -type "float3" -0.098078355 0 -0.098078355 ;
	setAttr ".tk[47]" -type "float3" 0 0 0.098078355 ;
	setAttr ".tk[48]" -type "float3" -0.098078355 0 0.098078355 ;
	setAttr ".tk[49]" -type "float3" 0.098078355 0 0.098078355 ;
createNode polyExtrudeFace -n "polyExtrudeFace4";
	rename -uid "F805F3F2-492E-CB83-BC6F-5F92318C8EF2";
	setAttr ".ics" -type "componentList" 3 "f[1]" "f[7]" "f[14:15]";
	setAttr ".ix" -type "matrix" 3.0596566624916783 0 0 0 0 1.3081675804692672 0 0 0 0 3.0596566624916783 0
		 0 0.65000000000000002 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 0 0.8178668 0 ;
	setAttr ".rs" 65047;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -1.0890421992582224 0.81786678462360118 -1.0890421992582224 ;
	setAttr ".cbx" -type "double3" 1.0890421992582224 0.81786678462360118 1.0890421992582224 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak4";
	rename -uid "EEB711E3-46D9-50F9-470B-72A191BA5049";
	setAttr ".uopa" yes;
	setAttr -s 9 ".tk[49:57]" -type "float3"  0.0080510573 0.01439946 -0.0080510573
		 0 0.01439946 -0.0080510573 0 0.01439946 0 0.0080510573 0.01439946 0 -0.0080510573
		 0.01439946 0 -0.0080510573 0.01439946 -0.0080510573 0 0.01439946 0.0080510573 -0.0080510573
		 0.01439946 0.0080510573 0.0080510573 0.01439946 0.0080510573;
createNode polyExtrudeFace -n "polyExtrudeFace5";
	rename -uid "998EF5C8-4B95-65F3-584B-91834AD588F8";
	setAttr ".ics" -type "componentList" 3 "f[1]" "f[7]" "f[14:15]";
	setAttr ".ix" -type "matrix" 3.0596566624916783 0 0 0 0 1.3081675804692672 0 0 0 0 3.0596566624916783 0
		 0 0.65000000000000002 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 0 1.2913026 0 ;
	setAttr ".rs" 51945;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -1.0890421992582224 1.2913025173639303 -1.0890421992582224 ;
	setAttr ".cbx" -type "double3" 1.0890421992582224 1.2913025173639303 1.0890421992582224 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak5";
	rename -uid "B7A7DDFD-451A-0B67-9C30-9E8F4FE551F6";
	setAttr ".uopa" yes;
	setAttr -s 9 ".tk[57:65]" -type "float3"  0 0.36190754 0 0 0.36190754
		 0 0 0.36190754 0 0 0.36190754 0 0 0.36190754 0 0 0.36190754 0 0 0.36190754 0 0 0.36190754
		 0 0 0.36190754 0;
createNode polyExtrudeFace -n "polyExtrudeFace6";
	rename -uid "E2387F82-4FAE-AB3F-8F17-0480BA63E539";
	setAttr ".ics" -type "componentList" 3 "f[1]" "f[7]" "f[14:15]";
	setAttr ".ix" -type "matrix" 3.0596566624916783 0 0 0 0 1.3081675804692672 0 0 0 0 3.0596566624916783 0
		 0 0.65000000000000002 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 0 1.3271513 0 ;
	setAttr ".rs" 60529;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -1.0540648668988133 1.3271512823028067 -1.0540648668988133 ;
	setAttr ".cbx" -type "double3" 1.0540648668988133 1.3271512823028067 1.0540648668988133 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak6";
	rename -uid "BC05A4DD-4DDD-EB1A-3EE6-B084EA24E203";
	setAttr ".uopa" yes;
	setAttr -s 9 ".tk[65:73]" -type "float3"  0.011431776 0.027403792 -0.011431776
		 0 0.027403792 -0.011431776 0 0.027403792 0 0.011431776 0.027403792 0 -0.011431776
		 0.027403792 0 -0.011431776 0.027403792 -0.011431776 0 0.027403792 0.011431776 -0.011431776
		 0.027403792 0.011431776 0.011431776 0.027403792 0.011431776;
createNode polyExtrudeFace -n "polyExtrudeFace7";
	rename -uid "5495732A-4F1B-A58F-308D-5CA22EA333C3";
	setAttr ".ics" -type "componentList" 3 "f[1]" "f[7]" "f[14:15]";
	setAttr ".ix" -type "matrix" 3.0596566624916783 0 0 0 0 1.3081675804692672 0 0 0 0 3.0596566624916783 0
		 0 0.65000000000000002 0 1;
	setAttr ".ws" yes;
	setAttr ".pvt" -type "float3" 0 1.3271513 0 ;
	setAttr ".rs" 42588;
	setAttr ".c[0]"  0 1 1;
	setAttr ".cbn" -type "double3" -0.85526852803947617 1.3271512823028067 -0.85526852803947617 ;
	setAttr ".cbx" -type "double3" 0.85526852803947617 1.3271512823028067 0.85526852803947617 ;
	setAttr ".raf" no;
createNode polyTweak -n "polyTweak7";
	rename -uid "C5A83A29-40BE-B32B-1B92-6A8486699B87";
	setAttr ".uopa" yes;
	setAttr -s 8 ".tk";
	setAttr ".tk[73]" -type "float3" 0.064973429 0 -0.064973429 ;
	setAttr ".tk[74]" -type "float3" 0 0 -0.064973429 ;
	setAttr ".tk[76]" -type "float3" 0.064973429 0 0 ;
	setAttr ".tk[77]" -type "float3" -0.064973429 0 0 ;
	setAttr ".tk[78]" -type "float3" -0.064973429 0 -0.064973429 ;
	setAttr ".tk[79]" -type "float3" 0 0 0.064973429 ;
	setAttr ".tk[80]" -type "float3" -0.064973429 0 0.064973429 ;
	setAttr ".tk[81]" -type "float3" 0.064973429 0 0.064973429 ;
createNode script -n "uiConfigurationScriptNode";
	rename -uid "B83C21B8-4E5C-5576-A8F9-D49437454F31";
	setAttr ".b" -type "string" (
		"// Maya Mel UI Configuration File.\n//\n//  This script is machine generated.  Edit at your own risk.\n//\n//\n\nglobal string $gMainPane;\nif (`paneLayout -exists $gMainPane`) {\n\n\tglobal int $gUseScenePanelConfig;\n\tint    $useSceneConfig = $gUseScenePanelConfig;\n\tint    $nodeEditorPanelVisible = stringArrayContains(\"nodeEditorPanel1\", `getPanel -vis`);\n\tint    $nodeEditorWorkspaceControlOpen = (`workspaceControl -exists nodeEditorPanel1Window` && `workspaceControl -q -visible nodeEditorPanel1Window`);\n\tint    $menusOkayInPanels = `optionVar -q allowMenusInPanels`;\n\tint    $nVisPanes = `paneLayout -q -nvp $gMainPane`;\n\tint    $nPanes = 0;\n\tstring $editorName;\n\tstring $panelName;\n\tstring $itemFilterName;\n\tstring $panelConfig;\n\n\t//\n\t//  get current state of the UI\n\t//\n\tsceneUIReplacement -update $gMainPane;\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Top View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Top View\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|top\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n"
		+ "            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n"
		+ "            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n"
		+ "            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Side View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Side View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|side\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n"
		+ "            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n"
		+ "            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n"
		+ "            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Front View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tmodelPanel -edit -l (localizedPanelLabel(\"Front View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|front\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n"
		+ "            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n"
		+ "            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n"
		+ "            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 1\n            -height 1\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"modelPanel\" (localizedPanelLabel(\"Persp View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n"
		+ "\t\tmodelPanel -edit -l (localizedPanelLabel(\"Persp View\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        modelEditor -e \n            -camera \"|persp\" \n            -useInteractiveMode 0\n            -displayLights \"default\" \n            -displayAppearance \"smoothShaded\" \n            -activeOnly 0\n            -ignorePanZoom 0\n            -wireframeOnShaded 0\n            -headsUpDisplay 1\n            -holdOuts 1\n            -selectionHiliteDisplay 1\n            -useDefaultMaterial 0\n            -bufferMode \"double\" \n            -twoSidedLighting 0\n            -backfaceCulling 0\n            -xray 0\n            -jointXray 0\n            -activeComponentsXray 0\n            -displayTextures 0\n            -smoothWireframe 0\n            -lineWidth 1\n            -textureAnisotropic 0\n            -textureHilight 1\n            -textureSampling 2\n            -textureDisplay \"modulate\" \n            -textureMaxSize 32768\n            -fogging 0\n            -fogSource \"fragment\" \n            -fogMode \"linear\" \n"
		+ "            -fogStart 0\n            -fogEnd 100\n            -fogDensity 0.1\n            -fogColor 0.5 0.5 0.5 1 \n            -depthOfFieldPreview 1\n            -maxConstantTransparency 1\n            -rendererName \"vp2Renderer\" \n            -objectFilterShowInHUD 1\n            -isFiltered 0\n            -colorResolution 256 256 \n            -bumpResolution 512 512 \n            -textureCompression 0\n            -transparencyAlgorithm \"frontAndBackCull\" \n            -transpInShadows 0\n            -cullingOverride \"none\" \n            -lowQualityLighting 0\n            -maximumNumHardwareLights 1\n            -occlusionCulling 0\n            -shadingModel 0\n            -useBaseRenderer 0\n            -useReducedRenderer 0\n            -smallObjectCulling 0\n            -smallObjectThreshold -1 \n            -interactiveDisableShadows 0\n            -interactiveBackFaceCull 0\n            -sortTransparent 1\n            -controllers 1\n            -nurbsCurves 1\n            -nurbsSurfaces 1\n            -polymeshes 1\n            -subdivSurfaces 1\n"
		+ "            -planes 1\n            -lights 1\n            -cameras 1\n            -controlVertices 1\n            -hulls 1\n            -grid 1\n            -imagePlane 1\n            -joints 1\n            -ikHandles 1\n            -deformers 1\n            -dynamics 1\n            -particleInstancers 1\n            -fluids 1\n            -hairSystems 1\n            -follicles 1\n            -nCloths 1\n            -nParticles 1\n            -nRigids 1\n            -dynamicConstraints 1\n            -locators 1\n            -manipulators 1\n            -pluginShapes 1\n            -dimensions 1\n            -handles 1\n            -pivots 1\n            -textures 1\n            -strokes 1\n            -motionTrails 1\n            -clipGhosts 1\n            -bluePencil 1\n            -greasePencils 0\n            -excludeObjectPreset \"All\" \n            -shadows 0\n            -captureSequenceNumber -1\n            -width 764\n            -height 804\n            -sceneRenderFilter 0\n            $editorName;\n        modelEditor -e -viewSelected 0 $editorName;\n"
		+ "        modelEditor -e \n            -pluginObjects \"gpuCacheDisplayFilter\" 1 \n            -pluginObjects \"mayaUsdProxyShapeBaseDisplayFilter\" 1 \n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"ToggledOutliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"ToggledOutliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n            -showReferenceNodes 1\n            -showReferenceMembers 1\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n"
		+ "            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n            -alwaysToggleSelect 0\n            -directSelect 0\n            -isSet 0\n            -isSetMember 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n"
		+ "            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 1\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            -renderFilterIndex 0\n            -selectionOrder \"chronological\" \n            -expandAttribute 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"outlinerPanel\" (localizedPanelLabel(\"Outliner\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\toutlinerPanel -edit -l (localizedPanelLabel(\"Outliner\")) -mbv $menusOkayInPanels  $panelName;\n\t\t$editorName = $panelName;\n        outlinerEditor -e \n            -showShapes 0\n            -showAssignedMaterials 0\n            -showTimeEditor 1\n"
		+ "            -showReferenceNodes 0\n            -showReferenceMembers 0\n            -showAttributes 0\n            -showConnected 0\n            -showAnimCurvesOnly 0\n            -showMuteInfo 0\n            -organizeByLayer 1\n            -organizeByClip 1\n            -showAnimLayerWeight 1\n            -autoExpandLayers 1\n            -autoExpand 0\n            -showDagOnly 1\n            -showAssets 1\n            -showContainedOnly 1\n            -showPublishedAsConnected 0\n            -showParentContainers 0\n            -showContainerContents 1\n            -ignoreDagHierarchy 0\n            -expandConnections 0\n            -showUpstreamCurves 1\n            -showUnitlessCurves 1\n            -showCompounds 1\n            -showLeafs 1\n            -showNumericAttrsOnly 0\n            -highlightActive 1\n            -autoSelectNewObjects 0\n            -doNotSelectNewObjects 0\n            -dropIsParent 1\n            -transmitFilters 0\n            -setFilter \"defaultSetFilter\" \n            -showSetMembers 1\n            -allowMultiSelection 1\n"
		+ "            -alwaysToggleSelect 0\n            -directSelect 0\n            -showUfeItems 1\n            -displayMode \"DAG\" \n            -expandObjects 0\n            -setsIgnoreFilters 1\n            -containersIgnoreFilters 0\n            -editAttrName 0\n            -showAttrValues 0\n            -highlightSecondary 0\n            -showUVAttrsOnly 0\n            -showTextureNodesOnly 0\n            -attrAlphaOrder \"default\" \n            -animLayerFilterOptions \"allAffecting\" \n            -sortOrder \"none\" \n            -longNames 0\n            -niceNames 1\n            -showNamespace 1\n            -showPinIcons 0\n            -mapMotionTrails 0\n            -ignoreHiddenAttribute 0\n            -ignoreOutlinerColor 0\n            -renderFilterVisible 0\n            $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"graphEditor\" (localizedPanelLabel(\"Graph Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Graph Editor\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 1\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 1\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n"
		+ "                -highlightActive 0\n                -autoSelectNewObjects 1\n                -doNotSelectNewObjects 0\n                -dropIsParent 1\n                -transmitFilters 1\n                -setFilter \"0\" \n                -showSetMembers 0\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 1\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n"
		+ "                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"GraphEd\");\n            animCurveEditor -e \n                -displayValues 0\n                -snapTime \"integer\" \n                -snapValue \"none\" \n                -showPlayRangeShades \"on\" \n                -lockPlayRangeShades \"off\" \n                -smoothness \"fine\" \n                -resultSamples 1\n                -resultScreenSamples 0\n                -resultUpdate \"delayed\" \n                -showUpstreamCurves 1\n                -showRowButtons 1\n                -tangentScale 1\n                -tangentLineThickness 1\n                -keyMinScale 1\n                -stackedCurvesMin -1\n                -stackedCurvesMax 1\n                -stackedCurvesSpace 0.2\n                -preSelectionHighlight 0\n                -limitToSelectedCurves 0\n                -constrainDrag 0\n                -valueLinesToggle 0\n                -outliner \"graphEditor1OutlineEd\" \n                -highlightAffectedCurves 0\n"
		+ "                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dopeSheetPanel\" (localizedPanelLabel(\"Dope Sheet\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dope Sheet\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"OutlineEd\");\n            outlinerEditor -e \n                -showShapes 1\n                -showAssignedMaterials 0\n                -showTimeEditor 1\n                -showReferenceNodes 0\n                -showReferenceMembers 0\n                -showAttributes 1\n                -showConnected 1\n                -showAnimCurvesOnly 1\n                -showMuteInfo 0\n                -organizeByLayer 1\n                -organizeByClip 1\n                -showAnimLayerWeight 1\n                -autoExpandLayers 1\n                -autoExpand 0\n                -showDagOnly 0\n                -showAssets 1\n                -showContainedOnly 0\n"
		+ "                -showPublishedAsConnected 0\n                -showParentContainers 0\n                -showContainerContents 0\n                -ignoreDagHierarchy 0\n                -expandConnections 1\n                -showUpstreamCurves 1\n                -showUnitlessCurves 0\n                -showCompounds 0\n                -showLeafs 1\n                -showNumericAttrsOnly 1\n                -highlightActive 0\n                -autoSelectNewObjects 0\n                -doNotSelectNewObjects 1\n                -dropIsParent 1\n                -transmitFilters 0\n                -setFilter \"0\" \n                -showSetMembers 1\n                -allowMultiSelection 1\n                -alwaysToggleSelect 0\n                -directSelect 0\n                -showUfeItems 1\n                -displayMode \"DAG\" \n                -expandObjects 0\n                -setsIgnoreFilters 1\n                -containersIgnoreFilters 0\n                -editAttrName 0\n                -showAttrValues 0\n                -highlightSecondary 0\n                -showUVAttrsOnly 0\n"
		+ "                -showTextureNodesOnly 0\n                -attrAlphaOrder \"default\" \n                -animLayerFilterOptions \"allAffecting\" \n                -sortOrder \"none\" \n                -longNames 0\n                -niceNames 1\n                -showNamespace 1\n                -showPinIcons 0\n                -mapMotionTrails 1\n                -ignoreHiddenAttribute 0\n                -ignoreOutlinerColor 0\n                -renderFilterVisible 0\n                $editorName;\n\n\t\t\t$editorName = ($panelName+\"DopeSheetEd\");\n            dopeSheetEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -outliner \"dopeSheetPanel1OutlineEd\" \n                -hierarchyBelow 0\n                -selectionWindow 0 0 0 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"timeEditorPanel\" (localizedPanelLabel(\"Time Editor\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Time Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"clipEditorPanel\" (localizedPanelLabel(\"Trax Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Trax Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = clipEditorNameFromPanel($panelName);\n            clipEditor -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -manageSequencer 0 \n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"sequenceEditorPanel\" (localizedPanelLabel(\"Sequencer\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Sequencer\")) -mbv $menusOkayInPanels  $panelName;\n"
		+ "\n\t\t\t$editorName = sequenceEditorNameFromPanel($panelName);\n            cameraSequencer -e \n                -displayValues 0\n                -snapTime \"none\" \n                -snapValue \"none\" \n                -initialized 0\n                -showThumbnail 1\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperGraphPanel\" (localizedPanelLabel(\"Hypergraph Hierarchy\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypergraph Hierarchy\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"HyperGraphEd\");\n            hyperGraph -e \n                -graphLayoutStyle \"hierarchicalLayout\" \n                -orientation \"horiz\" \n                -mergeConnections 0\n                -zoom 1\n                -animateTransition 0\n                -showRelationships 1\n                -showShapes 0\n                -showDeformers 0\n                -showExpressions 0\n"
		+ "                -showConstraints 0\n                -showConnectionFromSelected 0\n                -showConnectionToSelected 0\n                -showConstraintLabels 0\n                -showUnderworld 0\n                -showInvisible 0\n                -showNamespace 1\n                -transitionFrames 1\n                -opaqueContainers 0\n                -freeform 0\n                -imagePosition 0 0 \n                -imageScale 1\n                -imageEnabled 0\n                -graphType \"DAG\" \n                -heatMapDisplay 0\n                -updateSelection 1\n                -updateNodeAdded 1\n                -useDrawOverrideColor 0\n                -limitGraphTraversal -1\n                -range 0 0 \n                -iconSize \"smallIcons\" \n                -showCachedConnections 0\n                $editorName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"hyperShadePanel\" (localizedPanelLabel(\"Hypershade\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Hypershade\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"visorPanel\" (localizedPanelLabel(\"Visor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Visor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"nodeEditorPanel\" (localizedPanelLabel(\"Node Editor\")) `;\n\tif ($nodeEditorPanelVisible || $nodeEditorWorkspaceControlOpen) {\n\t\tif (\"\" == $panelName) {\n\t\t\tif ($useSceneConfig) {\n\t\t\t\t$panelName = `scriptedPanel -unParent  -type \"nodeEditorPanel\" -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels `;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n"
		+ "                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n"
		+ "                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\t}\n\t\t} else {\n\t\t\t$label = `panel -q -label $panelName`;\n\t\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Node Editor\")) -mbv $menusOkayInPanels  $panelName;\n\n\t\t\t$editorName = ($panelName+\"NodeEditorEd\");\n            nodeEditor -e \n                -allAttributes 0\n                -allNodes 0\n                -autoSizeNodes 1\n                -consistentNameSize 1\n                -createNodeCommand \"nodeEdCreateNodeCommand\" \n                -connectNodeOnCreation 0\n                -connectOnDrop 0\n                -copyConnectionsOnPaste 0\n                -connectionStyle \"bezier\" \n                -defaultPinnedState 0\n                -additiveGraphingMode 0\n                -connectedGraphingMode 1\n                -settingsChangedCallback \"nodeEdSyncControls\" \n                -traversalDepthLimit -1\n                -keyPressCommand \"nodeEdKeyPressCommand\" \n                -nodeTitleMode \"name\" \n                -gridSnap 0\n"
		+ "                -gridVisibility 1\n                -crosshairOnEdgeDragging 0\n                -popupMenuScript \"nodeEdBuildPanelMenus\" \n                -showNamespace 1\n                -showShapes 1\n                -showSGShapes 0\n                -showTransforms 1\n                -useAssets 1\n                -syncedSelection 1\n                -extendToShapes 1\n                -showUnitConversions 0\n                -editorMode \"default\" \n                -hasWatchpoint 0\n                $editorName;\n\t\t\tif (!$useSceneConfig) {\n\t\t\t\tpanel -e -l $label $panelName;\n\t\t\t}\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"createNodePanel\" (localizedPanelLabel(\"Create Node\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Create Node\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"polyTexturePlacementPanel\" (localizedPanelLabel(\"UV Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"UV Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"renderWindowPanel\" (localizedPanelLabel(\"Render View\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Render View\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"shapePanel\" (localizedPanelLabel(\"Shape Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tshapePanel -edit -l (localizedPanelLabel(\"Shape Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextPanel \"posePanel\" (localizedPanelLabel(\"Pose Editor\")) `;\n\tif (\"\" != $panelName) {\n"
		+ "\t\t$label = `panel -q -label $panelName`;\n\t\tposePanel -edit -l (localizedPanelLabel(\"Pose Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynRelEdPanel\" (localizedPanelLabel(\"Dynamic Relationships\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Dynamic Relationships\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"relationshipPanel\" (localizedPanelLabel(\"Relationship Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Relationship Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"referenceEditorPanel\" (localizedPanelLabel(\"Reference Editor\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Reference Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"dynPaintScriptedPanelType\" (localizedPanelLabel(\"Paint Effects\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Paint Effects\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"scriptEditorPanel\" (localizedPanelLabel(\"Script Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Script Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"profilerPanel\" (localizedPanelLabel(\"Profiler Tool\")) `;\n"
		+ "\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Profiler Tool\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"motionMakerEditorPanel\" (localizedPanelLabel(\"MotionMaker Editor\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"MotionMaker Editor\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\t$panelName = `sceneUIReplacement -getNextScriptedPanel \"contentBrowserPanel\" (localizedPanelLabel(\"Content Browser\")) `;\n\tif (\"\" != $panelName) {\n\t\t$label = `panel -q -label $panelName`;\n\t\tscriptedPanel -edit -l (localizedPanelLabel(\"Content Browser\")) -mbv $menusOkayInPanels  $panelName;\n\t\tif (!$useSceneConfig) {\n\t\t\tpanel -e -l $label $panelName;\n\t\t}\n\t}\n\n\n\tif ($useSceneConfig) {\n        string $configName = `getPanel -cwl (localizedPanelLabel(\"Current Layout\"))`;\n"
		+ "        if (\"\" != $configName) {\n\t\t\tpanelConfiguration -edit -label (localizedPanelLabel(\"Current Layout\")) \n\t\t\t\t-userCreated false\n\t\t\t\t-defaultImage \"\"\n\t\t\t\t-image \"\"\n\t\t\t\t-sc false\n\t\t\t\t-configString \"global string $gMainPane; paneLayout -e -cn \\\"single\\\" -ps 1 100 100 $gMainPane;\"\n\t\t\t\t-removeAllPanels\n\t\t\t\t-ap false\n\t\t\t\t\t(localizedPanelLabel(\"Persp View\")) \n\t\t\t\t\t\"modelPanel\"\n"
		+ "\t\t\t\t\t\"$panelName = `modelPanel -unParent -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels `;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -excludeObjectPreset \\\"All\\\" \\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 764\\n    -height 804\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"gpuCacheDisplayFilter\\\" 1 \\n    -pluginObjects \\\"mayaUsdProxyShapeBaseDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t\t\"modelPanel -edit -l (localizedPanelLabel(\\\"Persp View\\\")) -mbv $menusOkayInPanels  $panelName;\\n$editorName = $panelName;\\nmodelEditor -e \\n    -cam `findStartUpCamera persp` \\n    -useInteractiveMode 0\\n    -displayLights \\\"default\\\" \\n    -displayAppearance \\\"smoothShaded\\\" \\n    -activeOnly 0\\n    -ignorePanZoom 0\\n    -wireframeOnShaded 0\\n    -headsUpDisplay 1\\n    -holdOuts 1\\n    -selectionHiliteDisplay 1\\n    -useDefaultMaterial 0\\n    -bufferMode \\\"double\\\" \\n    -twoSidedLighting 0\\n    -backfaceCulling 0\\n    -xray 0\\n    -jointXray 0\\n    -activeComponentsXray 0\\n    -displayTextures 0\\n    -smoothWireframe 0\\n    -lineWidth 1\\n    -textureAnisotropic 0\\n    -textureHilight 1\\n    -textureSampling 2\\n    -textureDisplay \\\"modulate\\\" \\n    -textureMaxSize 32768\\n    -fogging 0\\n    -fogSource \\\"fragment\\\" \\n    -fogMode \\\"linear\\\" \\n    -fogStart 0\\n    -fogEnd 100\\n    -fogDensity 0.1\\n    -fogColor 0.5 0.5 0.5 1 \\n    -depthOfFieldPreview 1\\n    -maxConstantTransparency 1\\n    -rendererName \\\"vp2Renderer\\\" \\n    -objectFilterShowInHUD 1\\n    -isFiltered 0\\n    -colorResolution 256 256 \\n    -bumpResolution 512 512 \\n    -textureCompression 0\\n    -transparencyAlgorithm \\\"frontAndBackCull\\\" \\n    -transpInShadows 0\\n    -cullingOverride \\\"none\\\" \\n    -lowQualityLighting 0\\n    -maximumNumHardwareLights 1\\n    -occlusionCulling 0\\n    -shadingModel 0\\n    -useBaseRenderer 0\\n    -useReducedRenderer 0\\n    -smallObjectCulling 0\\n    -smallObjectThreshold -1 \\n    -interactiveDisableShadows 0\\n    -interactiveBackFaceCull 0\\n    -sortTransparent 1\\n    -controllers 1\\n    -nurbsCurves 1\\n    -nurbsSurfaces 1\\n    -polymeshes 1\\n    -subdivSurfaces 1\\n    -planes 1\\n    -lights 1\\n    -cameras 1\\n    -controlVertices 1\\n    -hulls 1\\n    -grid 1\\n    -imagePlane 1\\n    -joints 1\\n    -ikHandles 1\\n    -deformers 1\\n    -dynamics 1\\n    -particleInstancers 1\\n    -fluids 1\\n    -hairSystems 1\\n    -follicles 1\\n    -nCloths 1\\n    -nParticles 1\\n    -nRigids 1\\n    -dynamicConstraints 1\\n    -locators 1\\n    -manipulators 1\\n    -pluginShapes 1\\n    -dimensions 1\\n    -handles 1\\n    -pivots 1\\n    -textures 1\\n    -strokes 1\\n    -motionTrails 1\\n    -clipGhosts 1\\n    -bluePencil 1\\n    -greasePencils 0\\n    -excludeObjectPreset \\\"All\\\" \\n    -shadows 0\\n    -captureSequenceNumber -1\\n    -width 764\\n    -height 804\\n    -sceneRenderFilter 0\\n    $editorName;\\nmodelEditor -e -viewSelected 0 $editorName;\\nmodelEditor -e \\n    -pluginObjects \\\"gpuCacheDisplayFilter\\\" 1 \\n    -pluginObjects \\\"mayaUsdProxyShapeBaseDisplayFilter\\\" 1 \\n    $editorName\"\n"
		+ "\t\t\t\t$configName;\n\n            setNamedPanelLayout (localizedPanelLabel(\"Current Layout\"));\n        }\n\n        panelHistory -e -clear mainPanelHistory;\n        sceneUIReplacement -clear;\n\t}\n\n\ngrid -spacing 5 -size 12 -divisions 5 -displayAxes yes -displayGridLines yes -displayDivisionLines yes -displayPerspectiveLabels no -displayOrthographicLabels no -displayAxesBold yes -perspectiveLabelPosition axis -orthographicLabelPosition edge;\nviewManip -drawCompass 0 -compassAngle 0 -frontParameters \"\" -homeParameters \"\" -selectionLockParameters \"\";\n}\n");
	setAttr ".st" 3;
createNode script -n "sceneConfigurationScriptNode";
	rename -uid "0EACE723-45A5-FDA8-B73D-0DBA5EA2BD08";
	setAttr ".b" -type "string" "playbackOptions -min 1 -max 120 -ast 1 -aet 200 ";
	setAttr ".st" 6;
createNode polyPlanarProj -n "polyPlanarProj1";
	rename -uid "B294573B-4BC6-1457-BA56-1D89C9E23605";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "f[0:87]";
	setAttr ".ix" -type "matrix" 3.0596566624916783 0 0 0 0 1.3081675804692672 0 0 0 0 3.0596566624916783 0
		 0 0.65000000000000002 0 1;
	setAttr ".ws" yes;
	setAttr ".pc" -type "double3" -0.0048789456486701965 0.39349347352981567 -0.030804440379142761 ;
	setAttr ".ro" -type "double3" -41.138352973470916 9.0000001401490035 2.8674982611187378e-07 ;
	setAttr ".ps" -type "double2" 3.5006229711921213 2.9520608484493844 ;
	setAttr ".per" yes;
	setAttr ".cam" -type "matrix" 1.920505166053772 -0.18916112184524536 -0.11781677603721619 -0.11781442165374756
		 -4.4737193235926096e-17 1.3842645883560181 -0.65789270401000977 -0.6578795313835144
		 -0.30417811870574951 -1.1943163871765137 -0.74386584758758545 -0.74385100603103638
		 1.0562892520295936e-13 -0.91151624917984009 6.2169156074523926 6.4167895317077637;
	setAttr ".prgt" 760;
	setAttr ".ptop" 804;
createNode polyTweak -n "polyTweak8";
	rename -uid "D2D15C4B-4C29-8E3F-5626-6E94B96D666F";
	setAttr ".uopa" yes;
	setAttr -s 9 ".tk[81:89]" -type "float3"  0.0048637139 -0.33716235 -0.0048637139
		 0 -0.33716235 -0.0048637139 0 -0.33716235 0 0.0048637139 -0.33716235 0 -0.0048637139
		 -0.33716235 0 -0.0048637139 -0.33716235 -0.0048637139 0 -0.33716235 0.0048637139
		 -0.0048637139 -0.33716235 0.0048637139 0.0048637139 -0.33716235 0.0048637139;
createNode deleteComponent -n "deleteComponent1";
	rename -uid "3A1C9EBE-491B-E251-CF19-868EE0B1A8BB";
	setAttr ".dc" -type "componentList" 3 "f[3]" "f[9]" "f[11:12]";
createNode polyMapCut -n "polyMapCut1";
	rename -uid "00E3E5A5-4019-93E3-00B1-32ADB2745B2A";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "e[48:55]";
createNode polyMapCut -n "polyMapCut2";
	rename -uid "65BD6DA4-4253-5602-5346-259D70017A2D";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 5 "e[74]" "e[76]" "e[79:80]" "e[83:84]" "e[86:87]";
createNode polyMapCut -n "polyMapCut3";
	rename -uid "66C6BB18-4016-55CA-2DA1-36A78773B444";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 5 "e[106]" "e[108]" "e[111:112]" "e[115:116]" "e[118:119]";
createNode polyMapCut -n "polyMapCut4";
	rename -uid "8890B959-4813-D9B4-BF56-8286FA0EA57E";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 5 "e[138]" "e[140]" "e[143:144]" "e[147:148]" "e[150:151]";
createNode polyMapCut -n "polyMapCut5";
	rename -uid "48A7E3CE-46FD-41F9-89ED-70AB7A48715B";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 5 "e[154]" "e[158]" "e[162:163]" "e[167:168]" "e[170:171]";
createNode polyMapCut -n "polyMapCut6";
	rename -uid "871F79FC-45BC-B328-0354-99A31396A56A";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 10 "e[4]" "e[24]" "e[42]" "e[56]" "e[72]" "e[88]" "e[104]" "e[120]" "e[136]" "e[152]";
createNode polyTweakUV -n "polyTweakUV1";
	rename -uid "73405E0E-4176-E02A-9531-ECB9F5B9622F";
	setAttr ".uopa" yes;
	setAttr -s 144 ".uvtk[0:143]" -type "float2" 1.39081156 0.86701727 -0.62158346
		 -0.21065317 -0.65910482 -0.22338036 -0.42372134 -0.4474878 0.094100237 -0.052593052
		 0.19379807 -0.26772994 2.9563904e-05 -0.01070416 0.038079321 -0.023378313 0.66003144
		 0.0069693327 0.11186433 -0.12623125 0.15480798 -0.11581439 0.69229007 0.016787946
		 1.020102382 0.39667451 -0.86661893 0.017184708 -0.63054216 -0.16860089 -0.68816125
		 -0.18224309 -0.92868704 0.0052943528 0.99357808 0.38361353 -0.21229243 -0.11024231
		 -0.127101 -0.088255197 -0.45265996 -0.25794214 -0.39794469 -0.24694929 -0.16819772
		 0.022270143 -0.29496711 -0.099267423 -0.047733277 0.14437979 0.0054619908 0.058612525
		 0.97074986 0.36687589 -0.43610415 -0.4655956 0.17707723 -0.16213018 0.013319463 0.1762588
		 0.015508443 0.16038412 0.0042836666 0.095482469 0.073106587 -0.13975209 -0.50275862
		 -0.27212611 -0.019987881 0.046314299 -0.081529975 -0.050998539 -0.74126208 -0.19985968
		 -0.98651785 -0.011895031 -0.13426661 -0.039724067 0.04156962 -0.099470645 -0.69254178
		 -0.24115525 0.036646217 -0.10790914 0.16238952 -0.16596615 0.0046995133 0.045957327
		 -0.1245203 -0.053236365 -0.07986176 -0.058001518 -0.024554789 0.033554018 0.0013803244
		 0.079522908 0.015625209 0.1408394 -0.048483551 -0.33654651 0.086049005 -0.47403795
		 0.1645039 0.51756734 -0.20281929 -0.17066972 -0.10699481 -0.19481105 -0.049329638
		 -0.14213842 0.14667952 0.056371331 0.29157004 0.24152756 -0.05236423 -0.34065992
		 0.078958079 -0.47484472 0.15621942 0.50868088 -0.20065314 -0.17717177 -0.10647863
		 -0.19719115 -0.050501406 -0.14319712 0.14169019 0.053606033 0.28306043 0.23677105
		 0.0015246272 -0.08583644 0.10703102 -0.10562864 0.028132021 0.088988483 -0.12594563
		 -0.069259703 -0.079732239 -0.056665242 -0.02184695 0.011834085 0.026125252 0.074391246
		 0.067334831 0.1480965 0.00054401159 -0.091274828 0.10281266 -0.11005464 0.029629886
		 0.075864613 -0.12392551 -0.076283336 -0.081742942 -0.063487411 -0.0265311 0.0012050867
		 0.022957206 0.060455501 0.06660071 0.13178355 0.27592134 -0.332798 0.60776734 -0.51408523
		 0.00050026178 0.35534912 -0.067174613 -0.15032047 -0.15248561 -0.17045301 -0.23536021
		 -0.15533847 -0.096494168 -0.030943334 0.035237253 0.094047844 0.0064954758 0.11003071
		 0.63153458 -0.0058743358 -0.014273107 0.05825758 -0.077868938 -0.043490946 -0.13491148
		 -0.031242594 0.043467611 -0.093953744 0.035204079 0.060126215 0.0017494857 0.070119679
		 -0.0097745657 0.027730048 0.0084599853 0.099606574 -0.0065940022 0.053294301 -0.029861271
		 0.015424967 -0.061826587 -0.058108836 -0.084754586 -0.073636875 0.018141091 -0.1140385
		 0.10492329 -0.15621424 0.12924275 0.31951821 0.22680399 0.070878744 0.053281069 -0.078700542
		 -0.16022962 -0.24664056 -0.20935601 -0.26686829 -0.29161507 -0.22269829 -0.089378804
		 -0.36561057 0.062884003 -0.49639496 0.013817638 0.05830282 0.050510973 0.10250092
		 0.013446987 0.045274734 -0.028030455 -0.0045562387 -0.066241443 -0.058881223 -0.094883084
		 -0.079618543 -0.0077678561 -0.09060052 0.068588942 -0.10411227 -0.085767895 0.4053027
		 -0.0053912401 0.035583317 -0.022646189 0.044145525 -0.046206057 0.053279817 -0.045730472
		 0.0027464032 -0.04273808 -0.014825016 0.030502915 -0.034254462 0.50505352 -0.44611385
		 -0.010859922 0.048211098 -0.019451603 0.64822483 -0.1112522 0.69597262 0.010147944
		 0.067606837 0.037852272 0.61492056 0.0093743801 0.081603646 0.053308666 0.80877352
		 -0.0067475587 0.010531306 0.060297921 0.82509834 0.029254884 0.032828808 0.036670752
		 0.047523022 1.36224091 0.83561349 0.18169384 -0.1586104 1.37462378 0.85372138 -0.40753347
		 -0.43419191;
createNode polyLayoutUV -n "polyLayoutUV1";
	rename -uid "862B156C-42A4-E3E3-13CC-CBBC1582E512";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "f[0:83]";
	setAttr ".fr" no;
	setAttr ".l" 0;
	setAttr ".ps" 0.20000000298023224;
	setAttr ".sc" 0;
	setAttr ".dl" yes;
	setAttr ".rbf" 3;
	setAttr ".lm" 1;
createNode polyTweakUV -n "polyTweakUV2";
	rename -uid "5FFA2A68-4A7B-F07F-A7CD-FBA3A8043B73";
	setAttr ".uopa" yes;
	setAttr -s 144 ".uvtk[0:143]" -type "float2" 0.014768481 -0.5433768 0.016327083
		 0.55548674 0.056073189 0.55543035 0.056295872 0.71241087 0.4328334 -0.3680943 -0.25147396
		 0.42003512 0.31351417 -0.4874168 0.43283504 -0.48741519 0.054959953 -0.22947216 0.055182546
		 -0.072491646 0.015436411 -0.07243526 0.015213788 -0.22941583 0.014991105 -0.38639629
		 0.0161044 0.39850625 0.015881717 0.24152571 0.055627912 0.24146938 0.055850565 0.39844984
		 0.05473727 -0.38645262 -0.059173107 0.40507674 -0.15557569 0.40931368 0.055405229
		 0.084488839 0.015659094 0.084545225 0.13369855 0.40310645 0.037229538 0.40083981
		 0.23016763 0.40537316 0.092410326 -0.36929029 0.090508789 -0.3865034 0.092067391
		 0.71236014 0.00097259879 -0.045670658 0.072760925 -0.5894084 0.066568062 -0.5822053
		 -0.14777318 -0.5758248 0.090954125 -0.072542369 0.091176778 0.084438086 -0.36218759
		 -0.57903391 -0.38488239 -0.36579981 0.091399431 0.2414186 0.091622114 0.39839911
		 -0.41708767 -0.15379579 -0.20884863 -0.10244309 0.091844767 0.55537963 -0.20551142
		 -0.11490215 -0.0070962608 -0.061169613 0.079639539 -0.36748135 -0.40270764 -0.16340545
		 -0.37204736 -0.36414272 -0.35071996 -0.56608748 -0.14767742 -0.56288373 0.055292979
		 -0.56909025 -0.34871131 0.049077265 -0.22598311 0.10481253 -0.34958398 -0.61644626
		 -0.47066051 -0.022452831 -0.53420144 -0.14751773 -0.57427764 -0.28382084 -0.53447527
		 -0.41836548 -0.46992058 -0.54489523 -0.34722406 0.045664575 -0.22716592 0.10016468
		 -0.3479681 -0.61309171 -0.46772701 -0.025221005 -0.53078771 -0.14895158 -0.57023883
		 -0.28382179 -0.53100848 -0.41706467 -0.46698582 -0.54214191 0.11768067 -0.34313616
		 0.2697244 -0.29585412 0.34922901 -0.54277301 -0.034100056 -0.38656795 -0.0070091486
		 -0.54208064 0.012984097 -0.69866693 0.17080772 -0.69539118 0.32861418 -0.69929385
		 0.11985421 -0.35015449 0.26701429 -0.30436644 0.34196717 -0.54165637 -0.026248813
		 -0.39148802 0.00027900934 -0.54098117 0.019034386 -0.69164962 0.17082232 -0.68802059
		 0.32259187 -0.6922524 -0.2571041 0.3696757 -0.35470039 0.38058704 0.330865 0.36366934
		 -0.15950775 0.35876447 -0.061398089 0.35445249 0.036711574 0.35014045 0.13488886
		 0.35244733 0.23306614 0.35475409 -0.14782935 -0.58342791 0.090731502 -0.22952288
		 -0.36848596 -0.58614457 -0.39242297 -0.36677331 -0.42498559 -0.14851768 -0.21082261
		 -0.095122129 0.13164572 -0.15023375 0.099916041 -0.37036622 0.036530614 -0.36131459
		 0.015808463 -0.52315897 -0.14735743 -0.51942515 -0.31055856 -0.52074707 -0.32894525
		 -0.35857955 -0.35234621 -0.19705726 -0.19418639 -0.15695158 -0.037796408 -0.11468832
		 -0.32120591 -0.56208354 -0.42617172 -0.50226438 -0.47863597 -0.39815927 -0.51334673
		 -0.28288591 -0.47973254 -0.17119181 -0.42575014 -0.063559487 -0.32400036 -0.0044841766
		 -0.20401806 0.048176985 0.31330085 -0.53723568 0.29646811 -0.66170633 0.1708796 -0.65907848
		 0.045280755 -0.6612078 0.028897345 -0.53666383 0.0078101158 -0.4128305 0.12844676
		 -0.37785774 0.24789372 -0.34075755 0.32626483 0.41413325 0.43283671 -0.60673606 0.31351578
		 -0.60673773 0.19419491 -0.6067394 0.1941933 -0.48741847 0.19419163 -0.36809757 0.31351256
		 -0.36809593 -0.34737211 0.43075657 0.33241293 -0.41362852 0.42866385 0.37258452 0.422362
		 0.42289329 0.36559278 -0.38935903 -0.2040886 -0.61977434 0.37361336 -0.38542539 -0.22920783
		 -0.67130411 0.059608132 -0.20096675 -0.2281749 -0.67597997 0.10902996 -0.16403124
		 0.12344167 -0.15415059 0.090286195 -0.54348391 0.003870517 -0.03705382 0.054514587
		 -0.54343325 0.016549706 0.71246725;
createNode polyLayoutUV -n "polyLayoutUV2";
	rename -uid "2B8A6014-4370-1148-CF19-B48CF93BDBA3";
	setAttr ".uopa" yes;
	setAttr ".ics" -type "componentList" 1 "f[0:83]";
	setAttr ".l" 1;
	setAttr ".ps" 0.20000000298023224;
	setAttr ".dl" yes;
	setAttr ".rbf" 1;
	setAttr ".lm" 1;
createNode polyTweakUV -n "polyTweakUV3";
	rename -uid "8603F069-425A-40F7-1B48-92BF379641BD";
	setAttr ".uopa" yes;
	setAttr -s 144 ".uvtk[0:143]" -type "float2" -0.058653772 -0.89551091
		 0.7774958 -0.061729837 0.8076539 -0.091973595 0.92710376 0.027137976 -0.73789781
		 0.86894983 0.39583009 -0.0040802211 -0.86894804 0.86894804 -0.80342191 0.80342382
		 0.21040422 -0.68753147 0.32985413 -0.56841987 0.29969597 -0.53817624 0.18024611 -0.65728766
		 0.060796142 -0.77639937 0.65804589 -0.18084143 0.53859591 -0.29995301 0.56875396
		 -0.33019674 0.68820393 -0.21108514 0.090954185 -0.80664301 0.25509137 -0.12450401
		 0.32343036 -0.061919257 0.44930404 -0.44930831 0.41914594 -0.41906464 0.12278455
		 -0.25413498 0.18675238 -0.1870887 0.058816731 -0.32118115 -0.51424426 0.25753522
		 0.11809647 -0.83386236 0.95424604 -8.137316e-05 -0.29141325 0.13288423 -0.6218695
		 0.38625872 -0.61467761 0.38571635 -0.49617928 0.49736387 0.3569963 -0.59563935 0.4764463
		 -0.47652769 -0.38278991 0.61419892 -0.2561273 0.51190436 0.59589624 -0.35741609 0.71534622
		 -0.2383045 -0.12501901 0.41537628 -0.20924622 0.2760098 0.83479613 -0.11919291 -0.21772689
		 0.28090703 -0.29540223 0.14553702 -0.50641674 0.26342025 -0.13789839 0.41281515 -0.26212829
		 0.5041241 -0.38199586 0.60109162 -0.48928291 0.49036476 -0.60158342 0.38472858 0.26814097
		 0.1719715 0.38548958 0.12792031 -0.1700477 -0.26506948 0.14091879 0.20512454 0.016901016
		 0.16466953 -0.099077165 0.10139564 -0.16137475 -0.013246387 -0.20212668 -0.13889393
		 0.26687497 0.16874954 0.38165563 0.1256419 -0.16677934 -0.26392633 0.14102745 0.2013754
		 0.018202901 0.16148195 -0.096422136 0.098739177 -0.15824002 -0.014670491 -0.19838649
		 -0.13901323 -0.54204863 0.59767306 -0.5979988 0.4912191 -0.77233189 0.58063012 -0.48418254
		 0.7019304 -0.58170575 0.77051663 -0.67601174 0.84346688 -0.75855106 0.75742853 -0.84491521
		 0.67523301 -0.54695767 0.60026062 -0.60109752 0.49721265 -0.76785713 0.58391201 -0.49100345
		 0.70036495 -0.58501095 0.76603699 -0.67549521 0.83648789 -0.75462252 0.75348425 -0.83793825
		 0.6746887 0.36545688 0.033939332 0.43913859 0.092802517 -0.037880361 -0.36124054
		 0.29177511 -0.024923794 0.22222602 -0.088616855 0.15267688 -0.15230985 0.087576389
		 -0.22054324 0.022475958 -0.2887767 -0.50023085 0.50147581 0.23754638 -0.71475077
		 -0.38322586 0.62139767 -0.25260144 0.51647544 -0.11794525 0.41678274 -0.20425612
		 0.27313915 -0.41770405 0.11886656 -0.51885146 0.25408325 -0.47996229 0.28325334 -0.55572623
		 0.38126737 -0.46612328 0.46686149 -0.37921542 0.55518854 -0.28228158 0.47799718 -0.18300241
		 0.40384433 -0.24638194 0.29740193 -0.30765277 0.19075137 -0.11564153 -0.24798328
		 -0.14532763 -0.13962898 -0.11137122 -0.036676854 -0.058397353 0.061945289 0.037150085
		 0.1132866 0.1434198 0.14856416 0.24917036 0.1205035 0.362692 0.076236509 -0.75018638
		 0.596861 -0.80767268 0.67232698 -0.73919612 0.73799658 -0.67325467 0.80621248 -0.5979895
		 0.74844712 -0.52059168 0.69357342 -0.56634218 0.61046708 -0.61032122 0.52685988 -0.00048917532
		 -0.39238408 -0.86894614 0.73789787 -0.93447214 0.80342209 -0.99999815 0.86894625
		 -0.93447393 0.9344722 -0.86894971 0.99999821 -0.80342382 0.93447405 0.46822977 0.053758919
		 -0.69437867 0.52063888 -0.098236501 -0.43370444 -0.059795201 -0.46358722 -0.69913739
		 0.48995686 -0.076565683 -0.36292839 -0.70132011 0.48357245 -0.12696606 -0.38029456
		 -0.40626639 0.18477812 -0.12936145 -0.38404837 -0.41296977 0.13841566 -0.41540235
		 0.1253739 -0.0013534427 -0.9529739 -0.28834289 0.12670228 -0.028495669 -0.92575467
		 0.89694571 0.057381708;
select -ne :time1;
	setAttr ".o" 1;
	setAttr ".unw" 1;
select -ne :hardwareRenderingGlobals;
	setAttr ".otfna" -type "stringArray" 22 "NURBS Curves" "NURBS Surfaces" "Polygons" "Subdiv Surface" "Particles" "Particle Instance" "Fluids" "Strokes" "Image Planes" "UI" "Lights" "Cameras" "Locators" "Joints" "IK Handles" "Deformers" "Motion Trails" "Components" "Hair Systems" "Follicles" "Misc. UI" "Ornaments"  ;
	setAttr ".otfva" -type "Int32Array" 22 0 1 1 1 1 1
		 1 1 1 0 0 0 0 0 0 0 0 0
		 0 0 0 0 ;
	setAttr ".fprt" yes;
	setAttr ".rtfm" 1;
select -ne :renderPartition;
	setAttr -s 2 ".st";
select -ne :renderGlobalsList1;
select -ne :defaultShaderList1;
	setAttr -s 6 ".s";
select -ne :postProcessList1;
	setAttr -s 2 ".p";
select -ne :defaultRenderingList1;
select -ne :standardSurface1;
	setAttr ".bc" -type "float3" 0.40000001 0.40000001 0.40000001 ;
	setAttr ".sr" 0.5;
select -ne :openPBR_shader1;
	setAttr ".bc" -type "float3" 0.40000001 0.40000001 0.40000001 ;
	setAttr ".sr" 0.5;
select -ne :initialShadingGroup;
	setAttr ".ro" yes;
select -ne :initialParticleSE;
	setAttr ".ro" yes;
select -ne :defaultRenderGlobals;
	addAttr -ci true -h true -sn "dss" -ln "defaultSurfaceShader" -dt "string";
	setAttr ".ren" -type "string" "arnold";
	setAttr ".dss" -type "string" "openPBR_shader1";
select -ne :defaultResolution;
	setAttr ".pa" 1;
select -ne :defaultColorMgtGlobals;
	setAttr ".cfe" yes;
	setAttr ".cfp" -type "string" "<MAYA_RESOURCES>/OCIO-configs/Maya2022-default/config.ocio";
	setAttr ".vtn" -type "string" "ACES 1.0 SDR-video (sRGB)";
	setAttr ".vn" -type "string" "ACES 1.0 SDR-video";
	setAttr ".dn" -type "string" "sRGB";
	setAttr ".wsn" -type "string" "ACEScg";
	setAttr ".otn" -type "string" "ACES 1.0 SDR-video (sRGB)";
	setAttr ".potn" -type "string" "ACES 1.0 SDR-video (sRGB)";
select -ne :hardwareRenderGlobals;
	setAttr ".ctrs" 256;
	setAttr ".btrs" 512;
connectAttr "polyTweakUV3.out" "WasteBinShape.i";
connectAttr "polyTweakUV3.uvtk[0]" "WasteBinShape.uvst[0].uvtw";
relationship "link" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "link" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialShadingGroup.message" ":defaultLightSet.message";
relationship "shadowLink" ":lightLinker1" ":initialParticleSE.message" ":defaultLightSet.message";
connectAttr "layerManager.dli[0]" "defaultLayer.id";
connectAttr "renderLayerManager.rlmi[0]" "defaultRenderLayer.rlid";
connectAttr "polyCube1.out" "polySplit1.ip";
connectAttr "polySplit1.out" "polySplit2.ip";
connectAttr "polySplit2.out" "polySplit3.ip";
connectAttr "polySplit3.out" "polySplit4.ip";
connectAttr "polyTweak1.out" "polyExtrudeFace1.ip";
connectAttr "WasteBinShape.wm" "polyExtrudeFace1.mp";
connectAttr "polySplit4.out" "polyTweak1.ip";
connectAttr "polyTweak2.out" "polyExtrudeFace2.ip";
connectAttr "WasteBinShape.wm" "polyExtrudeFace2.mp";
connectAttr "polyExtrudeFace1.out" "polyTweak2.ip";
connectAttr "polyTweak3.out" "polyExtrudeFace3.ip";
connectAttr "WasteBinShape.wm" "polyExtrudeFace3.mp";
connectAttr "polyExtrudeFace2.out" "polyTweak3.ip";
connectAttr "polyTweak4.out" "polyExtrudeFace4.ip";
connectAttr "WasteBinShape.wm" "polyExtrudeFace4.mp";
connectAttr "polyExtrudeFace3.out" "polyTweak4.ip";
connectAttr "polyTweak5.out" "polyExtrudeFace5.ip";
connectAttr "WasteBinShape.wm" "polyExtrudeFace5.mp";
connectAttr "polyExtrudeFace4.out" "polyTweak5.ip";
connectAttr "polyTweak6.out" "polyExtrudeFace6.ip";
connectAttr "WasteBinShape.wm" "polyExtrudeFace6.mp";
connectAttr "polyExtrudeFace5.out" "polyTweak6.ip";
connectAttr "polyTweak7.out" "polyExtrudeFace7.ip";
connectAttr "WasteBinShape.wm" "polyExtrudeFace7.mp";
connectAttr "polyExtrudeFace6.out" "polyTweak7.ip";
connectAttr "polyTweak8.out" "polyPlanarProj1.ip";
connectAttr "WasteBinShape.wm" "polyPlanarProj1.mp";
connectAttr "polyExtrudeFace7.out" "polyTweak8.ip";
connectAttr "polyPlanarProj1.out" "deleteComponent1.ig";
connectAttr "deleteComponent1.og" "polyMapCut1.ip";
connectAttr "polyMapCut1.out" "polyMapCut2.ip";
connectAttr "polyMapCut2.out" "polyMapCut3.ip";
connectAttr "polyMapCut3.out" "polyMapCut4.ip";
connectAttr "polyMapCut4.out" "polyMapCut5.ip";
connectAttr "polyMapCut5.out" "polyMapCut6.ip";
connectAttr "polyMapCut6.out" "polyTweakUV1.ip";
connectAttr "polyTweakUV1.out" "polyLayoutUV1.ip";
connectAttr "polyLayoutUV1.out" "polyTweakUV2.ip";
connectAttr "polyTweakUV2.out" "polyLayoutUV2.ip";
connectAttr "polyLayoutUV2.out" "polyTweakUV3.ip";
connectAttr "defaultRenderLayer.msg" ":defaultRenderingList1.r" -na;
connectAttr "WasteBinShape.iog" ":initialShadingGroup.dsm" -na;
// End of TrashBin.ma
