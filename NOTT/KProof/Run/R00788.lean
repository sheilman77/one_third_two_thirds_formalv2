import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,61],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058554276775,[],[[293389857890300000,4,1,2],[35330507105490000,7,4,5],[176652535527450000000,25,6,20,157],[83648966820000000,1,0],[83648966820000000,1,1],[83648966820000000,1,2],[83648966820000000,1,3],[83648966820000000,1,4],[83648966820000000,1,5],[83648966820000000,1,6]]⟩
def wire : List Int := (([7,4,-25730270009823,24,0,0,0,3805192803865,0,0,1,1,1,4010415723728,0,1,0,-205222919863,2,1,1,649341511736,0,1,0,3155851292129,3,2,1,854564431599,0,2,2,-410445839726,1,6311702584258,5,2,1,7600501343512,0,1,1,-7180171239568,7,3,1,4444650051383] ++ [0,2,5,9467553876387,3,-10770256859352,9,2,1,4002050827046,0,1,1,16729793364,11,3,1,846199534917,0,2,9,9467553876387,3,25094690046,13,3,1,7592136446830,0,2,9,-10770256859352,5,25094690046,15,4,1,4436285154701,0,3,13,12623405168516,11,-14360342479136,7,33459586728,21,3]) ++ ([1,3180945982175,0,1,5,13258666084011,23,4,1,25094690046,0,2,21,12623405168516,7,17678221445348,29,4,1,3172581085493,0,2,21,33459586728,13,17678221445348,31,5,1,16729793364,0,3,29,15779256460645,23,41824483410,15,22097776806685,37,3,1,11125187157379,0,1,5,-10574057441601,39,4] ++ ([1,7969335865250,0,2,37,12623405168516,7,-14098743255468,45,4,1,11116822260697,0,2,37,33459586728,13,-14098743255468,47,5,1,7960970968568,0,3,45,15779256460645,39,41824483410,15,-17623429069335,53,4,1,6705631796042,0,2,37,17678221445348,21,-14098743255468,55,5,1,3549780503913,0,3,53,15779256460645] ++ [39,22097776806685,23,-17623429069335,61,5,1,6697266899360,0,3,53,41824483410,45,22097776806685,29,-17623429069335,63,6,1,3541415607231,0,4,61,18935107752774,55,50189380092,47,26517332168022,31,-21148114883202,125,6,1,3155851292129,0,1,61,21248493643386,127,7,1,0,0,2,125,22090959044903,63,24789909250617])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,125,127],24,127,-25730270009823,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3805192803865,0,13336988889224,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,125,127]⟩] [⟨1,4010415723728,0,16903286021079,[(0, -205222919863)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,125,127]⟩]) (HAppend.hAppend [⟨2,649341511736,0,10181137597095,[(0, 3155851292129)],[2,3,7,11,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend [⟨3,854564431599,0,10591583436821,[(2, -410445839726),(1, 6311702584258)],[3,7,11,15,23,31,39,47,55,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7600501343512,0,29565690103352,[(1, -7180171239568)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4444650051383,0,21361840296173,[(5, 9467553876387),(3, -10770256859352)],[7,15,23,31,39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4002050827046,0,20846782571351,[(1, 16729793364)],[9,11,13,15,29,31,45,47,61,63,125,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,846199534917,0,11379228694964,[(9, 9467553876387),(3, 25094690046)],[11,15,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,7592136446830,0,37099272273408,[(9, -10770256859352),(5, 25094690046)],[13,15,29,31,45,47,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4436285154701,0,25739571174100,[(13, 12623405168516),(11, -14360342479136),(7, 33459586728)],[15,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,3180945982175,0,16307024019341,[(5, 13258666084011)],[21,23,29,31,53,55,61,63,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,25094690046,0,3683618850825,[(21, 12623405168516),(7, 17678221445348)],[23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3172581085493,0,19421050828060,[(21, 33459586728),(13, 17678221445348)],[29,31,61,63,125,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,16729793364,0,3641794367415,[(29, 15779256460645),(23, 41824483410),(15, 22097776806685)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,11125187157379,0,58297576536702,[(5, -10574057441601)],[37,39,45,47,53,55,61,63,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,7969335865250,0,46937875437394,[(37, 12623405168516),(7, -14098743255468)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,11116822260697,0,65437229494974,[(37, 33459586728),(13, -14098743255468)],[45,47,61,63,125,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,7960970968568,0,51307241418639,[(45, 15779256460645),(39, 41824483410),(15, -17623429069335)],[47,63,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6705631796042,0,40619355091354,[(37, 17678221445348),(21, -14098743255468)],[53,55,61,63,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,3549780503913,0,24840098630709,[(53, 15779256460645),(39, 22097776806685),(23, -17623429069335)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6697266899360,0,43339452688289,[(53, 41824483410),(45, 22097776806685),(29, -17623429069335)],[61,63,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨21,3541415607231,0,24789909250617,[(61, 18935107752774),(55, 50189380092),(47, 26517332168022),(31, -21148114883202)],[63,127]⟩] (List.replicate 61 (default : Site)))) (HAppend.hAppend [⟨22,3155851292129,0,22090959044903,[(61, 21248493643386)],[125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,0,0,0,[(125, 22090959044903),(63, 24789909250617)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,125]⟩
def initial : Sparse.Cells := [(23, 56, 333931863332232),(22, 8, -72352623272906),(21, 48, -960358829783702),(20, 8, -242340572419994),(19, 10, -213667370253792),(18, 2, -59967241506218),(17, 15, -630595909884396),(16, 3, -141633338009945),(15, 4, -161159825123162),(14, 1, -43689721610855),(13, 15, -106275992320932),(12, 3, -54246685082701),(11, 4, -41996207495102),(10, 1, -19856998085243),(9, 8, -234320381512184),(8, 2, -69779589474882),(7, 3, -59009674782691),(6, 1, -25918763136322),(5, 3, -87797278914419),(4, 1, -33115664169254),(3, 2, -42608654902848),(2, 1, -22574418717694),(1, 1, -25935492929686),(0, 1, -25730270009823)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,24,[]⟩,⟨2,48,[]⟩]
def batchB002 : List Choice := [⟨3,22,[]⟩,⟨5,6,[]⟩,⟨7,6,[]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00788

namespace NOTTKernel.R00788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00788

namespace NOTTKernel.R00788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00788

namespace NOTTKernel.R00788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00788

namespace NOTTKernel.R00788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00788

namespace NOTTKernel.R00788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00788

namespace NOTTKernel.R00788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00788

namespace NOTTKernel.R00788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,61],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00788
