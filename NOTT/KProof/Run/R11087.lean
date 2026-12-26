import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11087
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,7,15,15,31,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217953758045200299974733,[],[[15785860117963865695729700000,4,5,6],[5284265839952414071098100000,7,6,7],[435022198193000000,24,7,1214711769170000,9492800247880647],[4052486093848535997270000000,1,0],[4052486093848535997270000000,1,1],[4052486093848535997270000000,1,2],[4052486093848535997270000000,1,3],[4052486093848535997270000000,1,4],[4052486093848535997270000000,1,5],[4052486093848535997270000000,1,6],[4052486093848535997270000000,1,7]]⟩
def wire : List Int := (([8,0,-31291942660277,16,0,0,1,4376911349375,0,0,1,1,1,4373575178444,0,1,0,3336170931,3,2,1,4370239007513,0,1,1,6672341862,7,3,1,4366902836582,0,1,3,10008512793,15,4,1,5539422018692,0,1,7,-4690076728440,31,5,1,5630693527193,0,1] ++ [15,-456357542505,47,5,1,4141922132189,0,1,15,6987499432515,63,6,1,4233193640690,0,2,47,-547629051006,31,8384999319018,95,6,1,1400836057434,0,1,31,25379144818554,127,7,1,3336170931,0,2,95,9782499205521,63,29609002288313,143,5,1,5536085847761,0,1,15,16680854655,159,6]) ++ ([1,5627357356262,0,2,143,-547629051006,31,20017025586,175,6,1,4138585961258,0,2,143,8384999319018,47,20017025586,191,7,1,4229857469759,0,3,175,-638900559507,159,9782499205521,63,23353196517,223,7,1,1397499886503,0,2,159,29609002288313,95,23353196517,255,8,1,0,0,3,223,11179999092024] ++ [191,33838859758072,127,26689367448]))
def view : Image := ⟨[0,1,3,7,15,31,47,63,95,127,143,159,175,191,223,255],16,255,-31291942660277,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4376911349375,0,30061916146164,[],[0,1,3,7,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend [⟨1,4373575178444,0,30058579975233,[(0, 3336170931)],[1,3,7,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,4370239007513,0,30051907633371,[(1, 6672341862)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨3,4366902836582,0,30041899120578,[(3, 10008512793)],[7,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨4,5539422018692,0,34731975849018,[(7, -4690076728440)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨5,5630693527193,0,35188333391523,[(15, -456357542505)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4141922132189,0,29088062604755,[(15, 6987499432515)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4233193640690,0,29635691655761,[(47, -547629051006),(31, 8384999319018)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1400836057434,0,9809188572969,[(31, 25379144818554)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,3336170931,0,26689367448,[(95, 9782499205521),(63, 29609002288313)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5536085847761,0,40241372329331,[(15, 16680854655)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5627357356262,0,40789001380337,[(143, -547629051006),(31, 20017025586)],[159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4138585961258,0,33199959198565,[(143, 8384999319018),(47, 20017025586)],[175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4229857469759,0,33838859758072,[(175, -638900559507),(159, 9782499205521),(63, 23353196517)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1397499886503,0,11179999092024,[(159, 29609002288313),(95, 23353196517)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(223, 11179999092024),(191, 33838859758072),(127, 26689367448)],[255]⟩])))))).toArray,[0,1,3,7,15,31,47,63,95,127,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(15, 12, 43742178883004),(14, 3, -24689150753471),(13, 6, -168627690417198),(12, 2, -56514808094488),(11, 2, -72891293439532),(10, 1, -35945321508476),(9, 3, 405796126825),(8, 1, -11039215087082),(7, 2, -57555492568240),(6, 1, -28974502930616),(5, 1, -36418359905636),(4, 1, -35962002363131),(3, 1, -31271925634691),(2, 1, -31281934147484),(1, 1, -31288606489346),(0, 1, -31291942660277)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11087

namespace NOTTKernel.R11087
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11087

namespace NOTTKernel.R11087
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11087

namespace NOTTKernel.R11087
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11087

namespace NOTTKernel.R11087
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11087

namespace NOTTKernel.R11087
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11087

namespace NOTTKernel.R11087
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,7,15,15,31,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11087
