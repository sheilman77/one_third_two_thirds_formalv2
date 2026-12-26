import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018969116895,[],[[217945657063000000,4,3,4],[39038960794190000,7,4,5],[1649885877573000000000,5,5,7],[637563526550000,25,6,20000,159707],[112700510092300000000,25,7,20,173],[23711396120000000,1,0],[23711396120000000,1,1],[23711396120000000,1,2],[23711396120000000,1,3],[23711396120000000,1,4],[23711396120000000,1,5],[23711396120000000,1,6],[23711396120000000,1,7]]⟩
def wire : List Int := (([8,1,-17561996999956,24,0,0,0,2285730589271,0,0,1,1,1,2283359449659,0,1,0,2371139612,2,1,1,2283359449659,0,1,0,2371139612,3,2,1,2439652748389,0,2,2,-312586597460,1,-312586597460,5,2,1,5059851996502,0,1,1,-5552985093686,7,3,1,5216145295232] ++ [0,2,5,-468879896190,3,-8329477640529,11,3,1,99160599806,0,1,3,7021476445749,15,4,1,2875653146649,0,2,11,-11105970187372,7,9361968594332,21,3,1,2204063539220,0,1,5,8567365371846,23,4,1,2360356837950,0,2,21,-625173194920,7,11423153829128,31,5,1,19864689367,0,2]) ++ ([23,11702460742915,15,14278942286410,37,3,1,5661605181163,0,1,5,-1805259553983,39,4,1,5817898479893,0,2,37,-625173194920,7,-2407012738644,47,5,1,3477406331310,0,2,39,11702460742915,15,-3008765923305,53,4,1,2805816723881,0,2,37,11423153829128,21,-2407012738644,55,5,1,2962110022611,0,3] ++ ([53,-781466493650,39,14278942286410,23,-3008765923305,63,6,1,621617874028,0,3,55,14042952891498,47,17134730743692,31,-3610519107966,79,5,1,2860530736506,0,1,15,75612050715,95,6,1,4742279224,0,2,79,17134730743692,31,90734460858,111,6,1,3462283921167,0,2,79,-3610519107966,47,90734460858,127,7] ++ [1,606495463885,0,3,111,19990519200974,95,-4212272292627,63,105856871001,183,6,1,2355614558726,0,1,55,3638972783310,191,7,1,15122410143,0,2,183,16383445040081,63,4245468247195,255,8,1,0,0,2,191,120979281144,127,4851963711080])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191,255],24,255,-17561996999956,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2285730589271,0,10614658966250,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191,255]⟩] [⟨1,2283359449659,0,10612287826638,[(0, 2371139612)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,2283359449659,0,10612287826638,[(0, 2371139612)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,2439652748389,0,10924874424098,[(2, -312586597460),(1, -312586597460)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5059851996502,0,20375078799152,[(1, -5552985093686)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5216145295232,0,23856040451354,[(5, -468879896190),(3, -8329477640529)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,99160599806,0,3903397978349,[(3, 7021476445749)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2875653146649,0,15009368165721,[(11, -11105970187372),(7, 9361968594332)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2204063539220,0,11807713427306,[(5, 8567365371846)],[21,23,31,53,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2360356837950,0,12432886622226,[(21, -625173194920),(7, 11423153829128)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,19864689367,0,730425879311,[(23, 11702460742915),(15, 14278942286410)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,5661605181163,0,29051087755315,[(5, -1805259553983)],[37,39,47,53,55,63,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5817898479893,0,32688342706247,[(37, -625173194920),(7, -2407012738644)],[39,47,55,63,111,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3477406331310,0,21501178272031,[(39, 11702460742915),(15, -3008765923305)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,2805816723881,0,17627933926187,[(37, 11423153829128),(21, -2407012738644)],[53,55,63,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2962110022611,0,18409400419837,[(53, -781466493650),(39, 14278942286410),(23, -3008765923305)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,621617874028,0,4366447528339,[(55, 14042952891498),(47, 17134730743692),(31, -3610519107966)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,2860530736506,0,17774422162145,[(15, 75612050715)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4742279224,0,639691418453,[(79, 17134730743692),(31, 90734460858)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3462283921167,0,24842482912054,[(79, -3610519107966),(47, 90734460858)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,606495463885,0,4851963711080,[(111, 19990519200974),(95, -4212272292627),(63, 105856871001)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨21,2355614558726,0,16504424321225,[(55, 3638972783310)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,15122410143,0,120979281144,[(183, 16383445040081),(63, 4245468247195)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 120979281144),(127, 4851963711080)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(23, 94, 174385571575122),(22, 38, 76827786248984),(21, 10, -116174256003850),(20, 56, -178749395177814),(19, 14, -277465620074637),(18, 14, -35437705138627),(17, 5, -91434317409169),(16, 28, -89705519069436),(15, 10, -152563983836950),(14, 2, -30446974999713),(13, 9, -168795317273360),(12, 4, -108748952965751),(11, 1, -24917870508013),(10, 9, -30493651595640),(9, 4, -56885828336606),(8, 1, -14545245582184),(7, 5, -91812377662744),(6, 2, -21701472024110),(5, 3, -75984871046886),(4, 1, -23112610954030),(3, 2, -35744424915608),(2, 1, -17559625860344),(1, 1, -17559625860344),(0, 1, -17561996999956)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,16,[]⟩,⟨2,16,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,13,[]⟩,⟨15,6,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩]
def batchB009 : List Choice := [⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R06874

namespace NOTTKernel.R06874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06874

namespace NOTTKernel.R06874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06874

namespace NOTTKernel.R06874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06874

namespace NOTTKernel.R06874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06874

namespace NOTTKernel.R06874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06874

namespace NOTTKernel.R06874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R06874

namespace NOTTKernel.R06874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06874
