import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,15,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022077088065,[],[[13827808644240000,7,4,5],[213173650899700000,4,5,6],[32427413132890000,7,6,7],[21341895187820000000,1,8],[1111004804293000000000,5,7,8],[24530097850000000,1,0],[24530097850000000,1,1],[24530097850000000,1,2],[24530097850000000,1,3],[24530097850000000,1,4],[24530097850000000,1,5],[24530097850000000,1,6],[24530097850000000,1,7]]⟩
def wire : List Int := (([9,7,-19855175481471,33,0,0,0,2153813597059,0,0,1,1,0,2151360587274,0,1,0,2453009785,2,1,0,2151360587274,0,1,0,2453009785,3,2,1,2148907577489,0,2,2,4906019570,1,4906019570,5,2,1,2647788179197,0,1,1,-992855183846,7,3,1,2645335169412] ++ ([0,2,5,7359029355,3,-1489282775769,11,3,1,2146454567704,0,1,3,7359029355,15,4,1,4715060735193,0,2,11,-10274424669956,7,-8278902263124,21,3,1,918864121136,0,1,5,5186772174183,23,4,1,916411111351,0,2,21,9812039140,7,6915696232244,31,5,1,2986136677132,0,2] ++ [23,-10348627828905,15,8644620290305,37,3,1,1741189106985,0,1,5,2719797216636,39,4,1,1738736097200,0,2,37,9812039140,7,3626396288848,47,5,1,3808461662981,0,2,39,-10348627828905,15,4532995361060,53,4,1,12265048924,0,2,37,6915696232244,21,3626396288848,55,5,1,9812039139,0,3])) ++ (([53,12265048925,39,8644620290305,23,4532995361060,63,6,1,2079537604920,0,3,55,-12418353394686,47,10373544348366,31,5439594433272,79,5,1,2640429149844,0,1,15,10373157926745,95,6,1,911505091783,0,2,79,10373544348366,31,12447789512094,111,6,1,1733830077632,0,2,79,5439594433272,47,12447789512094,127,7] ++ [1,4906019571,0,3,111,12102468406427,95,6346193505484,63,14522421097443,143,5,1,5733339430111,0,1,15,-5091393474590,159,6,1,4004415372050,0,2,143,10373544348366,31,-6109672169508,175,6,1,4826740357899,0,2,143,5439594433272,47,-6109672169508,191,7,1,3097816299838,0,3,175,12102468406427,159,6346193505484]) ++ ([63,-7127950864426,207,6,1,3658707844762,0,2,143,12447789512094,79,-6109672169508,223,7,1,1929783786701,0,3,207,12102468406427,159,14522421097443,95,-7127950864426,239,7,1,2752108772550,0,3,207,6346193505484,175,14522421097443,111,-7127950864426,255,8,1,1023184714489,0,4,239,13831392464488,223,7252792577696,191,16597052682792] ++ [127,-8146229559344,415,7,1,2981230657561,0,1,159,7162293001423,447,8,1,2074631585349,0,2,415,7252792577696,191,8185477715912,479,8,1,906599072212,0,2,415,16597052682792,223,8185477715912,511,9,1,0,0,3,479,8159391649908,447,18671684268141,255,9208662430401])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511],33,511,-19855175481471,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2153813597059,0,11001531911709,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2151360587274,0,10999078901924,[(0, 2453009785)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] [⟨2,2151360587274,0,13130815410919,[(0, 2453009785)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2148907577489,0,13125909391349,[(2, 4906019570),(1, 4906019570)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2647788179197,0,11991934085770,[(1, -992855183846)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2645335169412,0,14615192167118,[(5, 7359029355),(3, -1489282775769)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,2146454567704,0,17880903981696,[(3, 7359029355)],[11,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4715060735193,0,28155328651652,[(11, -10274424669956),(7, -8278902263124)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,918864121136,0,6805161911587,[(5, 5186772174183)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,916411111351,0,7699495934874,[(21, 9812039140),(7, 6915696232244)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2986136677132,0,19856415888635,[(23, -10348627828905),(15, 8644620290305)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,1741189106985,0,10094461854983,[(5, 2719797216636)],[37,39,47,53,55,63,111,127,175,191,239,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,1738736097200,0,11811120864119,[(37, 9812039140),(7, 3626396288848)],[39,47,55,63,111,127,175,191,239,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3808461662981,0,25612690789578,[(39, -10348627828905),(15, 4532995361060)],[47,63,111,127,175,191,239,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,12265048924,0,3178765622739,[(37, 6915696232244),(21, 3626396288848)],[53,55,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,9812039139,0,3166500573814,[(53, 12265048925),(39, 8644620290305),(23, 4532995361060)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2079537604920,0,15584853968500,[(55, -12418353394686),(47, 10373544348366),(31, 5439594433272)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2640429149844,0,17782170724907,[(15, 10373157926745)],[79,95,111,127,207,223,239,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,911505091783,0,7408626376541,[(79, 10373544348366),(31, 12447789512094)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1733830077632,0,13164901277484,[(79, 5439594433272),(47, 12447789512094)],[111,127,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4906019571,0,1062432871057,[(111, 12102468406427),(95, 6346193505484),(63, 14522421097443)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5733339430111,0,40895127284341,[(15, -5091393474590)],[143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4004415372050,0,30867290463263,[(143, 10373544348366),(31, -6109672169508)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,4826740357899,0,37562475992332,[(143, 5439594433272),(47, -6109672169508)],[175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3097816299838,0,25805715113193,[(175, 12102468406427),(159, 6346193505484),(63, -7127950864426)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3658707844762,0,28447337772247,[(143, 12447789512094),(79, -6109672169508)],[207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1929783786701,0,16344869365820,[(207, 12102468406427),(159, 14522421097443),(95, -7127950864426)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2752108772550,0,23040054894889,[(207, 6346193505484),(175, 14522421097443),(111, -7127950864426)],[239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1023184714489,0,9208662430401,[(239, 13831392464488),(223, 7252792577696),(191, 16597052682792),(127, -8146229559344)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨29,2981230657561,0,24756444332700,[(159, 7162293001423)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,2074631585349,0,18671684268141,[(415, 7252792577696),(191, 8185477715912)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,906599072212,0,8159391649908,[(415, 16597052682792),(223, 8185477715912)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 8159391649908),(447, 18671684268141),(255, 9208662430401)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479]⟩
def initial : Sparse.Cells := [(32, 310, 729200110401592),(31, 52, -273451603773685),(30, 70, -1010384108114065),(29, 14, -282047700941795),(28, 188, -1449498979191132),(27, 38, -707499040623924),(26, 38, -534810793595634),(25, 10, -239058367139801),(24, 56, -1288262255351086),(23, 14, -439882551971147),(22, 14, -382319802961717),(21, 5, -174035855429703),(20, 56, -193372016136568),(19, 14, -195542639830054),(18, 14, -137979890820624),(17, 5, -96713098423028),(16, 28, -524758542981048),(15, 10, -99671019138426),(14, 2, -23242493399153),(13, 9, -238057619182232),(12, 4, -70749196615159),(11, 1, -18125780438896),(10, 9, -205164619748272),(9, 4, -58414321827424),(8, 1, -15658805481349),(7, 5, -148578888056753),(6, 2, -39680914845522),(5, 3, -63512417081947),(4, 1, -20845577655532),(3, 2, -39695632904232),(2, 1, -19852722471686),(1, 1, -19852722471686),(0, 1, -19855175481471)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩]
def batchB001 : List Choice := [⟨5,69,[]⟩,⟨7,20,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,53,[]⟩,⟨23,19,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨37,23,[]⟩,⟨39,11,[]⟩,⟨47,4,[]⟩,⟨53,20,[]⟩,⟨55,8,[]⟩,⟨63,2,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def batchB025 : List Choice := [⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB005 (HAppend.hAppend batchB008 batchB025)))⟩
end NOTTKernel.R08224

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08224

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08224

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08224

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08224

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08224

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08224

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08224

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB025 : batchB025.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08224

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB005 (Sparse.both passB008 passB025)))
end NOTTKernel.R08224

namespace NOTTKernel.R08224
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,15,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08224
