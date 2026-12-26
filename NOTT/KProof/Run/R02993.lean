import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001854054846,[],[[332077652564300000,0,2,3],[328420739319900000,0,3,4],[322901388188400000,0,4,5],[1662670642520000000,1,6],[2648649780000000,1,0],[2648649780000000,1,1],[2648649780000000,1,2],[2648649780000000,1,3],[2648649780000000,1,4],[2648649780000000,1,5]]⟩
def wire : List Int := (([7,2,-4679321196010,19,0,0,0,167856254120,0,0,1,1,0,167591389142,0,1,0,264864978,2,1,1,167591389142,0,1,0,264864978,3,2,1,167326524164,0,2,2,529729956,1,529729956,5,2,1,167326524164,0,1,1,529729956,7,3,1,167061659186] ++ [0,2,5,794594934,3,794594934,9,2,1,167326524164,0,1,1,3321306255599,11,3,1,167061659186,0,2,9,794594934,3,3321571120577,13,3,1,167061659186,0,2,9,794594934,5,794594934,15,4,1,166796794208,0,3,13,1059459912,11,1059459912,7,1059459912,19,3]) ++ ([1,167061659186,0,1,3,3285001988133,23,4,1,166796794208,0,2,19,1059459912,7,3285266853111,27,4,1,166796794208,0,2,19,3321835985555,11,1059459912,31,5,1,166531929230,0,3,27,1324324890,23,1324324890,15,1324324890,39,4,1,166796794208,0,1,7,3230073341796,47,5] ++ [1,166531929230,0,2,39,1324324890,15,3230338206774,55,5,1,166531929230,0,2,39,3285531718089,23,1324324890,63,6,1,166267064252,0,3,55,1589189868,47,1589189868,31,1589189868,127,7,1,0,0,1,63,1163869449764]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,127],19,127,-4679321196010,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,167856254120,0,1169431614302,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,127]⟩] [⟨1,167591389142,0,1169166749324,[(0, 264864978)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,127]⟩]) (HAppend.hAppend [⟨2,167591389142,0,1169166749324,[(0, 264864978)],[2,3,7,11,15,19,23,27,31,39,47,55,63,127]⟩] [⟨3,167326524164,0,1168637019368,[(2, 529729956),(1, 529729956)],[3,7,11,15,19,23,27,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,167326524164,0,1168637019368,[(1, 529729956)],[5,7,13,15,23,31,39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,167061659186,0,1167842424434,[(5, 794594934),(3, 794594934)],[7,15,23,31,39,47,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,167326524164,0,1168637019368,[(1, 3321306255599)],[9,11,13,15,27,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,167061659186,0,1167842424434,[(9, 794594934),(3, 3321571120577)],[11,15,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,167061659186,0,1167842424434,[(9, 794594934),(5, 794594934)],[13,15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,166796794208,0,1166782964522,[(13, 1059459912),(11, 1059459912),(7, 1059459912)],[15,31,47,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,167061659186,0,1167842424434,[(3, 3285001988133)],[19,23,27,31,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,166796794208,0,1166782964522,[(19, 1059459912),(7, 3285266853111)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,166796794208,0,1166782964522,[(19, 3321835985555),(11, 1059459912)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,166531929230,0,1165458639632,[(27, 1324324890),(23, 1324324890),(15, 1324324890)],[31,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,166796794208,0,1166782964522,[(7, 3230073341796)],[39,47,55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,166531929230,0,1165458639632,[(39, 1324324890),(15, 3230338206774)],[47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,166531929230,0,1165458639632,[(39, 3285531718089),(23, 1324324890)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,166267064252,0,1163869449764,[(55, 1589189868),(47, 1589189868),(31, 1589189868)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(63, 1163869449764)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63]⟩
def initial : Sparse.Cells := [(18, 37, 7773485554524),(17, 37, -35289684086744),(16, 8, -1442084979476),(15, 11, -2626571631444),(14, 3, -4342975993038),(13, 18, -31279827500940),(12, 5, -211065316537),(11, 5, -6962325765155),(10, 2, -2787049225886),(9, 8, -24130274267268),(8, 2, -6034687486641),(7, 3, -4070866441497),(6, 1, -1357750075433),(5, 3, -14033196018426),(4, 1, -4678526601076),(3, 2, -9357053202152),(2, 1, -4679056331032),(1, 1, -4679056331032),(0, 1, -4679321196010)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,83,[1,31,39,47,60,70,74,78,81]⟩]
def batchB003 : List Choice := [⟨7,15,[]⟩,⟨9,17,[]⟩,⟨11,6,[]⟩,⟨13,9,[8]⟩,⟨15,6,[]⟩,⟨19,2,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R02993

namespace NOTTKernel.R02993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02993

namespace NOTTKernel.R02993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02993

namespace NOTTKernel.R02993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02993

namespace NOTTKernel.R02993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02993

namespace NOTTKernel.R02993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02993

namespace NOTTKernel.R02993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02993

namespace NOTTKernel.R02993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB003))
end NOTTKernel.R02993

namespace NOTTKernel.R02993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02993
