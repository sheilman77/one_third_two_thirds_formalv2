import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002492731865,[],[[268080279298000000,0,2,3],[686032210801900000,0,3,4],[45887509900100000,6,4],[4985463730000000,1,0],[4985463730000000,1,1],[4985463730000000,1,2],[4985463730000000,1,3],[4985463730000000,1,4]]⟩
def wire : List Int := ([5,3,-6369423185326,12,0,0,0,504043215073,0,0,1,1,1,503544668700,0,1,0,498546373,3,2,1,503046122327,0,1,1,997092746,7,3,1,502547575954,0,1,3,1495639119,11,3,1,502547575954,0,1,3,2682298432099,15,4,1,502049029581,0,2] ++ ([11,1994185492,7,1994185492,16,1,1,1994185492,0,1,0,7362371137600,17,2,1,1495639119,0,2,16,997092746,1,7864420167181,19,3,1,997092746,0,2,17,1495639119,3,8366469196762,23,4,1,498546373,0,2,19,1994185492,7,8868518226343,27,4,1,498546373,0,2] ++ [19,2682796978472,11,2008196118324,31,5,1,0,0,3,27,2492731865,23,2492731865,15,2510245147905]))
def view : Image := ⟨[0,1,3,7,11,15,16,17,19,23,27,31],12,31,-6369423185326,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,504043215073,0,2515230611635,[],[0,1,3,7,11,15,16,17,19,23,27,31]⟩] [⟨1,503544668700,0,2514732065262,[(0, 498546373)],[1,3,7,11,15,17,19,23,27,31]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,503046122327,0,2513734972516,[(1, 997092746)],[3,7,11,15,19,23,27,31]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,502547575954,0,2512239333397,[(3, 1495639119)],[7,15,23,31]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨4,502547575954,0,2010688850189,[(3, 2682298432099)],[11,15,27,31]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,502049029581,0,2510245147905,[(11, 1994185492),(7, 1994185492)],[15,31]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1994185492,0,6979649222,[(0, 7362371137600)],[16,17,19,23,27,31]⟩] [⟨7,1495639119,0,5982556476,[(16, 997092746),(1, 7864420167181)],[17,19,23,27,31]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,997092746,0,4486917357,[(17, 1495639119),(3, 8366469196762)],[19,23,27,31]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,498546373,0,2492731865,[(19, 1994185492),(7, 8868518226343)],[23,31]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,498546373,0,2492731865,[(19, 2682796978472),(11, 2008196118324)],[27,31]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,0,0,0,[(27, 2492731865),(23, 2492731865),(15, 2510245147905)],[31]⟩])))))).toArray,[1,3,7,11,15,16,17,19,23,27]⟩
def initial : Sparse.Cells := [(11, 10, 12853333319963),(10, 4, 10861931441673),(9, 4, 6999042377772),(8, 3, 4490973502041),(7, 2, 2489440573248),(6, 1, 992947952274),(5, 2, -10048072650212),(4, 1, -3685629114108),(3, 1, -6366431907088),(2, 1, -6367927546207),(1, 1, -6368924638953),(0, 1, -6369423185326)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,74,[1,2,12,13,20,22,23,25,27,29,30,31,33,39,41,42,44,46,48,49,50,52,53,55,56,57,59,60,61,63,64,67,68,70,71,72,73]⟩]
def batchB001 : List Choice := [⟨3,37,[1,10,12,14,15,16,18,22,23,24,26,27,30,31,33,34,35,36]⟩,⟨7,14,[1,5,6,7,8,10,11,12,13]⟩,⟨11,10,[1,2,5,7,8,9]⟩,⟨15,5,[1,2,3,4]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R11001

namespace NOTTKernel.R11001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11001

namespace NOTTKernel.R11001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11001

namespace NOTTKernel.R11001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11001

namespace NOTTKernel.R11001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11001

namespace NOTTKernel.R11001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11001

namespace NOTTKernel.R11001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R11001

namespace NOTTKernel.R11001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11001
