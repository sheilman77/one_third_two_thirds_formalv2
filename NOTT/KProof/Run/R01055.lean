import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,79],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039448453104,[],[[47346044805900000,4,5,6],[17399671466000000000,5,3,6],[4526539551941000,12,4,6],[249130016426700000000,25,7,20,173],[49310566380000000,1,0],[49310566380000000,1,1],[49310566380000000,1,2],[49310566380000000,1,3],[49310566380000000,1,4],[49310566380000000,1,5],[49310566380000000,1,6],[49310566380000000,1,7]]⟩
def wire : List Int := (([8,4,-36969616146220,25,0,0,0,5022048781636,0,0,1,1,1,5034517396464,0,1,0,-12468614828,2,1,1,5017117724998,0,1,0,4931056638,3,2,1,5029586339826,0,2,2,-24937229656,1,9862113276,5,2,1,5029586339826,0,1,1,9862113276,7,3,1,5059123203807] ++ ([0,2,5,-88610591943,3,-88610591943,9,2,1,4994786996894,0,1,1,79460799140,11,3,1,5024323860875,0,2,9,-88610591943,3,15787436853,13,3,1,4989855940256,0,2,9,14793169914,5,119191198710,15,4,1,5053860724856,0,3,13,-256019138400,11,-118147455924,7,21049915804,23,4] ++ [1,527652595228,0,1,7,18125882434316,31,5,1,522390116277,0,2,23,26312394755,15,22657353042895,39,4,1,4546263778492,0,1,7,2051437701260,47,5,1,4541001299541,0,2,39,26312394755,15,2564297126575,55,5,1,14793169913,0,2,39,22657353042895,23,2564297126575,63,6,1,9530690962])) ++ ([0,3,55,31574873706,47,27188823651474,31,3077156551890,75,4,1,10002324555085,0,1,11,-19912002776840,79,5,1,10031861419066,0,2,75,-147684319905,15,-24890003471050,95,6,1,5500390810487,0,2,79,27188823651474,31,-29868004165260,111,6,1,9519001993751,0,2,79,3077156551890,47,-29868004165260,127,7] ++ ([1,4987531385172,0,3,111,31720294260053,95,3590015977205,63,-34846004859470,207,6,1,5044330033894,0,1,79,29925188311032,223,7,1,512859425315,0,2,207,31720294260053,95,34912719696204,239,7,1,4531470608579,0,2,207,3590015977205,111,34912719696204,255,8,1,0,0,3,239,36251764868632,223,4102875402520] ++ [127,39900251081376])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255],25,255,-36969616146220,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5022048781636,0,25667383891542,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] [⟨1,5034517396464,0,25697252177836,[(0, -12468614828)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,5017117724998,0,25662452834904,[(0, 4931056638)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,5029586339826,0,25687390064560,[(2, -24937229656),(1, 9862113276)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5029586339826,0,25687390064560,[(1, 9862113276)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5059123203807,0,25776000656503,[(5, -88610591943),(3, -88610591943)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4994786996894,0,30547529848205,[(1, 79460799140)],[9,11,13,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5024323860875,0,30670608360767,[(9, -88610591943),(3, 15787436853)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4989855940256,0,30532736678291,[(9, 14793169914),(5, 119191198710)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5053860724856,0,30788755816691,[(13, -256019138400),(11, -118147455924),(7, 21049915804)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,527652595228,0,7650118222187,[(7, 18125882434316)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,522390116277,0,8131402773796,[(23, 26312394755),(15, 22657353042895)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,4546263778492,0,27743174138507,[(7, 2051437701260)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4541001299541,0,32243069873380,[(39, 26312394755),(15, 2564297126575)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,14793169913,0,5085821095612,[(39, 22657353042895),(23, 2564297126575)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,9530690962,0,5054246221906,[(55, 31574873706),(47, 27188823651474),(31, 3077156551890)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,10002324555085,0,65600673653700,[(11, -19912002776840)],[75,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,10031861419066,0,65748357973605,[(75, -147684319905),(15, -24890003471050)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5500390810487,0,39015595098724,[(79, 27188823651474),(31, -29868004165260)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,9519001993751,0,71164484564836,[(79, 3077156551890),(47, -29868004165260)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,4987531385172,0,39900251081376,[(111, 31720294260053),(95, 3590015977205),(63, -34846004859470)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨21,5044330033894,0,35823169662573,[(79, 29925188311032)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,512859425315,0,4102875402520,[(207, 31720294260053),(95, 34912719696204)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,4531470608579,0,36251764868632,[(207, 3590015977205),(111, 34912719696204)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 36251764868632),(223, 4102875402520),(127, 39900251081376)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(24, 138, 526037826565710),(23, 33, -872842494289467),(22, 33, -89213313552987),(21, 11, -337709119460420),(20, 72, -2716427572398924),(19, 22, -1342703383894790),(18, 22, -868507264269638),(17, 11, -666886190881772),(16, 3, -170657512977675),(15, 28, -306355613389012),(14, 6, -86202887866084),(13, 11, -381117869265948),(12, 3, -105045586286831),(11, 11, -172150087736220),(10, 3, -56822252087663),(9, 8, -296665597175982),(8, 2, -73740862241056),(7, 3, -110921504647155),(6, 1, -36902623961908),(5, 3, -111199899390611),(4, 1, -36972222647772),(3, 2, -73961844967010),(2, 1, -36964685089582),(1, 1, -36982084761048),(0, 1, -36969616146220)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,67,[]⟩]
def batchB001 : List Choice := [⟨2,54,[]⟩]
def batchB002 : List Choice := [⟨3,41,[]⟩,⟨5,39,[]⟩]
def batchB004 : List Choice := [⟨7,30,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩]
def batchB011 : List Choice := [⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB011)))⟩
end NOTTKernel.R01055

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01055

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01055

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01055

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01055

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01055

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01055

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01055

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01055

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB011)))
end NOTTKernel.R01055

namespace NOTTKernel.R01055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,79],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01055
