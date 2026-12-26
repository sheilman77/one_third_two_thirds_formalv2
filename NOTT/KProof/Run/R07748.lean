import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024998397813,[],[[466809442196400000,4,4,5],[201383219217200000,26,6,5000,37427],[174468272676450000,26,7,20000,163707],[41781201421050000000,26,8,20,177],[27775997570000000,1,0],[27775997570000000,1,1],[27775997570000000,1,2],[27775997570000000,1,3],[27775997570000000,1,4],[27775997570000000,1,5],[27775997570000000,1,6],[27775997570000000,1,7],[27775997570000000,1,8]]⟩
def wire : List Int := (([9,1,-41837687811626,27,0,0,0,5356903975847,0,0,1,1,1,5354126376090,0,1,0,2777599757,2,1,1,5354126376090,0,1,0,2777599757,3,2,1,5351348776333,0,2,2,5555199514,1,5555199514,5,2,1,5351348776333,0,1,1,5555199514,7,3,1,5688408450495] ++ ([0,2,5,-1011179022486,3,-1011179022486,15,4,1,6025468124657,0,1,7,-1348238696648,23,4,1,677699154856,0,1,7,20042837182556,31,5,1,1014758829018,0,2,23,-1685298370810,15,25053546478195,47,5,1,10350947672946,0,1,15,-21627397741445,63,6,1,5340238377307,0,2,47,30064255773834] ++ [31,-25952877289734,79,5,1,5015774428814,0,1,15,5048468479215,95,6,1,5065133175,0,2,79,30064255773834,31,6058162175058,111,6,1,9341253977103,0,2,79,-25952877289734,47,6058162175058,127,7,1,4330544681464,0,3,111,35074965069473,95,-30278356838023,63,7067855870901,175,6,1,6858804619660,0,1])) ++ ([47,20952858319716,191,7,1,1848095324021,0,2,175,35074965069473,63,24445001373002,239,7,1,5849110923817,0,2,175,7067855870901,111,24445001373002,255,8,1,838401628178,0,3,239,40085674365112,191,8077549566744,127,27937144426288,303,6,1,9512546044768,0,1,47,5030409769068,319,7,1,4501836749129,0,2] ++ ([303,35074965069473,63,5868811397246,367,7,1,8502852348925,0,2,303,7067855870901,111,5868811397246,383,8,1,3492143053286,0,3,367,40085674365112,319,8077549566744,127,6707213025424,431,7,1,6020402991482,0,2,303,24445001373002,175,5868811397246,447,8,1,1009693695843,0,3,431,40085674365112,319,27937144426288,191,6707213025424] ++ [495,8,1,5010709295639,0,3,431,8077549566744,367,27937144426288,239,6707213025424,511,9,1,0,0,4,495,45096383660751,447,9087243262587,383,31429287479574,255,7545614653602])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511],27,511,-41837687811626,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5356903975847,0,28617257005456,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend [⟨1,5354126376090,0,28614479405699,[(0, 2777599757)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] [⟨2,5354126376090,0,28614479405699,[(0, 2777599757)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩])) (HAppend.hAppend [⟨3,5351348776333,0,28608924206185,[(2, 5555199514),(1, 5555199514)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5351348776333,0,28608924206185,[(1, 5555199514)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5688408450495,0,29620103228671,[(5, -1011179022486),(3, -1011179022486)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6025468124657,0,36316110895120,[(7, -1348238696648)],[15,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,677699154856,0,9577266046115,[(7, 20042837182556)],[23,31,63,95,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,1014758829018,0,11262564416925,[(23, -1685298370810),(15, 25053546478195)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,10350947672946,0,70132421367182,[(15, -21627397741445)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5340238377307,0,40068165593348,[(47, 30064255773834),(31, -25952877289734)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,5015774428814,0,35268658015701,[(15, 5048468479215)],[79,95,111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5065133175,0,5204402241867,[(79, 30064255773834),(31, 6058162175058)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,9341253977103,0,70557724149363,[(79, -25952877289734),(47, 6058162175058)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4330544681464,0,35482759079890,[(111, 35074965069473),(95, -30278356838023),(63, 7067855870901)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,6858804619660,0,50698129289819,[(47, 20952858319716)],[175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1848095324021,0,15623164220346,[(175, 35074965069473),(63, 24445001373002)],[191,255,447,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5849110923817,0,47631289018714,[(175, 7067855870901),(111, 24445001373002)],[239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,838401628178,0,7545614653602,[(239, 40085674365112),(191, 8077549566744),(127, 27937144426288)],[255,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨19,9512546044768,0,72099352758348,[(47, 5030409769068)],[303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4501836749129,0,37024387688875,[(303, 35074965069473),(63, 5868811397246)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,8502852348925,0,71514961844686,[(303, 7067855870901),(111, 5868811397246)],[367,383,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3492143053286,0,31429287479574,[(367, 40085674365112),(319, 8077549566744),(127, 6707213025424)],[383,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6020402991482,0,49172917627699,[(303, 24445001373002),(175, 5868811397246)],[431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1009693695843,0,9087243262587,[(431, 40085674365112),(319, 27937144426288),(191, 6707213025424)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,5010709295639,0,45096383660751,[(431, 8077549566744),(367, 27937144426288),(239, 6707213025424)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(495, 45096383660751),(447, 9087243262587),(383, 31429287479574),(255, 7545614653602)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(26, 144, 716863097496570),(25, 24, -707505611558298),(24, 30, -191087902401216),(23, 6, -226005780260508),(22, 45, -1188520192416717),(21, 9, -500494415635071),(20, 12, -418140756592836),(19, 3, -182357282111598),(18, 45, -304824297855753),(17, 9, -341269930128591),(16, 12, -203187701159088),(15, 3, -134589936459654),(14, 24, -888559796885922),(13, 6, -374553569519652),(12, 9, -121733836814139),(11, 3, -117420912756822),(10, 9, -393827672264871),(9, 3, -197448511418802),(8, 6, -130854664429167),(7, 3, -68393090556855),(6, 3, -132566318194467),(5, 3, -128521602104523),(4, 1, -41829355012355),(3, 2, -83658710024710),(2, 1, -41834910211869),(1, 1, -41834910211869),(0, 1, -41837687811626)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,40,[]⟩,⟨2,33,[]⟩]
def batchB002 : List Choice := [⟨3,26,[]⟩,⟨5,26,[]⟩,⟨7,22,[]⟩,⟨15,6,[]⟩]
def batchB006 : List Choice := [⟨23,21,[]⟩,⟨31,7,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R07748

namespace NOTTKernel.R07748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07748

namespace NOTTKernel.R07748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07748

namespace NOTTKernel.R07748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07748

namespace NOTTKernel.R07748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07748

namespace NOTTKernel.R07748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07748

namespace NOTTKernel.R07748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07748

namespace NOTTKernel.R07748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R07748

namespace NOTTKernel.R07748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07748
