import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005824571101,[],[[161371139285900000,0,2,3],[179584487622000000,0,3,4],[578759330586100000,0,4,5],[2804164409630000,7,2,3],[26121699204800000,4,3,4],[13060849602400000000,25,6,20,157],[8320815860000000,1,0],[8320815860000000,1,1],[8320815860000000,1,2],[8320815860000000,1,3],[8320815860000000,1,4],[8320815860000000,1,5],[8320815860000000,1,6]]⟩
def wire : List Int := (([7,4,-4955853886333,23,0,0,0,267041563148,0,0,1,1,1,354923584985,0,1,0,-87882021837,2,1,1,285226078584,0,1,0,-18184515436,3,2,1,373108100421,0,2,2,-175764043674,1,-36369030872,5,2,1,3977556035,0,1,1,701892057900,7,3,1,22162071471] ++ [0,2,5,-54553546308,3,1052838086850,9,2,1,354274355293,0,1,1,1615009852243,11,3,1,372458870729,0,2,9,-54553546308,3,1615659081935,13,3,1,3328326343,0,2,9,1052838086850,5,1947689076,15,4,1,21512841779,0,3,13,-72738061744,11,1403784115800,7,2596918768,18,2]) ++ ([1,526594392025,0,1,2,1313108249338,19,3,1,614476413862,0,2,18,-263646065511,3,1071739935897,23,4,1,263530384912,0,2,19,1403784115800,7,830371622456,27,4,1,613827184170,0,2,19,1616308311627,11,-965473253764,31,5,1,262881155220,0,3,27,1754730144750,23,3246148460,15,-1206841567205] ++ ([37,3,1,3145474449,0,1,5,5790089550619,39,4,1,21329989885,0,2,37,-72738061744,7,5790921632205,45,4,1,2496244757,0,2,37,2596918768,13,5790921632205,47,5,1,20680760193,0,3,45,-90922577180,39,3246148460,15,5791753713791,55,5,1,262698303326,0,2,39,589003309015] ++ [23,4160407930,63,6,1,262049073634,0,3,55,3895378152,47,-1448209880646,31,4992489516,119,6,1,649229692,0,1,55,1572294441804,127,7,1,0,0,2,119,4544607844,63,1834343515438])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,119,127],23,127,-4955853886333,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,267041563148,0,1175714101144,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,119,127]⟩] [⟨1,354923584985,0,1263596122981,[(0, -87882021837)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,285226078584,0,1512165399693,[(0, -18184515436)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,119,127]⟩] (HAppend.hAppend [⟨3,373108100421,0,1687929443367,[(2, -175764043674),(1, -36369030872)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3977556035,0,561704065081,[(1, 701892057900)],[5,7,13,15,23,31,37,39,45,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,22162071471,0,635091356517,[(5, -54553546308),(3, 1052838086850)],[7,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,354274355293,0,1612594462855,[(1, 1615009852243)],[9,11,13,15,27,31,45,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,372458870729,0,2036278553549,[(9, -54553546308),(3, 1615659081935)],[11,15,27,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3328326343,0,559756376005,[(9, 1052838086850),(5, 1947689076)],[13,15,31,45,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,21512841779,0,632494437749,[(13, -72738061744),(11, 1403784115800),(7, 2596918768)],[15,31,47,63,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,526594392025,0,2721137507867,[(2, 1313108249338)],[18,19,23,27,31,55,63,119,127]⟩] (HAppend.hAppend [⟨11,614476413862,0,2984783573378,[(18, -263646065511),(3, 1071739935897)],[19,23,27,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,263530384912,0,1580999457578,[(19, 1403784115800),(7, 830371622456)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,613827184170,0,3594066149704,[(19, 1616308311627),(11, -965473253764)],[27,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,262881155220,0,1839336004954,[(27, 1754730144750),(23, 3246148460),(15, -1206841567205)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,3145474449,0,297807976380,[(5, 5790089550619)],[37,39,45,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,21329989885,0,389379783252,[(37, -72738061744),(7, 5790921632205)],[39,47,55,63,119,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2496244757,0,295211057612,[(37, 2596918768),(13, 5790921632205)],[45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,20680760193,0,386133634792,[(45, -90922577180),(39, 3246148460),(15, 5791753713791)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,262698303326,0,1576839049648,[(39, 589003309015),(23, 4160407930)],[55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,262049073634,0,1834343515438,[(55, 3895378152),(47, -1448209880646),(31, 4992489516)],[63,127]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨21,649229692,0,4544607844,[(55, 1572294441804)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 4544607844),(63, 1834343515438)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,119]⟩
def initial : Sparse.Cells := [(22, 55, 28141568841581),(21, 10, 6502398906309),(20, 45, -60951734337878),(19, 10, -9220545511731),(18, 15, 32974177673473),(17, 3, 6316901753256),(16, 4, 6227643927857),(15, 1, 1448245700349),(14, 20, -63121021861770),(13, 6, -20540367379894),(12, 6, -17829165123228),(11, 3, -12011003730633),(10, 1, -3660930152431),(9, 8, -25644614580268),(8, 2, -6715784130271),(7, 3, -10481868822850),(6, 1, -3428726055927),(5, 3, -12520628607363),(4, 1, -4341843850270),(3, 2, -10229907384485),(2, 1, -4974038401769),(1, 1, -5043735908170),(0, 1, -4955853886333)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [182]
def batchB000 : List Choice := [⟨1,188,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,82,[]⟩]
def batchB002 : List Choice := [⟨3,47,[]⟩]
def batchB003 : List Choice := [⟨5,72,[68,71]⟩,⟨7,19,[15,18]⟩]
def batchB005 : List Choice := [⟨9,33,[]⟩,⟨11,12,[]⟩,⟨13,14,[13]⟩,⟨15,5,[4]⟩,⟨18,7,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩]
def batchB017 : List Choice := [⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB017)))⟩
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 20, 2930985064515203883145412963606989226949142606947415748680666051087218469700686985372862937794774994831727082431542838568350092549956750477925893037068432745231975834414726428463047517377273324638390331493528599550911358410912179813436760292669787147790746518374939378591523385480531836173871159422493533043685592270507476067644068710464069145646611888104233151482759442694900057656433705847385944521256829987199231250531053462066524826160183722504567874323897838703024509776010683582866931680481802710740939873486917223799937308879168647654810916449262107730118512599625495904316717438908257642955171746840704115191674571684782348050873121382579630940182)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 14, 1198394092491906205142314360979406081083738845823662321044961996958853656142502376329199024175286939394689634675610336185834439549040371836010387773953197114587272027965841559659610594305764209999405162657512215362136182996832333882350397501266203687526189333629345294762177955347018911562020471555286476283285079645930737121539793742714459014138620137976897048060268453336286952364950987161991400908745269766423152593699317343606705943559030239049769871176636877260570646)] 6 1117297456770463749),(Sparse.frame 127 [(562949953421312, 20, 2930985064515203883145412963606989226949142606947415748680666051087218469700686985372862937794774994831727082431542838568350092549956750477925893037068432745231975834414726428463047517377273324638390331493528599550911358410912179813436760292669787147790746518374939378591523385480531836173871159422493533043685592270507476067644068710464069145646611888104233151482759442694900057656433705847385944521256829987199231250531053462066524826160183722504567874323897838703024509776010683582866931680481802710740939873486917223799937308879168647654810916449262107730118512599625495904316717438908257642955171746840704115191674571684782348050873121382579630940182)] 9 9598117126888162423077881863)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 188 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 92 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB017)))
end NOTTKernel.R00490

namespace NOTTKernel.R00490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00490
