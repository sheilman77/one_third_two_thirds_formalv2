import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002578548143,[],[[141391679228600000,0,3,4],[604932689564200000,0,4,5],[121090718310500000,0,6,7],[66292456448300000,4,1,2],[33146228224150000000,25,7,20,173],[3223185180000000,1,0],[3223185180000000,1,1],[3223185180000000,1,2],[3223185180000000,1,3],[3223185180000000,1,4],[3223185180000000,1,5],[3223185180000000,1,6],[3223185180000000,1,7]]⟩
def wire : List Int := (([8,4,-8386160567441,23,0,0,0,713764020920,0,0,1,1,1,761702610697,0,1,0,-47938589777,2,1,1,2256229625,0,1,0,711507791295,3,2,1,50194819402,0,2,2,-95877179554,1,1423015582590,5,2,1,1376043948368,0,1,1,-1228682675342,7,3,1,664536157073] ++ [0,2,5,2134523373885,3,-1843024013013,9,2,1,761380292179,0,1,1,644637036,11,3,1,49872500884,0,2,9,2134523373885,3,966955554,13,3,1,1375721629850,0,2,9,-1843024013013,5,966955554,15,4,1,664213838555,0,3,13,2846031165180,11,-2457365350684,7,1289274072,23,4]) ++ ([1,664213838555,0,1,7,1415206066358,31,5,1,663891520037,0,2,23,1611592590,15,1611592590,39,4,1,664213838555,0,1,7,6050616169714,47,5,1,663891520037,0,2,39,1611592590,15,6050938488232,55,5,1,663891520037,0,2,39,1415528384876,23,1611592590,63,6,1,663569201519] ++ ([0,3,55,1933911108,47,1933911108,31,1933911108,79,5,1,663891520037,0,1,15,1611592590,95,6,1,663569201519,0,2,79,1933911108,31,1933911108,111,6,1,663569201519,0,2,79,6051260806750,47,1933911108,127,7,1,663246883001,0,3,111,2256229626,95,2256229626,63,2256229626] ++ [183,6,1,644637036,0,1,55,5190388481111,191,7,1,322318518,0,2,183,2256229626,63,5853635364112,255,8,1,0,0,2,191,2578548144,127,5305975064008])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,183,191,255],23,255,-8386160567441,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,713764020920,0,3471009013943,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] [⟨1,761702610697,0,4278393984792,[(0, -47938589777)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,2256229625,0,2759501222648,[(0, 711507791295)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,50194819402,0,2855378402202,[(2, -95877179554),(1, 1423015582590)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1376043948368,0,7447589445289,[(1, -1228682675342)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,664536157073,0,5313066071404,[(5, 2134523373885),(3, -1843024013013)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,761380292179,0,4988934820533,[(1, 644637036)],[9,11,13,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,49872500884,0,2854411446648,[(9, 2134523373885),(3, 966955554)],[11,15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1375721629850,0,8157807962512,[(9, -1843024013013),(5, 966955554)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,664213838555,0,5311776797332,[(13, 2846031165180),(11, -2457365350684),(7, 1289274072)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,664213838555,0,5196834851471,[(7, 1415206066358)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,663891520037,0,5310165204742,[(23, 1611592590),(15, 1611592590)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,664213838555,0,5311776797332,[(7, 6050616169714)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,663891520037,0,5310165204742,[(39, 1611592590),(15, 6050938488232)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,663891520037,0,5195223258881,[(39, 1415528384876),(23, 1611592590)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,663569201519,0,5308231293634,[(55, 1933911108),(47, 1933911108),(31, 1933911108)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,663891520037,0,5310165204742,[(15, 1611592590)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,663569201519,0,5308231293634,[(79, 1933911108),(31, 1933911108)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,663569201519,0,5308231293634,[(79, 6051260806750),(47, 1933911108)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,663246883001,0,5305975064008,[(111, 2256229626),(95, 2256229626),(63, 2256229626)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨20,644637036,0,4834777770,[(55, 5190388481111)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,322318518,0,2578548144,[(183, 2256229626),(63, 5853635364112)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 2578548144),(127, 5305975064008)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(22, 100, 25057092517732),(21, 34, 25883617891522),(20, 6, 5799377497222),(19, 66, -351108550235214),(18, 19, -48365456785799),(17, 19, -159060917426139),(16, 8, -68676097349503),(15, 28, -143831087178592),(14, 6, -25342953389444),(13, 11, -28120718912484),(12, 3, -7844071505887),(11, 11, -90421564387688),(10, 3, -21750301815955),(9, 8, -68688990090223),(8, 2, -19938293410201),(7, 3, -21078610765517),(6, 1, -8433454520182),(5, 3, -25995920015029),(4, 1, -9662781832560),(3, 2, -14781613530328),(2, 1, -7674652776146),(1, 1, -8434099157218),(0, 1, -8386160567441)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,112,[]⟩]
def batchB001 : List Choice := [⟨2,134,[]⟩]
def batchB002 : List Choice := [⟨3,70,[]⟩]
def batchB003 : List Choice := [⟨5,31,[]⟩,⟨7,19,[]⟩,⟨9,30,[]⟩]
def batchB006 : List Choice := [⟨11,18,[]⟩,⟨13,14,[]⟩,⟨15,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 21, 33100975349206708018787894285098525633256883819010050422231819191416917363590546843392569840739760338275817731211086065662036295834744353995226535665472551018076828191236606550077716162829063063889615332732047881641751895574171595750941959917122945618666580659501555738841869773598293881308259201921543686424543879444382001907214310306952309862473450196434239256774776661158688085594259799449540527538619938377471015876414285322378708823118082418677373282611978403775419313745246910903047944043929144300363106254862175001269451706890904946781917108408447023592564471636022556759816181708089479337334782600874035760171880749922785585720899658621518903052510752040648762197283694531316323691568281136226948238495020039158120470)] 12 252655886717794805156372422954969995265)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 11, 4883446800549334481760423147652992454369485945094631600470558865812495221298388285513290656193371208092038968820622937184440663014823464151432439889085383040046754622919537781065307881100697466877129110468733786230745953888484662371866632949164087914826263576781377886180487036785552044785479227281190661031052238722575498962098507739646293190459883895436427563508255495971671247282198)] 2 194639),(Sparse.frame 127 [(4503599627370496, 21, 33100975349206708018787894285098525633256883819010050422231819191416917363590546843392569840739760338275817731211086065662036295834744353995226535665472551018076828191236606550077716162829063063889615332732047881641751895574171595750941959917122945618666580659501555738841869773598293881308259201921543686424543879444382001907214310306952309862473450196434239256774776661158688085594259799449540527538619938377471015876414285322378708823118082418677373282611978403775419313745246910903047944043929144300363106254862175001269451706890904946781917108408447023592564471636022556759816181708089479337334782600874035760171880749922785585720899658621518903052510752040648762197283694531316323691568281136226948238495020039158120470)] 5 1671936409122831)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 112 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 16 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 18, 461840789346785477857856047422008008137016706752560326884131974731360814329756277059676870502834270107994803365911832319389616595217652009648898843311707883449366873195296107352148901025245670378964993474072716427947676598293091816072655342842790980894790124524375850409800228757713052061581420846700406670192509652201703697514013301244439088125852373152391797306128132907729460202155825669464694413066700821869413720327517392366532338210966505212867022150171545927474402728521300103437321803249209695240137781821165707399908272768865519108556669440429473087143347672692333508815543594561363846679173147370579261462790166)] 9 29413016363721667440684308482)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 18, 461840789346785477857856047422008008137016706752560326884131974731360814329756277059676870502834270107994803365911832319389616595217652009648898843311707883449366873195296107352148901025245670378964993474072716427947676598293091816072655342842790980894790124524375850409800228757713052061581420846700406670192509652201703697514013301244439088125852373152391797306128132907729460202155825669464694413066700821869413720327517392366532338210966505212867022150171545927474402728521300103437321803249209695240137781821165707399908272768865519108556669440429473087143347672692333508815543594561363846679173147370579261462790166)] 7 7012609568529526577159)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 134 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 38 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R01092

namespace NOTTKernel.R01092
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01092
