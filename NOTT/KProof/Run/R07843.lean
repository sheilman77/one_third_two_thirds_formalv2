import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075918408183,[],[[50000000000000000,7,7,8],[250000000000000000000,26,8,20,177],[84353786870000000,1,0],[84353786870000000,1,1],[84353786870000000,1,2],[84353786870000000,1,3],[84353786870000000,1,4],[84353786870000000,1,5],[84353786870000000,1,6],[84353786870000000,1,7],[84353786870000000,1,8]]⟩
def wire : List Int := (([9,1,-39942591086120,23,0,0,0,5075918408183,0,0,1,1,1,5067483029496,0,1,0,8435378687,2,1,1,5067483029496,0,1,0,8435378687,3,2,1,5059047650809,0,2,2,16870757374,1,16870757374,5,2,1,5059047650809,0,1,1,16870757374,7,3,1,6293362272122] ++ [0,2,5,-3702943863939,3,-3702943863939,15,4,1,6284926893435,0,1,7,33741514748,23,4,1,6284926893435,0,1,7,33741514748,31,5,1,6276491514748,0,2,23,42176893435,15,42176893435,47,5,1,6276491514748,0,1,15,42176893435,63,6,1,6268056136061,0,2,47,50612272122]) ++ ([31,50612272122,127,7,1,6259620757374,0,1,63,59047650809,191,7,1,16870757374,0,1,63,43758297650809,255,8,1,8435378687,0,2,191,67483029496,127,50009483029496,263,4,1,6284926893435,0,1,7,33741514748,271,5,1,6276491514748,0,2,263,42176893435,15,42176893435,279,5] ++ ([1,6276491514748,0,2,263,42176893435,23,42176893435,287,6,1,6268056136061,0,3,279,50612272122,271,50612272122,31,50612272122,303,6,1,6268056136061,0,2,271,50612272122,47,50612272122,319,7,1,6259620757374,0,3,303,59047650809,287,59047650809,63,59047650809,383,8,1,6251185378687,0,2] ++ [319,67483029496,127,67483029496,447,8,1,8435378687,0,2,319,50009483029496,191,67483029496,511,9,1,0,0,3,447,75918408183,383,56260668408183,255,75918408183])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511],23,511,-39942591086120,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5075918408183,0,40350592040915,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] [⟨1,5067483029496,0,40342156662228,[(0, 8435378687)],[1,3,5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,5067483029496,0,40342156662228,[(0, 8435378687)],[2,3,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,5059047650809,0,40325285904854,[(2, 16870757374),(1, 16870757374)],[3,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5059047650809,0,40325285904854,[(1, 16870757374)],[5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6293362272122,0,44028229768793,[(5, -3702943863939),(3, -3702943863939)],[7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6284926893435,0,43994488254045,[(7, 33741514748)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6284926893435,0,43994488254045,[(7, 33741514748)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6276491514748,0,43952311360610,[(23, 42176893435),(15, 42176893435)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6276491514748,0,43952311360610,[(15, 42176893435)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6268056136061,0,43901699088488,[(47, 50612272122),(31, 50612272122)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,6259620757374,0,50085401437679,[(63, 59047650809)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,16870757374,0,143401437679,[(63, 43758297650809)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,8435378687,0,75918408183,[(191, 67483029496),(127, 50009483029496)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6284926893435,0,50237238254045,[(7, 33741514748)],[263,271,279,287,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6276491514748,0,50195061360610,[(263, 42176893435),(15, 42176893435)],[271,287,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6276491514748,0,50195061360610,[(263, 42176893435),(23, 42176893435)],[279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6268056136061,0,50144449088488,[(279, 50612272122),(271, 50612272122),(31, 50612272122)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6268056136061,0,50144449088488,[(271, 50612272122),(47, 50612272122)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6259620757374,0,50085401437679,[(303, 59047650809),(287, 59047650809),(63, 59047650809)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,6251185378687,0,56260668408183,[(319, 67483029496),(127, 67483029496)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,8435378687,0,75918408183,[(319, 50009483029496),(191, 67483029496)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 75918408183),(383, 56260668408183),(255, 75918408183)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(22, 108, 886835353117860),(21, 45, 239682714597540),(20, 45, -1951522535402460),(19, 36, -1563647417383824),(18, 9, -391443283203237),(17, 18, -782886566406474),(16, 6, -261265862434890),(15, 6, -261265862434890),(14, 3, -130759461897750),(13, 18, 62162235839016),(12, 9, 2381395654044),(11, 9, -390911854345956),(10, 9, -391443283203237),(9, 3, -130632931217445),(8, 6, -261265862434890),(7, 3, -130759461897750),(6, 3, -130759461897750),(5, 3, -130860686441994),(4, 1, -39917284950059),(3, 2, -79834569900118),(2, 1, -39934155707433),(1, 1, -39934155707433),(0, 1, -39942591086120)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07843

namespace NOTTKernel.R07843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07843

namespace NOTTKernel.R07843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07843

namespace NOTTKernel.R07843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07843

namespace NOTTKernel.R07843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07843

namespace NOTTKernel.R07843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07843

namespace NOTTKernel.R07843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07843
