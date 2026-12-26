import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,15,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216017549959848281365206,[],[[6073558845850000000000000000,7,3,4],[500000000000000000,24,6,1214711769170000,8602688867880647],[1865401128354687664580000000,1,0],[1865401128354687664580000000,1,1],[1865401128354687664580000000,1,2],[1865401128354687664580000000,1,3],[1865401128354687664580000000,1,4],[1865401128354687664580000000,1,5],[1865401128354687664580000000,1,6]]⟩
def wire : List Int := ([7,0,-33802280602304,14,0,0,1,5010749717118,0,0,1,1,1,5009214043244,0,1,0,1535673874,3,2,1,6250428369370,0,1,1,-2482428652252,5,2,1,5007678369370,0,1,1,3071347748,7,3,1,6248892695496,0,2,5,-3723642978378,3,4607021622,11,3,1,6142695496] ++ ([0,1,3,18732857021622,15,4,1,4607021622,0,2,11,6142695496,7,24977142695496,19,3,1,11248892695496,0,1,3,-14995392978378,23,4,1,11247357021622,0,2,19,6142695496,7,-19993857304504,27,4,1,5004607021622,0,2,19,24977142695496,11,-19993857304504,31,5,1,5003071347748,0,3] ++ [27,7678369370,23,31221428369370,15,-24992321630630,47,5,1,3071347748,0,1,15,7678369370,63,6,1,5001535673874,0,2,47,-29990785956756,31,9214043244,127,7,1,0,0,1,63,35010749717118]))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,47,63,127],14,127,-33802280602304,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5010749717118,0,21285748868472,[],[0,1,3,5,7,11,15,19,23,27,31,47,63,127]⟩] (HAppend.hAppend [⟨1,5009214043244,0,21284213194598,[(0, 1535673874)],[1,3,5,7,11,15,19,23,27,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,6250428369370,0,23766641846850,[(1, -2482428652252)],[3,7,11,15,19,23,27,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,5007678369370,0,26281141846850,[(1, 3071347748)],[5,7,15,23,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,6248892695496,0,30004784825228,[(5, -3723642978378),(3, 4607021622)],[7,15,23,31,47,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨5,6142695496,0,5033784825228,[(3, 18732857021622)],[11,15,27,31,47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,4607021622,0,5027642129732,[(11, 6142695496),(7, 24977142695496)],[15,31,47,63,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,11248892695496,0,60004784825228,[(3, -14995392978378)],[19,23,27,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,11247357021622,0,66241392129732,[(19, 6142695496),(7, -19993857304504)],[23,31,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,5004607021622,0,35027642129732,[(19, 24977142695496),(11, -19993857304504)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5003071347748,0,35019963760362,[(27, 7678369370),(23, 31221428369370),(15, -24992321630630)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3071347748,0,5019963760362,[(15, 7678369370)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5001535673874,0,35010749717118,[(47, -29990785956756),(31, 9214043244)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,0,0,0,[(63, 35010749717118)],[127]⟩])))))).toArray,[0,1,3,5,7,11,15,19,23,27,31,47,63]⟩
def initial : Sparse.Cells := [(13, 11, 2260150927848),(12, 11, -382858095960450),(11, 3, -41366736482582),(10, 8, -251592713953552),(9, 2, -63845597727128),(8, 3, -165060021590692),(7, 1, -51278566559060),(6, 3, -41389771590692),(5, 1, -17550316559060),(4, 2, -73799883118120),(3, 1, -33797673580682),(2, 1, -36283173580682),(1, 1, -33800744928430),(0, 1, -33802280602304)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,66,[]⟩]
def batchB001 : List Choice := [⟨1,50,[]⟩,⟨3,23,[]⟩,⟨5,13,[]⟩]
def batchB004 : List Choice := [⟨7,8,[]⟩,⟨11,13,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R10913

namespace NOTTKernel.R10913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10913

namespace NOTTKernel.R10913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10913

namespace NOTTKernel.R10913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10913

namespace NOTTKernel.R10913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10913

namespace NOTTKernel.R10913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10913

namespace NOTTKernel.R10913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10913

namespace NOTTKernel.R10913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R10913

namespace NOTTKernel.R10913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,15,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10913
