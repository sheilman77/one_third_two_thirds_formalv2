import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063100279998,[],[[43582333097030000,7,4,5],[27995020515830000000,1,6],[1567745583834000000000,5,5,6],[1283533380594000,13,2,4,5],[90143257140000000,1,0],[90143257140000000,1,1],[90143257140000000,1,2],[90143257140000000,1,3],[90143257140000000,1,4],[90143257140000000,1,5]]⟩
def wire : List Int := (([7,2,-20463239820832,27,0,0,0,2853588005866,0,0,1,1,0,2844573680152,0,1,0,9014325714,2,1,1,5495558153113,0,1,0,-2641970147247,3,2,1,5486543827399,0,2,2,18028651428,1,-5283940294494,5,2,1,1552025973844,0,1,1,2585095412616,7,3,1,4193996121091] ++ ([0,2,5,-7925910441741,3,3877643118924,9,2,1,2835559354438,0,1,1,18028651428,11,3,1,5477529501685,0,2,9,-7925910441741,3,27042977142,13,3,1,1543011648130,0,2,9,3877643118924,5,27042977142,15,4,1,4184981795377,0,3,13,-10567880588988,11,5170190825232,7,36057302856,19,3] ++ [1,1319590683450,0,1,3,12500859431847,23,4,1,27042977142,0,2,19,5170190825232,7,16667812575796,27,4,1,1310576357736,0,2,19,36057302856,11,16667812575796,31,5,1,18028651428,0,3,27,6462738531540,23,45071628570,15,20834765719745,34,2,1,6709285969434,0,1,2,-2427455632642,35,3])) ++ ([1,6700271643720,0,2,34,27042977142,3,-3641183448963,39,4,1,5407723937412,0,2,35,5170190825232,7,-4854911265284,43,4,1,6691257318006,0,2,35,36057302856,11,-4854911265284,47,5,1,5398709611698,0,3,43,6462738531540,39,45071628570,15,-6068639081605,51,4,1,2533318499771,0,2,35,16667812575796] ++ ([19,-4854911265284,55,5,1,1240770793463,0,3,51,6462738531540,39,20834765719745,23,-6068639081605,59,5,1,2524304174057,0,3,51,45071628570,43,20834765719745,27,-6068639081605,63,6,1,1231756467749,0,4,59,7755286237848,55,54085954284,47,25001718863694,31,-7282366897926,107,5,1,5459500850257,0,1,43,6158782338745] ++ [111,6,1,4166953143949,0,2,107,7755286237848,47,7390538806494,123,6,1,1292547706308,0,2,107,25001718863694,59,7390538806494,127,7,1,0,0,3,123,9047833944156,111,29168672007643,63,8622295274243])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,107,111,123,127],27,127,-20463239820832,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2853588005866,0,12721011877272,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend [⟨1,2844573680152,0,12711997551558,[(0, 9014325714)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] [⟨2,5495558153113,0,19074078913394,[(0, -2641970147247)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend [⟨3,5486543827399,0,19056050261966,[(2, 18028651428),(1, -5283940294494)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1552025973844,0,10126902138942,[(1, 2585095412616)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4193996121091,0,18052812580683,[(5, -7925910441741),(3, 3877643118924)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2835559354438,0,15484456625998,[(1, 18028651428)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5477529501685,0,24470479483653,[(9, -7925910441741),(3, 27042977142)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1543011648130,0,11606813507074,[(9, 3877643118924),(5, 27042977142)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4184981795377,0,22174694096062,[(13, -10567880588988),(11, 5170190825232),(7, 36057302856)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1319590683450,0,6555190830119,[(3, 12500859431847)],[19,23,27,31,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,27042977142,0,1385000004887,[(19, 5170190825232),(7, 16667812575796)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1310576357736,0,7802666907857,[(19, 36057302856),(11, 16667812575796)],[27,31,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,18028651428,0,1339928376317,[(27, 6462738531540),(23, 45071628570),(15, 20834765719745)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,6709285969434,0,31833975313005,[(2, -2427455632642)],[34,35,39,43,47,51,55,59,63,107,111,123,127]⟩] [⟨15,6700271643720,0,31806932335863,[(34, 27042977142),(3, -3641183448963)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5407723937412,0,29511146948272,[(35, 5170190825232),(7, -4854911265284)],[39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6691257318006,0,37212347231836,[(35, 36057302856),(11, -4854911265284)],[43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,5398709611698,0,33624014137937,[(43, 6462738531540),(39, 45071628570),(15, -6068639081605)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,2533318499771,0,15139119760067,[(35, 16667812575796),(19, -4854911265284)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1240770793463,0,8676381228527,[(51, 6462738531540),(39, 20834765719745),(23, -6068639081605)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,2524304174057,0,16377581512091,[(51, 45071628570),(43, 20834765719745),(27, -6068639081605)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,1231756467749,0,8622295274243,[(59, 7755286237848),(55, 54085954284),(47, 25001718863694),(31, -7282366897926)],[63,127]⟩] (List.replicate 43 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5459500850257,0,34049552807850,[(43, 6158782338745)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,4166953143949,0,29168672007643,[(107, 7755286237848),(47, 7390538806494)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,1292547706308,0,9047833944156,[(107, 25001718863694),(59, 7390538806494)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 9047833944156),(111, 29168672007643),(63, 8622295274243)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,107,111,123]⟩
def initial : Sparse.Cells := [(26, 118, 646050326235171),(25, 22, -62328942753487),(24, 26, -456062324802154),(23, 6, -136250572919992),(22, 70, -396556894376348),(21, 16, -194337303919563),(20, 16, -116041767703329),(19, 5, -65143349673517),(18, 20, -514154245439130),(17, 6, -173203266952462),(16, 6, -147532599340582),(15, 3, -81613336627768),(14, 1, -25532665600721),(13, 18, -65925305499650),(12, 5, -50881444346879),(11, 5, -30344910257375),(10, 2, -23823628242569),(9, 8, -183916127453906),(8, 2, -34400640830126),(7, 3, -77133368437410),(6, 1, -20436196843690),(5, 3, -66865101392658),(4, 1, -17869130082502),(3, 2, -48825347106263),(2, 1, -23105209968079),(1, 1, -20454225495118),(0, 1, -20463239820832)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,10,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,14,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R02202

namespace NOTTKernel.R02202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02202

namespace NOTTKernel.R02202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02202

namespace NOTTKernel.R02202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02202

namespace NOTTKernel.R02202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02202

namespace NOTTKernel.R02202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R02202

namespace NOTTKernel.R02202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02202
