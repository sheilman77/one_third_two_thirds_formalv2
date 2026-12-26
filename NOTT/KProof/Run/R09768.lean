import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,15,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨950040000000000,9504856686706715880,[1,1,1,2,1,3,2,5,3,8,5,13,8,21,8,29],[[251245768035032316000000,0,5,6],[210682003736917440000000,15],[3337411037706018000000,7,0,1],[3342981896090600400000000,1,7],[5570858384582400000000,1,0],[5570858384582400000000,1,1],[5570858384582400000000,1,2],[5570858384582400000000,1,3],[5570858384582400000000,1,4],[5570858384582400000000,1,5],[5570858384582400000000,1,6],[1,33,5,0,6320460112107523200000000000],[1,34,5,1,6320460112107523200000000000],[1,33,7,0,6320460112107523200000000000],[1,34,7,1,2106820037369174400000000000],[1,33,15,0,6320460112107523200000000000],[1,34,15,1,1264092022421504640000000000],[1,33,23,0,6320460112107523200000000000],[1,34,23,1,2106820037369174400000000000],[1,33,31,0,12640920224215046400000000000],[1,34,31,1,1580115028026880800000000000],[1,33,47,0,6320460112107523200000000000],[1,34,47,1,1264092022421504640000000000],[1,33,63,0,18961380336322569600000000000],[1,34,63,1,1458567718178659200000000000],[1,33,95,0,12640920224215046400000000000],[1,34,95,1,1580115028026880800000000000],[1,33,127,0,31602300560537616000000000000],[1,34,127,1,1504871455263696000000000000],[1,33,223,0,12640920224215046400000000000],[1,34,223,1,1580115028026880800000000000],[1,33,255,0,44243220784752662400000000000],[1,34,255,1,1525628302922505600000000000]]⟩
def wire : List Int := ([8,7,-1868309935192,16,0,0,0,443296221022,0,0,1,1,0,4104670192,0,1,0,439191550830,2,1,0,794001473361,0,1,0,-350705252339,3,2,1,354809922531,0,2,2,878383101660,1,-701410504678,5,2,1,3518288736,-6652835788080,1,1,1172762912,7,3,1,354223541075] ++ ([-2217611929360,2,5,-1052115757017,3,1759144368,11,3,1,354223541075,0,1,3,1759144368,15,4,1,353637159619,-1330567157616,2,11,2345525824,7,2345525824,23,4,1,353637159619,-2217611929360,1,7,2345525824,31,5,1,353050778163,-1663208947020,2,23,2931907280,15,2931907280,47,5,1,353050778163,-1330567157616,1] ++ [15,2931907280,63,6,1,352464396707,-1535269797250,2,47,3518288736,31,3518288736,95,6,1,352464396707,-1663208947020,1,31,2648099233065,127,7,1,351878015251,-1584008520972,2,95,4104670192,63,4104670192,223,7,1,586381456,-1663208947020,1,95,2463146106757,255,8,1,0,-1605856914365,2,223,4691051648,127,2815024122008]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,95,127,223,255],16,255,-1868309935192,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,443296221022,0,2216173070765,[],[0,1,2,3,5,7,11,15,23,31,47,63,95,127,223,255]⟩] (HAppend.hAppend [⟨1,4104670192,0,1776981519935,[(0, 439191550830)],[1,3,5,7,11,15,23,31,47,63,95,127,223,255]⟩] [⟨2,794001473361,0,3708066760068,[(0, -350705252339)],[2,3,7,11,15,23,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,354809922531,0,2829683658408,[(2, 878383101660),(1, -701410504678)],[3,7,11,15,23,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3518288736,-6652835788080,1775808757023,[(1, 1172762912)],[5,7,15,23,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,354223541075,-2217611929360,2827924514040,[(5, -1052115757017),(3, 1759144368)],[7,15,23,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,354223541075,0,2827924514040,[(3, 1759144368)],[11,15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,353637159619,-1330567157616,2825578988216,[(11, 2345525824),(7, 2345525824)],[15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,353637159619,-2217611929360,2825578988216,[(7, 2345525824)],[23,31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,353050778163,-1663208947020,2822647080936,[(23, 2931907280),(15, 2931907280)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,353050778163,-1330567157616,2822647080936,[(15, 2931907280)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,352464396707,-1535269797250,2819128792200,[(47, 3518288736),(31, 3518288736)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,352464396707,-1663208947020,2467837158405,[(31, 2648099233065)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,351878015251,-1584008520972,2815024122008,[(95, 4104670192),(63, 4104670192)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨14,586381456,-1663208947020,4691051648,[(95, 2463146106757)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,-1605856914365,0,[(223, 4691051648),(127, 2815024122008)],[255]⟩])))))).toArray,[3,5,7,11,15,23,31,47,63,95,127,223]⟩
def initial : Sparse.Cells := [(15, 29, 19438423232285),(14, 8, 12263459791789),(13, 21, -51978071534843),(12, 8, -7441709062267),(11, 13, -44622560546606),(10, 5, -16041795373377),(9, 8, -28626502926787),(8, 3, -12593503275250),(7, 5, -16056454909777),(6, 2, -3467642686175),(5, 3, -12600539852722),(4, 1, -8080781409530),(3, 2, -3471160974911),(2, 1, -2219015187531),(1, 1, -1429118384362),(0, 1, -1868309935192)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,78,[]⟩]
def batchB002 : List Choice := [⟨7,10,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R09768

namespace NOTTKernel.R09768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09768

namespace NOTTKernel.R09768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09768

namespace NOTTKernel.R09768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09768

namespace NOTTKernel.R09768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09768

namespace NOTTKernel.R09768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09768

namespace NOTTKernel.R09768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R09768

namespace NOTTKernel.R09768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,15,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09768
