import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034683592623,[],[[229888889000300000,3,3,4,3],[38505555549980000,7,4,5],[1551666664995000000000,5,5,7],[114944444500150000000,25,7,20,173],[43354490780000000,1,0],[43354490780000000,1,1],[43354490780000000,1,2],[43354490780000000,1,3],[43354490780000000,1,4],[43354490780000000,1,5],[43354490780000000,1,6],[43354490780000000,1,7]]⟩
def wire : List Int := (([8,4,-17790632844365,26,0,0,0,2333572482625,0,0,1,1,1,2543033700318,0,1,0,-209461217693,2,1,1,2329237033547,0,1,0,4335449078,3,2,1,5047420499430,0,2,2,-5436366931766,1,-5008773598224,5,2,1,2538698251240,0,1,1,8670898156,7,3,1,5043085050352] ++ ([0,2,5,-7513160397336,3,13006347234,9,2,1,26012694467,0,1,1,5034042011702,11,3,1,2530399493579,0,2,9,-7513160397336,3,7551063017553,13,3,1,21677245389,0,2,9,13006347234,5,7551063017553,15,4,1,2526064044501,0,3,13,-10017547196448,11,17341796312,7,10068084023404,23,4] ++ [1,2530027353085,0,1,7,10052230789068,31,5,1,13006347234,0,2,23,12585105029255,15,12565288486335,35,3,1,5790307275360,0,1,3,-2228660327790,39,4,1,5785971826282,0,2,35,17341796312,7,-2971547103720,43,4,1,3273286269509,0,2,35,10068084023404,11,-2971547103720,47,5,1,3268950820431])) ++ ([0,3,43,21677245390,39,12585105029255,15,-3714433879650,55,5,1,3272914129015,0,2,39,12565288486335,23,-3714433879650,63,6,1,755893123164,0,3,55,15102126035106,47,15078346183602,31,-4457320655580,87,5,1,2525691904007,0,1,23,21677245390,95,6,1,8670898156,0,2,87,15102126035106,31,26012694468] ++ ([119,6,1,3268578679937,0,2,87,-4457320655580,55,26012694468,127,7,1,751557674086,0,3,119,17619147040957,95,-5200207431510,63,30348143546,183,6,1,2521356454929,0,1,55,4509346044516,191,7,1,4335449078,0,2,183,17619147040957,63,5260903718602,247,7,1,2517021005851,0,2,183,30348143546] ++ [119,5260903718602,255,8,1,0,0,3,247,20136168046808,191,34683592624,127,6012461392688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,183,191,247,255],26,255,-17790632844365,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2333572482625,0,8223595086776,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2543033700318,0,8433056304469,[(0, -209461217693)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,183,191,247,255]⟩] [⟨2,2329237033547,0,15535593024080,[(0, 4335449078)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,5047420499430,0,20971959955846,[(2, -5436366931766),(1, -5008773598224)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2538698251240,0,10937070963086,[(1, 8670898156)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5043085050352,0,23471639165385,[(5, -7513160397336),(3, 13006347234)],[7,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,26012694467,0,3399014292767,[(1, 5034042011702)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2530399493579,0,13420896938293,[(9, -7513160397336),(3, 7551063017553)],[11,15,31,43,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,21677245389,0,3386007945533,[(9, 13006347234),(5, 7551063017553)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2526064044501,0,13403555141981,[(13, -10017547196448),(11, 17341796312),(7, 10068084023404)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2530027353085,0,13423371684901,[(7, 10052230789068)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,13006347234,0,838266655646,[(23, 12585105029255),(15, 12565288486335)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,5790307275360,0,30463694763622,[(3, -2228660327790)],[35,39,43,47,55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5785971826282,0,32959038524083,[(35, 17341796312),(7, -2971547103720)],[39,47,55,63,119,127,183,191,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3273286269509,0,20395610740218,[(35, 10068084023404),(11, -2971547103720)],[43,47,63,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,3268950820431,0,20373933494828,[(43, 21677245390),(39, 12585105029255),(15, -3714433879650)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3272914129015,0,20397713346332,[(39, 12565288486335),(23, -3714433879650)],[55,63,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,755893123164,0,5295587311226,[(55, 15102126035106),(47, 15078346183602),(31, -4457320655580)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,2525691904007,0,15914379996284,[(23, 21677245390)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,8670898156,0,812253961178,[(87, 15102126035106),(31, 26012694468)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,3268578679937,0,23631608433645,[(87, -4457320655580),(55, 26012694468)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,751557674086,0,6012461392688,[(119, 17619147040957),(95, -5200207431510),(63, 30348143546)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨22,2521356454929,0,17653830633581,[(55, 4509346044516)],[183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4335449078,0,34683592624,[(183, 17619147040957),(63, 5260903718602)],[191,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨24,2517021005851,0,20136168046808,[(183, 30348143546),(119, 5260903718602)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 20136168046808),(191, 34683592624),(127, 6012461392688)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(25, 126, 428863103181319),(24, 19, -202763110572073),(23, 45, 107285636057233),(22, 8, -85074414553604),(21, 62, -232579983207929),(20, 11, -175801422071459),(19, 14, -35662592551966),(18, 3, -41488378750731),(17, 37, -143246563305093),(16, 8, -121149182909732),(15, 18, -325527361223964),(14, 5, -91075944307188),(13, 5, -131278913215556),(12, 2, -50688852642915),(11, 11, -39766731545701),(10, 3, -41553410486901),(9, 8, -136490944037245),(8, 2, -23393405849471),(7, 3, -51608618399921),(6, 1, -12966052050356),(5, 3, -71710102854105),(4, 1, -17991423163902),(3, 2, -46231531987335),(2, 1, -17786297395287),(1, 1, -18000094062058),(0, 1, -17790632844365)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,32,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,17,[]⟩,⟨7,6,[]⟩]
def batchB005 : List Choice := [⟨9,57,[]⟩,⟨11,13,[]⟩,⟨13,22,[]⟩]
def batchB008 : List Choice := [⟨15,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB008))⟩
end NOTTKernel.R00924

namespace NOTTKernel.R00924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00924

namespace NOTTKernel.R00924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00924

namespace NOTTKernel.R00924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00924

namespace NOTTKernel.R00924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00924

namespace NOTTKernel.R00924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00924

namespace NOTTKernel.R00924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00924

namespace NOTTKernel.R00924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB008))
end NOTTKernel.R00924

namespace NOTTKernel.R00924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00924
