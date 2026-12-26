import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,59],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052361558536,[],[[12693474255960000,7,4,5],[1042453819534000000000,5,5,6],[3730652574404000,12,2,5],[197877309023300000000,25,6,20,157],[74802226480000000,1,0],[74802226480000000,1,1],[74802226480000000,1,2],[74802226480000000,1,3],[74802226480000000,1,4],[74802226480000000,1,5],[74802226480000000,1,6]]⟩
def wire : List Int := (([7,4,-22510771634573,24,0,0,0,4009907739001,0,0,1,1,1,4002427516353,0,1,0,7480222648,2,1,1,4002427516353,0,1,0,7480222648,3,2,1,5352897415871,0,2,2,-2700939799036,1,-2700939799036,5,2,1,264294719301,0,1,1,7476265594104,7,3,1,1614764618819] ++ [0,2,5,-4051409698554,3,11214398391156,9,2,1,3994947293705,0,1,1,14960445296,11,3,1,5345417193223,0,2,9,-4051409698554,3,22440667944,13,3,1,256814496653,0,2,9,11214398391156,5,22440667944,15,4,1,1607284396171,0,3,13,-5401879598072,11,14952531188208,7,29920890592,19,3]) ++ ([1,3760573464996,0,1,3,4776971852625,23,4,1,22440667944,0,2,19,14952531188208,7,6369295803500,27,4,1,3753093242348,0,2,19,29920890592,11,6369295803500,31,5,1,14960445296,0,3,27,18690663985260,23,37401113240,15,7961619754375,35,3,1,8260509554155,0,1,3,-8722836414852,39,4] ++ ([1,4522376757103,0,2,35,14952531188208,7,-11630448553136,43,4,1,8253029331507,0,2,35,29920890592,11,-11630448553136,47,5,1,4514896534455,0,3,43,18690663985260,39,37401113240,15,-14538060691420,51,4,1,6668185603280,0,2,35,6369295803500,19,-11630448553136,55,5,1,2930052806228,0,3,51,18690663985260] ++ [39,7961619754375,23,-14538060691420,59,5,1,6660705380632,0,3,51,37401113240,43,7961619754375,27,-14538060691420,63,6,1,2922572583580,0,4,59,22428796782312,55,44881335888,47,9553943705250,31,-17445672829704,123,6,1,3738132797052,0,1,59,17535435501480,127,7,1,0,0,2,123,26166929579364,63,20458008085060])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127],24,127,-22510771634573,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4009907739001,0,12851368290294,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩] [⟨1,4002427516353,0,12843888067646,[(0, 7480222648)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩]) (HAppend.hAppend [⟨2,4002427516353,0,17932490764216,[(0, 7480222648)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩] (HAppend.hAppend [⟨3,5352897415871,0,20633430563252,[(2, -2700939799036),(1, -2700939799036)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,264294719301,0,5367622473542,[(1, 7476265594104)],[5,7,13,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1614764618819,0,9419032172096,[(5, -4051409698554),(3, 11214398391156)],[7,15,23,31,39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3994947293705,0,16786473802815,[(1, 14960445296)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5345417193223,0,25926486197939,[(9, -4051409698554),(3, 22440667944)],[11,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,256814496653,0,5572075411659,[(9, 11214398391156),(5, 22440667944)],[13,15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1607284396171,0,10973955009731,[(13, -5401879598072),(11, 14952531188208),(7, 29920890592)],[15,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,3760573464996,0,18002267556804,[(3, 4776971852625)],[19,23,27,31,51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,22440667944,0,3049736368596,[(19, 14952531188208),(7, 6369295803500)],[23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3753093242348,0,21702999240616,[(19, 29920890592),(11, 6369295803500)],[27,31,59,63,123,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,14960445296,0,3012335255356,[(27, 18690663985260),(23, 37401113240),(15, 7961619754375)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,8260509554155,0,43417040363531,[(3, -8722836414852)],[35,39,43,47,51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4522376757103,0,28464509175323,[(35, 14952531188208),(7, -11630448553136)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,8253029331507,0,48702615775570,[(35, 29920890592),(11, -11630448553136)],[43,47,59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,4514896534455,0,30011951790310,[(43, 18690663985260),(39, 37401113240),(15, -14538060691420)],[47,63,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6668185603280,0,39193553406208,[(35, 6369295803500),(19, -11630448553136)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,2930052806228,0,20502889420948,[(51, 18690663985260),(39, 7961619754375),(23, -14538060691420)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6660705380632,0,42886804867372,[(51, 37401113240),(43, 7961619754375),(27, -14538060691420)],[59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,2922572583580,0,20458008085060,[(59, 22428796782312),(55, 44881335888),(47, 9553943705250),(31, -17445672829704)],[63,127]⟩] (List.replicate 59 (default : Site)))) (HAppend.hAppend [⟨22,3738132797052,0,26166929579364,[(59, 17535435501480)],[123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,0,0,0,[(123, 26166929579364),(63, 20458008085060)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,123]⟩
def initial : Sparse.Cells := [(23, 78, 462791210658403),(22, 14, -184646534836387),(21, 64, -1028211786060146),(20, 14, -430142631857107),(19, 14, -236148697988099),(18, 4, -119230959467570),(17, 18, -438247984202826),(16, 5, -179588960881067),(15, 5, -119898519690603),(14, 2, -67854135251626),(13, 18, -96252841426742),(12, 5, -98590111276205),(11, 5, -38899670085741),(10, 2, -40854518716672),(9, 8, -116096343592296),(8, 2, -26278517725350),(7, 3, -76903321751217),(6, 1, -22488330966629),(5, 3, -47058101155985),(4, 1, -15027025817821),(3, 2, -50408462421922),(2, 1, -22503291411925),(1, 1, -22503291411925),(0, 1, -22510771634573)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩]
def batchB003 : List Choice := [⟨5,46,[]⟩,⟨7,14,[]⟩,⟨9,7,[]⟩,⟨11,0,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,6,[]⟩]
def batchB010 : List Choice := [⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R00613

namespace NOTTKernel.R00613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00613

namespace NOTTKernel.R00613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00613

namespace NOTTKernel.R00613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00613

namespace NOTTKernel.R00613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00613

namespace NOTTKernel.R00613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00613

namespace NOTTKernel.R00613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00613

namespace NOTTKernel.R00613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R00613

namespace NOTTKernel.R00613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,59],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00613
