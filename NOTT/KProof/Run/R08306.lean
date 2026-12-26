import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,53],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004486938856,[],[[280603403294000000,0,3,4],[677511539817800000,0,4,5],[17464449870000000,1,6],[4182258586090000000,1,7],[5608673570000000,1,0],[5608673570000000,1,1],[5608673570000000,1,2],[5608673570000000,1,3],[5608673570000000,1,4],[5608673570000000,1,5]]⟩
def wire : List Int := (([8,7,-7142778783971,25,0,0,0,423337507738,0,0,1,1,0,422776640381,0,1,0,560867357,2,1,0,422776640381,0,1,0,560867357,3,2,1,422215773024,0,2,2,1121734714,1,1121734714,5,2,1,422215773024,0,1,1,1121734714,7,3,1,421654905667] ++ [0,2,5,1682602071,3,1682602071,11,3,1,421654905667,0,1,3,1682602071,15,4,1,421094038310,0,2,11,2243469428,7,2243469428,21,3,1,421654905667,0,1,5,2807716635011,23,4,1,421094038310,0,2,21,2243469428,7,2808277502368,31,5,1,420533170953,0,2]) ++ ([23,2804336785,15,2804336785,37,3,1,421654905667,0,1,5,6776798000249,39,4,1,421094038310,0,2,37,2243469428,7,6777358867606,47,5,1,420533170953,0,2,39,2804336785,15,6777919734963,53,4,1,421094038310,0,2,37,2808277502368,21,2243469428,55,5,1,420533170953,0,3] ++ ([53,2804336785,39,2808838369725,23,2804336785,63,6,1,419972303596,0,3,55,3365204142,47,3365204142,31,3365204142,79,5,1,419347593323,0,1,15,8732224935,95,6,1,418786725966,0,2,79,3365204142,31,10478669922,111,6,1,418786725966,0,2,79,6778480602320,47,10478669922,127,7] ++ [1,418225858609,0,3,111,3926071499,95,3926071499,63,12225114909,181,5,1,2868179701,0,1,53,2091129293045,183,6,1,2307312344,0,2,181,3365204142,55,2509355151654,191,7,1,1746444987,0,2,183,3926071499,63,2927581010263,255,8,1,0,0,2,191,13971559896,127,3345806868872])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191,255],25,255,-7142778783971,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,423337507738,0,2953330784656,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191,255]⟩] [⟨1,422776640381,0,2952769917299,[(0, 560867357)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191,255]⟩]) (HAppend.hAppend [⟨2,422776640381,0,2952769917299,[(0, 560867357)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,422215773024,0,2951648182585,[(2, 1121734714),(1, 1121734714)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,422215773024,0,2951648182585,[(1, 1121734714)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,421654905667,0,2949965580514,[(5, 1682602071),(3, 1682602071)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,421654905667,0,2949965580514,[(3, 1682602071)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,421094038310,0,2947722111086,[(11, 2243469428),(7, 2243469428)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,421654905667,0,2114635598010,[(5, 2807716635011)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,421094038310,0,2530057119834,[(21, 2243469428),(7, 2808277502368)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,420533170953,0,2944917774301,[(23, 2804336785),(15, 2804336785)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,421654905667,0,2949965580514,[(5, 6776798000249)],[37,39,47,53,55,63,111,127,181,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,421094038310,0,2947722111086,[(37, 2243469428),(7, 6777358867606)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,420533170953,0,2944917774301,[(39, 2804336785),(15, 6777919734963)],[47,63,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,421094038310,0,2112392128582,[(37, 2808277502368),(21, 2243469428)],[53,55,63,127,181,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,420533170953,0,2527252783049,[(53, 2804336785),(39, 2808838369725),(23, 2804336785)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,419972303596,0,2941552570159,[(55, 3365204142),(47, 3365204142),(31, 3365204142)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,419347593323,0,3353098144513,[(15, 8732224935)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,418786725966,0,3349732940371,[(79, 3365204142),(31, 10478669922)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,418786725966,0,3349732940371,[(79, 6778480602320),(47, 10478669922)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,418225858609,0,3345806868872,[(111, 3926071499),(95, 3926071499),(63, 12225114909)],[127,255]⟩] (HAppend.hAppend (List.replicate 53 (default : Site)) [⟨21,2868179701,0,21262835537,[(53, 2091129293045)],[181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,2307312344,0,17897631395,[(181, 3365204142),(55, 2509355151654)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,1746444987,0,13971559896,[(183, 3926071499),(63, 2927581010263)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 13971559896),(127, 3345806868872)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,181,183,191]⟩
def initial : Sparse.Cells := [(24, 96, 63914513963028),(23, 40, 34475100574032),(22, 12, 17987643338300),(21, 2, 2295101829346),(20, 56, -158484633663676),(19, 14, -4888731765374),(18, 14, -88516211208106),(17, 5, -35642189427330),(16, 28, -65531923909620),(15, 10, -9407740415870),(14, 2, -1887156756744),(13, 9, -3233253378942),(12, 4, -1448218848892),(11, 1, -364298181651),(10, 9, -52985155830784),(9, 4, -17324544309844),(8, 1, -4333379546889),(7, 5, -35685850552005),(6, 2, -14278827159658),(5, 3, -21418240739487),(4, 1, -7141096181900),(3, 2, -14282192363800),(2, 1, -7142217916614),(1, 1, -7142217916614),(0, 1, -7142778783971)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,92,[82]⟩]
def batchB001 : List Choice := [⟨5,67,[]⟩]
def batchB002 : List Choice := [⟨7,34,[]⟩,⟨11,32,[21]⟩,⟨15,17,[6]⟩]
def batchB005 : List Choice := [⟨21,14,[]⟩,⟨23,8,[]⟩,⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,3,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R08306

namespace NOTTKernel.R08306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08306

namespace NOTTKernel.R08306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08306

namespace NOTTKernel.R08306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08306

namespace NOTTKernel.R08306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08306

namespace NOTTKernel.R08306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08306

namespace NOTTKernel.R08306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08306

namespace NOTTKernel.R08306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08306

namespace NOTTKernel.R08306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R08306

namespace NOTTKernel.R08306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,53],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08306
