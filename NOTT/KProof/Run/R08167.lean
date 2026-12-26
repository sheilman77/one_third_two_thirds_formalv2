import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,53],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003854748176,[],[[287665702215000000,0,3,4],[639972293246600000,0,4,5],[23112945826000000,0,5,6],[4929724306460000000,1,7],[4818435220000000,1,0],[4818435220000000,1,1],[4818435220000000,1,2],[4818435220000000,1,3],[4818435220000000,1,4],[4818435220000000,1,5],[4818435220000000,1,6]]⟩
def wire : List Int := (([8,7,-7804956620873,26,0,0,0,496345335300,0,0,1,1,0,495863491778,0,1,0,481843522,2,1,0,495863491778,0,1,0,481843522,3,2,1,495381648256,0,2,2,963687044,1,963687044,5,2,1,495381648256,0,1,1,963687044,7,3,1,494899804734] ++ ([0,2,5,1445530566,3,1445530566,11,3,1,494899804734,0,1,3,1445530566,15,4,1,494417961212,0,2,11,1927374088,7,1927374088,21,3,1,494899804734,0,1,5,2878102552716,23,4,1,494417961212,0,2,21,1927374088,7,2878584396238,31,5,1,493936117690,0,2] ++ [23,2409217610,15,2409217610,37,3,1,494899804734,0,1,5,6401168463032,39,4,1,494417961212,0,2,37,1927374088,7,6401650306554,47,5,1,493936117690,0,2,39,2409217610,15,6402132150076,53,4,1,494417961212,0,2,37,2878584396238,21,1927374088,55,5,1,493936117690,0,3])) ++ ([53,2409217610,39,2879066239760,23,2409217610,63,6,1,493454274168,0,3,55,2891061132,47,2891061132,31,2891061132,75,4,1,494417961212,0,1,11,233056832348,79,5,1,493936117690,0,2,75,2409217610,15,233538675870,95,6,1,493454274168,0,2,79,2891061132,31,234020519392,111,6] ++ ([1,493454274168,0,2,79,6402613993598,47,2891061132,127,7,1,492972430646,0,3,111,3372904654,95,3372904654,63,3372904654,181,5,1,1445530566,0,1,53,2464862153230,183,6,1,963687044,0,2,181,2891061132,55,2957834583876,191,7,1,481843522,0,2,183,3372904654,63,3450807014522] ++ [255,8,1,0,0,2,191,3854748176,127,3943779445168])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,181,183,191,255],26,255,-7804956620873,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,496345335300,0,3464780476660,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,181,183,191,255]⟩] (HAppend.hAppend [⟨1,495863491778,0,3464298633138,[(0, 481843522)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,181,183,191,255]⟩] [⟨2,495863491778,0,3464298633138,[(0, 481843522)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,495381648256,0,3463334946094,[(2, 963687044),(1, 963687044)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,495381648256,0,3463334946094,[(1, 963687044)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,494899804734,0,3461889415528,[(5, 1445530566),(3, 1445530566)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,494899804734,0,3461889415528,[(3, 1445530566)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,494417961212,0,3459962041440,[(11, 1927374088),(7, 1927374088)],[15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,494899804734,0,2476908241280,[(5, 2878102552716)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,494417961212,0,2967471454316,[(21, 1927374088),(7, 2878584396238)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,493936117690,0,3457552823830,[(23, 2409217610),(15, 2409217610)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,494899804734,0,3461889415528,[(5, 6401168463032)],[37,39,47,53,55,63,111,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,494417961212,0,3459962041440,[(37, 1927374088),(7, 6401650306554)],[39,47,55,63,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,493936117690,0,3457552823830,[(39, 2409217610),(15, 6402132150076)],[47,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,494417961212,0,2474980867192,[(37, 2878584396238),(21, 1927374088)],[53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,493936117690,0,2965062236706,[(53, 2409217610),(39, 2879066239760),(23, 2409217610)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,493454274168,0,3454661762698,[(55, 2891061132),(47, 2891061132),(31, 2891061132)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,494417961212,0,3952452628564,[(11, 233056832348)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,493936117690,0,3950043410954,[(75, 2409217610),(15, 233538675870)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,493454274168,0,3947152349822,[(79, 2891061132),(31, 234020519392)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,493454274168,0,3947152349822,[(79, 6402613993598),(47, 2891061132)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,492972430646,0,3943779445168,[(111, 3372904654),(95, 3372904654),(63, 3372904654)],[127,255]⟩] (HAppend.hAppend (List.replicate 53 (default : Site)) [⟨22,1445530566,0,10118713962,[(53, 2464862153230)],[181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,963687044,0,7227652830,[(181, 2891061132),(55, 2957834583876)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,481843522,0,3854748176,[(183, 3372904654),(63, 3450807014522)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 3854748176),(127, 3943779445168)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,181,183,191]⟩
def initial : Sparse.Cells := [(25, 100, 40511985724284),(24, 40, 22131437309924),(23, 12, 13854508076344),(22, 2, 1482484911920),(21, 60, -218400408222760),(20, 16, -20703933383300),(19, 16, -109512707089816),(18, 7, -52966196568481),(17, 2, -15138017454786),(16, 28, -88386142028884),(15, 10, -17212104796600),(14, 2, -3447239394540),(13, 9, -12582054320193),(12, 4, -5601661012748),(11, 1, -1402342627275),(10, 9, -58672932623787),(9, 4, -19693924654012),(8, 1, -4925408537591),(7, 5, -39000690928265),(6, 2, -15604131119482),(5, 3, -23406196679223),(4, 1, -7803511090307),(3, 2, -15607022180614),(2, 1, -7804474777351),(1, 1, -7804474777351),(0, 1, -7804956620873)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,88,[]⟩]
def batchB001 : List Choice := [⟨5,37,[]⟩,⟨7,23,[]⟩,⟨11,33,[23]⟩]
def batchB004 : List Choice := [⟨15,12,[6]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,6,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,10,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R08167

namespace NOTTKernel.R08167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08167

namespace NOTTKernel.R08167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08167

namespace NOTTKernel.R08167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08167

namespace NOTTKernel.R08167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08167

namespace NOTTKernel.R08167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08167

namespace NOTTKernel.R08167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08167

namespace NOTTKernel.R08167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R08167

namespace NOTTKernel.R08167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,53],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08167
