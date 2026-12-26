import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,23,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003342855144,[],[[388664064753000000,0,1,2],[399657172355300000,0,5,6],[73760924027800000,4,1,2],[6415691483610000,7,6,7],[737609240278000000,27,8688],[4178568930000000,1,0],[4178568930000000,1,1],[4178568930000000,1,2],[4178568930000000,1,3],[4178568930000000,1,4],[4178568930000000,1,5],[4178568930000000,1,6],[4178568930000000,1,7]]⟩
def wire : List Int := (([8,6,-8424332339989,27,0,0,0,794650048112,-4425655441668,0,1,1,0,847930143912,-4425655441668,1,0,-53280095800,2,1,1,2924998249,0,1,0,791725049863,3,2,1,56205094049,0,2,2,-106560191600,1,1583450099726,5,2,1,1531423574605,-4425655441668,1,1,2519653786144,7,3,1,899160536568] ++ ([0,2,5,1896789114111,3,-2528866327557,9,2,1,847512287019,-4425655441668,1,1,835713786,11,3,1,55787237156,0,2,9,2375175149589,3,1253570679,13,3,1,1531005717712,-4425655441668,2,9,1836160355451,5,1253570679,15,4,1,898742679675,0,3,13,2529052152148,11,-3371821770076,7,1671427572,23,4] ++ [1,898742679675,0,1,7,1671427572,31,5,1,898324822782,0,2,23,2089284465,15,2089284465,45,4,1,1530587860819,-4425655441668,1,13,1671427572,47,5,1,898324822782,0,2,45,3161315190185,15,2089284465,63,6,1,897906965889,0,2,47,2507141358,31,2507141358,87,5,1,97293662596])) ++ ([0,1,23,8003816808948,95,6,1,96875805703,0,2,87,2507141358,31,8805265826027,127,7,1,96457948810,0,2,95,2924998251,63,5610143119553,135,4,1,802702587758,0,1,7,385831795240,143,5,1,802284730865,0,2,135,2089284465,15,482289744050,151,5,1,802284730865,0,2] ++ ([135,2089284465,23,482289744050,159,6,1,801866873972,0,3,151,2507141358,143,2507141358,31,578747692860,175,6,1,801866873972,0,2,143,2507141358,47,578747692860,191,7,1,801449017079,0,3,175,2924998251,159,2924998251,63,675205641670,215,6,1,835713786,0,2,151,8805265826027,87,578747692860] ++ [223,7,1,417856893,0,3,215,2924998251,159,9606714843106,95,675205641670,255,8,1,0,0,3,223,3342855144,191,6411592136632,127,771663590480])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,135,143,151,159,175,191,215,223,255],27,255,-8424332339989,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,794650048112,-4425655441668,3700999794722,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] (HAppend.hAppend [⟨1,847930143912,-4425655441668,4599285036185,[(0, -53280095800)],[1,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] [⟨2,2924998249,0,2909274744859,[(0, 791725049863)],[2,3,7,11,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩])) (HAppend.hAppend [⟨3,56205094049,0,3015834936459,[(2, -106560191600),(1, 1583450099726)],[3,7,11,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1531423574605,-4425655441668,8284863677539,[(1, 2519653786144)],[5,7,13,15,23,31,45,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,899160536568,0,6388074563428,[(5, 1896789114111),(3, -2528866327557)],[7,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,847512287019,-4425655441668,5389756515369,[(1, 835713786)],[9,11,13,15,31,45,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,55787237156,0,3014581365780,[(9, 2375175149589),(3, 1253570679)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1531005717712,-4425655441668,8915455288004,[(9, 1836160355451),(5, 1253570679)],[13,15,31,45,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,898742679675,0,6386403135856,[(13, 2529052152148),(11, -3371821770076),(7, 1671427572)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,898742679675,0,6386403135856,[(7, 1671427572)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,898324822782,0,6384313851391,[(23, 2089284465),(15, 2089284465)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1530587860819,-4425655441668,9545629041576,[(13, 1671427572)],[45,47,63,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,898324822782,0,6384313851391,[(45, 3161315190185),(15, 2089284465)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,897906965889,0,6381806710033,[(47, 2507141358),(31, 2507141358)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,97293662596,0,585015546255,[(23, 8003816808948)],[87,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,96875805703,0,678548496814,[(87, 2507141358),(31, 8805265826027)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,96457948810,0,771663590480,[(95, 2924998251),(63, 5610143119553)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,802702587758,0,6419113560706,[(7, 385831795240)],[135,143,151,159,175,191,215,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,802284730865,0,6417024276241,[(135, 2089284465),(15, 482289744050)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,802284730865,0,6417024276241,[(135, 2089284465),(23, 482289744050)],[151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,801866873972,0,6414517134883,[(151, 2507141358),(143, 2507141358),(31, 578747692860)],[159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,801866873972,0,6414517134883,[(143, 2507141358),(47, 578747692860)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,801449017079,0,6411592136632,[(175, 2924998251),(159, 2924998251),(63, 675205641670)],[191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,835713786,0,6267853395,[(151, 8805265826027),(87, 578747692860)],[215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,417856893,0,3342855144,[(215, 2924998251),(159, 9606714843106),(95, 675205641670)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 3342855144),(191, 6411592136632),(127, 771663590480)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,135,143,151,159,175,191,215,223]⟩
def initial : Sparse.Cells := [(26, 156, 56885341187881),(25, 51, 94478584732544),(24, 9, 9943253472972),(23, 70, -488513609648642),(22, 21, -143438378119700),(21, 28, -205203006503907),(20, 6, -44888817262893),(19, 11, -80864475242938),(18, 3, -22594736622717),(17, 35, -25069794739405),(16, 14, 11271118188872),(15, 3, 264232701123),(14, 21, -154194868414404),(13, 10, -68388958360300),(12, 2, -21445289473710),(11, 11, -85858560022622),(10, 3, -23747217725721),(9, 8, -62134324426016),(8, 2, -21448632328854),(7, 3, -20732424248845),(6, 1, -12902432163671),(5, 3, -23752232008437),(4, 1, -10383614091313),(3, 2, -14633329817789),(2, 1, -7632607290126),(1, 1, -12903267877457),(0, 1, -12849987781657)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,88,[]⟩]
def batchB001 : List Choice := [⟨3,30,[]⟩,⟨5,13,[]⟩,⟨7,10,[]⟩,⟨9,21,[]⟩,⟨11,10,[]⟩]
def batchB006 : List Choice := [⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,5,[]⟩,⟨31,3,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,4,[]⟩,⟨143,2,[]⟩,⟨151,2,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB006))⟩
end NOTTKernel.R06310

namespace NOTTKernel.R06310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06310

namespace NOTTKernel.R06310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06310

namespace NOTTKernel.R06310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06310

namespace NOTTKernel.R06310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06310

namespace NOTTKernel.R06310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06310

namespace NOTTKernel.R06310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06310

namespace NOTTKernel.R06310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB006))
end NOTTKernel.R06310

namespace NOTTKernel.R06310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,23,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06310
