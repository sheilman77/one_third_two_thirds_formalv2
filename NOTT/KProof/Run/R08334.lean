import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012025884032,[],[[189691796658900000,0,3,4],[251944944490300000,4,3,4],[54252522528000000,4,5,6],[25216579183250000,7,6,7],[251944944490300000,6,7],[15032355040000000,1,0],[15032355040000000,1,1],[15032355040000000,1,2],[15032355040000000,1,3],[15032355040000000,1,4],[15032355040000000,1,5],[15032355040000000,1,6],[15032355040000000,1,7]]⟩
def wire : List Int := ((([8,7,-23136226961105,37,0,0,0,2531475328930,0,0,1,1,0,2529972093426,0,1,0,1503235504,2,1,0,2529972093426,0,1,0,1503235504,3,2,1,2711884777511,0,2,2,-363825368170,1,-363825368170,5,2,1,3612447487888,0,1,1,-2164950788924,7,3,1,3794360171973] ++ [0,2,5,-545738052255,3,-3247426183386,11,3,1,7516177516,0,1,3,8113105799985,15,4,1,1089991571978,0,2,11,-4329901577848,7,10817474399980,21,3,1,5946977777699,0,1,5,-5106672902844,23,4,1,6168386298185,0,2,21,-885634081944,7,-7599186538259,31,5,1,3464017698190,0,2]) ++ ([23,13521842999975,15,-11870130631060,37,3,1,3028923190704,0,1,5,1750572891552,39,4,1,3210835874789,0,2,37,-727650736340,7,2334097188736,47,5,1,506467274794,0,2,39,13521842999975,15,2917621485920,53,4,1,5363453480515,0,2,37,-7441203192655,21,2334097188736,55,5,1,5584862001001,0,3] ++ [53,-1107042602430,39,-9973212664471,23,2917621485920,63,6,1,2880493401006,0,3,55,16226211599970,47,-14244156757272,31,3501145783104,87,5,1,3521496457636,0,1,23,13234449202745,95,6,1,817127857641,0,2,87,16226211599970,31,15881339043294,119,6,1,2937972160452,0,2,87,3501145783104,55,15881339043294,127,7])) ++ (([1,233603560457,0,3,119,18930580199965,95,4084670080288,63,18528228883843,133,3,1,3378843927431,0,1,5,700810681371,135,4,1,3560756611516,0,2,133,-727650736340,7,934414241828,143,5,1,856388011521,0,2,135,13521842999975,15,1168017802285,149,4,1,5713374217242,0,2,133,-7441203192655,21,934414241828] ++ [151,5,1,5934782737728,0,3,149,-1107042602430,135,-9973212664471,23,1168017802285,159,6,1,3230414137733,0,3,151,16226211599970,143,-14244156757272,31,1401621362742,165,4,1,2795319630247,0,2,133,2334097188736,37,934414241828,167,5,1,2977232314332,0,3,165,-909563420425,135,2917621485920,39,1168017802285,175,6]) ++ ([1,272863714337,0,3,167,16226211599970,143,3501145783104,47,1401621362742,181,5,1,5129849920058,0,3,165,-9775733482466,149,2917621485920,53,1168017802285,183,6,1,5351258440544,0,4,181,-1328451122916,167,-12347238790683,151,3501145783104,55,1401621362742,191,7,1,2646889840549,0,4,183,18930580199965,175,-16618182883484,159,4084670080288] ++ ([63,1635224923199,215,6,1,3287892897179,0,2,151,15881339043294,87,1401621362742,223,7,1,583524297184,0,3,215,18930580199965,159,18528228883843,95,1635224923199,247,7,1,2704368599995,0,3,215,4084670080288,183,18528228883843,119,1635224923199,255,8,1,0,0,4,247,21634948799960,223,4668194377472,191,21175118724392] ++ [127,1868828483656]))))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,133,135,143,149,151,159,165,167,175,181,183,191,215,223,247,255],37,255,-23136226961105,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2531475328930,0,12297060779041,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,133,135,143,149,151,159,165,167,175,181,183,191,215,223,247,255]⟩] [⟨1,2529972093426,0,12295557543537,[(0, 1503235504)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,133,135,143,149,151,159,165,167,175,181,183,191,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,2529972093426,0,12295557543537,[(0, 1503235504)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩] [⟨3,2711884777511,0,12659382911707,[(2, -363825368170),(1, -363825368170)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3612447487888,0,19147915037295,[(1, -2164950788924)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,133,135,143,149,151,159,165,167,175,181,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3794360171973,0,19693653089550,[(5, -545738052255),(3, -3247426183386)],[7,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,7516177516,0,4546277111722,[(3, 8113105799985)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1089991571978,0,8876178689570,[(11, -4329901577848),(7, 10817474399980)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5946977777699,0,34471046525269,[(5, -5106672902844)],[21,23,31,53,55,63,87,95,119,127,149,151,159,181,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6168386298185,0,35356680607213,[(21, -885634081944),(7, -7599186538259)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3464017698190,0,21834837607238,[(23, 13521842999975),(15, -11870130631060)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,3028923190704,0,18752749467285,[(5, 1750572891552)],[37,39,47,53,55,63,119,127,165,167,175,181,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3210835874789,0,19480400203625,[(37, -727650736340),(7, 2334097188736)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,506467274794,0,5958557203650,[(39, 13521842999975),(15, 2917621485920)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,5363453480515,0,35516226365039,[(37, -7441203192655),(21, 2334097188736)],[53,55,63,119,127,181,183,191,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5584862001001,0,36623268967469,[(53, -1107042602430),(39, -9973212664471),(23, 2917621485920)],[55,63,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2880493401006,0,20397057367499,[(55, 16226211599970),(47, -14244156757272),(31, 3501145783104)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨17,3521496457636,0,22179710163914,[(23, 13234449202745)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,817127857641,0,5953498563944,[(87, 16226211599970),(31, 15881339043294)],[95,127,223,255]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,2937972160452,0,20799408683621,[(87, 3501145783104),(55, 15881339043294)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,233603560457,0,1868828483656,[(119, 18930580199965),(95, 4084670080288),(63, 18528228883843)],[127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,3378843927431,0,20852273887647,[(5, 700810681371)],[133,135,143,149,151,159,165,167,175,181,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,3560756611516,0,21579924623987,[(133, -727650736340),(7, 934414241828)],[135,143,151,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,856388011521,0,8058081624012,[(135, 13521842999975),(15, 1168017802285)],[143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨24,5713374217242,0,38315592258855,[(133, -7441203192655),(21, 934414241828)],[149,151,159,181,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,5934782737728,0,39422634861285,[(149, -1107042602430),(135, -9973212664471),(23, 1168017802285)],[151,159,183,191,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨26,3230414137733,0,23196423261315,[(151, 16226211599970),(143, -14244156757272),(31, 1401621362742)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨27,2795319630247,0,19873584020453,[(133, 2334097188736),(37, 934414241828)],[165,167,175,181,183,191,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,2977232314332,0,20783147440878,[(165, -909563420425),(135, 2917621485920),(39, 1168017802285)],[167,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,272863714337,0,4556935840908,[(167, 16226211599970),(143, 3501145783104),(47, 1401621362742)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨30,5129849920058,0,38777247801441,[(165, -9775733482466),(149, 2917621485920),(53, 1168017802285)],[181,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨31,5351258440544,0,40105698924357,[(181, -1328451122916),(167, -12347238790683),(151, 3501145783104),(55, 1401621362742)],[183,191,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,2646889840549,0,21175118724392,[(183, 18930580199965),(175, -16618182883484),(159, 4084670080288),(63, 1635224923199)],[191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨33,3287892897179,0,23598774577437,[(151, 15881339043294),(87, 1401621362742)],[215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,583524297184,0,4668194377472,[(215, 18930580199965),(159, 18528228883843),(95, 1635224923199)],[223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨35,2704368599995,0,21634948799960,[(215, 4084670080288),(183, 18528228883843),(119, 1635224923199)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨36,0,0,0,[(247, 21634948799960),(223, 4668194377472),(191, 21175118724392),(127, 1868828483656)],[255]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,133,135,143,149,151,159,165,167,175,181,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(36, 294, 883582285549461),(35, 64, -872267973306336),(34, 55, -183694930016040),(33, 14, -250303635595538),(32, 120, -2264473884459654),(31, 36, -1141850240606408),(30, 6, -176834197659696),(29, 28, -264942240047904),(28, 10, -228828482592896),(27, 2, -44879454025563),(26, 28, -640809725279519),(25, 10, -334234404055242),(24, 2, -61512000201350),(23, 9, -128248803618201),(22, 4, -101860634965104),(21, 1, -24598863833154),(20, 55, -81168154155029),(19, 14, -227208866971556),(18, 13, -97658024689684),(17, 4, -80489107424204),(16, 28, -593220505084647),(15, 10, -319537733112708),(14, 2, -59062555044261),(13, 9, -114251974149121),(12, 4, -96611823914199),(11, 1, -23549101622973),(10, 9, -225005815055006),(9, 4, -133426904235184),(8, 1, -30406347417369),(7, 5, -86315629664422),(6, 2, -30770886587572),(5, 3, -79337363121094),(4, 1, -25299674514525),(3, 2, -46997098187542),(2, 1, -23134723725601),(1, 1, -23134723725601),(0, 1, -23136226961105)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,75,[]⟩]
def batchB001 : List Choice := [⟨5,20,[]⟩,⟨7,18,[]⟩]
def batchB003 : List Choice := [⟨11,87,[1,40,41,42,48,66,67,81,82]⟩]
def batchB004 : List Choice := [⟨15,25,[20]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨37,8,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨133,8,[]⟩,⟨135,6,[]⟩,⟨143,4,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨165,3,[]⟩,⟨167,2,[]⟩,⟨175,1,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def batchB030 : List Choice := [⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB030)))⟩
end NOTTKernel.R08334

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08334

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08334

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08334

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08334

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08334

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08334

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08334

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB030 : batchB030.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08334

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB004 passB030)))
end NOTTKernel.R08334

namespace NOTTKernel.R08334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08334
