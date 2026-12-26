import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,2,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004105652255,[],[[28084421003200000,0,0,1],[363618947012300000,0,3,4],[562754327654900000,0,4,5],[4561073186710000000,1,5],[6842753760000000,1,0],[6842753760000000,1,1],[6842753760000000,1,2],[6842753760000000,1,3],[6842753760000000,1,4]]⟩
def wire : List Int := (([6,3,-6556892409072,19,0,0,0,459528695551,0,0,1,1,1,458844420175,0,1,0,684275376,2,1,1,458844420175,0,1,0,281528485408,3,2,1,458160144799,0,2,2,1368550752,1,1368550752,5,2,1,458160144799,0,1,1,1368550752,7,3,1,457475869423] ++ [0,2,5,2052826128,3,2052826128,15,4,1,456791594047,0,1,7,2737101504,18,2,1,458160144799,0,1,2,3637558020875,19,3,1,457475869423,0,2,18,2052826128,3,3638242296251,23,4,1,456791594047,0,2,19,2737101504,7,3638926571627,31,5,1,456107318671,0,2]) ++ ([23,3421376880,15,3421376880,33,2,1,2737101504,0,1,1,6539757913891,35,3,1,2052826128,0,2,33,2052826128,3,6995865232562,37,3,1,2052826128,0,2,33,2052826128,5,6995865232562,39,4,1,1368550752,0,3,37,2737101504,35,2737101504,7,7451972551233,47,5,1,684275376] ++ [0,2,39,3421376880,15,7908079869904,51,4,1,1368550752,0,2,35,3638926571627,19,1824429274684,55,5,1,684275376,0,3,51,3421376880,39,3639610847003,23,2280536593355,63,6,1,0,0,3,55,4105652256,47,4105652256,31,2736643912026]))
def view : Image := ⟨[0,1,2,3,5,7,15,18,19,23,31,33,35,37,39,47,51,55,63],19,63,-6556892409072,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,459528695551,0,2746908042666,[],[0,1,2,3,5,7,15,18,19,23,31,33,35,37,39,47,51,55,63]⟩] [⟨1,458844420175,0,2746223767290,[(0, 684275376)],[1,3,5,7,15,19,23,31,33,35,37,39,47,51,55,63]⟩]) (HAppend.hAppend [⟨2,458844420175,0,2746223767290,[(0, 281528485408)],[2,3,7,15,18,19,23,31,35,39,47,51,55,63]⟩] [⟨3,458160144799,0,2744855216538,[(2, 1368550752),(1, 1368550752)],[3,7,15,19,23,31,35,39,47,51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,458160144799,0,2744855216538,[(1, 1368550752)],[5,7,15,23,31,37,39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,457475869423,0,2742802390410,[(5, 2052826128),(3, 2052826128)],[7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,456791594047,0,2740065288906,[(7, 2737101504)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨7,458160144799,0,1834009129948,[(2, 3637558020875)],[18,19,23,31,51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨8,457475869423,0,1831956303820,[(18, 2052826128),(3, 3638242296251)],[19,23,31,51,55,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨9,456791594047,0,2284642245611,[(19, 2737101504),(7, 3638926571627)],[23,31,55,63]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,456107318671,0,2736643912026,[(23, 3421376880),(15, 3421376880)],[31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,2737101504,0,12316956768,[(1, 6539757913891)],[33,35,37,39,47,51,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2052826128,0,10264130640,[(33, 2052826128),(3, 6995865232562)],[35,39,47,51,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,2052826128,0,10264130640,[(33, 2052826128),(5, 6995865232562)],[37,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1368550752,0,7527029136,[(37, 2737101504),(35, 2737101504),(7, 7451972551233)],[39,47,55,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,684275376,0,4105652256,[(39, 3421376880),(15, 7908079869904)],[47,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1368550752,0,7527029136,[(35, 3638926571627),(19, 1824429274684)],[51,55,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨17,684275376,0,4105652256,[(51, 3421376880),(39, 3639610847003),(23, 2280536593355)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,0,0,0,[(55, 4105652256),(47, 4105652256),(31, 2736643912026)],[63]⟩]))))))).toArray,[1,2,3,5,7,15,18,19,23,31,33,35,37,39,47,51,55]⟩
def initial : Sparse.Cells := [(18, 40, 37825130727571),(17, 20, 40097681803240),(16, 6, 9350462214509),(15, 11, 8949519341183),(14, 8, 4567213472335),(13, 2, 426628255941),(12, 3, 1148498115591),(11, 1, -16450219805),(10, 9, -35979140845022),(9, 6, -16640628481038),(8, 3, -8188103440015),(7, 1, -2637805902789),(6, 3, -19369304755904),(5, 3, -19377516060416),(4, 1, -6554839582944),(3, 2, -12828834955856),(2, 1, -6275363923664),(1, 1, -6556208133696),(0, 1, -6556892409072)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,52,[41,45,46,48,51]⟩,⟨2,32,[24,26,31]⟩]
def batchB002 : List Choice := [⟨3,20,[13,15,19]⟩,⟨5,22,[12,16,17,20,21]⟩,⟨7,16,[6,10,11,14,15]⟩,⟨15,11,[1,5,6,8,9,10]⟩,⟨18,4,[]⟩,⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,2,[1]⟩,⟨33,1,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07548

namespace NOTTKernel.R07548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07548

namespace NOTTKernel.R07548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07548

namespace NOTTKernel.R07548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07548

namespace NOTTKernel.R07548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07548

namespace NOTTKernel.R07548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07548

namespace NOTTKernel.R07548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07548

namespace NOTTKernel.R07548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,2,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07548
