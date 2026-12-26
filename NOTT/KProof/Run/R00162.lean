import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001682943317,[],[[129607338882300000,0,1,2],[222485937145600000,0,2,3],[357661730484600000,0,3,4],[256803374100800000,0,4,5],[2550105278830000000,1,5],[7968615653600000,4,4,5],[2804905530000000,1,0],[2804905530000000,1,1],[2804905530000000,1,2],[2804905530000000,1,3],[2804905530000000,1,4]]⟩
def wire : List Int := (([6,3,-5077407559106,24,0,0,0,262214132842,0,0,1,1,1,261933642289,0,1,0,280490553,2,1,1,261933642289,0,1,0,280490553,3,2,1,261653151736,0,2,2,560981106,1,560981106,5,2,1,261653151736,0,1,1,1296634369929,7,3,1,267173813379] ++ ([0,2,5,-16561984929,3,-16561984929,9,2,1,261653151736,0,1,1,2225420352562,11,3,1,261372661183,0,2,9,841471659,3,2225700843115,13,3,1,261372661183,0,2,9,1296914860482,5,841471659,15,4,1,266893322826,0,3,13,-22082646572,11,-22082646572,7,1121962212,16,1] ++ [1,176446333558,0,1,0,3662385104130,17,2,1,176165843005,0,2,16,560981106,1,3748152903414,18,2,1,176165843005,0,2,16,560981106,2,3748152903414,19,3,1,175885352452,0,3,18,841471659,17,841471659,3,3833920702698,21,3,1,175885352452,0,2,17,1296914860482,5,3833920702698])) ++ ([23,4,1,181406014095,0,3,21,-22082646572,19,-22082646572,7,3919688501982,25,3,1,175885352452,0,2,17,2225700843115,9,257303397852,27,4,1,175604861899,0,3,25,1121962212,19,2225981333668,11,343071197136,29,4,1,175604861899,0,3,25,1297195351035,21,1121962212,13,343071197136,31,5] ++ ([1,181125523542,0,4,29,-27603308215,27,-27603308215,23,1402452765,15,428838996420,39,4,1,86048289837,0,1,7,3292535835176,47,5,1,85767799284,0,2,39,1402452765,15,3473661358718,55,5,1,280490553,0,2,39,4005456301266,23,905627617710,63,6,1,0,0,3,55,1682943318] ++ [47,514606795704,31,1086753141252])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,39,47,55,63],24,63,-5077407559106,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,262214132842,0,1500993586614,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,39,47,55,63]⟩] [⟨1,261933642289,0,1500713096061,[(0, 280490553)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63]⟩]) (HAppend.hAppend [⟨2,261933642289,0,1500713096061,[(0, 280490553)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63]⟩] (HAppend.hAppend [⟨3,261653151736,0,1500152114955,[(2, 560981106),(1, 560981106)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,261653151736,0,1403062501832,[(1, 1296634369929)],[5,7,13,15,21,23,29,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,267173813379,0,1516714099884,[(5, -16561984929),(3, -16561984929)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,261653151736,0,1317575193101,[(1, 2225420352562)],[9,11,13,15,25,27,29,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,261372661183,0,1402221030173,[(9, 841471659),(3, 2225700843115)],[11,15,27,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,261372661183,0,1402221030173,[(9, 1296914860482),(5, 841471659)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,266893322826,0,1515592137672,[(13, -22082646572),(11, -22082646572),(7, 1121962212)],[15,31,47,63]⟩] [⟨10,176446333558,0,886630367221,[(0, 3662385104130)],[16,17,18,19,21,23,25,27,29,31,55,63]⟩]) (HAppend.hAppend [⟨11,176165843005,0,886069386115,[(16, 560981106),(1, 3748152903414)],[17,19,21,23,25,27,29,31,55,63]⟩] (HAppend.hAppend [⟨12,176165843005,0,886069386115,[(16, 560981106),(2, 3748152903414)],[18,19,23,27,31,55,63]⟩] [⟨13,175885352452,0,885227914456,[(18, 841471659),(17, 841471659),(3, 3833920702698)],[19,23,27,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,175885352452,0,885227914456,[(17, 1296914860482),(5, 3833920702698)],[21,23,29,31,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,181406014095,0,907310561028,[(21, -22082646572),(19, -22082646572),(7, 3919688501982)],[23,31,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,175885352452,0,1060271795249,[(17, 2225700843115),(9, 257303397852)],[25,27,29,31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,175604861899,0,1059149833037,[(25, 1121962212),(19, 2225981333668),(11, 343071197136)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,175604861899,0,1059149833037,[(25, 1297195351035),(21, 1121962212),(13, 343071197136)],[29,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,181125523542,0,1086753141252,[(29, -27603308215),(27, -27603308215),(23, 1402452765),(15, 428838996420)],[31,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,86048289837,0,516009248469,[(7, 3292535835176)],[39,47,55,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,85767799284,0,514606795704,[(39, 1402452765),(15, 3473661358718)],[47,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,280490553,0,1682943318,[(39, 4005456301266),(23, 905627617710)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(55, 1682943318),(47, 514606795704),(31, 1086753141252)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,39,47,55]⟩
def initial : Sparse.Cells := [(23, 66, 12831465660831),(22, 15, 8290233777183),(21, 11, -4289602084737),(20, 3, -4105703322777),(19, 40, -40325210584209),(18, 8, -1735963933350),(17, 12, -3019361684742),(16, 3, -886437270918),(15, 12, -10487963216358),(14, 3, -96177913971),(13, 6, -7968796160880),(12, 2, -2743435639009),(11, 2, -2743435639009),(10, 1, -1415022454976),(9, 8, -27977396989999),(8, 2, -5334443082474),(7, 3, -8552595732996),(6, 1, -2851706715991),(5, 3, -13983310828305),(4, 1, -3780492698624),(3, 2, -10153132174894),(2, 1, -5077127068553),(1, 1, -5077127068553),(0, 1, -5077407559106)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,62,[57,61]⟩]
def batchB001 : List Choice := [⟨2,55,[31,36,41,46,53,54]⟩,⟨3,26,[18,24,25]⟩]
def batchB003 : List Choice := [⟨5,21,[14]⟩,⟨7,17,[7,8,14]⟩,⟨9,11,[]⟩,⟨11,6,[4]⟩,⟨13,4,[2]⟩,⟨15,4,[1]⟩,⟨16,4,[]⟩,⟨17,2,[]⟩,⟨18,2,[]⟩,⟨19,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,5,[1,2]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00162

namespace NOTTKernel.R00162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00162

namespace NOTTKernel.R00162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00162

namespace NOTTKernel.R00162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00162

namespace NOTTKernel.R00162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00162

namespace NOTTKernel.R00162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00162

namespace NOTTKernel.R00162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00162

namespace NOTTKernel.R00162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00162

namespace NOTTKernel.R00162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00162
