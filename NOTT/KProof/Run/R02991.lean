import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002601991252,[],[[311338007029700000,0,2,3],[334680397004800000,0,3,4],[333284672030400000,0,4,5],[2073409523870000000,1,6],[3717130360000000,1,0],[3717130360000000,1,1],[3717130360000000,1,2],[3717130360000000,1,3],[3717130360000000,1,4],[3717130360000000,1,5]]⟩
def wire : List Int := (([7,2,-5012143888917,20,0,0,0,209571230603,0,0,1,1,0,209199517567,0,1,0,371713036,2,1,1,209199517567,0,1,0,371713036,3,2,1,208827804531,0,2,2,743426072,1,743426072,5,2,1,208827804531,0,1,1,743426072,7,3,1,208456091495] ++ [0,2,5,1115139108,3,1115139108,9,2,1,208827804531,0,1,1,3114123496369,11,3,1,208456091495,0,2,9,1115139108,3,3114495209405,13,3,1,208456091495,0,2,9,1115139108,5,1115139108,15,4,1,208084378459,0,3,13,1486852144,11,1486852144,7,1486852144,19,3]) ++ ([1,208456091495,0,1,3,3347919109156,23,4,1,208084378459,0,2,19,1486852144,7,3348290822192,27,4,1,208084378459,0,2,19,3114866922441,11,1486852144,31,5,1,207712665423,0,3,27,1858565180,23,1858565180,15,1858565180,39,4,1,208084378459,0,1,7,3334333572448,47,5] ++ [1,207712665423,0,2,39,1858565180,15,3334705285484,55,5,1,207712665423,0,2,39,3348662535228,23,1858565180,63,6,1,207340952387,0,3,55,2230278216,47,2230278216,31,2230278216,111,6,1,371713036,0,1,47,1244045714322,127,7,1,0,0,2,111,2601991252,63,1451386666709]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,111,127],20,127,-5012143888917,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,209571230603,0,1459192640465,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,111,127]⟩] [⟨1,209199517567,0,1458820927429,[(0, 371713036)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,209199517567,0,1458820927429,[(0, 371713036)],[2,3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] [⟨3,208827804531,0,1458077501357,[(2, 743426072),(1, 743426072)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,208827804531,0,1458077501357,[(1, 743426072)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,208456091495,0,1456962362249,[(5, 1115139108),(3, 1115139108)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,208827804531,0,1458077501357,[(1, 3114123496369)],[9,11,13,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,208456091495,0,1456962362249,[(9, 1115139108),(3, 3114495209405)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,208456091495,0,1456962362249,[(9, 1115139108),(5, 1115139108)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,208084378459,0,1455475510105,[(13, 1486852144),(11, 1486852144),(7, 1486852144)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,208456091495,0,1456962362249,[(3, 3347919109156)],[19,23,27,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,208084378459,0,1455475510105,[(19, 1486852144),(7, 3348290822192)],[23,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,208084378459,0,1455475510105,[(19, 3114866922441),(11, 1486852144)],[27,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,207712665423,0,1453616944925,[(27, 1858565180),(23, 1858565180),(15, 1858565180)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,208084378459,0,1248506270754,[(7, 3334333572448)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,207712665423,0,1246647705574,[(39, 1858565180),(15, 3334705285484)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,207712665423,0,1453616944925,[(39, 3348662535228),(23, 1858565180)],[55,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,207340952387,0,1451386666709,[(55, 2230278216),(47, 2230278216),(31, 2230278216)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,371713036,0,2601991252,[(47, 1244045714322)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 2601991252),(63, 1451386666709)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,111]⟩
def initial : Sparse.Cells := [(19, 48, 13632367194812),(18, 11, 7727086934927),(17, 37, -47824648312120),(16, 8, -3279573625720),(15, 11, -5957415922615),(14, 3, -5026740114759),(13, 18, -38670179057777),(12, 5, -2781625501204),(11, 5, -8308113942545),(10, 2, -3326219281306),(9, 8, -27613893787268),(8, 2, -6906447151105),(7, 3, -5689600621212),(6, 1, -1897648679512),(5, 3, -15029740832103),(4, 1, -5011028749809),(3, 2, -10022057499618),(2, 1, -5011772175881),(1, 1, -5011772175881),(0, 1, -5012143888917)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,46,[]⟩,⟨3,23,[]⟩]
def batchB002 : List Choice := [⟨5,43,[]⟩,⟨7,13,[]⟩,⟨9,21,[]⟩,⟨11,6,[]⟩]
def batchB006 : List Choice := [⟨13,10,[]⟩,⟨15,6,[]⟩,⟨19,0,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R02991

namespace NOTTKernel.R02991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02991

namespace NOTTKernel.R02991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02991

namespace NOTTKernel.R02991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02991

namespace NOTTKernel.R02991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02991

namespace NOTTKernel.R02991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02991

namespace NOTTKernel.R02991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02991

namespace NOTTKernel.R02991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R02991

namespace NOTTKernel.R02991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02991
