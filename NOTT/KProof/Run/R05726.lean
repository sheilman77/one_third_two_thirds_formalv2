import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001671523151,[],[[781511653424100000,0,4,5],[128992327018800000,0,6,7],[894960195570000000,27,8688],[2089403940000000,1,0],[2089403940000000,1,1],[2089403940000000,1,2],[2089403940000000,1,3],[2089403940000000,1,4],[2089403940000000,1,5],[2089403940000000,1,6],[2089403940000000,1,7]]⟩
def wire : List Int := (([8,6,-10823561097523,23,0,0,0,896631718722,-5369761173420,0,1,1,0,896422778328,-5369761173420,1,0,208940394,2,1,1,896422778328,0,1,0,208940394,3,2,1,896213837934,0,2,2,417880788,1,417880788,5,2,1,896213837934,-5369761173420,1,1,417880788,7,3,1,896004897540] ++ [0,2,5,626821182,3,626821182,9,2,1,896213837934,-5369761173420,1,1,417880788,11,3,1,896004897540,0,2,9,626821182,3,626821182,13,3,1,896004897540,-5369761173420,2,9,626821182,5,626821182,15,4,1,895795957146,0,3,13,835761576,11,835761576,7,835761576,23,4]) ++ ([1,895795957146,0,1,7,835761576,31,5,1,895587016752,0,2,23,1044701970,15,1044701970,39,4,1,895795957146,0,1,7,7815952295817,47,5,1,895587016752,0,2,39,1044701970,15,7816161236211,55,5,1,895587016752,0,2,39,1044701970,23,1044701970,63,6,1,895378076358] ++ ([0,3,55,1253642364,47,1253642364,31,1253642364,75,4,1,895795957146,0,1,11,835761576,79,5,1,895587016752,0,2,75,1044701970,15,1044701970,95,6,1,895378076358,0,2,79,1253642364,31,1253642364,111,6,1,895378076358,0,2,79,7816370176605,47,1253642364,127,7] ++ [1,895169135964,0,3,111,1462582758,95,1462582758,63,1462582758,191,7,1,208940394,0,1,63,7556107221936,255,8,1,0,0,2,191,1671523152,127,7161353087712])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191,255],23,255,-10823561097523,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,896631718722,-5369761173420,7167203418744,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] [⟨1,896422778328,-5369761173420,7166994478350,[(0, 208940394)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,896422778328,0,7166994478350,[(0, 208940394)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,896213837934,0,7166576597562,[(2, 417880788),(1, 417880788)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,896213837934,-5369761173420,7166576597562,[(1, 417880788)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,896004897540,0,7165949776380,[(5, 626821182),(3, 626821182)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,896213837934,-5369761173420,7166576597562,[(1, 417880788)],[9,11,13,15,31,47,63,75,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,896004897540,0,7165949776380,[(9, 626821182),(3, 626821182)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,896004897540,-5369761173420,7165949776380,[(9, 626821182),(5, 626821182)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,895795957146,0,7165114014804,[(13, 835761576),(11, 835761576),(7, 835761576)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,895795957146,0,7165114014804,[(7, 835761576)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,895587016752,0,7164069312834,[(23, 1044701970),(15, 1044701970)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,895795957146,0,7165114014804,[(7, 7815952295817)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,895587016752,0,7164069312834,[(39, 1044701970),(15, 7816161236211)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,895587016752,0,7164069312834,[(39, 1044701970),(23, 1044701970)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,895378076358,0,7162815670470,[(55, 1253642364),(47, 1253642364),(31, 1253642364)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,895795957146,0,7165114014804,[(11, 835761576)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,895587016752,0,7164069312834,[(75, 1044701970),(15, 1044701970)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,895378076358,0,7162815670470,[(79, 1253642364),(31, 1253642364)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,895378076358,0,7162815670470,[(79, 7816370176605),(47, 1253642364)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,895169135964,0,7161353087712,[(111, 1462582758),(95, 1462582758),(63, 1462582758)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,208940394,0,1671523152,[(63, 7556107221936)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 1671523152),(127, 7161353087712)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(22, 100, 36179024923454),(21, 28, 18045779914610),(20, 72, -497530979954676),(19, 22, -66089249930176),(18, 22, -238021813683478),(17, 11, -119024696907743),(16, 3, -32464415080749),(15, 28, -193525222299598),(14, 6, -41477212346955),(13, 11, -33058415031092),(12, 3, -9019065478026),(11, 11, -119024696907743),(10, 3, -32464415080749),(9, 8, -86571773548664),(8, 2, -32384137257158),(7, 3, -32466922365477),(6, 1, -16192695449761),(5, 3, -32466922365477),(4, 1, -16192695449761),(3, 2, -21645868552682),(2, 1, -10823352157129),(1, 1, -16193113330549),(0, 1, -16193322270943)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,51,[]⟩,⟨3,34,[]⟩]
def batchB002 : List Choice := [⟨5,60,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,59,[]⟩,⟨11,16,[]⟩,⟨13,14,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB007))⟩
end NOTTKernel.R05726

namespace NOTTKernel.R05726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05726

namespace NOTTKernel.R05726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05726

namespace NOTTKernel.R05726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05726

namespace NOTTKernel.R05726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05726

namespace NOTTKernel.R05726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05726

namespace NOTTKernel.R05726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05726

namespace NOTTKernel.R05726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05726

namespace NOTTKernel.R05726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB007))
end NOTTKernel.R05726

namespace NOTTKernel.R05726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05726
