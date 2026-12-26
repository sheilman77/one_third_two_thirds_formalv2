import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,11,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034493624072,[],[[107231464550600000,2,2,3],[32508574933140000,7,5,6],[28257688552010000000,1,7],[1106228202302000000000,5,6,7],[676827861180000,28,4,6,5],[43117030090000000,1,0],[43117030090000000,1,1],[43117030090000000,1,2],[43117030090000000,1,3],[43117030090000000,1,4],[43117030090000000,1,5],[43117030090000000,1,6]]⟩
def wire : List Int := (([8,7,-23178921260079,24,0,0,0,2855950776263,0,0,1,1,0,2851639073254,0,1,0,4311703009,2,1,0,2851639073254,0,1,0,4311703009,3,2,1,2847327370245,0,2,2,8623406018,1,8623406018,5,2,1,702698079233,0,1,1,4297881988042,7,3,1,698386376224] ++ [0,2,5,12935109027,3,6446822982063,11,3,1,6901873790514,0,1,3,-12163639260807,15,4,1,4752932796493,0,2,11,8595763976084,7,-16218185681076,21,3,1,21558515044,0,1,5,2043418692567,23,4,1,17246812035,0,2,21,17246812036,7,2724558256756,31,5,1,4071793232304,0,2]) ++ ([23,-20272732101345,15,3405697820945,43,4,1,2838703964228,0,1,11,16252679305144,47,5,1,689762970207,0,2,43,10744704970105,15,20315849131430,63,6,1,8623406018,0,2,47,4086837385134,31,24379018957716,75,4,1,8612791037395,0,1,11,-6843668987524,79,5,1,6463850043374,0,2,75,10744704970105] ++ ([15,-8554586234405,95,6,1,5782710479185,0,2,79,4086837385134,31,-10265503481286,107,5,1,4549621211109,0,2,75,20315849131430,43,-8554586234405,111,6,1,2400680217088,0,3,107,12893645964126,79,24379018957716,47,-10265503481286,127,7,1,1719540652899,0,3,111,4767976949323,95,28442188784002,63,-11976420728167,207,6] ++ [1,4744309390475,0,1,79,10317243917394,223,7,1,4063169826286,0,2,207,4767976949323,95,12036784570293,239,7,1,681139564189,0,2,207,28442188784002,111,12036784570293,255,8,1,0,0,3,239,5449116513512,223,32505358610288,127,13756325223192])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,207,223,239,255],24,255,-23178921260079,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2855950776263,0,12249050547050,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩] [⟨1,2851639073254,0,12244738844041,[(0, 4311703009)],[1,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2851639073254,0,15066195996233,[(0, 4311703009)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2847327370245,0,15057572590215,[(2, 8623406018),(1, 8623406018)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,702698079233,0,7946856855999,[(1, 4297881988042)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,698386376224,0,8610749608152,[(5, 12935109027),(3, 6446822982063)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,6901873790514,0,32864126155408,[(3, -12163639260807)],[11,15,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4752932796493,0,26182591011589,[(11, 8595763976084),(7, -16218185681076)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,21558515044,0,5903438163432,[(5, 2043418692567)],[21,23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,17246812035,0,5886191351396,[(21, 17246812036),(7, 2724558256756)],[23,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4071793232304,0,26158923452741,[(23, -20272732101345),(15, 3405697820945)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,2838703964228,0,16611446850264,[(11, 16252679305144)],[43,47,63,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,689762970207,0,5866741880159,[(43, 10744704970105),(15, 20315849131430)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,8623406018,0,1779904495025,[(47, 4086837385134),(31, 24379018957716)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨14,8612791037395,0,50695396179361,[(11, -6843668987524)],[75,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6463850043374,0,41864920041521,[(75, 10744704970105),(15, -8554586234405)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5782710479185,0,42198514007194,[(79, 4086837385134),(31, -10265503481286)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,4549621211109,0,30379547047931,[(75, 20315849131430),(43, -8554586234405)],[107,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2400680217088,0,17485901083805,[(107, 12893645964126),(79, 24379018957716),(47, -10265503481286)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1719540652899,0,13756325223192,[(111, 4767976949323),(95, 28442188784002),(63, -11976420728167)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨20,4744309390475,0,33891305297514,[(79, 10317243917394)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,4063169826286,0,32505358610288,[(207, 4767976949323),(95, 12036784570293)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,681139564189,0,5449116513512,[(207, 28442188784002),(111, 12036784570293)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 5449116513512),(223, 32505358610288),(127, 13756325223192)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(23, 98, 323194722609644),(22, 25, -50249264667089),(21, 23, -565136932036153),(20, 7, -187833801321580),(19, 50, -633086502721138),(18, 18, -278172907098797),(17, 4, -98977955218146),(16, 16, -603267522484522),(15, 7, -260054508743338),(14, 2, -84346588798766),(13, 16, -100921947118993),(12, 7, -69509635328827),(11, 2, -38153892213430),(10, 9, -279431344105548),(9, 4, -60944506092136),(8, 1, -16833308876461),(7, 5, -154424398712757),(6, 2, -70659250823718),(5, 3, -52302118797979),(4, 1, -18876727569028),(3, 2, -46331972302104),(2, 1, -23174609557070),(1, 1, -23174609557070),(0, 1, -23178921260079)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,39,[]⟩,⟨7,17,[]⟩,⟨11,6,[]⟩,⟨15,6,[]⟩]
def batchB005 : List Choice := [⟨21,11,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨43,8,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R08640

namespace NOTTKernel.R08640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08640

namespace NOTTKernel.R08640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08640

namespace NOTTKernel.R08640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08640

namespace NOTTKernel.R08640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08640

namespace NOTTKernel.R08640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08640

namespace NOTTKernel.R08640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R08640

namespace NOTTKernel.R08640
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,11,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08640
