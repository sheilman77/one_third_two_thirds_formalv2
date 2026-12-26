import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,127,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053234638155,[],[[52239946508740000,8,7,8],[477600534912600000,6,8],[59149597950000000,1,0],[59149597950000000,1,1],[59149597950000000,1,2],[59149597950000000,1,3],[59149597950000000,1,4],[59149597950000000,1,5],[59149597950000000,1,6],[59149597950000000,1,7],[59149597950000000,1,8]]⟩
def wire : List Int := (([9,7,-38599270130861,18,0,0,0,4829239987280,0,0,1,1,0,4823325027485,0,1,0,5914959795,2,1,0,4823325027485,0,1,0,5914959795,3,2,1,4817410067690,0,2,2,11829919590,1,11829919590,5,2,1,5261578565159,0,1,1,-876507075348,7,3,1,5255663605364] ++ [0,2,5,17744879385,3,-1314760613022,15,4,1,5249748645569,0,1,7,23659839180,31,5,1,5243833685774,0,1,15,29574798975,63,6,1,5237918725979,0,1,31,35489758770,127,7,1,5232003766184,0,1,63,41404718565,255,8,1,2094155515,0,1,127,41839276885352,261,3]) ++ ([1,5259484409644,0,1,5,6282466545,263,4,1,5253569449849,0,2,261,23659839180,7,8376622060,271,5,1,5247654490054,0,2,263,29574798975,15,10470777575,287,6,1,5241739530259,0,2,271,35489758770,31,12564933090,319,7,1,5235824570464,0,2,287,41404718565,63,14659088605,383,8] ++ [1,5229909610669,0,2,319,47319678360,127,16753244120,511,9,1,0,0,2,383,47069186496021,255,18847399635]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,255,261,263,271,287,319,383,511],18,511,-38599270130861,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4829239987280,0,40691237666840,[],[0,1,2,3,5,7,15,31,63,127,255,261,263,271,287,319,383,511]⟩] [⟨1,4823325027485,0,40685322707045,[(0, 5914959795)],[1,3,5,7,15,31,63,127,255,261,263,271,287,319,383,511]⟩]) (HAppend.hAppend [⟨2,4823325027485,0,40685322707045,[(0, 5914959795)],[2,3,7,15,31,63,127,255,263,271,287,319,383,511]⟩] [⟨3,4817410067690,0,40673492787455,[(2, 11829919590),(1, 11829919590)],[3,7,15,31,63,127,255,263,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5261578565159,0,42005998279862,[(1, -876507075348)],[5,7,15,31,63,127,255,261,263,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5255663605364,0,41988253400477,[(5, 17744879385),(3, -1314760613022)],[7,15,31,63,127,255,263,271,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5249748645569,0,41964593561297,[(7, 23659839180)],[15,31,63,127,255,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5243833685774,0,41935018762322,[(15, 29574798975)],[31,63,127,255,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5237918725979,0,41899529003552,[(31, 35489758770)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,5232003766184,0,41858124284987,[(63, 41404718565)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨10,2094155515,0,18847399635,[(127, 41839276885352)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5259484409644,0,47246635289871,[(5, 6282466545)],[261,263,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5253569449849,0,47222975450691,[(261, 23659839180),(7, 8376622060)],[263,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5247654490054,0,47193400651716,[(263, 29574798975),(15, 10470777575)],[271,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5241739530259,0,47157910892946,[(271, 35489758770),(31, 12564933090)],[287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5235824570464,0,47116506174381,[(287, 41404718565),(63, 14659088605)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,5229909610669,0,47069186496021,[(319, 47319678360),(127, 16753244120)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 47069186496021),(255, 18847399635)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,255,261,263,271,287,319,383]⟩
def initial : Sparse.Cells := [(17, 19, 126635338098148),(16, 16, -633191716943594),(15, 13, -515002830745079),(14, 10, -396482339291294),(13, 7, -277683477220394),(12, 4, -158659479170534),(11, 1, -39463579779869),(10, 3, 6663528906501),(9, 3, -118854301749555),(8, 3, -118978515905250),(7, 3, -119084985181560),(6, 3, -119173709578485),(5, 3, -119244689096025),(4, 1, -39469862246414),(3, 2, -77163050502952),(2, 1, -38593355171066),(1, 1, -38593355171066),(0, 1, -38599270130861)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10775

namespace NOTTKernel.R10775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10775

namespace NOTTKernel.R10775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10775

namespace NOTTKernel.R10775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10775

namespace NOTTKernel.R10775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10775

namespace NOTTKernel.R10775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10775

namespace NOTTKernel.R10775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10775
