import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081912289781,[],[[26923439892490000,7,4,5],[2500000000000000000000,5,5,6],[1690675632035000,12,2,5],[616980378716000,12,3,5],[125000000000000000000,25,6,20,157],[117017556830000000,1,0],[117017556830000000,1,1],[117017556830000000,1,2],[117017556830000000,1,3],[117017556830000000,1,4],[117017556830000000,1,5],[117017556830000000,1,6]]⟩
def wire : List Int := (([7,4,-14512183305566,27,0,0,0,2581912289780,0,0,1,1,1,2570210534097,0,1,0,11701755683,2,1,1,5739392632625,0,1,0,-3157480342845,3,2,1,5727690876942,0,2,2,23403511366,1,-6314960685690,5,2,1,867833146379,0,1,1,3404754775436,7,3,1,4025313489224] ++ ([0,2,5,-9472441028535,3,5107132163154,9,2,1,1941528399698,0,1,1,1257364268798,11,3,1,5099008742543,0,2,9,-9472441028535,3,1886046403197,13,3,1,239151011980,0,2,9,5107132163154,5,1886046403197,15,4,1,3396631354825,0,3,13,-12629921371380,11,6809509550872,7,2514728537596,19,3] ++ [1,2354463033483,0,1,3,10119683530377,23,4,1,652085645765,0,2,19,6809509550872,7,13492911373836,27,4,1,1725780899084,0,2,19,2514728537596,11,13492911373836,31,5,1,23403511366,0,3,27,8511886938590,23,3143410671995,15,16866139217295,34,2,1,5727690876942,0,1,2,23403511366,35,3])) ++ ([1,5715989121259,0,2,34,35105267049,3,35105267049,39,4,1,4013611733541,0,2,35,6809509550872,7,46807022732,43,4,1,5087306986860,0,2,35,2514728537596,11,46807022732,47,5,1,3384929599142,0,3,43,8511886938590,39,3143410671995,15,58508778415,51,4,1,2342761277800,0,2,35,13492911373836] ++ ([19,46807022732,55,5,1,640383890082,0,3,51,8511886938590,39,16866139217295,23,58508778415,59,5,1,1714079143401,0,3,51,3143410671995,43,16866139217295,27,58508778415,63,6,1,11701755683,0,4,59,10214264326308,55,3772092806394,47,20239367060754,31,70210534098,103,5,1,4001909977858,0,1,39,58508778415] ++ [111,6,1,3373227843459,0,2,103,3772092806394,47,70210534098,119,6,1,628682134399,0,2,103,20239367060754,55,70210534098,127,7,1,0,0,3,119,4400774940793,111,23612594904213,63,81912289781])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,103,111,119,127],27,127,-14512183305566,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2581912289780,0,9690843604110,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2570210534097,0,9679141848427,[(0, 11701755683)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] [⟨2,5739392632625,0,20248130088489,[(0, -3157480342845)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,5727690876942,0,20224726577123,[(2, 23403511366),(1, -6314960685690)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,867833146379,0,6274387072991,[(1, 3404754775436)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4025313489224,0,16788444869710,[(5, -9472441028535),(3, 5107132163154)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1941528399698,0,9495472832948,[(1, 1257364268798)],[9,11,13,15,27,31,43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5099008742543,0,22156921136305,[(9, -9472441028535),(3, 1886046403197)],[11,15,27,31,43,47,59,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,239151011980,0,4388340669794,[(9, 5107132163154),(5, 1886046403197)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3396631354825,0,17018262041174,[(13, -12629921371380),(11, 6809509550872),(7, 2514728537596)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,2354463033483,0,10105043046746,[(3, 10119683530377)],[19,23,27,31,51,55,59,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,652085645765,0,3295533495874,[(19, 6809509550872),(7, 13492911373836)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1725780899084,0,8664009762469,[(19, 2514728537596),(11, 13492911373836)],[27,31,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,23403511366,0,152122823879,[(27, 8511886938590),(23, 3143410671995),(15, 16866139217295)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,5727690876942,0,25893908675650,[(2, 23403511366)],[34,35,39,43,47,51,55,59,63,103,111,119,127]⟩] [⟨15,5715989121259,0,25858803408601,[(34, 35105267049),(3, 35105267049)],[35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4013611733541,0,20720144313470,[(35, 6809509550872),(7, 46807022732)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5087306986860,0,27162315833384,[(35, 2514728537596),(11, 46807022732)],[43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,3384929599142,0,20321279350535,[(43, 8511886938590),(39, 3143410671995),(15, 58508778415)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,2342761277800,0,12365892034765,[(35, 13492911373836),(19, 46807022732)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,640383890082,0,3854005096175,[(51, 8511886938590),(39, 16866139217295),(23, 58508778415)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1714079143401,0,10296176616089,[(51, 3143410671995),(43, 16866139217295),(27, 58508778415)],[59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,11701755683,0,81912289781,[(59, 10214264326308),(55, 3772092806394),(47, 20239367060754),(31, 70210534098)],[63,127]⟩] (List.replicate 39 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4001909977858,0,24640142001547,[(39, 58508778415)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3373227843459,0,23612594904213,[(103, 3772092806394),(47, 70210534098)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,628682134399,0,4400774940793,[(103, 20239367060754),(55, 70210534098)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 4400774940793),(111, 23612594904213),(63, 81912289781)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,103,111,119]⟩
def initial : Sparse.Cells := [(26, 118, 847675805958406),(25, 22, 51868010004073),(24, 26, -300287705187397),(23, 6, -83898250166506),(22, 70, 379617124650076),(21, 16, -52288721191972),(20, 16, 13206689260487),(19, 5, -33652633853408),(18, 20, -240426222541215),(17, 6, -105723207903376),(16, 6, -84249302836996),(15, 3, -56002646708516),(14, 1, -17646260137045),(13, 18, 29292534170700),(12, 5, -30119311991008),(11, 5, -12940187937904),(10, 2, -18222335311864),(9, 8, -120853567691673),(8, 2, -17345665489181),(7, 3, -57405167875844),(6, 1, -13243117281085),(5, 3, -48815605849292),(4, 1, -11095726774447),(3, 2, -38461702372618),(2, 1, -17669663648411),(1, 1, -14500481549883),(0, 1, -14512183305566)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00587

namespace NOTTKernel.R00587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00587

namespace NOTTKernel.R00587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00587

namespace NOTTKernel.R00587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00587

namespace NOTTKernel.R00587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00587

namespace NOTTKernel.R00587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00587

namespace NOTTKernel.R00587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00587
