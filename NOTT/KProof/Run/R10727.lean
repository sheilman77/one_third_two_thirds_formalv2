import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034041157839,[],[[30871443788300000,7,5,6],[25861893873420000,7,6,7],[21853933304660000,7,7,8],[214127290336200000,6,8],[37823508710000000,1,0],[37823508710000000,1,1],[37823508710000000,1,2],[37823508710000000,1,3],[37823508710000000,1,4],[37823508710000000,1,5],[37823508710000000,1,6],[37823508710000000,1,7],[37823508710000000,1,8]]⟩
def wire : List Int := (([9,7,-20067206048241,26,0,0,0,2175314061198,0,0,1,1,0,2171531710327,0,1,0,3782350871,2,1,0,2171531710327,0,1,0,3782350871,3,2,1,2910067251756,0,2,2,-1477071082858,1,-1477071082858,5,2,1,2167749359456,0,1,1,7564701742,7,3,1,2906284900885] ++ ([0,2,5,-2215606624287,3,11347052613,15,4,1,2902502550014,0,1,7,15129403484,31,5,1,4308827306726,0,1,15,-7031623783560,63,6,1,450590841667,0,1,31,23149418790354,95,6,1,4163202575120,0,1,31,873748389636,127,7,1,304966110061,0,2,95,27007655255413,63,1019373121242] ++ [159,6,1,4162661500444,0,1,31,876994837692,191,7,1,304425035385,0,2,159,27007655255413,63,1023160643974,223,7,1,4017036768838,0,2,159,1019373121242,95,1023160643974,255,8,1,158800303779,0,3,223,30865891720472,191,1164997852848,127,1169326450256,259,3,1,2751266947977,0,1,3,476400911337])) ++ ([263,4,1,2747484597106,0,2,259,15129403484,7,635201215116,271,5,1,2743702246235,0,2,263,18911754355,15,794001518895,287,6,1,4150027002947,0,2,271,-8437948540272,31,952801822674,319,7,1,291790537888,0,2,287,27007655255413,63,1111602126453,351,7,1,4004402271341,0,2,287,1019373121242] ++ ([95,1111602126453,383,8,1,146165806282,0,3,351,30865891720472,319,1164997852848,127,1270402430232,415,7,1,4003861196665,0,2,287,1023160643974,159,1111602126453,447,8,1,145624731606,0,3,415,30865891720472,319,1169326450256,191,1270402430232,479,8,1,3858236465059,0,3,415,1164997852848,351,1169326450256,223,1270402430232] ++ [511,9,1,0,0,4,479,34724128185531,447,1310622584454,383,1315492256538,255,1429202734011])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,259,263,271,287,319,351,383,415,447,479,511],26,511,-20067206048241,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2175314061198,0,17520215999767,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,259,263,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2171531710327,0,17516433648896,[(0, 3782350871)],[1,3,5,7,15,31,63,95,127,159,191,223,255,259,263,271,287,319,351,383,415,447,479,511]⟩] [⟨2,2171531710327,0,18258751541196,[(0, 3782350871)],[2,3,7,15,31,63,95,127,159,191,223,255,259,263,271,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2910067251756,0,19735822624054,[(2, -1477071082858),(1, -1477071082858)],[3,7,15,31,63,95,127,159,191,223,255,259,263,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2167749359456,0,17508868947154,[(1, 7564701742)],[5,7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2906284900885,0,19724475571441,[(5, -2215606624287),(3, 11347052613)],[7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,2902502550014,0,19709346167957,[(7, 15129403484)],[15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4308827306726,0,26740969951517,[(15, -7031623783560)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,450590841667,0,3591551161163,[(31, 23149418790354)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨9,4163202575120,0,29593549942183,[(31, 873748389636)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,304966110061,0,2585894686770,[(95, 27007655255413),(63, 1019373121242)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,4162661500444,0,29588680270099,[(31, 876994837692)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,304425035385,0,2581025014686,[(159, 27007655255413),(63, 1023160643974)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,4017036768838,0,32295094454483,[(159, 1019373121242),(95, 1023160643974)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,158800303779,0,1429202734011,[(223, 30865891720472),(191, 1164997852848),(127, 1169326450256)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,2751266947977,0,21083696907690,[(3, 476400911337)],[259,263,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2747484597106,0,21068567504206,[(259, 15129403484),(7, 635201215116)],[263,271,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2743702246235,0,21049655749851,[(263, 18911754355),(15, 794001518895)],[271,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,4150027002947,0,29487604290123,[(271, -8437948540272),(31, 952801822674)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,291790537888,0,2479949034710,[(287, 27007655255413),(63, 1111602126453)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,4004402271341,0,32181383977010,[(287, 1019373121242),(95, 1111602126453)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,146165806282,0,1315492256538,[(351, 30865891720472),(319, 1164997852848),(127, 1270402430232)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4003861196665,0,32176514304926,[(287, 1023160643974),(159, 1111602126453)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,145624731606,0,1310622584454,[(415, 30865891720472),(319, 1169326450256),(191, 1270402430232)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,3858236465059,0,34724128185531,[(415, 1164997852848),(351, 1169326450256),(223, 1270402430232)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 34724128185531),(447, 1310622584454),(383, 1315492256538),(255, 1429202734011)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255,259,263,271,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(25, 120, 432274348280616),(24, 34, -898153123133676),(23, 34, 15149363295762),(22, 14, -388513009205595),(21, 34, 15016258925466),(20, 14, -388564411299815),(19, 14, -35866296621780),(18, 11, -319354322966371),(17, 8, -168329895896844),(16, 5, -105522086360611),(15, 2, -42128187737782),(14, 18, 4627937079084),(13, 6, -161378657453114),(12, 6, -16586799848447),(11, 3, -83748259702297),(10, 6, -16607901760811),(9, 3, -83757999046465),(8, 3, -16930987844311),(7, 3, -86379244215373),(6, 3, -65284372864693),(5, 3, -65329761075145),(4, 1, -20055858995628),(3, 2, -43080989560456),(2, 1, -20063423697370),(1, 1, -20063423697370),(0, 1, -20067206048241)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,8,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10727

namespace NOTTKernel.R10727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10727

namespace NOTTKernel.R10727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10727

namespace NOTTKernel.R10727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10727

namespace NOTTKernel.R10727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10727

namespace NOTTKernel.R10727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10727

namespace NOTTKernel.R10727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10727
