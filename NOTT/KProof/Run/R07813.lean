import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005032016325,[],[[50000000000000000,7,3,4],[155411325503350000,26,7,20000,163707],[94588674496650000000,26,8,20,177],[5591129250000000,1,0],[5591129250000000,1,1],[5591129250000000,1,2],[5591129250000000,1,3],[5591129250000000,1,4],[5591129250000000,1,5],[5591129250000000,1,6],[5591129250000000,1,7],[5591129250000000,1,8]]⟩
def wire : List Int := (([9,1,-40550370883917,17,0,0,0,5005032016325,0,0,1,1,1,5004472903400,0,1,0,559112925,2,1,1,5004472903400,0,1,0,559112925,3,2,1,5003913790475,0,2,2,1118225850,1,1118225850,5,2,1,5003913790475,0,1,1,1118225850,7,3,1,6246104677550] ++ [0,2,5,-3726572661225,3,-3726572661225,15,4,1,2795564625,0,1,7,24973236451700,23,4,1,11245545564625,0,1,7,-19997763548300,31,5,1,5002236451700,0,2,23,31216545564625,15,-24997204435375,47,5,1,2236451700,0,1,15,2795564625,63,6,1,5001677338775,0,2,47,-29996645322450]) ++ ([31,3354677550,95,6,1,5001677338775,0,1,31,3354677550,127,7,1,5001118225850,0,2,95,3913790475,63,3913790475,191,7,1,1892891715783,0,1,63,21761499360944,255,8,1,1892332602858,0,2,191,4472903400,127,24870284983936,383,8,1,3108785622992,0,1,127,15138660822864,511,9] ++ [1,0,0,2,383,27979070606928,255,17030993425722]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,383,511],17,511,-40550370883917,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5005032016325,0,30051457061491,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,5004472903400,0,30050897948566,[(0, 559112925)],[1,3,5,7,15,23,31,47,63,95,127,191,255,383,511]⟩] [⟨2,5004472903400,0,30050897948566,[(0, 559112925)],[2,3,7,15,23,31,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5003913790475,0,30049779722716,[(2, 1118225850),(1, 1118225850)],[3,7,15,23,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5003913790475,0,30049779722716,[(1, 1118225850)],[5,7,15,23,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6246104677550,0,33776352383941,[(5, -3726572661225),(3, -3726572661225)],[7,15,23,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,2795564625,0,8803115932241,[(7, 24973236451700)],[15,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,11245545564625,0,70016865932241,[(7, -19997763548300)],[23,31,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5002236451700,0,38800320367616,[(23, 31216545564625),(15, -24997204435375)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2236451700,0,8800320367616,[(15, 2795564625)],[47,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5001677338775,0,38796965690066,[(47, -29996645322450),(31, 3354677550)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,5001677338775,0,41905192200133,[(31, 3354677550)],[95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,5001118225850,0,41901278409658,[(95, 3913790475),(63, 3913790475)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,1892891715783,0,17035466329122,[(63, 21761499360944)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,1892332602858,0,17030993425722,[(191, 4472903400),(127, 24870284983936)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,3108785622992,0,27979070606928,[(127, 15138660822864)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 27979070606928),(255, 17030993425722)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(16, 39, 20677201529406),(15, 15, -384843073487295),(14, 24, -422909626304547),(13, 9, -184081171363932),(12, 15, -611922985830255),(11, 6, -232047027074952),(10, 9, -379934665612428),(9, 3, -57897702570126),(8, 6, -232067155140252),(7, 3, -192819089264001),(6, 3, -57906089264001),(5, 3, -132825798619101),(4, 1, -40548693545142),(3, 2, -81097387090284),(2, 1, -40549811770992),(1, 1, -40549811770992),(0, 1, -40550370883917)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,19,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,7,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB008 : List Choice := [⟨47,3,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R07813

namespace NOTTKernel.R07813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07813

namespace NOTTKernel.R07813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07813

namespace NOTTKernel.R07813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07813

namespace NOTTKernel.R07813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07813

namespace NOTTKernel.R07813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07813

namespace NOTTKernel.R07813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R07813

namespace NOTTKernel.R07813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07813
