import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,75],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053061457424,[],[[29069868880420000,7,4,5],[289686362104000000,4,5,6],[756102673012000000000,5,3,6],[21473936302070000000,1,7],[1299285869877000000000,5,6,7],[66326821780000000,1,0],[66326821780000000,1,1],[66326821780000000,1,2],[66326821780000000,1,3],[66326821780000000,1,4],[66326821780000000,1,5],[66326821780000000,1,6]]⟩
def wire : List Int := (([8,2,-18253409680136,31,0,0,0,2193822405450,0,0,1,1,0,2943292396284,0,1,0,-749469990834,2,1,1,3120612985907,0,1,0,-926790580457,3,2,1,3870082976741,0,2,2,-1498939981668,1,-1853581160914,5,2,1,2936659714106,0,1,1,13265364356,7,3,1,3863450294563] ++ ([0,2,5,-2780371741371,3,19898046534,9,2,1,1424454368082,0,1,1,3037676056404,11,3,1,3861422490028,0,2,9,-7310904365838,3,25981460139,13,3,1,1417821685904,0,2,9,19898046534,5,4556514084606,15,4,1,3854789807850,0,3,13,-9747872487784,11,26530728712,7,34641946852,23,4] ++ [1,227299133321,0,1,7,14544604644968,31,5,1,218638646608,0,2,23,43302433565,15,18180755806210,34,2,1,2913211899120,0,1,2,414802173574,35,3,1,3662681889954,0,2,34,-2248409972502,3,622203260361,39,4,1,3656049207776,0,2,35,26530728712,7,829604347148,43,4,1,3654021403241])) ++ (([0,2,35,34641946852,11,829604347148,47,5,1,3647388721063,0,3,43,33163410890,39,43302433565,15,1037005433935,55,5,1,19898046534,0,2,39,18180755806210,23,1037005433935,63,6,1,11237559821,0,3,55,51962920278,47,21816906967452,31,1244406520722,75,4,1,4698292690537,0,1,11,-3347480802036] ++ [79,5,1,4691660008359,0,2,75,33163410890,15,-4184351002545,95,6,1,1055508847117,0,2,79,21816906967452,31,-5021221203054,107,5,1,4490891603750,0,2,75,1037005433935,43,-4184351002545,111,6,1,4484258921572,0,3,107,39796093068,79,1244406520722,47,-5021221203054,127,7,1,848107760330,0,3]) ++ ([111,25453058128694,95,1451807607509,63,-5858091403563,203,5,1,3850184930207,0,1,75,4240538801650,207,6,1,3843552248029,0,2,203,39796093068,79,5088646561980,223,7,1,207401086787,0,2,207,25453058128694,95,5936754322310,235,6,1,3642783843420,0,2,203,1244406520722,107,5088646561980,239,7,1,3636151161242] ++ [0,3,235,46428775246,207,1451807607509,111,5936754322310,255,8,1,0,0,3,239,29089209289936,223,1659208694296,127,6784862082640])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255],31,255,-18253409680136,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2193822405450,0,12912164630329,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] (HAppend.hAppend [⟨1,2943292396284,0,13661634621163,[(0, -749469990834)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] [⟨2,3120612985907,0,15081301743124,[(0, -926790580457)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3870082976741,0,16580241724792,[(2, -1498939981668),(1, -1853581160914)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2936659714106,0,13779971936887,[(1, 13265364356)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3863450294563,0,16560343678258,[(5, -2780371741371),(3, 19898046534)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1424454368082,0,10623958564759,[(1, 3037676056404)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3861422490028,0,20378463734721,[(9, -7310904365838),(3, 25981460139)],[11,15,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1417821685904,0,10604060518225,[(9, 19898046534),(5, 4556514084606)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3854789807850,0,20351933006009,[(13, -9747872487784),(11, 26530728712),(7, 34641946852)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,227299133321,0,2015739033290,[(7, 14544604644968)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,218638646608,0,2171177199799,[(23, 43302433565),(15, 18180755806210)],[31,63,95,127,223,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2913211899120,0,16937610161775,[(2, 414802173574)],[34,35,39,43,47,55,63,107,111,127,235,239,255]⟩] (HAppend.hAppend [⟨13,3662681889954,0,19186020134277,[(34, -2248409972502),(3, 622203260361)],[35,39,43,47,55,63,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3656049207776,0,19159489405565,[(35, 26530728712),(7, 829604347148)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,3654021403241,0,22776841057419,[(35, 34641946852),(11, 829604347148)],[43,47,63,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,3647388721063,0,22743677646529,[(43, 33163410890),(39, 43302433565),(15, 1037005433935)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,19898046534,0,978733599355,[(39, 18180755806210),(23, 1037005433935)],[55,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,11237559821,0,926770679077,[(55, 51962920278),(47, 21816906967452),(31, 1244406520722)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,4698292690537,0,29446033394948,[(11, -3347480802036)],[75,79,95,107,111,127,203,207,223,235,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,4691660008359,0,29412869984058,[(75, 33163410890),(15, -4184351002545)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,1055508847117,0,7595963016606,[(79, 21816906967452),(31, -5021221203054)],[95,127,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨22,4490891603750,0,32277716304402,[(75, 1037005433935),(43, -4184351002545)],[107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4484258921572,0,32237920211334,[(107, 39796093068),(79, 1244406520722),(47, -5021221203054)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,848107760330,0,6784862082640,[(111, 25453058128694),(95, 1451807607509),(63, -5858091403563)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 75 (default : Site)) [⟨25,3850184930207,0,27152062916058,[(75, 4240538801650)],[203,207,223,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,3843552248029,0,27112266822990,[(203, 39796093068),(79, 5088646561980)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,207401086787,0,1659208694296,[(207, 25453058128694),(95, 5936754322310)],[223,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨28,3642783843420,0,29135638065182,[(203, 1244406520722),(107, 5088646561980)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,3636151161242,0,29089209289936,[(235, 46428775246),(207, 1451807607509),(111, 5936754322310)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 29089209289936),(223, 1659208694296),(127, 6784862082640)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239]⟩
def initial : Sparse.Cells := [(30, 204, 1051207336066279),(29, 66, -1273322426327370),(28, 12, -232818821634502),(27, 36, 42158334919801),(26, 14, -291879747904763),(25, 3, -62080572135429),(24, 102, -389303831085864),(23, 40, -1006976481488583),(22, 9, -220269288119059),(21, 22, -152913326067972),(20, 11, -285893676230318),(19, 3, -74802188540379),(18, 40, -45152459899747),(17, 9, -29438814369519),(16, 20, -414435729643680),(15, 6, -123472009865215),(14, 6, -122002388414426),(13, 3, -61305002612944),(12, 1, -18765398087019),(11, 11, -51772193246032),(10, 3, -19631977094158),(9, 8, -177716169902249),(8, 2, -30378405790040),(7, 3, -64759746134271),(6, 1, -15965203614566),(5, 3, -63265791029062),(4, 1, -18989614306614),(3, 2, -41535601074145),(2, 1, -19180200260593),(1, 1, -19002879670970),(0, 1, -18253409680136)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,15,[]⟩,⟨5,24,[]⟩,⟨7,22,[]⟩,⟨9,7,[]⟩,⟨11,3,[]⟩]
def batchB006 : List Choice := [⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,21,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R03682

namespace NOTTKernel.R03682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03682

namespace NOTTKernel.R03682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03682

namespace NOTTKernel.R03682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03682

namespace NOTTKernel.R03682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03682

namespace NOTTKernel.R03682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03682

namespace NOTTKernel.R03682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R03682

namespace NOTTKernel.R03682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,75],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03682
