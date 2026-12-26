import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,1,6],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002508724164,[],[[207312941060900000,0,0,1],[469629289329600000,0,1,2],[145305810881500000,0,2,3],[82449437473600000,0,3,4],[74393534167500000,0,4,5],[440917787740000000,1,4],[343083418260000,7,3,4],[1315259916570000000,1,5],[4181206940000000,1,0],[4181206940000000,1,1],[4181206940000000,1,2],[4181206940000000,1,3]]⟩
def wire : List Int := (([6,3,-4510707691128,25,0,0,0,177290253206,0,0,1,1,1,185399470873,0,1,0,-8109217667,2,1,1,176872132512,0,1,0,2073547531303,3,2,1,184981350179,0,2,2,-16218435334,1,836241388,4,1,1,176872132512,0,1,0,4696711013990,5,2,1,184981350179] ++ ([0,2,4,-16218435334,1,4697129134684,6,2,1,176454011818,0,2,4,2073965651997,2,836241388,7,3,1,184563229485,0,3,6,-24327653001,5,1254362082,3,1254362082,9,2,1,142145669993,0,1,1,1539565710575,11,3,1,141727549299,0,2,9,1254362082,3,1582819511455,13,3] ++ [1,141727549299,0,2,9,4697547255378,5,129761402640,15,4,1,141309428605,0,3,13,1672482776,11,1672482776,7,173015203520,17,2,1,175616033925,0,1,1,844061248632,19,3,1,175197913231,0,2,17,1254362082,3,853844685580,21,3,1,175197913231,0,2,17,4697547255378,5,853844685580])) ++ ([23,4,1,174779792537,0,3,21,1672482776,19,1672482776,7,863628122528,25,3,1,132362233045,0,2,17,1582819511455,9,29350310844,27,4,1,131944112351,0,3,25,1672482776,19,1626073312335,11,39133747792,29,4,1,131944112351,0,3,25,4697965376072,21,173015203520,13,39133747792,31,5] ++ ([1,131525991657,0,4,29,2090603470,27,2090603470,23,216269004400,15,48917184740,38,3,1,44928020161,0,1,6,1138513316646,39,4,1,53037237828,0,2,38,-32436870668,7,1270039308303,47,5,1,9783436948,0,2,39,216269004400,15,1401565299960,55,5,1,43253800880,0,2,39,873411559476] ++ [23,657629958285,63,6,1,0,0,3,55,259522805280,47,58700621688,31,789155949942])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,38,39,47,55,63],25,63,-4510707691128,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,177290253206,0,1005069724005,[],[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,38,39,47,55,63]⟩] [⟨1,185399470873,0,1013178941672,[(0, -8109217667)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63]⟩]) (HAppend.hAppend [⟨2,176872132512,0,987596926589,[(0, 2073547531303)],[2,3,6,7,11,15,19,23,27,31,38,39,47,55,63]⟩] (HAppend.hAppend [⟨3,184981350179,0,1012342700284,[(2, -16218435334),(1, 836241388)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩] [⟨4,176872132512,0,943923268510,[(0, 4696711013990)],[4,5,6,7,13,15,21,23,29,31,38,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨5,184981350179,0,960141703844,[(4, -16218435334),(1, 4697129134684)],[5,7,13,15,21,23,29,31,39,47,55,63]⟩] [⟨6,176454011818,0,986760685201,[(4, 2073965651997),(2, 836241388)],[6,7,15,23,31,38,39,47,55,63]⟩]) (HAppend.hAppend [⟨7,184563229485,0,1011088338202,[(6, -24327653001),(5, 1254362082),(3, 1254362082)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,142145669993,0,822269347032,[(1, 1539565710575)],[9,11,13,15,25,27,29,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,141727549299,0,830380301204,[(9, 1254362082),(3, 1582819511455)],[11,15,27,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,141727549299,0,830380301204,[(9, 4697547255378),(5, 129761402640)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,141309428605,0,838073134682,[(13, 1672482776),(11, 1672482776),(7, 173015203520)],[15,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,175616033925,0,920079608423,[(1, 844061248632)],[17,19,21,23,25,27,29,31,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,175197913231,0,918825246341,[(17, 1254362082),(3, 853844685580)],[19,23,27,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,175197913231,0,918825246341,[(17, 4697547255378),(5, 853844685580)],[21,23,29,31,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,174779792537,0,917152763565,[(21, 1672482776),(19, 1672482776),(7, 863628122528)],[23,31,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,132362233045,0,792919036188,[(17, 1582819511455),(9, 29350310844)],[25,27,29,31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,131944112351,0,791246553412,[(25, 1672482776),(19, 1626073312335),(11, 39133747792)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,131944112351,0,791246553412,[(25, 4697965376072),(21, 173015203520),(13, 39133747792)],[29,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,131525991657,0,789155949942,[(29, 2090603470),(27, 2090603470),(23, 216269004400),(15, 48917184740)],[31,63]⟩]) (HAppend.hAppend (List.replicate 6 (default : Site)) (HAppend.hAppend [⟨20,44928020161,0,242532755420,[(6, 1138513316646)],[38,39,47,55,63]⟩] [⟨21,53037237828,0,274969626088,[(38, -32436870668),(7, 1270039308303)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,9783436948,0,58700621688,[(39, 216269004400),(15, 1401565299960)],[47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,43253800880,0,259522805280,[(39, 873411559476),(23, 657629958285)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(55, 259522805280),(47, 58700621688),(31, 789155949942)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,38,39,47,55]⟩
def initial : Sparse.Cells := [(24, 80, 39305062516317),(23, 20, 10181586394751),(22, 20, 11108784549951),(21, 8, 2812778847795),(20, 2, 2100671689714),(19, 40, -19916014965425),(18, 8, 10395034625643),(17, 8, -15763759155432),(16, 2, -5041837036084),(15, 12, -7510044428272),(14, 3, 3078578079792),(13, 3, -8937171189487),(12, 1, -3674755660163),(11, 12, -10252929932564),(10, 3, 2325915975855),(9, 3, -6783717075794),(8, 1, -2979251198220),(7, 6, -6843254950401),(6, 2, -176354943578),(5, 2, 348097113417),(4, 1, 186003322862),(3, 2, -6971359262566),(2, 1, -2437160159825),(1, 1, -4518816908795),(0, 1, -4510707691128)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [42,43,68,77]
def hB000P00000_2 : List Nat := [97,98,115,116,126]
def batchB000 : List Choice := [⟨1,127,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,45,[25,32,37]⟩]
def batchB002 : List Choice := [⟨3,63,[1,19,28,31,34,41,42,48,49,60]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩]
def batchB007 : List Choice := [⟨9,31,[14,15,23,28]⟩,⟨11,22,[1,2,9,14,15,21]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,19,[6,7]⟩,⟨19,12,[1,2,3]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]
def batchB015 : List Choice := [⟨25,5,[4]⟩,⟨27,3,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨38,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB007 batchB015)))⟩
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 20, 2708827078886236453812675388680757663415218302587029446798434372041091645601470976550436412610400474869555889451400615815602516115315022134213877062667515851018478342788763473474329699075648476049716255550300032709479058869011107584321711429301834028113214152062952180234882101946560358711306835574234013102941919202220171535978903173097039097755097210328255265750454004945436169735777821952738418266059766303091581724715219801701807719331245396046199071743947408602131621903563183298921318626217503935327340986513163727574229027000648491758911691244058006121575721225801860007464957116857769953471018018276037332566255055544063750681011274529232123478040)] 10 17121023100780227203837185759233)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 20, 2708827078886236453812675388680757663415218302587029446798434372041091645601470976550436412610400474869555889451400615815602516115315022134213877062667515851018478342788763473474329699075648476049716255550300032709479058869011107584321711429301834028113214152062952180234882101946560358711306835574234013102941919202220171535978903173097039097755097210328255265750454004945436169735777821952738418266059766303091581724715219801701807719331245396046199071743947408602131621903563183298921318626217503935327340986513163727574229027000648491758911691244058006121575721225801860007464957116857769953471018018276037332566255055544063750681011274529232123478040)] 5 475203851290635)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 127 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 31 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB007 passB015)))
end NOTTKernel.R00015

namespace NOTTKernel.R00015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,1,6],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00015
