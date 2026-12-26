import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036578937159,[],[[48782867456950000,7,5,6],[121713254305000,28,4,6,3],[25000000000000000000,32,8,200,1849,9245,3],[40643263510000000,1,0],[40643263510000000,1,1],[40643263510000000,1,2],[40643263510000000,1,3],[40643263510000000,1,4],[40643263510000000,1,5],[40643263510000000,1,6],[40643263510000000,1,7],[40643263510000000,1,8]]⟩
def wire : List Int := (([9,7,-44666350914215,20,0,0,0,5036578937158,0,0,1,1,0,5032514610807,0,1,0,4064326351,2,1,0,5032514610807,0,1,0,4064326351,3,2,1,5028450284456,0,2,2,8128652702,1,8128652702,5,2,1,5028450284456,0,1,1,8128652702,7,3,1,5024385958105] ++ [0,2,5,12192979053,3,12192979053,15,4,1,6232819802397,0,1,7,-4833735377168,31,5,1,6107042221741,0,1,15,628887903280,47,5,1,137970559709,0,1,15,30474246213440,63,6,1,12192979053,0,2,47,754665483936,31,36569095456128,79,5,1,11228755476046,0,1,15,-24979678368245]) ++ ([95,6,1,11102977895390,0,2,79,754665483936,31,-29975614041894,111,6,1,5133906233358,0,2,79,36569095456128,47,-29975614041894,127,7,1,5008128652702,0,3,111,880443064592,95,42663944698816,63,-34971549715543,159,6,1,6102977895390,0,1,31,24385958106,191,7,1,8128652702,0,2,159,42663944698816] ++ [63,28450284457,223,7,1,11098913569039,0,2,159,-34971549715543,95,28450284457,255,8,1,5004064326351,0,3,223,48758793941504,191,-39967485389192,127,32514610808,479,8,1,6094849242688,0,1,223,40032514610808,511,9,1,0,0,2,479,54853643184192,255,45036578937159]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,479,511],20,511,-44666350914215,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5036578937158,0,31517106110738,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] [⟨1,5032514610807,0,31513041784387,[(0, 4064326351)],[1,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,5032514610807,0,31513041784387,[(0, 4064326351)],[2,3,7,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] [⟨3,5028450284456,0,31504913131685,[(2, 8128652702),(1, 8128652702)],[3,7,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5028450284456,0,31504913131685,[(1, 8128652702)],[5,7,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5024385958105,0,31492720152632,[(5, 12192979053),(3, 12192979053)],[7,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6232819802397,0,36326455529800,[(7, -4833735377168)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,6107042221741,0,41666639288552,[(15, 628887903280)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,137970559709,0,5852209316360,[(15, 30474246213440)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,12192979053,0,5097543832424,[(47, 754665483936),(31, 36569095456128)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,11228755476046,0,82518632068687,[(15, -24979678368245)],[79,95,111,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,11102977895390,0,87733038246783,[(79, 754665483936),(31, -29975614041894)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5133906233358,0,45949536612559,[(79, 36569095456128),(47, -29975614041894)],[111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5008128652702,0,45069093547967,[(111, 880443064592),(95, 42663944698816),(63, -34971549715543)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,6102977895390,0,47733038246783,[(31, 24385958106)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,8128652702,0,5069093547967,[(159, 42663944698816),(63, 28450284457)],[191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,11098913569039,0,93795372878663,[(159, -34971549715543),(95, 28450284457)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5004064326351,0,45036578937159,[(223, 48758793941504),(191, -39967485389192),(127, 32514610808)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨18,6094849242688,0,54853643184192,[(223, 40032514610808)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(479, 54853643184192),(255, 45036578937159)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(19, 45, 269263787736375),(18, 9, -348488014426719),(17, 36, -1497247828232358),(16, 9, -708780645923991),(15, 9, -109878260441793),(14, 3, -146467279415673),(13, 18, -758295961831926),(12, 6, -260590054221375),(11, 6, -457569419068431),(10, 3, -223366136104566),(9, 6, -91573516829310),(8, 3, -57004362359511),(7, 3, -146540437289991),(6, 3, -148427100999831),(5, 3, -133925894868327),(4, 1, -44654157935162),(3, 2, -89308315870324),(2, 1, -44662286587864),(1, 1, -44662286587864),(0, 1, -44666350914215)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,63,[]⟩]
def batchB001 : List Choice := [⟨5,63,[]⟩]
def batchB002 : List Choice := [⟨7,46,[]⟩,⟨15,27,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩]
def batchB006 : List Choice := [⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R10583

namespace NOTTKernel.R10583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10583

namespace NOTTKernel.R10583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10583

namespace NOTTKernel.R10583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10583

namespace NOTTKernel.R10583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10583

namespace NOTTKernel.R10583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10583

namespace NOTTKernel.R10583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10583

namespace NOTTKernel.R10583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10583

namespace NOTTKernel.R10583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R10583

namespace NOTTKernel.R10583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10583
