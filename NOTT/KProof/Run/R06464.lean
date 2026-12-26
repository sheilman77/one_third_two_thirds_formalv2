import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10069410191779,[],[[25000000000000000,7,6,7],[2500000000000000000000,5,7,8],[2500000000000000,12,5,7],[2500000000000000000,27,9418],[77122435310000000,1,0],[77122435310000000,1,1],[77122435310000000,1,2],[77122435310000000,1,3],[77122435310000000,1,4],[77122435310000000,1,5],[77122435310000000,1,6],[77122435310000000,1,7],[77122435310000000,1,8]]⟩
def wire : List Int := (([9,6,-19742073829784,23,0,0,0,2569410191779,-15000000000000,0,1,1,0,2561697948248,-15000000000000,1,0,7712243531,2,1,1,2561697948248,0,1,0,7712243531,3,2,1,2553985704717,0,2,2,15424487062,1,15424487062,5,2,1,2553985704717,-15000000000000,1,1,15424487062,7,3,1,2546273461186] ++ [0,2,5,23136730593,3,23136730593,9,2,1,2553985704717,-15000000000000,1,1,15424487062,11,3,1,2546273461186,0,2,9,23136730593,3,23136730593,13,3,1,5667648461186,-15000000000000,2,9,-9340988269407,5,-9340988269407,15,4,1,5659936217655,0,3,13,30848974124,11,-12454651025876,7,-12454651025876,23,4]) ++ ([1,2538561217655,0,1,7,30848974124,31,5,1,5652223974124,0,2,23,-15568313782345,15,38561217655,55,5,1,30848974124,0,1,23,12538561217655,63,6,1,3144511730593,0,2,55,-18681976538814,31,15046273461186,95,6,1,2523136730593,0,1,31,18774523461186,127,7,1,15424487062,0,2] ++ ([95,17553985704717,63,21903610704717,141,4,1,5659936217655,-15000000000000,1,13,30848974124,143,5,1,5652223974124,0,2,141,38561217655,15,38561217655,159,6,1,5644511730593,0,2,143,46273461186,31,46273461186,191,7,1,3136799487062,0,2,159,17553985704717,63,53985704717,223,7,1,2515424487062,0,2] ++ [159,21903610704717,95,53985704717,255,8,1,7712243531,0,3,223,20061697948248,191,25032697948248,127,61697948248,511,9,1,0,0,1,255,69410191779])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,511],23,511,-19742073829784,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2569410191779,-15000000000000,15968425958895,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,511]⟩] [⟨1,2561697948248,-15000000000000,15960713715364,[(0, 7712243531)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,2561697948248,0,15960713715364,[(0, 7712243531)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,511]⟩] (HAppend.hAppend [⟨3,2553985704717,0,15945289228302,[(2, 15424487062),(1, 15424487062)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2553985704717,-15000000000000,15945289228302,[(1, 15424487062)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2546273461186,0,15922152497709,[(5, 23136730593),(3, 23136730593)],[7,15,23,31,55,63,95,127,143,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2553985704717,-15000000000000,24066664228302,[(1, 15424487062)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2546273461186,0,24043527497709,[(9, 23136730593),(3, 23136730593)],[11,15,31,63,95,127,143,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5667648461186,-15000000000000,36529027497709,[(9, -9340988269407),(5, -9340988269407)],[13,15,31,63,95,127,141,143,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5659936217655,0,36498178523585,[(13, 30848974124),(11, -12454651025876),(7, -12454651025876)],[15,31,63,95,127,143,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2538561217655,0,15891303523585,[(7, 30848974124)],[23,31,55,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5652223974124,0,36459617305930,[(23, -15568313782345),(15, 38561217655)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,30848974124,0,3352742305930,[(23, 12538561217655)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3144511730593,0,22034718844744,[(55, -18681976538814),(31, 15046273461186)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2523136730593,0,17685093844744,[(31, 18774523461186)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,15424487062,0,131108140027,[(95, 17553985704717),(63, 21903610704717)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,5659936217655,-15000000000000,42119553523585,[(13, 30848974124)],[141,143,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5652223974124,0,42080992305930,[(141, 38561217655),(15, 38561217655)],[143,159,191,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5644511730593,0,42034718844744,[(143, 46273461186),(31, 46273461186)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,3136799487062,0,25102108140027,[(159, 17553985704717),(63, 53985704717)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,2515424487062,0,20131108140027,[(159, 21903610704717),(95, 53985704717)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,7712243531,0,69410191779,[(223, 20061697948248),(191, 25032697948248),(127, 61697948248)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨22,0,0,0,[(255, 69410191779)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255]⟩
def initial : Sparse.Cells := [(22, 92, 691521520878212),(21, 92, 685135783234544),(20, 32, -353276567349312),(19, 35, -562892585382060),(18, 21, -664013826028293),(17, 10, -308633401768190),(16, 2, -88058152788948),(15, 25, 81643724727100),(14, 11, -149832408871963),(13, 14, -268268259018862),(12, 3, -21379170530457),(11, 11, -356352166945009),(10, 3, -58994854183422),(9, 8, -250960861155792),(8, 2, -88119850737196),(7, 3, -59087401105794),(6, 1, -34718937099191),(5, 3, -59087401105794),(4, 1, -34718937099191),(3, 2, -39437874198382),(2, 1, -19734361586253),(1, 1, -34734361586253),(0, 1, -34742073829784)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,14,[]⟩,⟨7,3,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06464

namespace NOTTKernel.R06464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06464

namespace NOTTKernel.R06464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06464

namespace NOTTKernel.R06464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06464

namespace NOTTKernel.R06464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06464

namespace NOTTKernel.R06464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06464

namespace NOTTKernel.R06464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06464
