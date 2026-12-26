import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,23,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004782654278,[],[[311447345794400000,0,2,3],[583154421244600000,0,3,4],[41000605283200000,0,5,6],[3219881383880000,7,2,3],[3225859701730000000,1,7],[5978317850000000,1,0],[5978317850000000,1,1],[5978317850000000,1,2],[5978317850000000,1,3],[5978317850000000,1,4],[5978317850000000,1,5],[5978317850000000,1,6]]⟩
def wire : List Int := (([8,2,-6056670107533,24,0,0,0,326770792667,0,0,1,1,0,406203112679,0,1,0,-79432320012,2,1,1,326172960882,0,1,0,597831785,3,2,1,405605280894,0,2,2,-158864640024,1,1195663570,5,2,1,3586990710,0,1,1,805232243938,7,3,1,2989158925] ++ [0,2,5,1793495355,3,1207848365907,9,2,1,727593419282,0,1,1,2471692844738,11,3,1,726995587497,0,2,9,1793495355,3,2150302538135,13,3,1,324977297313,0,2,9,1207848365907,5,-964170919809,15,4,1,324379465528,0,3,13,2391327140,11,1610464487876,7,-1285561226412,19,3]) ++ ([1,405007449109,0,1,3,5833337707801,23,4,1,2391327140,0,2,19,1610464487876,7,5833935539586,27,4,1,726397755712,0,2,19,1828912231532,11,2391327140,31,5,1,323781633743,0,3,27,2013080609845,23,-1606951533015,15,2989158925,39,4,1,2391327140,0,1,7,2391327140,47,5] ++ ([1,323781633743,0,2,39,-1606951533015,15,2989158925,55,5,1,1793495355,0,2,39,5834533371371,23,2989158925,63,6,1,323183801958,0,3,55,-1928341839618,47,3586990710,31,3586990710,87,5,1,1793495355,0,1,23,412995211757,95,6,1,323183801958,0,2,87,-1928341839618,31,413593043542] ++ [119,6,1,1195663570,0,2,87,3586990710,55,3586990710,127,7,1,322585970173,0,3,119,-2249732146221,95,4184822495,63,4184822495,223,7,1,597831785,0,1,95,2258101791211,255,8,1,0,0,2,223,4782654280,127,2580687761384])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,223,255],24,255,-6056670107533,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,326770792667,0,1711492787995,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,223,255]⟩] [⟨1,406203112679,0,1790925108007,[(0, -79432320012)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend [⟨2,326172960882,0,2032883094597,[(0, 597831785)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend [⟨3,405605280894,0,2191747734621,[(2, -158864640024),(1, 1195663570)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3586990710,0,985692864069,[(1, 805232243938)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2989158925,0,983899368714,[(5, 1793495355),(3, 1207848365907)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,727593419282,0,3801688426561,[(1, 2471692844738)],[9,11,13,15,27,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,726995587497,0,4201913221390,[(9, 1793495355),(3, 2150302538135)],[11,15,27,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,324977297313,0,2593840060654,[(9, 1207848365907),(5, -964170919809)],[13,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,324379465528,0,2591448733514,[(13, 2391327140),(11, 1610464487876),(7, -1285561226412)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,405007449109,0,1947996252674,[(3, 5833337707801)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,2391327140,0,337531764798,[(19, 1610464487876),(7, 5833935539586)],[23,31,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,726397755712,0,4601540184434,[(19, 1828912231532),(11, 2391327140)],[27,31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,323781633743,0,2588459574589,[(27, 2013080609845),(23, -1606951533015),(15, 2989158925)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2391327140,0,981508041574,[(7, 2391327140)],[39,47,55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,323781633743,0,2588459574589,[(39, -1606951533015),(15, 2989158925)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1793495355,0,334542605873,[(39, 5834533371371),(23, 2989158925)],[55,63,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,323183801958,0,2584872583879,[(55, -1928341839618),(47, 3586990710),(31, 3586990710)],[63,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1793495355,0,334542605873,[(23, 412995211757)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,323183801958,0,2262884445491,[(87, -1928341839618),(31, 413593043542)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,1195663570,0,330955615163,[(87, 3586990710),(55, 3586990710)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,322585970173,0,2580687761384,[(119, -2249732146221),(95, 4184822495),(63, 4184822495)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,597831785,0,4782654280,[(95, 2258101791211)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 4782654280),(127, 2580687761384)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,223]⟩
def initial : Sparse.Cells := [(23, 96, 61633499195539),(22, 23, 19934316166866),(21, 73, -146801024600799),(20, 13, 13926790580348),(19, 23, -32002025030987),(18, 5, 6841319752965),(17, 37, -99730361598987),(16, 8, 7038839948153),(15, 11, -54800179191168),(14, 3, -15256049654765),(13, 18, -36646310369618),(12, 5, -8730024510590),(11, 5, 4776343694180),(10, 2, -683168264145),(9, 8, -34747188208758),(8, 2, -8751602320316),(7, 3, -11711854690929),(6, 1, -3664409582807),(5, 3, -15263223636185),(4, 1, -5330870183607),(3, 2, -12349843679747),(2, 1, -6056072275748),(1, 1, -6136102427545),(0, 1, -6056670107533)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,93,[]⟩]
def batchB001 : List Choice := [⟨3,40,[]⟩]
def batchB002 : List Choice := [⟨5,96,[]⟩]
def batchB003 : List Choice := [⟨7,38,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,16,[]⟩,⟨15,10,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,10,[]⟩]
def batchB013 : List Choice := [⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB013)))⟩
end NOTTKernel.R02950

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02950

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02950

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02950

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02950

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02950

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02950

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02950

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02950

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB013)))
end NOTTKernel.R02950

namespace NOTTKernel.R02950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,23,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02950
