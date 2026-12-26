import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003909760295,[],[[510415973498200000,0,4,5],[385800436755700000,0,5,6],[5010832123460000,7,6,7],[26837634255700000000,25,7,20,173],[4887200370000000,1,0],[4887200370000000,1,1],[4887200370000000,1,2],[4887200370000000,1,3],[4887200370000000,1,4],[4887200370000000,1,5],[4887200370000000,1,6],[4887200370000000,1,7]]⟩
def wire : List Int := (([8,4,-7385184587268,33,0,0,0,540662445409,0,0,1,1,1,540173725372,0,1,0,488720037,2,1,1,540173725372,0,1,0,488720037,3,2,1,539685005335,0,2,2,977440074,1,977440074,5,2,1,664229237764,0,1,1,-248111024784,7,3,1,663740517727] ++ ([0,2,5,1466160111,3,-372166537176,9,2,1,539685005335,0,1,1,977440074,11,3,1,539196285298,0,2,9,1466160111,3,1466160111,13,3,1,663740517727,0,2,9,-372166537176,5,1466160111,15,4,1,663251797690,0,3,13,1954880148,11,-496222049568,7,1954880148,23,4] ++ [1,663251797690,0,1,7,1954880148,31,5,1,662763077653,0,2,23,2443600185,15,2443600185,34,2,1,539685005335,0,1,2,5105137175056,35,3,1,539196285298,0,2,34,1466160111,3,5105625895093,39,4,1,663251797690,0,2,35,-496222049568,7,5106114615130,43,4,1,538707565261])) ++ (([0,2,35,1954880148,11,5106114615130,47,5,1,662763077653,0,3,43,-620277561960,39,2443600185,15,5106603335167,55,5,1,662763077653,0,2,39,2443600185,23,2443600185,63,6,1,662274357616,0,3,55,2932320222,47,2932320222,31,2932320222,95,6,1,36646912842,0,1,31,7614701356423] ++ [127,7,1,36158192805,0,2,95,3421040259,63,4382813153677,133,3,1,628071044959,0,1,5,108474578415,135,4,1,627582324922,0,2,133,1954880148,7,144632771220,141,4,1,627582324922,0,2,133,1954880148,13,144632771220,143,5,1,627093604885,0,3,141,2443600185,135,2443600185]) ++ ([15,180790964025,151,5,1,627093604885,0,2,135,2443600185,23,180790964025,159,6,1,626604884848,0,3,151,2932320222,143,2932320222,31,216949156830,167,5,1,627093604885,0,2,135,5106603335167,39,180790964025,175,6,1,626604884848,0,3,167,2932320222,143,5107092055204,47,216949156830,183,6] ++ [1,626604884848,0,3,167,2932320222,151,2932320222,55,216949156830,191,7,1,626116164811,0,4,183,3421040259,175,3421040259,159,3421040259,63,253107349635,223,7,1,488720037,0,2,159,8240817521234,95,253107349635,255,8,1,0,0,3,223,3909760296,191,5008929318488,127,289265542440])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,133,135,141,143,151,159,167,175,183,191,223,255],33,255,-7385184587268,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,540662445409,0,4184164887178,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,133,135,141,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,540173725372,0,4183676167141,[(0, 488720037)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,133,135,141,143,151,159,167,175,183,191,223,255]⟩] [⟨2,540173725372,0,4183676167141,[(0, 488720037)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,539685005335,0,4182698727067,[(2, 977440074),(1, 977440074)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,664229237764,0,4680875656783,[(1, -248111024784)],[5,7,13,15,23,31,39,47,55,63,95,127,133,135,141,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,663740517727,0,4679409496672,[(5, 1466160111),(3, -372166537176)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,539685005335,0,4182698727067,[(1, 977440074)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,539196285298,0,4181232566956,[(9, 1466160111),(3, 1466160111)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,663740517727,0,4679409496672,[(9, -372166537176),(5, 1466160111)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,663251797690,0,4677454616524,[(13, 1954880148),(11, -496222049568),(7, 1954880148)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,663251797690,0,4677454616524,[(7, 1954880148)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,662763077653,0,4675011016339,[(23, 2443600185),(15, 2443600185)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,539685005335,0,4058154494638,[(2, 5105137175056)],[34,35,39,43,47,55,63,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,539196285298,0,4056688334527,[(34, 1466160111),(3, 5105625895093)],[35,39,43,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,663251797690,0,4677454616524,[(35, -496222049568),(7, 5106114615130)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,538707565261,0,4054733454379,[(35, 1954880148),(11, 5106114615130)],[43,47,63,127,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨16,662763077653,0,4675011016339,[(43, -620277561960),(39, 2443600185),(15, 5106603335167)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,662763077653,0,4675011016339,[(39, 2443600185),(23, 2443600185)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,662274357616,0,4672078696117,[(55, 2932320222),(47, 2932320222),(31, 2932320222)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,36646912842,0,257017109931,[(31, 7614701356423)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,36158192805,0,289265542440,[(95, 3421040259),(63, 4382813153677)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,628071044959,0,5019681159302,[(5, 108474578415)],[133,135,141,143,151,159,167,175,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,627582324922,0,5017726279154,[(133, 1954880148),(7, 144632771220)],[135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨23,627582324922,0,5017726279154,[(133, 1954880148),(13, 144632771220)],[141,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,627093604885,0,5015282678969,[(141, 2443600185),(135, 2443600185),(15, 180790964025)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,627093604885,0,5015282678969,[(135, 2443600185),(23, 180790964025)],[151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,626604884848,0,5012350358747,[(151, 2932320222),(143, 2932320222),(31, 216949156830)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,627093604885,0,5015282678969,[(135, 5106603335167),(39, 180790964025)],[167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,626604884848,0,5012350358747,[(167, 2932320222),(143, 5107092055204),(47, 216949156830)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,626604884848,0,5012350358747,[(167, 2932320222),(151, 2932320222),(55, 216949156830)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,626116164811,0,5008929318488,[(183, 3421040259),(175, 3421040259),(159, 3421040259),(63, 253107349635)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,488720037,0,3909760296,[(159, 8240817521234),(95, 253107349635)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(223, 3909760296),(191, 5008929318488),(127, 289265542440)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,133,135,141,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(32, 239, 109757908895596),(31, 44, 24049955221676),(30, 144, -645121240331946),(29, 26, -114945402046586),(28, 45, -112252631875560),(27, 10, -24868141215620),(26, 33, -249176567421684),(25, 7, -52816688507673),(24, 15, -113544479360025),(23, 3, -22620337587249),(22, 4, -30231589780362),(21, 1, -7524332313600),(20, 51, -5381199973870),(19, 11, -1504636403347),(18, 40, -179226721160452),(17, 9, -39262964178537),(16, 20, -54814698466795),(15, 6, -13656825911496),(14, 6, -16147710560076),(13, 3, -6834277596192),(12, 1, -2279558692175),(11, 11, -85266351324000),(10, 3, -23137246020126),(9, 8, -62155984905909),(8, 2, -15387225696237),(7, 3, -22146756801138),(6, 1, -7383718427157),(5, 3, -23143110660570),(4, 1, -7632806892015),(3, 2, -14767436854314),(2, 1, -7384695867231),(1, 1, -7384695867231),(0, 1, -7385184587268)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,99,[]⟩]
def batchB001 : List Choice := [⟨2,57,[]⟩]
def batchB002 : List Choice := [⟨3,45,[]⟩]
def batchB003 : List Choice := [⟨5,52,[]⟩,⟨7,28,[]⟩]
def batchB005 : List Choice := [⟨9,31,[]⟩,⟨11,14,[]⟩,⟨13,16,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def batchB020 : List Choice := [⟨133,16,[]⟩,⟨135,8,[]⟩,⟨141,3,[]⟩,⟨143,2,[]⟩,⟨151,2,[]⟩,⟨159,1,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB020)))⟩
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 30, 6267121852223603630592315640004008740741423475407755751618991177108444717570817265403828291285142722649794076397257494524494955715442593925062964651503556042062041124772767954187255237103565654166634482521787806983690988944565811223384538637108218335611820296881435108133274553517814822925088933594848674564496548914853423753971214279979485802662792314633627224990368940109854253391719526987555388451088931225118905041940557027585068981230827246563081589061358097877107608100566438549286954656161574749303823301145568236556412513455677858592213809612388767863641778559817496756483467042110916891350510570909174159216607712676045114273555262373540245554440222043083596554868564461949482059107796676396598161292089346690768832557160527122101508071989210747559859161599934751647739501693469728049417036436104365618264123975701818347317949062766569836526971247535601684474974964294154806805381590652299395757040703128854744287694254552272016609658628791853677416523818093862484640727392306603143074578425261862938097916081323344793853957537870331127146872864)] 16 7439570156436529425828565219435029255132280099182593)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 30, 6267121852223603630592315640004008740741423475407755751618991177108444717570817265403828291285142722649794076397257494524494955715442593925062964651503556042062041124772767954187255237103565654166634482521787806983690988944565811223384538637108218335611820296881435108133274553517814822925088933594848674564496548914853423753971214279979485802662792314633627224990368940109854253391719526987555388451088931225118905041940557027585068981230827246563081589061358097877107608100566438549286954656161574749303823301145568236556412513455677858592213809612388767863641778559817496756483467042110916891350510570909174159216607712676045114273555262373540245554440222043083596554868564461949482059107796676396598161292089346690768832557160527122101508071989210747559859161599934751647739501693469728049417036436104365618264123975701818347317949062766569836526971247535601684474974964294154806805381590652299395757040703128854744287694254552272016609658628791853677416523818093862484640727392306603143074578425261862938097916081323344793853957537870331127146872864)] 3 667203727)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB020)))
end NOTTKernel.R00876

namespace NOTTKernel.R00876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00876
