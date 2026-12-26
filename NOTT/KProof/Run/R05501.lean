import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,11,75],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042565631840,[],[[30351379408610000,7,4,5],[325969238414300000,4,5,6],[342695325163000000000,5,3,6],[445477290852000000000,5,6,7],[2916997058981000000,27,8688],[53207039800000000,1,0],[53207039800000000,1,1],[53207039800000000,1,2],[53207039800000000,1,3],[53207039800000000,1,4],[53207039800000000,1,5],[53207039800000000,1,6],[53207039800000000,1,7]]⟩
def wire : List Int := (([8,6,-23313454487861,28,0,0,0,2959562690819,-17501982353886,0,1,1,0,3296937312002,-17501982353886,1,0,-337374621183,2,1,1,2954241986839,0,1,0,5320703980,3,2,1,3291616608022,0,2,2,-674749242366,1,10641407960,5,2,1,4283305748789,-17501982353886,1,1,-1972736873574,7,3,1,4277985044809] ++ ([0,2,5,15962111940,3,-2959105310361,9,2,1,2606225957696,-17501982353886,1,1,1381422708612,11,3,1,3283688150134,0,2,9,-2032386577314,3,23785373664,13,3,1,3592594394483,-17501982353886,2,9,-2959105310361,5,2072134062918,15,4,1,4270056586921,0,3,13,-2709848769752,11,-3945473747148,7,31713831552,23,4] ++ [1,483142864767,0,1,7,15179368720168,31,5,1,475214406879,0,2,23,39642289440,15,18974210900210,37,3,1,3816124995962,-17501982353886,1,5,1401542258481,39,4,1,3810804291982,0,2,37,21282815920,7,1868723011308,45,4,1,3125413641656,-17501982353886,2,37,2762845417224,13,1868723011308,47,5,1,3802875834094])) ++ ([0,3,45,-3387310962190,39,39642289440,15,2335903764135,55,5,1,15962111940,0,2,39,18974210900210,23,2335903764135,63,6,1,8033654052,0,3,55,47570747328,47,22769053080252,31,2803084516962,75,4,1,5752494968191,0,1,11,-9875227272228,79,5,1,6738863404978,0,2,75,-4931842183935,15,-12344034090285] ++ ([95,6,1,2944021224936,0,2,79,22769053080252,31,-14812840908342,111,6,1,6271682652151,0,2,79,2803084516962,47,-14812840908342,127,7,1,2476840472109,0,3,111,26563895260294,95,3270265269789,63,-17281647726399,203,5,1,3275654496082,0,1,75,12384202360545,207,6,1,4262022932869,0,2,203,-5918210620722] ++ [79,14861042832654,223,7,1,467180752827,0,2,207,26563895260294,95,17337883304763,239,7,1,3794842180042,0,2,207,3270265269789,111,17337883304763,255,8,1,0,0,3,239,30358737440336,223,3737446022616,127,19814723776872])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,203,207,223,239,255],28,255,-23313454487861,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2959562690819,-17501982353886,16467385433357,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3296937312002,-17501982353886,17147455379703,[(0, -337374621183)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] [⟨2,2954241986839,0,16462064729377,[(0, 5320703980)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,3291616608022,0,17136813971743,[(2, -674749242366),(1, 10641407960)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4283305748789,-17501982353886,20111881394044,[(1, -1972736873574)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4277985044809,0,20095919282104,[(5, 15962111940),(3, -2959105310361)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2606225957696,-17501982353886,18332511143183,[(1, 1381422708612)],[9,11,13,15,31,45,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3283688150134,0,20364897720497,[(9, -2032386577314),(3, 23785373664)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3592594394483,-17501982353886,21600522697893,[(9, -2959105310361),(5, 2072134062918)],[13,15,31,45,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4270056586921,0,24310371467645,[(13, -2709848769752),(11, -3945473747148),(7, 31713831552)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,483142864767,0,4916550561936,[(7, 15179368720168)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,475214406879,0,5336160567435,[(23, 39642289440),(15, 18974210900210)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3816124995962,-17501982353886,21576140513931,[(5, 1401542258481)],[37,39,45,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3810804291982,0,21554857698011,[(37, 21282815920),(7, 1868723011308)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,3125413641656,-17501982353886,21914818168535,[(37, 2762845417224),(13, 1868723011308)],[45,47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,3802875834094,0,25302129130725,[(45, -3387310962190),(39, 39642289440),(15, 2335903764135)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,15962111940,0,2580646797801,[(39, 18974210900210),(23, 2335903764135)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,8033654052,0,2533076050473,[(55, 47570747328),(47, 22769053080252),(31, 2803084516962)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨18,5752494968191,0,36767333022733,[(11, -9875227272228)],[75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6738863404978,0,43844382407631,[(75, -4931842183935),(15, -12344034090285)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2944021224936,0,21075329327379,[(79, 22769053080252),(31, -14812840908342)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6271682652151,0,46378619037166,[(79, 2803084516962),(47, -14812840908342)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,2476840472109,0,19814723776872,[(111, 26563895260294),(95, 3270265269789),(63, -17281647726399)],[127,255]⟩])) (HAppend.hAppend (List.replicate 75 (default : Site)) (HAppend.hAppend [⟨23,3275654496082,0,24383130662188,[(75, 12384202360545)],[203,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4262022932869,0,30301341282910,[(203, -5918210620722),(79, 14861042832654)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,467180752827,0,3737446022616,[(207, 26563895260294),(95, 17337883304763)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3794842180042,0,30358737440336,[(207, 3270265269789),(111, 17337883304763)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 30358737440336),(223, 3737446022616),(127, 19814723776872)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(27, 157, 669716718867304),(26, 40, -849987644633809),(25, 36, -40488238520916),(24, 14, -350651401537553),(23, 3, -64350367692798),(22, 81, -1393697578332219),(21, 26, -995904922797140),(20, 22, -443164803332265),(19, 11, -432017873141783),(18, 3, -101502974774433),(17, 33, -146940589934649),(16, 7, -48449681258006),(15, 15, -372528365716809),(14, 3, -119007622976448),(13, 4, -97743457093024),(12, 1, -41724006078023),(11, 11, -98665264081492),(10, 3, -33610779058227),(9, 8, -216967099093265),(8, 2, -83783908338265),(7, 3, -71877292957749),(6, 1, -39771388754318),(5, 3, -79148885218731),(4, 1, -43125548336504),(3, 2, -47623070727331),(2, 1, -23308133783881),(1, 1, -41152811462930),(0, 1, -40815436841747)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,25,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,84,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,28,[]⟩,⟨11,5,[]⟩,⟨13,10,[]⟩,⟨15,4,[]⟩,⟨23,20,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨37,13,[]⟩,⟨39,6,[]⟩,⟨45,3,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R05501

namespace NOTTKernel.R05501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05501

namespace NOTTKernel.R05501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05501

namespace NOTTKernel.R05501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05501

namespace NOTTKernel.R05501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05501

namespace NOTTKernel.R05501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05501

namespace NOTTKernel.R05501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05501

namespace NOTTKernel.R05501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05501

namespace NOTTKernel.R05501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB009))
end NOTTKernel.R05501

namespace NOTTKernel.R05501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,11,75],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05501
