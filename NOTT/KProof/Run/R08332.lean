import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37864767798486720,[1,1,1,2,1,3,2,5,1,4,9,1,4,9,2,10,28,1,5,14,3,18,60,60],[[1890000000000000000000,4,3,4],[179928364044996000000000,1,7],[30508652343708000000,20],[80959748108400000000,1,0],[80959748108400000000,1,1],[80959748108400000000,1,2],[80959748108400000000,1,3],[80959748108400000000,1,4],[80959748108400000000,1,5],[80959748108400000000,1,6],[1,33,3,0,3661038281244960000000000],[1,34,3,1,1830519140622480000000000],[1,33,11,0,3661038281244960000000000],[1,34,11,1,1830519140622480000000000],[1,33,15,0,3661038281244960000000000],[1,34,15,1,732207656248992000000000],[1,33,31,0,3661038281244960000000000],[1,34,31,1,406782031249440000000000],[1,33,47,0,3661038281244960000000000],[1,34,47,1,406782031249440000000000],[1,33,63,0,7322076562489920000000000],[1,34,63,1,261502734374640000000000],[1,33,95,0,3661038281244960000000000],[1,34,95,1,261502734374640000000000],[1,33,127,0,10983114843734880000000000],[1,34,127,1,183051914062248000000000],[1,33,255,0,10983114843734880000000000],[1,34,255,1,183051914062248000000000]]⟩
def wire : List Int := (([8,7,-43337011600502,24,0,0,0,5017134338224,0,0,1,1,0,5014992545946,0,1,0,2141792278,2,1,0,5014992545946,0,1,0,2141792278,3,2,1,5376850753668,-484264322916,2,2,-723716415444,1,-723716415444,5,2,1,5134718592210,0,1,1,-239452092528,7,3,1,5496576799932] ++ [0,2,5,-1085574623166,3,-359178138792,11,3,1,10708961390,-484264322916,1,3,16098425376834,15,4,1,130435007654,-193705729167,2,11,-478904185056,7,21464567169112,21,3,1,9768576799932,0,1,5,-13901574623166,23,4,1,10130435007654,0,2,21,-1447432830888,7,-18535432830888,31,5,1,4764293215376,-107614293982,2]) ++ ([23,26830708961390,15,-23169291038610,37,3,1,5132576799932,0,1,5,6425376834,39,4,1,5494435007654,0,2,37,-1447432830888,7,8567169112,47,5,1,128293215376,-107614293982,2,39,26830708961390,15,10708961390,53,4,1,9766435007654,0,2,37,-18535432830888,21,8567169112,55,5,1,10128293215376,0,3] ++ ([53,-1809291038610,39,-23169291038610,23,10708961390,63,6,1,4762151423098,-69180617560,3,55,32196850753668,47,-27803149246332,31,12850753668,85,4,1,9766435007654,0,1,21,8567169112,87,5,1,10128293215376,0,2,85,-1809291038610,23,10708961390,95,6,1,4762151423098,-69180617560,2,87,32196850753668,31,12850753668,117,5] ++ [1,9764293215376,0,2,85,10708961390,53,10708961390,119,6,1,10126151423098,0,3,117,-2171149246332,87,12850753668,55,12850753668,127,7,1,4760009630820,-48426432292,3,119,37562992545946,95,14992545946,63,14992545946,255,8,1,0,-48426432292,1,127,38080077046560])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,255],24,255,-43337011600502,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5017134338224,0,25200575876176,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,255]⟩] [⟨1,5014992545946,0,25198434083898,[(0, 2141792278)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,255]⟩]) (HAppend.hAppend [⟨2,5014992545946,0,25198434083898,[(0, 2141792278)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend [⟨3,5376850753668,-484264322916,25922150499342,[(2, -723716415444),(1, -723716415444)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5134718592210,0,30681621853510,[(1, -239452092528)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5496576799932,0,31767196476676,[(5, -1085574623166),(3, -359178138792)],[7,15,23,31,39,47,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,10708961390,-484264322916,9823725122508,[(3, 16098425376834)],[11,15,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,130435007654,-193705729167,10302629307564,[(11, -478904185056),(7, 21464567169112)],[15,31,47,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,9768576799932,0,63491196476676,[(5, -13901574623166)],[21,23,31,53,55,63,85,87,95,117,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,10130435007654,0,64938629307564,[(21, -1447432830888),(7, -18535432830888)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4764293215376,-107614293982,38107920346174,[(23, 26830708961390),(15, -23169291038610)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,5132576799932,0,35675196476676,[(5, 6425376834)],[37,39,47,53,55,63,117,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5494435007654,0,37122629307564,[(37, -1447432830888),(7, 8567169112)],[39,47,55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,128293215376,-107614293982,10291920346174,[(39, 26830708961390),(15, 10708961390)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,9766435007654,0,68482629307564,[(37, -18535432830888),(21, 8567169112)],[53,55,63,117,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,10128293215376,0,70291920346174,[(53, -1809291038610),(39, -23169291038610),(23, 10708961390)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4762151423098,-69180617560,38095069592506,[(55, 32196850753668),(47, -27803149246332),(31, 12850753668)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨17,9766435007654,0,68482629307564,[(21, 8567169112)],[85,87,95,117,119,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10128293215376,0,70291920346174,[(85, -1809291038610),(23, 10708961390)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,4762151423098,-69180617560,38095069592506,[(87, 32196850753668),(31, 12850753668)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨20,9764293215376,0,73471920346174,[(85, 10708961390),(53, 10708961390)],[117,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨21,10126151423098,0,75643069592506,[(117, -2171149246332),(87, 12850753668),(55, 12850753668)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,4760009630820,-48426432292,38080077046560,[(119, 37562992545946),(95, 14992545946),(63, 14992545946)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,-48426432292,0,[(127, 38080077046560)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127]⟩
def initial : Sparse.Cells := [(23, 60, 146961169040448),(22, 60, -2137843453753152),(21, 18, -1132919060546716),(20, 3, -177005861180248),(19, 14, -529655981987732),(18, 5, -307258837644164),(17, 1, -57467329354806),(16, 28, -1152031963975464),(15, 10, -642333675288328),(14, 2, -119570658709612),(13, 9, -198057054894918),(12, 4, -178485053096308),(11, 1, -43567896523918),(10, 9, -383497054894918),(9, 4, -248025053096308),(8, 1, -57475896523918),(7, 5, -126948382451117),(6, 2, -56888850339500),(5, 3, -133495425248838),(4, 1, -43574321900752),(3, 2, -89085701093168),(2, 1, -43334869808224),(1, 1, -43334869808224),(0, 1, -43337011600502)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,41,[]⟩,⟨5,22,[]⟩,⟨7,12,[]⟩]
def batchB003 : List Choice := [⟨11,20,[]⟩,⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08332

namespace NOTTKernel.R08332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08332

namespace NOTTKernel.R08332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08332

namespace NOTTKernel.R08332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08332

namespace NOTTKernel.R08332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08332

namespace NOTTKernel.R08332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08332

namespace NOTTKernel.R08332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08332

namespace NOTTKernel.R08332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08332
