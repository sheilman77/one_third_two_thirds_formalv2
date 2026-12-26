import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,1,3],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005030893027,[],[[186230591824400000,0,4,5],[329028484930700000,0,5,6],[12154932865430000,7,3,4],[11941431284590000,7,4,5],[113230991936300000,4,5,6],[130546289808300000,6,6],[7186990040000000,1,0],[7186990040000000,1,1],[7186990040000000,1,2],[7186990040000000,1,3],[7186990040000000,1,4],[7186990040000000,1,5],[7186990040000000,1,6]]⟩
def wire : List Int := (([7,3,-11897159733075,26,0,0,0,1310493791107,0,0,1,1,1,1689011528812,0,1,0,-378517737705,2,1,1,1309775092103,0,1,0,718699004,3,2,1,1892133041460,0,2,2,-1164715898714,1,-406243025296,5,2,1,1688292829808,0,1,1,1437398008,7,3,1,2193525198827] ++ ([0,2,5,-1515697107057,3,-904176472101,15,4,1,675202356910,0,1,7,6073291367668,23,4,1,1917352383329,0,1,7,1104691261992,31,5,1,399029541412,0,2,23,7591614209585,15,1380864077490,33,2,1,1667693876775,0,1,1,1904941222318,35,3,1,1870815389423,0,2,33,-609364537944] ++ [3,1926258874355,37,3,1,1666975177771,0,2,33,2156097012,5,1926258874355,39,4,1,2172207546790,0,3,37,-2020929476076,35,-1205568629468,7,1947576526392,47,5,1,653884704873,0,2,39,7591614209585,15,1968894178429,55,5,1,1896034731292,0,2,39,1380864077490,23,106588260185,63,6,1,377711889375])) ++ ([0,3,55,9109937051502,47,1657036892988,31,127905912222,67,3,1,1514421152085,0,1,3,4423420517432,71,4,1,1815813309452,0,2,67,-1205568629468,7,4801132406807,79,5,1,297490467535,0,2,71,7591614209585,15,5178844296182,87,5,1,1539640493954,0,2,71,1380864077490,23,5178844296182,95,6] ++ ([1,21317652037,0,3,87,9109937051502,79,1657036892988,31,5556556185557,99,4,1,1493103500048,0,2,67,1947576526392,35,1510847557500,103,5,1,1794495657415,0,3,99,-1506960786835,71,1968894178429,39,1888559446875,111,6,1,276172815498,0,3,103,9109937051502,79,1990211830466,47,2266271336250,119,6,1,1518322841917] ++ [0,3,103,1657036892988,87,127905912222,55,2266271336250,127,7,1,0,0,4,119,10628259893419,111,1933209708486,95,149223564259,63,2643983225625])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,67,71,79,87,95,99,103,111,119,127],26,127,-11897159733075,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1310493791107,0,8157870911194,[],[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend [⟨1,1689011528812,0,8711784873956,[(0, -378517737705)],[1,3,5,7,15,23,31,33,35,37,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] [⟨2,1309775092103,0,8157152212190,[(0, 718699004)],[2,3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,1892133041460,0,9321868110904,[(2, -1164715898714),(1, -406243025296)],[3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1688292829808,0,8710347475948,[(1, 1437398008)],[5,7,15,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2193525198827,0,10226044583005,[(5, -1515697107057),(3, -904176472101)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,675202356910,0,4152753215337,[(7, 6073291367668)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1917352383329,0,10363503347432,[(7, 1104691261992)],[23,31,55,63,87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,399029541412,0,2771889137847,[(23, 7591614209585),(15, 1380864077490)],[31,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1667693876775,0,9772321875257,[(1, 1904941222318)],[33,35,37,39,47,55,63,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,1870815389423,0,10585526624853,[(33, -609364537944),(3, 1926258874355)],[35,39,47,55,63,99,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1666975177771,0,9770165778245,[(33, 2156097012),(5, 1926258874355)],[37,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,2172207546790,0,11791095254321,[(37, -2020929476076),(35, -1205568629468),(7, 1947576526392)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,653884704873,0,4199481044736,[(39, 7591614209585),(15, 1968894178429)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1896034731292,0,11753920277127,[(39, 1380864077490),(23, 106588260185)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,377711889375,0,2643983225625,[(55, 9109937051502),(47, 1657036892988),(31, 127905912222)],[63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,1514421152085,0,8192306037364,[(3, 4423420517432)],[67,71,79,87,95,99,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,1815813309452,0,9397874666832,[(67, -1205568629468),(7, 4801132406807)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,297490467535,0,1806260457247,[(71, 7591614209585),(15, 5178844296182)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1539640493954,0,9259160615761,[(71, 1380864077490),(23, 5178844296182)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,21317652037,0,149223564259,[(87, 9109937051502),(79, 1657036892988),(31, 5556556185557)],[95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,1493103500048,0,9536185973153,[(67, 1947576526392),(35, 1510847557500)],[99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,1794495657415,0,11043146759988,[(99, -1506960786835),(71, 1968894178429),(39, 1888559446875)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,276172815498,0,1933209708486,[(103, 9109937051502),(79, 1990211830466),(47, 2266271336250)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,1518322841917,0,10628259893419,[(103, 1657036892988),(87, 127905912222),(55, 2266271336250)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 10628259893419),(111, 1933209708486),(95, 149223564259),(63, 2643983225625)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,67,71,79,87,95,99,103,111,119]⟩
def initial : Sparse.Cells := [(25, 124, 130421423043735),(24, 37, -296368756621551),(23, 37, -31179836316324),(22, 18, -166910827218400),(21, 5, -41339201135270),(20, 22, 7539758338538),(19, 8, -61831784476324),(18, 8, -15872233498821),(17, 5, -46245343985404),(16, 2, -16896236393997),(15, 28, -91658566358611),(14, 11, -123405040997137),(13, 11, -53226321868617),(12, 8, -96744424630696),(11, 2, -20716561349867),(10, 3, -32870660466557),(9, 1, -10370736248462),(8, 6, -34231352355579),(7, 3, -38027293766916),(6, 3, -23121493449888),(5, 3, -41341367552892),(4, 1, -12274240072772),(3, 2, -25743077428861),(2, 1, -11896441034071),(1, 1, -12275677470780),(0, 1, -11897159733075)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,10,[4,6,9]⟩,⟨23,2,[]⟩,⟨31,6,[1,3,5]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07625

namespace NOTTKernel.R07625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07625

namespace NOTTKernel.R07625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07625

namespace NOTTKernel.R07625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07625

namespace NOTTKernel.R07625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07625

namespace NOTTKernel.R07625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07625

namespace NOTTKernel.R07625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,1,3],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07625
