import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,47,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034472402082,[],[[37864453631120000,7,6,7],[31620904671990000,7,7,8],[305146416968900000,6,8],[38302668980000000,1,0],[38302668980000000,1,1],[38302668980000000,1,2],[38302668980000000,1,3],[38302668980000000,1,4],[38302668980000000,1,5],[38302668980000000,1,6],[38302668980000000,1,7],[38302668980000000,1,8]]⟩
def wire : List Int := (([9,7,-29904119277106,26,0,0,0,3085936571769,0,0,1,1,0,3082106304871,0,1,0,3830266898,2,1,0,3082106304871,0,1,0,3830266898,3,2,1,3078276037973,0,2,2,7660533796,1,7660533796,5,2,1,4147999791377,0,1,1,-2131786973012,7,3,1,4144169524479] ++ ([0,2,5,11490800694,3,-3197680459518,15,4,1,4140339257581,0,1,7,15321067592,23,4,1,4140339257581,0,1,7,15321067592,31,5,1,4136508990683,0,2,23,19151334490,15,19151334490,47,5,1,5077629985685,0,1,15,-4686453640520,63,6,1,5073799718787,0,2,47,22981601388] ++ [31,-5623744368624,127,7,1,342403093776,0,1,63,33119776375077,175,6,1,4912217029078,0,1,47,992477739642,191,7,1,4908386762180,0,2,175,26811868286,63,1157890696249,255,8,1,176990137169,0,2,191,37851173000088,127,1323303652856,261,3,1,3971009654208,0,1,5,530970411507,263,4])) ++ ([1,3967179387310,0,2,261,15321067592,7,707960548676,271,5,1,3963349120412,0,2,263,19151334490,15,884950685845,279,5,1,3963349120412,0,2,263,19151334490,23,884950685845,287,6,1,3959518853514,0,3,279,22981601388,271,22981601388,31,1061940823014,303,6,1,4900639848516,0,2,271,-5623744368624] ++ ([47,1061940823014,319,7,1,4896809581618,0,3,303,26811868286,287,-6561035096728,63,1238930960183,383,8,1,165412956607,0,2,319,37851173000088,127,1415921097352,431,7,1,4735226891909,0,2,303,1157890696249,175,1238930960183,447,8,1,4731396625011,0,3,431,30642135184,319,1323303652856,191,1415921097352,511,9] ++ [1,0,0,3,447,42582569625099,383,1488716609463,255,1592911234521])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,261,263,271,279,287,303,319,383,431,447,511],26,511,-29904119277106,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3085936571769,0,27248952456526,[],[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,261,263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨1,3082106304871,0,27245122189628,[(0, 3830266898)],[1,3,5,7,15,23,31,47,63,127,175,191,255,261,263,271,279,287,303,319,383,431,447,511]⟩] [⟨2,3082106304871,0,27245122189628,[(0, 3830266898)],[2,3,7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,3078276037973,0,27237461655832,[(2, 7660533796),(1, 7660533796)],[3,7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4147999791377,0,30446632916044,[(1, -2131786973012)],[5,7,15,23,31,47,63,127,175,191,255,261,263,271,279,287,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4144169524479,0,30435142115350,[(5, 11490800694),(3, -3197680459518)],[7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4140339257581,0,30419821047758,[(7, 15321067592)],[15,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4140339257581,0,30419821047758,[(7, 15321067592)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4136508990683,0,30400669713268,[(23, 19151334490),(15, 19151334490)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,5077629985685,0,36047395683280,[(15, -4686453640520)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5073799718787,0,36024414081892,[(47, 22981601388),(31, -5623744368624)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,342403093776,0,2904637706815,[(63, 33119776375077)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨12,4912217029078,0,39470896102895,[(47, 992477739642)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4908386762180,0,39444084234609,[(175, 26811868286),(63, 1157890696249)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,176990137169,0,1592911234521,[(191, 37851173000088),(127, 1323303652856)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,3971009654208,0,32836308516293,[(5, 530970411507)],[261,263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,3967179387310,0,32820987448701,[(261, 15321067592),(7, 707960548676)],[263,271,279,287,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3963349120412,0,32801836114211,[(263, 19151334490),(15, 884950685845)],[271,287,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,3963349120412,0,32801836114211,[(263, 19151334490),(23, 884950685845)],[279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3959518853514,0,32778854512823,[(279, 22981601388),(271, 22981601388),(31, 1061940823014)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4900639848516,0,39366701477837,[(271, -5623744368624),(47, 1061940823014)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,4896809581618,0,39339889609551,[(303, 26811868286),(287, -6561035096728),(63, 1238930960183)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,165412956607,0,1488716609463,[(319, 37851173000088),(127, 1415921097352)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,4735226891909,0,42613211760283,[(303, 1157890696249),(175, 1238930960183)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,4731396625011,0,42582569625099,[(431, 30642135184),(319, 1323303652856),(191, 1415921097352)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 42582569625099),(383, 1488716609463),(255, 1592911234521)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,175,191,255,261,263,271,279,287,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(25, 133, 481794027609292),(24, 64, -2305888247953595),(23, 13, -465323344964295),(22, 48, -23810406437862),(21, 39, -1468743736816125),(20, 10, -371381877253090),(19, 20, -635475961075952),(18, 7, -222986888368594),(17, 7, -222986888368594),(16, 4, -127563105912479),(15, 1, -31501105571713),(14, 21, -18701307184752),(13, 12, -440819409560175),(12, 3, -109237167554244),(11, 9, -44005706501337),(10, 9, -342083693877030),(9, 3, -112214600773170),(8, 6, -196195571696280),(7, 3, -98155239851610),(6, 3, -98155239851610),(5, 3, -98201203054386),(4, 1, -32032075983220),(3, 2, -59785256952824),(2, 1, -29900289010208),(1, 1, -29900289010208),(0, 1, -29904119277106)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,5,[1,2]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10470

namespace NOTTKernel.R10470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10470

namespace NOTTKernel.R10470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10470

namespace NOTTKernel.R10470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10470

namespace NOTTKernel.R10470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10470

namespace NOTTKernel.R10470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10470

namespace NOTTKernel.R10470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,47,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10470
