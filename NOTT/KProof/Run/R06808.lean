import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,1,33],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111111,[],[[234524065767000000000,5,1,3],[52954580533300000,2,3,4],[1109994771979000000000,5,2,4],[53219451713700000,3,4,5,5],[32909601815110000,7,4,5],[19024904423430000000,1,6],[1886617426470000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def wire : List Int := (([7,3,-13646844522880,29,0,0,0,2232252603346,0,0,1,1,1,6080454029131,0,1,0,-3848201425785,2,1,1,1747331455939,0,1,0,484921147407,3,2,1,5595532881724,0,2,2,-7696402851570,1,969842294814,5,2,1,3844591469300,0,1,1,4471725119662,7,3,1,3359670321893] ++ ([0,2,5,1454763442221,3,6707587679493,11,3,1,4755092320952,0,1,3,2521321682316,15,4,1,2519229761121,0,2,11,8943450239324,7,3361762243088,21,3,1,1356681984310,0,1,5,7463728454970,23,4,1,871760836903,0,2,21,1939684589628,7,9951637939960,31,5,1,31320276131,0,2] ++ [23,4202202803860,15,12439547424950,33,2,1,6065006768873,0,1,1,30894520516,35,3,1,5580085621466,0,2,33,1454763442221,3,46341780774,37,3,1,3829144209042,0,2,33,6707587679493,5,46341780774,39,4,1,3344223061635,0,3,37,1939684589628,35,8943450239324,7,61789041032,43,4,1,4739645060694])) ++ (([0,2,35,3361762243088,11,61789041032,47,5,1,2503782500863,0,3,43,11179312799155,39,4202202803860,15,77236301290,53,4,1,1341234724052,0,2,37,9951637939960,21,61789041032,55,5,1,856313576645,0,3,53,2424605737035,39,12439547424950,23,77236301290,63,6,1,15873015873,0,3,55,5042643364632] ++ [47,14927456909940,31,92683561548,97,3,1,6049133753000,0,1,33,47619047619,99,4,1,5564212605593,0,2,97,1939684589628,35,63492063492,101,4,1,3813271193169,0,2,97,8943450239324,37,63492063492,103,5,1,3328350045762,0,3,101,2424605737035,99,11179312799155,39,79365079365,107,5,1,4723772044821]) ++ ([0,2,99,4202202803860,43,79365079365,111,6,1,2487909484990,0,3,107,13415175358986,103,5042643364632,47,95238095238,117,5,1,1325361708179,0,2,101,12439547424950,53,79365079365,119,6,1,840440560772,0,3,117,2909526884442,103,14927456909940,55,95238095238,127,7,1,0,0,3,119,5883083925404] ++ [111,17415366394930,63,111111111111])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,97,99,101,103,107,111,117,119,127],29,127,-13646844522880,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2232252603346,0,13853741391809,[],[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,97,99,101,103,107,111,117,119,127]⟩] (HAppend.hAppend [⟨1,6080454029131,0,18281135640779,[(0, -3848201425785)],[1,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,97,99,101,103,107,111,117,119,127]⟩] [⟨2,1747331455939,0,13368820244402,[(0, 484921147407)],[2,3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩])) (HAppend.hAppend [⟨3,5595532881724,0,21065223095972,[(2, -7696402851570),(1, 969842294814)],[3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3844591469300,0,13809410521117,[(1, 4471725119662)],[5,7,15,21,23,31,37,39,47,53,55,63,101,103,111,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3359670321893,0,14357635416479,[(5, 1454763442221),(3, 6707587679493)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4755092320952,0,21586792336933,[(3, 2521321682316)],[11,15,31,43,47,63,107,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2519229761121,0,12643342097609,[(11, 8943450239324),(7, 3361762243088)],[15,31,47,63,111,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1356681984310,0,6345682066147,[(5, 7463728454970)],[21,23,31,53,55,63,117,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,871760836903,0,4405997476519,[(21, 1939684589628),(7, 9951637939960)],[23,31,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,31320276131,0,203794672659,[(23, 4202202803860),(15, 12439547424950)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,6065006768873,0,24237585832231,[(1, 30894520516)],[33,35,37,39,43,47,53,55,63,97,99,101,103,107,111,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,5580085621466,0,26536752140017,[(33, 1454763442221),(3, 46341780774)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3829144209042,0,17529998152738,[(33, 6707587679493),(5, 46341780774)],[37,39,47,53,55,63,101,103,111,117,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,3344223061635,0,17593301900693,[(37, 1939684589628),(35, 8943450239324),(7, 61789041032)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4739645060694,0,26217880820206,[(35, 3361762243088),(11, 61789041032)],[43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2503782500863,0,15038568021051,[(43, 11179312799155),(39, 4202202803860),(15, 77236301290)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,1341234724052,0,7578360212778,[(37, 9951637939960),(21, 61789041032)],[53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,856313576645,0,5153754475743,[(53, 2424605737035),(39, 12439547424950),(23, 77236301290)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,15873015873,0,111111111111,[(55, 5042643364632),(47, 14927456909940),(31, 92683561548)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 33 (default : Site)) [⟨20,6049133753000,0,30175608474120,[(33, 47619047619)],[97,99,101,103,107,111,117,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5564212605593,0,31989853634499,[(97, 1939684589628),(35, 63492063492)],[99,103,107,111,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,3813271193169,0,21232158234796,[(97, 8943450239324),(37, 63492063492)],[101,103,111,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3328350045762,0,20810540835344,[(101, 2424605737035),(99, 11179312799155),(39, 79365079365)],[103,111,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,4723772044821,0,30830541753916,[(99, 4202202803860),(43, 79365079365)],[107,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2487909484990,0,17415366394930,[(107, 13415175358986),(103, 5042643364632),(47, 95238095238)],[111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨26,1325361708179,0,8792610809846,[(101, 12439547424950),(53, 79365079365)],[117,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,840440560772,0,5883083925404,[(117, 2909526884442),(103, 14927456909940),(55, 95238095238)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(119, 5883083925404),(111, 17415366394930),(63, 111111111111)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,97,99,101,103,107,111,117,119]⟩
def initial : Sparse.Cells := [(28, 120, 1173023242173330),(27, 36, 116024316873666),(26, 6, -3850973548128),(25, 42, -165551671838360),(24, 9, -126813225303643),(23, 15, -129715859664687),(22, 3, -32079640811107),(21, 4, -68586605905700),(20, 1, -17416532380530),(19, 42, 274647520569758),(18, 15, 6793563702159),(17, 3, -9328070249966),(16, 18, -107113101284668),(15, 5, -75432256010208),(14, 8, -81675601990525),(13, 2, -23733542796885),(12, 3, -53300234305274),(11, 1, -17464151428149),(10, 9, 29799031249935),(9, 4, -9301905873215),(8, 1, -5559592374033),(7, 5, -39905611217040),(6, 2, -32340886516262),(5, 3, -35536911908690),(4, 1, -13023320829003),(3, 2, -37383529880894),(2, 1, -13161923375473),(1, 1, -17495045948665),(0, 1, -13646844522880)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨97,0,[]⟩,⟨99,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06808

namespace NOTTKernel.R06808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06808

namespace NOTTKernel.R06808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06808

namespace NOTTKernel.R06808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06808

namespace NOTTKernel.R06808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06808

namespace NOTTKernel.R06808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06808

namespace NOTTKernel.R06808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,1,33],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06808
