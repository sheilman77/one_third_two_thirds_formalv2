import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,13,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003200117718,[],[[468300794601700000,0,1,2],[487776812532300000,0,3,4],[11010569455600000,0,5,6],[16455911705200000000,25,6,20,157],[4571596740000000,1,0],[4571596740000000,1,1],[4571596740000000,1,2],[4571596740000000,1,3],[4571596740000000,1,4],[4571596740000000,1,5],[4571596740000000,1,6]]⟩
def wire : List Int := (([7,1,-5827904023968,16,0,0,0,332318351822,0,0,1,1,1,331861192148,0,1,0,457159674,2,1,1,331861192148,0,1,0,457159674,3,2,1,331404032474,0,2,2,914319348,1,914319348,5,2,1,331404032474,0,1,1,4683922265365,7,3,1,330946872800] ++ [0,2,5,1371479022,3,1371479022,13,3,1,330946872800,0,1,5,1371479022,15,4,1,330489713126,0,2,13,1828638696,7,1828638696,23,4,1,330489713126,0,1,7,4879596764019,31,5,1,330032553452,0,2,23,2285798370,15,2285798370,45,4,1,330489713126,0,1]) ++ ([13,1828638696,47,5,1,330032553452,0,2,45,2285798370,15,2285798370,63,6,1,329575393778,0,2,47,2742958044,31,2742958044,87,5,1,914319348,0,1,23,1757982663446,95,6,1,457159674,0,2,87,2742958044,31,2087558057224,127,7,1,0,0,2,95,3200117718] ++ [63,2307027756446]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,45,47,63,87,95,127],16,127,-5827904023968,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,332318351822,0,2097615570052,[],[0,1,2,3,5,7,13,15,23,31,45,47,63,87,95,127]⟩] (HAppend.hAppend [⟨1,331861192148,0,2097158410378,[(0, 457159674)],[1,3,5,7,13,15,23,31,45,47,63,87,95,127]⟩] [⟨2,331861192148,0,2097158410378,[(0, 457159674)],[2,3,7,15,23,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,331404032474,0,2096244091030,[(2, 914319348),(1, 914319348)],[3,7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,331404032474,0,2096244091030,[(1, 4683922265365)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,330946872800,0,2094872612008,[(5, 1371479022),(3, 1371479022)],[7,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,330946872800,0,2094872612008,[(5, 1371479022)],[13,15,31,45,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,330489713126,0,2093043973312,[(13, 1828638696),(7, 1828638696)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,330489713126,0,1763925739208,[(7, 4879596764019)],[23,31,63,87,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,330032553452,0,2090758174942,[(23, 2285798370),(15, 2285798370)],[31,63,95,127]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,330489713126,0,2312056512860,[(13, 1828638696)],[45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,330032553452,0,2309770714490,[(45, 2285798370),(15, 2285798370)],[47,63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,329575393778,0,2307027756446,[(47, 2742958044),(31, 2742958044)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,914319348,0,5943075762,[(23, 1757982663446)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,457159674,0,3200117718,[(87, 2742958044),(31, 2087558057224)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(95, 3200117718),(63, 2307027756446)],[127]⟩])))))).toArray,[1,2,3,5,7,13,15,23,31,45,47,63,87,95]⟩
def initial : Sparse.Cells := [(15, 22, 10304442374189),(14, 10, 9676400117354),(13, 3, 7120263030640),(12, 12, -27088291997697),(11, 5, -15056209306239),(10, 1, -1140324481211),(9, 7, -12064998187986),(8, 3, 1846315040302),(7, 4, -13927313816878),(6, 1, -1142153119907),(5, 3, -12792475251755),(4, 1, -1143524598929),(3, 2, -11653065089892),(2, 1, -5827446864294),(1, 1, -5827446864294),(0, 1, -5827904023968)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[]⟩]
def batchB001 : List Choice := [⟨2,96,[1,44,54,73,85,86]⟩]
def batchB002 : List Choice := [⟨3,27,[22]⟩,⟨5,6,[]⟩,⟨7,9,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07510

namespace NOTTKernel.R07510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07510

namespace NOTTKernel.R07510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07510

namespace NOTTKernel.R07510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07510

namespace NOTTKernel.R07510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07510

namespace NOTTKernel.R07510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07510

namespace NOTTKernel.R07510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07510

namespace NOTTKernel.R07510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07510

namespace NOTTKernel.R07510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,13,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07510
