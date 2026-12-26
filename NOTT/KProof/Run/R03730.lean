import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,77],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022072211799,[],[[28688879036720000,7,4,5],[338327691786100000,4,5,6],[306614557034000000000,5,3,6],[30794213873020000000,1,7],[364558260605000000000,5,6,7],[27590264750000000,1,0],[27590264750000000,1,1],[27590264750000000,1,2],[27590264750000000,1,3],[27590264750000000,1,4],[27590264750000000,1,5],[27590264750000000,1,6]]⟩
def wire : List Int := (([8,2,-26655376470047,29,0,0,0,3098734572625,0,0,1,1,0,3402590103184,0,1,0,-303855530559,2,1,1,4055340194228,0,1,0,-956605621603,3,2,1,4359195724787,0,2,2,-607711061118,1,-1913211243206,5,2,1,3399831076709,0,1,1,5518052950,7,3,1,4356436698312] ++ ([0,2,5,-2869816864809,3,8277079425,9,2,1,2786601962641,0,1,1,1231976281086,11,3,1,3743207584244,0,2,9,-2869816864809,3,1847964421629,13,3,1,3394703756392,0,2,9,-1824305381253,5,15381960951,15,4,1,4351309377995,0,3,13,-3826422486412,11,-2432407175004,7,20509281268,23,4] ++ [1,771727679708,0,1,7,14338836074416,31,5,1,766600359391,0,2,23,25636601585,15,17923545093020,34,2,1,3291889593944,0,1,2,1526901200568,35,3,1,3595745124503,0,2,34,-911566591677,3,2290351800852,39,4,1,3592986098028,0,2,35,11036105900,7,3053802401136,43,4,1,2979756983960])) ++ ([0,2,35,2463952562172,11,3053802401136,47,5,1,3587858777711,0,3,43,-3040508968755,39,25636601585,15,3817253001420,55,5,1,8277079424,0,2,39,17923545093020,23,3817253001420,63,6,1,3149759107,0,3,55,30763921902,47,21508254111624,31,4580703601704,77,4,1,6106417123982,0,1,13,-10846853470360] ++ ([79,5,1,7063022745585,0,2,77,-4783028108015,15,-13558566837950,95,6,1,3478313726981,0,2,79,21508254111624,31,-16270280205540,111,6,1,6299572145301,0,2,79,4580703601704,47,-16270280205540,127,7,1,2714863126697,0,3,111,25092963130228,95,5344154201988,63,-18981993573130,205,5,1,3391553997285,0,1] ++ [77,13574315633485,207,6,1,4348159618888,0,2,205,-5739633729618,79,16289178760182,223,7,1,763450600284,0,2,207,25092963130228,95,19004041886879,239,7,1,3584709018604,0,2,207,5344154201988,111,19004041886879,255,8,1,0,0,3,239,28677672148832,223,6107604802272,127,21718905013576])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,205,207,223,239,255],29,255,-26655376470047,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3098734572625,0,17755610095766,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3402590103184,0,18059465626325,[(0, -303855530559)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩] [⟨2,4055340194228,0,20324330456491,[(0, -956605621603)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4359195724787,0,20932041517609,[(2, -607711061118),(1, -1913211243206)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3399831076709,0,18053947573375,[(1, 5518052950)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4356436698312,0,20923764438184,[(5, -2869816864809),(3, 8277079425)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2786601962641,0,19590432267505,[(1, 1231976281086)],[9,11,13,15,31,43,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3743207584244,0,22808752960166,[(9, -2869816864809),(3, 1847964421629)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3394703756392,0,21414737648758,[(9, -1824305381253),(5, 15381960951)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4351309377995,0,25241160135170,[(13, -3826422486412),(11, -2432407175004),(7, 20509281268)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,771727679708,0,6584928363768,[(7, 14338836074416)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,766600359391,0,7317615042150,[(23, 25636601585),(15, 17923545093020)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,3291889593944,0,19790689969591,[(2, 1526901200568)],[34,35,39,43,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,3595745124503,0,20702256561268,[(34, -911566591677),(3, 2290351800852)],[35,39,43,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,3592986098028,0,20691220455368,[(35, 11036105900),(7, 3053802401136)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2979756983960,0,21204656583315,[(35, 2463952562172),(11, 3053802401136)],[43,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3587858777711,0,24245165552070,[(43, -3040508968755),(39, 25636601585),(15, 3817253001420)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,8277079424,0,2767675362348,[(39, 17923545093020),(23, 3817253001420)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3149759107,0,2736911440446,[(55, 30763921902),(47, 21508254111624),(31, 4580703601704)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨19,6106417123982,0,39035249836367,[(13, -10846853470360)],[77,79,95,111,127,205,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,7063022745585,0,46619900800775,[(77, -4783028108015),(15, -13558566837950)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,3478313726981,0,25111646689151,[(79, 21508254111624),(31, -16270280205540)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6299572145301,0,46811868143804,[(79, 4580703601704),(47, -16270280205540)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2714863126697,0,21718905013576,[(111, 25092963130228),(95, 5344154201988),(63, -18981993573130)],[127,255]⟩] (List.replicate 77 (default : Site))) (HAppend.hAppend [⟨24,3391553997285,0,25460934202882,[(77, 13574315633485)],[205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4348159618888,0,31200567932500,[(205, -5739633729618),(79, 16289178760182)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,763450600284,0,6107604802272,[(207, 25092963130228),(95, 19004041886879)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,3584709018604,0,28677672148832,[(207, 5344154201988),(111, 19004041886879)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 28677672148832),(223, 6107604802272),(127, 21718905013576)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(28, 166, 344178808520422),(27, 42, -935930749889646),(26, 33, -164978743537905),(25, 12, -330111464495828),(24, 2, -49034968761228),(23, 91, -1937345243013363),(22, 30, -1240070392424044),(21, 21, -535067716229272),(20, 10, -432489015877184),(19, 2, -76183600028198),(18, 40, -267943523583435),(17, 9, -82102253071289),(16, 20, -527982808453100),(15, 6, -144948095525362),(14, 6, -157212677806722),(13, 3, -79508080277635),(12, 1, -26085080891082),(11, 11, -138688159207388),(10, 3, -43882604826947),(9, 8, -238270824929356),(8, 2, -54489893087478),(7, 3, -81993280137651),(6, 1, -25727255719520),(5, 3, -86899113050195),(4, 1, -26953713947656),(3, 2, -57092136396580),(2, 1, -27611982091650),(1, 1, -26959232000606),(0, 1, -26655376470047)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,28,[]⟩,⟨3,26,[]⟩,⟨5,35,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨34,9,[]⟩]
def batchB011 : List Choice := [⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R03730

namespace NOTTKernel.R03730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03730

namespace NOTTKernel.R03730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03730

namespace NOTTKernel.R03730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03730

namespace NOTTKernel.R03730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03730

namespace NOTTKernel.R03730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03730

namespace NOTTKernel.R03730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03730

namespace NOTTKernel.R03730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB011))
end NOTTKernel.R03730

namespace NOTTKernel.R03730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,77],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03730
