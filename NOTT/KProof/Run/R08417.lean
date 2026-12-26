import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012091652488,[],[[712252162888500000,0,3,4],[59749282595800000,4,3,4],[20757419283200000,3,5,6,5],[10362056761630000,7,6,7],[7624948130250000000,1,8],[275054380081000000000,5,7,8],[13435169430000000,1,0],[13435169430000000,1,1],[13435169430000000,1,2],[13435169430000000,1,3],[13435169430000000,1,4],[13435169430000000,1,5],[13435169430000000,1,6],[13435169430000000,1,7]]⟩
def wire : List Int := (([9,7,-9669974170215,27,0,0,0,773242948565,0,0,1,1,0,771899431622,0,1,0,1343516943,2,1,0,771899431622,0,1,0,1343516943,3,2,1,814053392409,0,2,2,-84307921574,1,-84307921574,5,2,1,833357792343,0,1,1,-122916721442,7,3,1,875511753130] ++ ([0,2,5,-126461882361,3,-184375082163,11,3,1,171719571779,0,1,3,1927001461890,15,4,1,233177932500,0,2,11,-245833442884,7,2569335282520,21,3,1,1386009623629,0,1,5,5464566135027,23,4,1,1428163584416,0,2,21,-168615843148,7,4911914303741,31,5,1,1318433064678,0,2] ++ [23,548652598690,15,-5426275660890,37,3,1,605135682635,0,1,5,684666329124,39,4,1,647289643422,0,2,37,-168615843148,7,912888438832,47,5,1,4955822792,0,2,39,3211669103150,15,1141110548540,53,4,1,1157787513921,0,2,37,4911914303741,21,912888438832,55,5,1,1199941474708,0,3])) ++ ([53,-210769803935,39,4359262472455,23,1141110548540,63,6,1,1090210954970,0,3,55,658383118428,47,-6511530793068,31,1369332658248,95,6,1,230909143594,0,1,31,6525143526504,127,7,1,2687033886,0,2,95,1597554767956,63,7612667447588,159,6,1,1803186463736,0,1,31,-2908520394348,191,7,1,1574964354028] ++ ([0,2,159,1597554767956,63,-3393273793406,223,7,1,715662542652,0,2,159,7612667447588,95,-3393273793406,255,8,1,487440432944,0,3,223,1825776877664,191,8700191368672,127,-3878027192464,415,7,1,1315746030792,0,1,159,3412083030608,447,8,1,1087523921084,0,2,415,1825776877664,191,3899523463552,479,8] ++ [1,228222109708,0,2,415,8700191368672,223,3899523463552,511,9,1,0,0,3,479,2053998987372,447,9787715289756,255,4386963896496])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,415,447,479,511],27,511,-9669974170215,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,773242948565,0,4349387521467,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,771899431622,0,4348044004524,[(0, 1343516943)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨2,771899431622,0,4348044004524,[(0, 1343516943)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,814053392409,0,4432351926098,[(2, -84307921574),(1, -84307921574)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,833357792343,0,5194057307251,[(1, -122916721442)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,875511753130,0,5320519189612,[(5, -126461882361),(3, -184375082163)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,171719571779,0,2505350464208,[(3, 1927001461890)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,233177932500,0,2751183907092,[(11, -245833442884),(7, 2569335282520)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1386009623629,0,9011671754034,[(5, 5464566135027)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1428163584416,0,9180287597182,[(21, -168615843148),(7, 4911914303741)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1318433064678,0,8631634998492,[(23, 548652598690),(15, -5426275660890)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,605135682635,0,4653126618554,[(5, 684666329124)],[37,39,47,53,55,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,647289643422,0,4821742461702,[(37, -168615843148),(7, 912888438832)],[39,47,55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4955822792,0,1610073358552,[(39, 3211669103150),(15, 1141110548540)],[47,63,127,191,255,447,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1157787513921,0,8569217466113,[(37, 4911914303741),(21, 912888438832)],[53,55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1199941474708,0,8779987270048,[(53, -210769803935),(39, 4359262472455),(23, 1141110548540)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1090210954970,0,8121604151620,[(55, 658383118428),(47, -6511530793068),(31, 1369332658248)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,230909143594,0,2106491471988,[(31, 6525143526504)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,2687033886,0,508936704032,[(95, 1597554767956),(63, 7612667447588)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,1803186463736,0,13566189898512,[(31, -2908520394348)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1574964354028,0,13087155265168,[(159, 1597554767956),(63, -3393273793406)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,715662542652,0,5953522450924,[(159, 7612667447588),(95, -3393273793406)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,487440432944,0,4386963896496,[(223, 1825776877664),(191, 8700191368672),(127, -3878027192464)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1315746030792,0,10754190356044,[(159, 3412083030608)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,1087523921084,0,9787715289756,[(415, 1825776877664),(191, 3899523463552)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,228222109708,0,2053998987372,[(415, 8700191368672),(223, 3899523463552)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 2053998987372),(447, 9787715289756),(255, 4386963896496)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(26, 165, 247089354312818),(25, 27, -24602931997458),(24, 46, -327328653343962),(23, 9, -78185366761268),(22, 92, -310272614811214),(21, 18, -94910709898174),(20, 37, -409857646633094),(19, 9, -108894114036740),(18, 37, -16788316597594),(17, 9, -23991138749072),(16, 28, -220329859292590),(15, 10, -41911065952634),(14, 2, -7609059542704),(13, 9, -56005410823248),(12, 4, -36329468143335),(11, 1, -9106881045590),(10, 9, -82717430487608),(9, 4, -19552490742705),(8, 1, -4326981239687),(7, 5, -38228171835213),(6, 2, -15651874225912),(5, 3, -29792636571093),(4, 1, -9791547374714),(3, 2, -19505877149692),(2, 1, -9668630653272),(1, 1, -9668630653272),(0, 1, -9669974170215)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,82,[]⟩]
def batchB001 : List Choice := [⟨5,48,[]⟩,⟨7,20,[]⟩]
def batchB003 : List Choice := [⟨11,70,[]⟩,⟨15,22,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]
def batchB007 : List Choice := [⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,4,[]⟩,⟨47,6,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R08417

namespace NOTTKernel.R08417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08417

namespace NOTTKernel.R08417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08417

namespace NOTTKernel.R08417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08417

namespace NOTTKernel.R08417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08417

namespace NOTTKernel.R08417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08417

namespace NOTTKernel.R08417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08417

namespace NOTTKernel.R08417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08417

namespace NOTTKernel.R08417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R08417

namespace NOTTKernel.R08417
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08417
