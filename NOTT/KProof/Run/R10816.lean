import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002085415416,[],[[950000000000000000,0,1,2],[5003475692360000000,1,5],[3475692360000000,1,0],[3475692360000000,1,1],[3475692360000000,1,2],[3475692360000000,1,3],[3475692360000000,1,4]]⟩
def wire : List Int := (([6,3,-6860285128924,16,0,0,0,502085415416,0,0,1,1,1,501737846180,0,1,0,347569236,3,2,1,501390276944,0,1,1,695138472,4,1,1,501737846180,0,1,0,9500347569236,5,2,1,501390276944,0,2,4,695138472,1,9500695138472,7,3,1,501042707708] ++ [0,2,5,1042707708,3,1042707708,11,3,1,501042707708,0,1,3,1042707708,15,4,1,500695138472,0,2,11,1390276944,7,1390276944,19,3,1,501042707708,0,1,3,1042707708,23,4,1,500695138472,0,2,19,1390276944,7,1390276944,27,4,1,500695138472,0,2]) ++ ([19,1390276944,11,1390276944,31,5,1,500347569236,0,3,27,1737846180,23,1737846180,15,1737846180,39,4,1,695138472,0,1,7,2001390276944,47,5,1,347569236,0,2,39,1737846180,15,2501737846180,55,5,1,347569236,0,2,39,1737846180,23,2501737846180,63,6,1,0] ++ [0,3,55,2085415416,47,2085415416,31,3002085415416]))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,39,47,55,63],16,63,-6860285128924,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,502085415416,0,2007298953956,[],[0,1,3,4,5,7,11,15,19,23,27,31,39,47,55,63]⟩] (HAppend.hAppend [⟨1,501737846180,0,2006951384720,[(0, 347569236)],[1,3,5,7,11,15,19,23,27,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,501390276944,0,2006256246248,[(1, 695138472)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩] [⟨3,501737846180,0,2006951384720,[(0, 9500347569236)],[4,5,7,15,23,31,39,47,55,63]⟩]) (HAppend.hAppend [⟨4,501390276944,0,2006256246248,[(4, 695138472),(1, 9500695138472)],[5,7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,501042707708,0,2005213538540,[(5, 1042707708),(3, 1042707708)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,501042707708,0,2505213538540,[(3, 1042707708)],[11,15,27,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,500695138472,0,2503823261596,[(11, 1390276944),(7, 1390276944)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,501042707708,0,2505213538540,[(3, 1042707708)],[19,23,27,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,500695138472,0,2503823261596,[(19, 1390276944),(7, 1390276944)],[23,31,55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,500695138472,0,3003823261596,[(19, 1390276944),(11, 1390276944)],[27,31,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,500347569236,0,3002085415416,[(27, 1737846180),(23, 1737846180),(15, 1737846180)],[31,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,695138472,0,3823261596,[(7, 2001390276944)],[39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,347569236,0,2085415416,[(39, 1737846180),(15, 2501737846180)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,347569236,0,2085415416,[(39, 1737846180),(23, 2501737846180)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,0,0,0,[(55, 2085415416),(47, 2085415416),(31, 3002085415416)],[63]⟩])))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,39,47,55]⟩
def initial : Sparse.Cells := [(15, 24, 11528331800768),(14, 7, 6014498867312),(13, 7, 6014498867312),(12, 3, 4429571690308),(11, 10, -30550715903840),(10, 2, -13713618873128),(9, 4, -8427237746256),(8, 1, -6858199713508),(7, 4, -8427237746256),(6, 1, -6858199713508),(5, 3, -1574599140524),(4, 2, 5281515157568),(3, 1, 2640062440312),(2, 1, -6859242421216),(1, 1, -6859937559688),(0, 1, -6860285128924)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[16,17,33,38]⟩]
def batchB001 : List Choice := [⟨3,54,[1,2,3,20,25,33,34,42,43,51]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,13,[1,2,10]⟩,⟨15,0,[]⟩,⟨19,13,[1,2,10]⟩,⟨23,0,[]⟩,⟨27,4,[1]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def batchB013 : List Choice := [⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB013))⟩
end NOTTKernel.R10816

namespace NOTTKernel.R10816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10816

namespace NOTTKernel.R10816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10816

namespace NOTTKernel.R10816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10816

namespace NOTTKernel.R10816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10816

namespace NOTTKernel.R10816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10816

namespace NOTTKernel.R10816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10816

namespace NOTTKernel.R10816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB013))
end NOTTKernel.R10816

namespace NOTTKernel.R10816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10816
