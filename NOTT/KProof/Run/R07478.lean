import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,5,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002493660024,[],[[229237760090500000,0,0,1],[392718955466100000,0,1,2],[142649610847100000,0,3,4],[211737242205200000,0,4,5],[2369799239150000000,1,5],[4156100040000000,1,0],[4156100040000000,1,1],[4156100040000000,1,2],[4156100040000000,1,3],[4156100040000000,1,4]]⟩
def wire : List Int := (([6,1,-5011291036552,16,0,0,0,239057973935,0,0,1,1,1,238642363931,0,1,0,415610004,2,1,1,238642363931,0,1,0,2292793210909,3,2,1,238226753927,0,2,2,831220008,1,831220008,5,2,1,238226753927,0,1,1,3928020774669,7,3,1,237811143923] ++ [0,2,5,1246830012,3,1246830012,13,3,1,237811143923,0,1,5,1246830012,15,4,1,237395533919,0,2,13,1662440016,7,1662440016,21,3,1,237811143923,0,1,5,1427742938483,23,4,1,237395533919,0,2,21,1662440016,7,1428158548487,29,4,1,237395533919,0,2]) ++ ([21,1662440016,13,1662440016,31,5,1,236979923915,0,3,29,2078050020,23,2078050020,15,2078050020,39,4,1,831220008,0,1,7,3065292117712,47,5,1,415610004,0,2,39,2078050020,15,3302272041627,55,5,1,415610004,0,2,39,1428574158491,23,1184899619575,63,6,1,0] ++ [0,3,55,2493660024,47,2493660024,31,1421879543490]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,21,23,29,31,39,47,55,63],16,63,-5011291036552,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,239057973935,0,1428113693550,[],[0,1,2,3,5,7,13,15,21,23,29,31,39,47,55,63]⟩] (HAppend.hAppend [⟨1,238642363931,0,1427698083546,[(0, 415610004)],[1,3,5,7,13,15,21,23,29,31,39,47,55,63]⟩] [⟨2,238642363931,0,1427698083546,[(0, 2292793210909)],[2,3,7,15,23,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,238226753927,0,1426866863538,[(2, 831220008),(1, 831220008)],[3,7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,238226753927,0,1426866863538,[(1, 3928020774669)],[5,7,13,15,21,23,29,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,237811143923,0,1425620033526,[(5, 1246830012),(3, 1246830012)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,237811143923,0,1425620033526,[(5, 1246830012)],[13,15,29,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,237395533919,0,1423957593510,[(13, 1662440016),(7, 1662440016)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,237811143923,0,1189055719615,[(5, 1427742938483)],[21,23,29,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,237395533919,0,1187393279599,[(21, 1662440016),(7, 1428158548487)],[23,31,55,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,237395533919,0,1423957593510,[(21, 1662440016),(13, 1662440016)],[29,31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,236979923915,0,1421879543490,[(29, 2078050020),(23, 2078050020),(15, 2078050020)],[31,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,831220008,0,4571710044,[(7, 3065292117712)],[39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,415610004,0,2493660024,[(39, 2078050020),(15, 3302272041627)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,415610004,0,2493660024,[(39, 1428574158491),(23, 1184899619575)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,0,0,0,[(55, 2493660024),(47, 2493660024),(31, 1421879543490)],[63]⟩])))))).toArray,[1,2,3,5,7,13,15,21,23,29,31,39,47,55]⟩
def initial : Sparse.Cells := [(15, 24, 8444675273266),(14, 7, 5238573730954),(13, 7, 3722590659865),(12, 3, 389051379118),(11, 10, -14770195792789),(10, 2, -733394655231),(9, 4, -4175798601937),(8, 1, 344888286604),(7, 4, -9881783035821),(6, 1, -1081607821867),(5, 3, -8806824974018),(4, 1, -1082854651879),(3, 2, -7727710812175),(2, 1, -2718497825643),(1, 1, -5010875426548),(0, 1, -5011291036552)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,55,[1,24,26,42,49,51,54]⟩]
def batchB002 : List Choice := [⟨3,30,[1,17,24,26,29]⟩,⟨5,4,[]⟩,⟨7,6,[]⟩,⟨13,2,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07478

namespace NOTTKernel.R07478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07478

namespace NOTTKernel.R07478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07478

namespace NOTTKernel.R07478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07478

namespace NOTTKernel.R07478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07478

namespace NOTTKernel.R07478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07478

namespace NOTTKernel.R07478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07478

namespace NOTTKernel.R07478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,5,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07478
