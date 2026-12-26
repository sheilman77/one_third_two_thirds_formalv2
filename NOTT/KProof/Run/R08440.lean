import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002035870616,[],[[163255262780500000,0,3,4],[244306792900700000,0,4,5],[332574461724800000,0,5,6],[206135468437300000,0,6,7],[365416923590000,7,5,6],[3273147323830000000,1,7],[17367820065200000,4,6,7],[2544838270000000,1,0],[2544838270000000,1,1],[2544838270000000,1,2],[2544838270000000,1,3],[2544838270000000,1,4],[2544838270000000,1,5],[2544838270000000,1,6]]⟩
def wire : List Int := ((([8,7,-6151206438013,33,0,0,0,329096119169,0,0,1,1,0,328841635342,0,1,0,254483827,2,1,0,328841635342,0,1,0,254483827,3,2,1,328587151515,0,2,2,508967654,1,508967654,5,2,1,350313362159,0,1,1,-42943453634,7,3,1,350058878332] ++ [0,2,5,763451481,3,-64415180451,11,3,1,328332667688,0,1,3,763451481,15,4,1,362448167513,0,2,11,-136461999300,7,-49557156724,21,3,1,350058878332,0,1,5,1633316079286,23,4,1,349804394505,0,2,21,1017935308,7,1633570563113,31,5,1,362193683686,0,2]) ++ ([23,-61946445905,15,1272419135,39,4,1,304180264511,0,1,7,2626582384291,47,5,1,316569553692,0,2,39,-61946445905,15,2672460998112,55,5,1,303925780684,0,2,39,1633825046940,23,229393069105,63,6,1,316315069865,0,3,55,-74335735086,47,1526902962,31,275271682926,69,3,1,200278597032] ++ [0,1,5,3775848912629,71,4,1,200024113205,0,2,69,1017935308,7,3925883677756,79,5,1,212413402386,0,2,71,-61946445905,15,4075918442883,85,4,1,200024113205,0,2,69,1633570563113,21,3925883677756,87,5,1,199769629378,0,3,85,1272419135,71,1633825046940,23,4075918442883,95,6])) ++ (([1,212158918559,0,3,87,-74335735086,79,1526902962,31,4225953208010,103,5,1,154145499384,0,2,71,2672460998112,39,750173825635,111,6,1,166534788565,0,3,103,-74335735086,79,2718339611933,47,900208590762,119,6,1,153891015557,0,3,103,1634079530767,87,275271682926,55,900208590762,127,7,1,166280304738] ++ [0,4,119,-86725024267,111,1781386789,95,321150296747,63,1050243355889,143,5,1,196167862775,0,1,15,2892756208063,159,6,1,195913378948,0,2,143,1526902962,31,3059036512801,175,6,1,150289248954,0,2,143,2718339611933,47,3059036512801,191,7,1,150034765127,0,3,175,1781386789,159,321150296747]) ++ ([63,3225316817539,207,6,1,46133097648,0,2,143,4225953208010,79,997681828428,223,7,1,45878613821,0,3,207,1781386789,159,4375987973137,95,1163962133166,239,7,1,254483827,0,3,207,2764218225754,175,1050243355889,111,1163962133166,255,8,1,0,0,4,239,2035870616,223,367028910568,191,1200278121016] ++ [127,1330242437904])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,143,159,175,191,207,223,239,255],33,255,-6151206438013,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,329096119169,0,2522094799516,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,328841635342,0,2521840315689,[(0, 254483827)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,143,159,175,191,207,223,239,255]⟩] [⟨2,328841635342,0,2521840315689,[(0, 254483827)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,328587151515,0,2521331348035,[(2, 508967654),(1, 508967654)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,350313362159,0,2608236190611,[(1, -42943453634)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,350058878332,0,2607472739130,[(5, 763451481),(3, -64415180451)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,328332667688,0,2520567896554,[(3, 763451481)],[11,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,362448167513,0,2657029895854,[(11, -136461999300),(7, -49557156724)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,350058878332,0,2374137008812,[(5, 1633316079286)],[21,23,31,55,63,85,87,95,119,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,349804394505,0,2373119073504,[(21, 1017935308),(7, 1633570563113)],[23,31,55,63,87,95,119,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,362193683686,0,2655757476719,[(23, -61946445905),(15, 1272419135)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,304180264511,0,1841836094331,[(7, 2626582384291)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,316569553692,0,2066206594544,[(39, -61946445905),(15, 2672460998112)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,303925780684,0,2143726004399,[(39, 1633825046940),(23, 229393069105)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,316315069865,0,2380485793793,[(55, -74335735086),(47, 1526902962),(31, 275271682926)],[63,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,200278597032,0,1305563615188,[(5, 3775848912629)],[69,71,79,85,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,200024113205,0,1304545679880,[(69, 1017935308),(7, 3925883677756)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,212413402386,0,1366492125785,[(71, -61946445905),(15, 4075918442883)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,200024113205,0,1457927727783,[(69, 1633570563113),(21, 3925883677756)],[85,87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,199769629378,0,1456655308648,[(85, 1272419135),(71, 1633825046940),(23, 4075918442883)],[87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,212158918559,0,1530991043734,[(87, -74335735086),(79, 1526902962),(31, 4225953208010)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,154145499384,0,1091662268696,[(71, 2672460998112),(39, 750173825635)],[103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,166534788565,0,1165998003782,[(103, -74335735086),(79, 2718339611933),(47, 900208590762)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,153891015557,0,1243517413637,[(103, 1634079530767),(87, 275271682926),(55, 900208590762)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,166280304738,0,1330242437904,[(119, -86725024267),(111, 1781386789),(95, 321150296747),(63, 1050243355889)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,196167862775,0,1522955320725,[(15, 2892756208063)],[143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,195913378948,0,1521428417763,[(143, 1526902962),(31, 3059036512801)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,150289248954,0,1052279226505,[(143, 2718339611933),(47, 3059036512801)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,150034765127,0,1200278121016,[(175, 1781386789),(159, 321150296747),(63, 3225316817539)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,46133097648,0,368810297357,[(143, 4225953208010),(79, 997681828428)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,45878613821,0,367028910568,[(207, 1781386789),(159, 4375987973137),(95, 1163962133166)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,254483827,0,2035870616,[(207, 2764218225754),(175, 1050243355889),(111, 1163962133166)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(239, 2035870616),(223, 367028910568),(191, 1200278121016),(127, 1330242437904)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,143,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(32, 258, 49938397274078),(31, 51, 40012251608096),(30, 56, 8267626414047),(29, 14, -7245341508266),(28, 51, -65021391622105),(27, 13, -7726469940557),(26, 14, -39207983170161),(25, 5, -16880021788864),(24, 100, -148215965481400),(23, 24, -15899556115826),(22, 24, -25303246926178),(21, 7, -7064961484999),(20, 28, -39158759675138),(19, 10, -6121576596406),(18, 2, -1419171582856),(17, 9, -20474222215304),(16, 4, -9262225816920),(15, 1, -2418046495191),(14, 24, -100013804315038),(13, 7, -23205751714384),(12, 8, -28910438313766),(11, 3, -10743101137432),(10, 9, -49866924511316),(9, 4, -18281697994192),(8, 1, -4560579328534),(7, 5, -31343802829179),(6, 2, -12299359070102),(5, 3, -18622848290305),(4, 1, -6193895407820),(3, 2, -12300885973064),(2, 1, -6150951954186),(1, 1, -6150951954186),(0, 1, -6151206438013)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [90]
def hB000P00000_2 : List Nat := [97,101,113]
def batchB000 : List Choice := [⟨3,114,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,89,[66,70]⟩]
def batchB002 : List Choice := [⟨7,54,[29,36,40]⟩]
def batchB003 : List Choice := [⟨11,53,[18,22,24,27,30,35,39,46,51]⟩]
def batchB004 : List Choice := [⟨15,42,[8,12,14,17,20,25,29,36,41]⟩,⟨21,28,[20]⟩,⟨23,21,[14]⟩]
def batchB007 : List Choice := [⟨31,16,[6,10,13]⟩,⟨39,29,[1,10,13,15,18,23,26]⟩,⟨47,12,[1,5,11]⟩,⟨55,7,[6]⟩,⟨63,6,[1,3,5]⟩]
def batchB012 : List Choice := [⟨69,37,[1,14,18,26,35,36]⟩,⟨71,19,[1,9,16]⟩,⟨79,5,[4]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨143,8,[4]⟩,⟨159,6,[1,3,5]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,1,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB007 batchB012)))⟩
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 26, 2758791760022220672507951809526088107152865371857984214365962366549545986365147657449897771200656038995360294632755299301741716397071144488705834741326154954533253731203692001416534713149896822797539807097111695833440677102437620132093864464146069195122562812922916073537232018515613093546336757780642512142825057986183787688885366424404988335541687676772265135051477003757862159464939916557249204509545031980375529639642998612573172694106800891409206921564828198713797618046406397039350156697136442630408632134420002201305390784043591806652388279626962723026074344399042246018612289014992440541527625053968821012215331357875684462134858710384071281806564995017132183729089894158742199198649578845728354348038816210932715243013610330290016933625382763148842756004042156465287217379496357169299331886354397989180153825289835958097297666738026721340536263351274863581767320626897944608)] 14 1773688019448926198234882960385015287398807555)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 26, 2758791760022220672507951809526088107152865371857984214365962366549545986365147657449897771200656038995360294632755299301741716397071144488705834741326154954533253731203692001416534713149896822797539807097111695833440677102437620132093864464146069195122562812922916073537232018515613093546336757780642512142825057986183787688885366424404988335541687676772265135051477003757862159464939916557249204509545031980375529639642998612573172694106800891409206921564828198713797618046406397039350156697136442630408632134420002201305390784043591806652388279626962723026074344399042246018612289014992440541527625053968821012215331357875684462134858710384071281806564995017132183729089894158742199198649578845728354348038816210932715243013610330290016933625382763148842756004042156465287217379496357169299331886354397989180153825289835958097297666738026721340536263351274863581767320626897944608)] 7 11737282739245833893935)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 114 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 18 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB007 passB012)))
end NOTTKernel.R08440

namespace NOTTKernel.R08440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08440
