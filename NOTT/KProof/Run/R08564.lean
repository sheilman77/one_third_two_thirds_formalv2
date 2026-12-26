import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049599156544,[],[[321378039918000000,4,5,6],[19043260304900000,7,4,6],[32199802937480000000,1,7],[1668113171150000000000,5,6,7],[61998945680000000,1,0],[61998945680000000,1,1],[61998945680000000,1,2],[61998945680000000,1,3],[61998945680000000,1,4],[61998945680000000,1,5],[61998945680000000,1,6]]⟩
def wire : List Int := (([8,7,-28487370189424,28,0,0,0,3263379555722,0,0,1,1,0,3257179661154,0,1,0,6199894568,2,1,0,3257179661154,0,1,0,6199894568,3,2,1,3250979766586,0,2,2,12399789136,1,12399789136,5,2,1,5626376385675,0,1,1,-4738393449042,7,3,1,5620176491107] ++ ([0,2,5,18599683704,3,-7107590173563,11,3,1,3478743085079,0,1,3,-683289955479,15,4,1,5847939809600,0,2,11,-9476786898084,7,-911053273972,21,3,1,3242530225739,0,1,5,7151538479808,23,4,1,3236330331171,0,2,21,24799578272,7,9535384639744,31,5,1,3464093649664,0,2] ++ [23,-1138816592465,15,11919230799680,43,4,1,24799578271,0,1,11,13815774027232,47,5,1,2393996302792,0,2,43,-11845983622605,15,17269717534040,63,6,1,10150142856,0,2,47,14303076959616,31,20723661040848,69,3,1,7168093365417,0,1,5,-4625150939226,71,4,1,7161893470849,0,2,69,24799578272])) ++ ([7,-6166867918968,79,5,1,7389656789342,0,2,71,-1138816592465,15,-7708584898710,85,4,1,4784247205481,0,2,69,9535384639744,21,-6166867918968,87,5,1,4778047310913,0,3,85,30999472840,71,11919230799680,23,-7708584898710,95,6,1,5005810629406,0,3,87,-1366579910958,79,14303076959616,31,-9250301878452,111,6] ++ ([1,3935713282534,0,2,79,20723661040848,47,-9250301878452,127,7,1,1551867122598,0,3,111,16686923119552,95,24177604547656,63,-10792018858194,199,5,1,5610026348251,0,1,71,7759335612990,207,6,1,5837789666744,0,2,199,-1366579910958,79,9311202735588,215,6,1,3226180188315,0,2,199,14303076959616,87,9311202735588] ++ [223,7,1,3453943506808,0,3,215,-1594343229451,207,16686923119552,95,10863069858186,239,7,1,2383846159936,0,2,207,24177604547656,111,10863069858186,255,8,1,0,0,3,239,19070769279488,223,27631548054464,127,12414936980784])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255],28,255,-28487370189424,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3263379555722,0,17231095215058,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,3257179661154,0,17224895320490,[(0, 6199894568)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩] [⟨2,3257179661154,0,17224895320490,[(0, 6199894568)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend [⟨3,3250979766586,0,17212495531354,[(2, 12399789136),(1, 12399789136)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5626376385675,0,28384100629053,[(1, -4738393449042)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5620176491107,0,30743147210717,[(5, 18599683704),(3, -7107590173563)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3478743085079,0,17895785486833,[(3, -683289955479)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5847939809600,0,33195712616246,[(11, -9476786898084),(7, -911053273972)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3242530225739,0,21232562149245,[(5, 7151538479808)],[21,23,31,63,85,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3236330331171,0,21207762570973,[(21, 24799578272),(7, 9535384639744)],[23,31,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3464093649664,0,22346579163438,[(23, -1138816592465),(15, 11919230799680)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,24799578271,0,4080011459601,[(11, 13815774027232)],[43,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2393996302792,0,15925995082206,[(43, -11845983622605),(15, 17269717534040)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,10150142856,0,1622918122590,[(47, 14303076959616),(31, 20723661040848)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,7168093365417,0,44792345730066,[(5, -4625150939226)],[69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,7161893470849,0,47145192417162,[(69, 24799578272),(7, -6166867918968)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,7389656789342,0,49825521141184,[(71, -1138816592465),(15, -7708584898710)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨17,4784247205481,0,35256961090322,[(69, 9535384639744),(21, -6166867918968)],[85,87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,4778047310913,0,35225961617482,[(85, 30999472840),(71, 11919230799680),(23, -7708584898710)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5005810629406,0,36592541528440,[(87, -1366579910958),(79, 14303076959616),(31, -9250301878452)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3935713282534,0,29101860100336,[(79, 20723661040848),(47, -9250301878452)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1551867122598,0,12414936980784,[(111, 16686923119552),(95, 24177604547656),(63, -10792018858194)],[127,255]⟩] (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨22,5610026348251,0,40340281784629,[(71, 7759335612990)],[199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5837789666744,0,43248373827144,[(199, -1366579910958),(79, 9311202735588)],[207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3226180188315,0,26037204825013,[(199, 14303076959616),(87, 9311202735588)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3453943506808,0,27631548054464,[(215, -1594343229451),(207, 16686923119552),(95, 10863069858186)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2383846159936,0,19070769279488,[(207, 24177604547656),(111, 10863069858186)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 19070769279488),(223, 27631548054464),(127, 12414936980784)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(27, 144, 690345345308720),(26, 29, -370017906391646),(25, 55, -1119568039502206),(24, 14, -285417128776952),(23, 13, -439419291955264),(22, 4, -129636861828556),(21, 60, -637752379745140),(20, 16, -418716591286886),(19, 28, -893506770141060),(18, 10, -306104602142740),(17, 2, -60544223226438),(16, 9, -388116935103168),(15, 4, -160674204280516),(14, 1, -37844714683124),(13, 16, -96820413833290),(12, 7, -152360492402186),(11, 2, -30672572867934),(10, 9, -231094409516048),(9, 4, -101790757185346),(8, 1, -26068025264090),(7, 5, -184344539959242),(6, 2, -58304120922398),(5, 3, -104353685418760),(4, 1, -33219563743898),(3, 2, -56937541011440),(2, 1, -28481170294856),(1, 1, -28481170294856),(0, 1, -28487370189424)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,19,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,13,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,8,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08564

namespace NOTTKernel.R08564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08564

namespace NOTTKernel.R08564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08564

namespace NOTTKernel.R08564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08564

namespace NOTTKernel.R08564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08564

namespace NOTTKernel.R08564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08564

namespace NOTTKernel.R08564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08564
