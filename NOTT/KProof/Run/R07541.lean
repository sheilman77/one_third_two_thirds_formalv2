import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,1,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002144694714,[],[[561429139694100000,0,3,4],[404206630026800000,0,4,5],[3318715417200000000,1,5],[1212821019000000,4,4,5],[3574491190000000,1,0],[3574491190000000,1,1],[3574491190000000,1,2],[3574491190000000,1,3],[3574491190000000,1,4]]⟩
def wire : List Int := (([6,3,-5667976850472,16,0,0,0,333658787313,0,0,1,1,1,334184271896,0,1,0,-525484583,2,1,1,333301338194,0,1,0,357449119,3,2,1,333826822777,0,2,2,-1050969166,1,714898238,5,2,1,333826822777,0,1,1,714898238,7,3,1,334352307360] ++ [0,2,5,-1576453749,3,-1576453749,15,4,1,333994858241,0,1,7,1429796476,17,2,1,320815678886,0,1,1,5641028582961,19,3,1,320458229767,0,2,17,1072347357,3,5654397175971,21,3,1,320458229767,0,2,17,1072347357,5,5654397175971,23,4,1,320983714350,0,3]) ++ ([21,-2101938332,19,-2101938332,7,5667765768981,31,5,1,320626265231,0,2,23,1787245595,15,66842965050,39,4,1,13726042129,0,1,7,5324571361192,47,5,1,13368593010,0,2,39,1787245595,15,5645197626423,55,5,1,357449119,0,2,39,5681134361991,23,1603131326155,63,6,1,0] ++ [0,3,55,2144694714,47,80211558060,31,1923757591386]))
def view : Image := ⟨[0,1,2,3,5,7,15,17,19,21,23,31,39,47,55,63],16,63,-5667976850472,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,333658787313,0,1989760379116,[],[0,1,2,3,5,7,15,17,19,21,23,31,39,47,55,63]⟩] (HAppend.hAppend [⟨1,334184271896,0,1991168797401,[(0, -525484583)],[1,3,5,7,15,17,19,21,23,31,39,47,55,63]⟩] [⟨2,333301338194,0,1989402929997,[(0, 357449119)],[2,3,7,15,19,23,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,333826822777,0,1990453899163,[(2, -1050969166),(1, 714898238)],[3,7,15,19,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,333826822777,0,1990453899163,[(1, 714898238)],[5,7,15,21,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,334352307360,0,1992030352912,[(5, -1576453749),(3, -1576453749)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,333994858241,0,1990600556436,[(7, 1429796476)],[15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,320815678886,0,1604246429894,[(1, 5641028582961)],[17,19,21,23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,320458229767,0,1603174082537,[(17, 1072347357),(3, 5654397175971)],[19,23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,320458229767,0,1603174082537,[(17, 1072347357),(5, 5654397175971)],[21,23,31,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,320983714350,0,1605276020869,[(21, -2101938332),(19, -2101938332),(7, 5667765768981)],[23,31,55,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,320626265231,0,1923757591386,[(23, 1787245595),(15, 66842965050)],[31,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,13726042129,0,81998803655,[(7, 5324571361192)],[39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,13368593010,0,80211558060,[(39, 1787245595),(15, 5645197626423)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,357449119,0,2144694714,[(39, 5681134361991),(23, 1603131326155)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,0,0,0,[(55, 2144694714),(47, 80211558060),(31, 1923757591386)],[63]⟩])))))).toArray,[1,2,3,5,7,15,17,19,21,23,31,39,47,55]⟩
def initial : Sparse.Cells := [(15, 28, 32390451159383),(14, 11, 28723149657558),(13, 6, -1098991121742),(12, 3, -1035260521824),(11, 11, -16899901871893),(10, 8, -110043515831),(9, 2, -39791665583),(8, 3, -54064860131),(7, 1, -27473752094),(6, 3, -17004685215972),(5, 3, -17008974605400),(4, 1, -5667787436817),(3, 2, -11336457807336),(2, 1, -5667619401353),(1, 1, -5668502335055),(0, 1, -5667976850472)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,61,[1,32,56,57]⟩]
def batchB001 : List Choice := [⟨2,54,[1,28,29,31,41,48,49]⟩,⟨3,20,[15,16]⟩,⟨5,14,[8,9,13]⟩]
def batchB004 : List Choice := [⟨7,13,[4,5,10]⟩,⟨15,10,[1,2,6,8]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def hB011P00000_1 : List Nat := (steps [(8,86,0,66167128991492377536804757625580445340214838808921415350404637559218030023241)])
def hB011P00000_2 : List Nat := [97,98,99]
def batchB011 : List Choice := [⟨39,100,(HAppend.hAppend hB011P00000_1 hB011P00000_2)⟩]
def batchB012 : List Choice := [⟨47,7,[1,2,3,4,5,6]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 (HAppend.hAppend batchB011 batchB012)))⟩
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB011P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 4, 4896105088089454995605781523446792577098206870234358056052937835919535767895105227955045705909324505813861145483081873229033487)] 2 96295)]
theorem rootB011 : Sparse.beginGate view 39 = some sB011P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB011P00000_1 : Sparse.Jobs := [(Sparse.frame 120 [(140737488355328, 2, 27248911452612122749106547880438678956271576172835821343678479)] 1 47)]
theorem passB011P00000_1 : Sparse.Segment view sB011P00000_0 0 hB011P00000_1 sB011P00000_1 96 :=
  FilterStep.segment view sB011P00000_0 0 hB011P00000_1 sB011P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB011P00000_2 : Sparse.Segment view sB011P00000_1 96 hB011P00000_2 [] 100 :=
  FilterStep.segment view sB011P00000_1 96 hB011P00000_2 [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 39 rootB011 (Sparse.join passB011P00000_1 passB011P00000_2)
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 (Sparse.both passB011 passB012)))
end NOTTKernel.R07541

namespace NOTTKernel.R07541
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,1,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07541
