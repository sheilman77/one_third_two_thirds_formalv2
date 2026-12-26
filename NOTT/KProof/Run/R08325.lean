import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005575860152,[],[[741682493780400000,0,3,4],[11760964810640000,7,4,5],[2316790825860000000,1,6],[6771188603530000000,1,7],[499674603231000000000,5,5,7],[6969825190000000,1,0],[6969825190000000,1,1],[6969825190000000,1,2],[6969825190000000,1,3],[6969825190000000,1,4],[6969825190000000,1,5]]⟩
def wire : List Int := (([8,7,-10378171622662,27,0,0,0,912979838052,0,0,1,1,0,912282855533,0,1,0,696982519,2,1,0,912282855533,0,1,0,696982519,3,2,1,911585873014,0,2,2,1393965038,1,1393965038,5,2,1,1703579256614,0,1,1,-1582592802162,7,3,1,1702882274095] ++ ([0,2,5,2090947557,3,-2373889203243,11,3,1,910888890495,0,1,3,2090947557,15,4,1,1702185291576,0,2,11,-3165185604324,7,2787930076,21,3,1,234467012663,0,1,5,11824161669657,23,4,1,233770030144,0,2,21,2787930076,7,13293273913608,31,5,1,233073047625,0,2] ++ [23,3484912595,15,7345561219755,37,3,1,1879629548697,0,1,5,-528150876249,39,4,1,1878932566178,0,2,37,2787930076,7,-704201168332,47,5,1,1878235583659,0,2,39,3484912595,15,-880251460415,53,4,1,410517304746,0,2,37,13293273913608,21,-704201168332,55,5,1,409820322227,0,3])) ++ ([53,3484912595,39,14762386157559,23,-880251460415,63,6,1,409123339708,0,3,55,4181895114,47,8814673463706,31,-1056301752498,85,4,1,2787930077,0,1,21,926716330344,87,5,1,2090947558,0,2,85,3484912595,23,1158395412930,95,6,1,1393965039,0,2,87,4181895114,31,1390074495516,117,5] ++ ([1,178838222160,0,2,85,-880251460415,53,1158395412930,119,6,1,178141239641,0,3,117,4181895114,87,-1056301752498,55,1390074495516,127,7,1,177444257122,0,3,119,4878877633,95,-1232352044581,63,1621753578102,183,6,1,232376065105,0,1,55,1064665542732,191,7,1,231679082586,0,2,183,4878877633] ++ [63,1242109799854,247,7,1,696982519,0,2,183,1621753578102,119,1242109799854,255,8,1,0,0,3,247,5575860152,191,1853432660688,127,1419554056976])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,183,191,247,255],27,255,-10378171622662,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,912979838052,0,5761834018456,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,912282855533,0,5761137035937,[(0, 696982519)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,183,191,247,255]⟩] [⟨2,912282855533,0,5761137035937,[(0, 696982519)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,911585873014,0,5759743070899,[(2, 1393965038),(1, 1393965038)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1703579256614,0,8927716605299,[(1, -1582592802162)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1702882274095,0,8925625657742,[(5, 2090947557),(3, -2373889203243)],[7,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,910888890495,0,5757652123342,[(3, 2090947557)],[11,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1702185291576,0,8922837727666,[(11, -3165185604324),(7, 2787930076)],[15,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,234467012663,0,1121585150447,[(5, 11824161669657)],[21,23,31,53,55,63,85,87,95,117,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,233770030144,0,1349779320438,[(21, 2787930076),(7, 13293273913608)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,233073047625,0,1577276507911,[(23, 3484912595),(15, 7345561219755)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,1879629548697,0,11862253941455,[(5, -528150876249)],[37,39,47,53,55,63,117,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1878932566178,0,11859466011379,[(37, 2787930076),(7, -704201168332)],[39,47,55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1878235583659,0,11855981098784,[(39, 3484912595),(15, -880251460415)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,410517304746,0,2410262968050,[(37, 13293273913608),(21, -704201168332)],[53,55,63,117,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,409820322227,0,2637760155522,[(53, 3484912595),(39, 14762386157559),(23, -880251460415)],[55,63,119,127,183,191,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,409123339708,0,3041307635078,[(55, 4181895114),(47, 8814673463706),(31, -1056301752498)],[63,127,191,255]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2787930077,0,194868820103,[(21, 926716330344)],[85,87,95,117,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,2090947558,0,191383907508,[(85, 3484912595),(23, 1158395412930)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,1393965039,0,187202012395,[(87, 4181895114),(31, 1390074495516)],[95,127,255]⟩] (List.replicate 21 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,178838222160,0,1251867555120,[(85, -880251460415),(53, 1158395412930)],[117,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,178141239641,0,1247685660006,[(117, 4181895114),(87, -1056301752498),(55, 1390074495516)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,177444257122,0,1419554056976,[(119, 4878877633),(95, -1232352044581),(63, 1621753578102)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,232376065105,0,1627329438254,[(55, 1064665542732)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,231679082586,0,1853432660688,[(183, 4878877633),(63, 1242109799854)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨25,696982519,0,5575860152,[(183, 1621753578102),(119, 1242109799854)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(247, 5575860152),(191, 1853432660688),(127, 1419554056976)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(26, 126, 191729867618742),(25, 28, 79229502369218),(24, 38, -19660268159536),(23, 10, 16379950197050),(22, 60, -23599175199900),(21, 18, 24274039993776),(20, 3, 2192298577215),(19, 14, -5249125024964),(18, 5, 7716664768819),(17, 1, 790810557696),(16, 28, -70868081528828),(15, 10, 5733294769730),(14, 2, -35051345926),(13, 9, -120971170921573),(12, 4, -52055950144918),(11, 1, -12488218318554),(10, 9, -25497369728997),(9, 4, 2288787646808),(8, 1, -135905772648),(7, 5, -64527903124960),(6, 2, -20747979455096),(5, 3, -37457916251444),(4, 1, -11960067442305),(3, 2, -20752161350210),(2, 1, -10377474640143),(1, 1, -10377474640143),(0, 1, -10378171622662)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,3,[]⟩,⟨7,7,[]⟩,⟨11,38,[1,14,26]⟩,⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]
def batchB013 : List Choice := [⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,1,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R08325

namespace NOTTKernel.R08325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08325

namespace NOTTKernel.R08325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08325

namespace NOTTKernel.R08325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08325

namespace NOTTKernel.R08325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08325

namespace NOTTKernel.R08325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08325

namespace NOTTKernel.R08325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R08325

namespace NOTTKernel.R08325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08325
