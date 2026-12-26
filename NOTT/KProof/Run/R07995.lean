import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10086965504137,[],[[50000000000000000,7,7,8],[250000000000000000000,26,8,20,177],[96628337930000000,1,0],[96628337930000000,1,1],[96628337930000000,1,2],[96628337930000000,1,3],[96628337930000000,1,4],[96628337930000000,1,5],[96628337930000000,1,6],[96628337930000000,1,7],[96628337930000000,1,8]]⟩
def wire : List Int := (([9,1,-40012850616399,21,0,0,0,5086965504137,0,0,1,1,1,5077302670344,0,1,0,9662833793,2,1,1,5077302670344,0,1,0,9662833793,3,2,1,5067639836551,0,2,2,19325667586,1,19325667586,5,2,1,5067639836551,0,1,1,19325667586,7,3,1,6300727002758] ++ [0,2,5,-3699261498621,3,-3699261498621,15,4,1,6291064168965,0,1,7,38651335172,31,5,1,6281401335172,0,1,15,48314168965,63,6,1,6271738501379,0,1,31,57977002758,95,6,1,6271738501379,0,1,31,57977002758,127,7,1,6262075667586,0,2,95,67639836551,63,67639836551]) ++ ([191,7,1,19325667586,0,1,63,43766889836551,255,8,1,9662833793,0,2,191,77302670344,127,50019302670344,263,4,1,6291064168965,0,1,7,38651335172,271,5,1,6281401335172,0,2,263,48314168965,15,48314168965,287,6,1,6271738501379,0,2,271,57977002758,31,57977002758,319,7] ++ ([1,6262075667586,0,2,287,67639836551,63,67639836551,351,7,1,6262075667586,0,2,287,67639836551,95,67639836551,383,8,1,6252412833793,0,3,351,77302670344,319,77302670344,127,77302670344,447,8,1,9662833793,0,2,319,50019302670344,191,77302670344,511,9,1,0,0,3,447,86965504137] ++ [383,56271715504137,255,86965504137])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511],21,511,-40012850616399,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5086965504137,0,40405827520685,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] [⟨1,5077302670344,0,40396164686892,[(0, 9662833793)],[1,3,5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5077302670344,0,40396164686892,[(0, 9662833793)],[2,3,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] [⟨3,5067639836551,0,40376839019306,[(2, 19325667586),(1, 19325667586)],[3,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5067639836551,0,40376839019306,[(1, 19325667586)],[5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6300727002758,0,44076100517927,[(5, -3699261498621),(3, -3699261498621)],[7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6291064168965,0,44037449182755,[(7, 38651335172)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,6281401335172,0,43989135013790,[(15, 48314168965)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,6271738501379,0,43931158011032,[(31, 57977002758)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,6271738501379,0,50173908011032,[(31, 57977002758)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,6262075667586,0,50106268174481,[(95, 67639836551),(63, 67639836551)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,19325667586,0,164268174481,[(63, 43766889836551)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨12,9662833793,0,86965504137,[(191, 77302670344),(127, 50019302670344)],[255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6291064168965,0,50280199182755,[(7, 38651335172)],[263,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,6281401335172,0,50231885013790,[(263, 48314168965),(15, 48314168965)],[271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6271738501379,0,50173908011032,[(271, 57977002758),(31, 57977002758)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6262075667586,0,50106268174481,[(287, 67639836551),(63, 67639836551)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6262075667586,0,56349018174481,[(287, 67639836551),(95, 67639836551)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6252412833793,0,56271715504137,[(351, 77302670344),(319, 77302670344),(127, 77302670344)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,9662833793,0,86965504137,[(319, 50019302670344),(191, 77302670344)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 86965504137),(383, 56271715504137),(255, 86965504137)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(20, 54, 508155252831444),(19, 15, 79503171002235),(18, 30, -1301797157995530),(17, 12, -521646495242340),(16, 12, -521646495242340),(15, 9, -391843629960714),(14, 6, -261576948657024),(13, 3, -130933416835407),(12, 9, 40210602601341),(11, 3, 686126189415),(10, 6, -260823247621170),(9, 3, -130614543320238),(8, 3, -130614543320238),(7, 3, -130788474328512),(6, 3, -130933416835407),(5, 3, -131049370840923),(4, 1, -39983862115020),(3, 2, -79967724230040),(2, 1, -40003187782606),(1, 1, -40003187782606),(0, 1, -40012850616399)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07995

namespace NOTTKernel.R07995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07995

namespace NOTTKernel.R07995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07995

namespace NOTTKernel.R07995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07995

namespace NOTTKernel.R07995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07995

namespace NOTTKernel.R07995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07995

namespace NOTTKernel.R07995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07995
