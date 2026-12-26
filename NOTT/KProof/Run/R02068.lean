import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,13,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002775994825,[],[[257968239310800000,0,2,3],[289135083553700000,0,3,4],[252816473907800000,0,4,5],[187603475937400000,0,5,6],[1251142722570000000,1,7],[3469993530000000,1,0],[3469993530000000,1,1],[3469993530000000,1,2],[3469993530000000,1,3],[3469993530000000,1,4],[3469993530000000,1,5],[3469993530000000,1,6]]⟩
def wire : List Int := (([8,2,-4479454175086,26,0,0,0,127543267728,0,0,1,1,0,127196268375,0,1,0,346999353,2,1,1,127196268375,0,1,0,346999353,3,2,1,126849269022,0,2,2,693998706,1,693998706,5,2,1,126849269022,0,1,1,693998706,7,3,1,126502269669] ++ ([0,2,5,1040998059,3,1040998059,9,2,1,126849269022,0,1,1,2580376391814,11,3,1,126502269669,0,2,9,1040998059,3,2580723391167,13,3,1,126502269669,0,2,9,1040998059,5,1040998059,15,4,1,126155270316,0,3,13,1387997412,11,1387997412,7,1387997412,18,2] ++ [1,126849269022,0,1,2,2892044834243,19,3,1,126502269669,0,2,18,1040998059,3,2892391833596,23,4,1,126155270316,0,2,19,1387997412,7,2892738832949,27,4,1,126155270316,0,2,19,2581070390520,11,1387997412,31,5,1,125808270963,0,3,27,1734996765,23,1734996765,15,1734996765])) ++ ([39,4,1,126155270316,0,1,7,2529552736490,47,5,1,125808270963,0,2,39,1734996765,15,2529899735843,55,5,1,125808270963,0,2,39,2893085832302,23,1734996765,63,6,1,125461271610,0,3,55,2081996118,47,2081996118,31,2081996118,77,4,1,126155270316,0,1,13,1877422756786] ++ ([79,5,1,125808270963,0,2,77,1734996765,15,1877769756139,95,6,1,125461271610,0,2,79,2081996118,31,1878116755492,111,6,1,125461271610,0,2,79,2530246735196,47,2081996118,127,7,1,125114272257,0,3,111,2428995471,95,2428995471,63,2428995471,239,7,1,346999353,0,1] ++ [111,875799905799,255,8,1,0,0,2,239,2775994824,127,1000914178056])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,77,79,95,111,127,239,255],26,255,-4479454175086,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,127543267728,0,1010630159940,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,77,79,95,111,127,239,255]⟩] [⟨1,127196268375,0,1010283160587,[(0, 346999353)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,127196268375,0,1010283160587,[(0, 346999353)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,126849269022,0,1009589161881,[(2, 693998706),(1, 693998706)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,126849269022,0,1009589161881,[(1, 693998706)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,126502269669,0,1008548163822,[(5, 1040998059),(3, 1040998059)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,126849269022,0,1009589161881,[(1, 2580376391814)],[9,11,13,15,27,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,126502269669,0,1008548163822,[(9, 1040998059),(3, 2580723391167)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,126502269669,0,1008548163822,[(9, 1040998059),(5, 1040998059)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,126155270316,0,1007160166410,[(13, 1387997412),(11, 1387997412),(7, 1387997412)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,126849269022,0,1009589161881,[(2, 2892044834243)],[18,19,23,27,31,55,63,95,127,255]⟩] (HAppend.hAppend [⟨11,126502269669,0,1008548163822,[(18, 1040998059),(3, 2892391833596)],[19,23,27,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,126155270316,0,1007160166410,[(19, 1387997412),(7, 2892738832949)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,126155270316,0,1007160166410,[(19, 2581070390520),(11, 1387997412)],[27,31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,125808270963,0,1005425169645,[(27, 1734996765),(23, 1734996765),(15, 1734996765)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,126155270316,0,882392893506,[(7, 2529552736490)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,125808270963,0,880657896741,[(39, 1734996765),(15, 2529899735843)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,125808270963,0,1005425169645,[(39, 2893085832302),(23, 1734996765)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,125461271610,0,1003343173527,[(55, 2081996118),(47, 2081996118),(31, 2081996118)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨19,126155270316,0,1007160166410,[(13, 1877422756786)],[77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,125808270963,0,1005425169645,[(77, 1734996765),(15, 1877769756139)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,125461271610,0,1003343173527,[(79, 2081996118),(31, 1878116755492)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,125461271610,0,878575900623,[(79, 2530246735196),(47, 2081996118)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,125114272257,0,1000914178056,[(111, 2428995471),(95, 2428995471),(63, 2428995471)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨24,346999353,0,2775994824,[(111, 875799905799)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 2775994824),(127, 1000914178056)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,77,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(25, 112, 43562105965307),(24, 21, 19545235711996),(23, 91, -67124615841089),(22, 21, 1153437690217),(21, 30, -13166579462517),(20, 10, -13083732288630),(19, 2, -2620216451256),(18, 40, -55332512656650),(17, 9, -6661590926052),(16, 11, -11088199330411),(15, 3, -5843458327434),(14, 20, -37666002244907),(13, 6, -2703758224077),(12, 6, -9507800076114),(11, 3, -4758064030293),(10, 1, -1587062341490),(9, 8, -25489143880016),(8, 2, -6375061964828),(7, 3, -5693069357580),(6, 1, -1898730783919),(5, 3, -13432116536904),(4, 1, -4478413177027),(3, 2, -8956826354054),(2, 1, -4479107175733),(1, 1, -4479107175733),(0, 1, -4479454175086)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,124,[]⟩]
def batchB001 : List Choice := [⟨3,82,[]⟩]
def batchB002 : List Choice := [⟨5,145,[]⟩]
def batchB003 : List Choice := [⟨7,45,[]⟩]
def batchB004 : List Choice := [⟨9,63,[]⟩,⟨11,23,[]⟩]
def batchB006 : List Choice := [⟨13,27,[]⟩,⟨15,13,[]⟩,⟨18,16,[]⟩,⟨19,11,[]⟩,⟨23,10,[]⟩,⟨27,3,[]⟩,⟨31,4,[]⟩]
def batchB013 : List Choice := [⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨77,2,[]⟩,⟨79,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB006 batchB013)))⟩
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 20, 1495548778227807261473234701583749164619624905330968138925489787420809480285547466199635719725537323862188170908924087912978139622725521070127965150865456901273708433766387150973629031587741252963836514688763706063151794316715930214557962132998501791127569700537843103249745950698830729175088438215665290158447755127821111929502458307722414132461850209573688212812909342317159614526569260390057057165787909032767624106801006422233979554637545623752877271959443902427465958210152659157321506439209993864553900000730993599097689557556886491087889573547423371417479196794359203177601490503049459988626315845100318443999034432852815931077302675307326398216476380332195865)] 15 1804743856627567970867576370768805615775741122562)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 5, 269890101291212540310263492616293748348516744715510929589718422924808780980881322591889056907397317118179184569054641283104736653198523910520464388831874478455506268185)] 1 63),(Sparse.frame 126 [(2251799813685248, 10, 32683662052545633378862286129237860989875221285283741611875759004013068320953664520229565371155713125842612590085861787849321649038392547863527651157850135481922201033880835300552409359453597449202872683368600814591914976306928058572996194176610100893187004143599138991725289171020040294236775333424164193562873371672517554372287746613273)] 2 129071),(Sparse.frame 127 [(1125899906842624, 20, 1495548778227807261473234701583749164619624905330968138925489787420809480285547466199635719725537323862188170908924087912978139622725521070127965150865456901273708433766387150973629031587741252963836514688763706063151794316715930214557962132998501791127569700537843103249745950698830729175088438215665290158447755127821111929502458307722414132461850209573688212812909342317159614526569260390057057165787909032767624106801006422233979554637545623752877271959443902427465958210152659157321506439209993864553900000730993599097689557556886491087889573547423371417479196794359203177601490503049459988626315845100318443999034432852815931077302675307326398216476380332195865)] 10 50091704579468209503555941341202)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 124 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 28 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 85462854909145107134215843638126336802609206726801200615883897196106076144146165829417817245713504926001969913896830965208164921691908369122135159177535166126464419577371024083526191502402123544021623374349219065545606060765912273724849311906894699285418759057157903691017232475906401653061433795269751068139356267877483201858617748083927490807796299958549422132658608661029584893805498493267830007027141224769638216317428727563445355949371911369863165211182034608600736129112111382450004087076680649633168110917448749034597413852685770193320584354943789050112774169)] 12 210118014996566191398050462406507771909)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 14, 76227498154226579972124760176896587888927359385422196471627179460544105027975962737250455950371506470377560646644038695500125971439262926233810551042070431376050720495640110617481945992892837428295127919064627454186827588357515134165137020222579433067842051206136718808977660792244830036911605163625391214952474167815171148449719488059606022935228750134378274998014106391681080527666024848280279857656225134138899696164486942933925586370485913756437884691833851808214487065)] 2 161855),(Sparse.frame 127 [(1125899906842624, 17, 85462854909145107134215843638126336802609206726801200615883897196106076144146165829417817245713504926001969913896830965208164921691908369122135159177535166126464419577371024083526191502402123544021623374349219065545606060765912273724849311906894699285418759057157903691017232475906401653061433795269751068139356267877483201858617748083927490807796299958549422132658608661029584893805498493267830007027141224769638216317428727563445355949371911369863165211182034608600736129112111382450004087076680649633168110917448749034597413852685770193320584354943789050112774169)] 10 50096038579122112130653968431117)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 145 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 49 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB006 passB013)))
end NOTTKernel.R02068

namespace NOTTKernel.R02068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,13,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02068
