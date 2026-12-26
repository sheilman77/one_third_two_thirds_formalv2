import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046365695937,[],[[198142876127500000,4,4,5],[32846760289090000,7,5,6],[16481337264470000000,1,7],[1642338014455000000000,5,6,7],[1449219180907000,13,3,5,6],[57957119920000000,1,0],[57957119920000000,1,1],[57957119920000000,1,2],[57957119920000000,1,3],[57957119920000000,1,4],[57957119920000000,1,5],[57957119920000000,1,6]]⟩
def wire : List Int := (([8,7,-11801514844974,26,0,0,0,1688703710389,0,0,1,1,0,1682907998397,0,1,0,5795711992,2,1,0,1682907998397,0,1,0,5795711992,3,2,1,1677112286405,0,2,2,11591423984,1,11591423984,5,2,1,4280104541667,0,1,1,-5194393086540,7,3,1,4418556843496] ++ ([0,2,5,-415356905487,3,-8224333671273,11,3,1,222097393506,0,1,3,4365044678697,15,4,1,2963541950597,0,2,11,-10965778228364,7,5820059571596,21,3,1,2148632054580,0,1,5,6394417461261,23,4,1,2287084356409,0,2,21,-553809207316,7,8525889948348,31,5,1,832069463510,0,2] ++ [23,7275074464495,15,10657362435435,39,4,1,3598078803971,0,1,7,3281912158100,47,5,1,2143063911072,0,2,39,7275074464495,15,4102390197625,55,5,1,1466606316884,0,2,39,10657362435435,23,4102390197625,63,6,1,11591423985,0,3,55,8730089357394,47,12788834922522,31,4922868237150,69,3,1,4274308829674])) ++ ([0,1,5,17387135979,71,4,1,4412761131503,0,2,69,-553809207316,7,23182847972,79,5,1,2957746238604,0,2,71,7275074464495,15,28978559965,85,4,1,2142836342587,0,2,69,8525889948348,21,23182847972,87,5,1,2281288644416,0,3,85,-692261509145,71,10657362435435,23,28978559965,95,6] ++ ([1,826273751517,0,3,87,8730089357394,79,12788834922522,31,34774271958,103,5,1,3592283091978,0,2,71,4102390197625,39,28978559965,111,6,1,2137268199079,0,3,103,8730089357394,79,4922868237150,47,34774271958,119,6,1,1460810604891,0,3,103,12788834922522,87,4922868237150,55,34774271958,127,7,1,5795711992] ++ [0,4,119,10185104250293,111,14920307409609,95,5743346276675,63,40569983951,255,8,1,0,0,1,127,46365695936])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,255],26,255,-11801514844974,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1688703710389,0,9083819938781,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,1682907998397,0,9078024226789,[(0, 5795711992)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,255]⟩] [⟨2,1682907998397,0,9078024226789,[(0, 5795711992)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,1677112286405,0,9066432802805,[(2, 11591423984),(1, 11591423984)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4280104541667,0,18125486635477,[(1, -5194393086540)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4418556843496,0,20810768329880,[(5, -415356905487),(3, -8224333671273)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,222097393506,0,4701388124108,[(3, 4365044678697)],[11,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2963541950597,0,15667166352472,[(11, -10965778228364),(7, 5820059571596)],[15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2148632054580,0,11731069174216,[(5, 6394417461261)],[21,23,31,55,63,85,87,95,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2287084356409,0,12284878381532,[(21, -553809207316),(7, 8525889948348)],[23,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,832069463510,0,5009803917037,[(23, 7275074464495),(15, 10657362435435)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,3598078803971,0,19474387472716,[(7, 3281912158100)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,2143063911072,0,12875770602409,[(39, 7275074464495),(15, 4102390197625)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1466606316884,0,8817025037281,[(39, 10657362435435),(23, 4102390197625)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,11591423985,0,86935679887,[(55, 8730089357394),(47, 12788834922522),(31, 4922868237150)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,4274308829674,0,22353429769208,[(5, 17387135979)],[69,71,79,85,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4412761131503,0,25177163765440,[(69, -553809207316),(7, 23182847972)],[71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2957746238604,0,18578546895133,[(71, 7275074464495),(15, 28978559965)],[79,95,111,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,2142836342587,0,13827539820860,[(69, 8525889948348),(21, 23182847972)],[85,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2281288644416,0,14519801330005,[(85, -692261509145),(71, 10657362435435),(23, 28978559965)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,826273751517,0,5789711972611,[(87, 8730089357394),(79, 12788834922522),(31, 34774271958)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,3592283091978,0,23020304868751,[(71, 4102390197625),(39, 28978559965)],[103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2137268199079,0,14966673105545,[(103, 8730089357394),(79, 4922868237150),(47, 34774271958)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1460810604891,0,10231469946229,[(103, 12788834922522),(87, 4922868237150),(55, 34774271958)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,5795711992,0,46365695936,[(119, 10185104250293),(111, 14920307409609),(95, 5743346276675),(63, 40569983951)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(127, 46365695936)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(25, 100, 453367959369808),(24, 100, 448731389776208),(23, 24, -104686932881772),(22, 24, -204602442142094),(21, 7, -105959536573350),(20, 28, -52523907718296),(19, 10, -95532109720752),(18, 2, -19019347045484),(17, 9, -122366122662782),(16, 4, -74879377632494),(15, 1, -16972725083543),(14, 24, 46227417318998),(13, 7, -42189233320530),(12, 8, -81971416717734),(11, 3, -47576655411251),(10, 9, -37339051659022),(9, 4, -42994226006084),(8, 1, -10595694758261),(7, 5, -76731935688093),(6, 2, -14838166060602),(5, 3, -57422391885551),(4, 1, -16990112219522),(3, 2, -23568255417996),(2, 1, -11795719132982),(1, 1, -11795719132982),(0, 1, -11801514844974)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08457

namespace NOTTKernel.R08457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08457

namespace NOTTKernel.R08457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08457

namespace NOTTKernel.R08457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08457

namespace NOTTKernel.R08457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08457

namespace NOTTKernel.R08457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08457

namespace NOTTKernel.R08457
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08457
