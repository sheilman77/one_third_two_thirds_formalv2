import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,111],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038765956208,[],[[4669385322980000,12,4,6],[266530733851000000000,25,7,20,173],[48457445260000000,1,0],[48457445260000000,1,1],[48457445260000000,1,2],[48457445260000000,1,3],[48457445260000000,1,4],[48457445260000000,1,5],[48457445260000000,1,6],[48457445260000000,1,7]]⟩
def wire : List Int := (([8,4,-39965142257903,23,0,0,0,5369380633228,0,0,1,1,1,5364534888702,0,1,0,4845744526,2,1,1,5364534888702,0,1,0,4845744526,3,2,1,5359689144176,0,2,2,9691489052,1,9691489052,5,2,1,5359689144176,0,1,1,9691489052,7,3,1,5354843399650] ++ [0,2,5,14537233578,3,14537233578,9,2,1,5359689144176,0,1,1,9691489052,11,3,1,5354843399650,0,2,9,14537233578,3,14537233578,13,3,1,5354843399650,0,2,9,14537233578,5,14537233578,15,4,1,5349997655124,0,3,13,19382978104,11,19382978104,7,19382978104,23,4]) ++ ([1,680612332144,0,1,7,18696924270024,31,5,1,675766587618,0,2,23,24228722630,15,23371155337530,39,4,1,5349997655124,0,1,7,19382978104,47,5,1,5345151910598,0,2,39,24228722630,15,24228722630,55,5,1,675766587618,0,2,39,23371155337530,23,24228722630,63,6,1,670920843092] ++ ([0,3,55,29074467156,47,28045386405036,31,29074467156,75,4,1,10019382978104,0,1,11,-18658158313816,79,5,1,10014537233578,0,2,75,24228722630,15,-23322697892270,95,6,1,5340306166072,0,2,79,28045386405036,31,-27987237470724,111,6,1,10009691489052,0,2,79,29074467156,47,-27987237470724,127,7] ++ [1,5335460421546,0,3,111,32719617472542,95,33920211682,63,-32651777049178,239,7,1,4674231067506,0,1,111,37348222950822,255,8,1,0,0,2,239,37393848540048,127,42683683372368])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239,255],23,255,-39965142257903,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5369380633228,0,28811208250156,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] [⟨1,5364534888702,0,28806362505630,[(0, 4845744526)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5364534888702,0,28806362505630,[(0, 4845744526)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,5359689144176,0,28796671016578,[(2, 9691489052),(1, 9691489052)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5359689144176,0,28796671016578,[(1, 9691489052)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5354843399650,0,28782133783000,[(5, 14537233578),(3, 14537233578)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5359689144176,0,33466056339558,[(1, 9691489052)],[9,11,13,15,31,47,63,75,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5354843399650,0,33451519105980,[(9, 14537233578),(3, 14537233578)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5354843399650,0,33451519105980,[(9, 14537233578),(5, 14537233578)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5349997655124,0,33432136127876,[(13, 19382978104),(11, 19382978104),(7, 19382978104)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,680612332144,0,10085209512976,[(7, 18696924270024)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,675766587618,0,10060980790346,[(23, 24228722630),(15, 23371155337530)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5349997655124,0,33432136127876,[(7, 19382978104)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5345151910598,0,38077292728226,[(39, 24228722630),(15, 24228722630)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,675766587618,0,10060980790346,[(39, 23371155337530),(23, 24228722630)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,670920843092,0,10031906323190,[(55, 29074467156),(47, 28045386405036),(31, 29074467156)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,10019382978104,0,70787218711716,[(11, -18658158313816)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,10014537233578,0,70762989989086,[(75, 24228722630),(15, -23322697892270)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5340306166072,0,42717603584050,[(79, 28045386405036),(31, -27987237470724)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,10009691489052,0,74742071490870,[(79, 29074467156),(47, -27987237470724)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5335460421546,0,42683683372368,[(111, 32719617472542),(95, 33920211682),(63, -32651777049178)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,4674231067506,0,37393848540048,[(111, 37348222950822)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 37393848540048),(127, 42683683372368)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(22, 94, 351806910345842),(21, 22, -606320958896410),(20, 72, -2937762001449300),(19, 22, -1427981863814494),(18, 22, -876994395702854),(17, 11, -681625053785103),(16, 3, -175782678313689),(15, 28, -439113813607896),(14, 6, -113281332819618),(13, 11, -438817016990143),(12, 3, -119750054437929),(11, 11, -196008980195183),(10, 3, -63717430562169),(9, 8, -319333478501144),(8, 2, -79872135581494),(7, 3, -119808203372241),(6, 1, -39950605024325),(5, 3, -119808203372241),(4, 1, -39950605024325),(3, 2, -79901210048650),(2, 1, -39960296513377),(1, 1, -39960296513377),(0, 1, -39965142257903)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,22,[]⟩,⟨2,19,[]⟩,⟨3,18,[]⟩,⟨5,18,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,18,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩]
def batchB016 : List Choice := [⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB016))⟩
end NOTTKernel.R01057

namespace NOTTKernel.R01057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01057

namespace NOTTKernel.R01057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01057

namespace NOTTKernel.R01057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01057

namespace NOTTKernel.R01057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01057

namespace NOTTKernel.R01057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01057

namespace NOTTKernel.R01057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01057

namespace NOTTKernel.R01057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB016))
end NOTTKernel.R01057

namespace NOTTKernel.R01057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,111],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01057
