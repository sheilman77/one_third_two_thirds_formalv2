import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,7,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016875421184,[],[[134369982561600000,4,3,4],[207424062231200000,4,4,5],[32910297760360000,7,5,6],[20763500499600000000,1,7],[1216789153724000000000,5,6,7],[21094276480000000,1,0],[21094276480000000,1,1],[21094276480000000,1,2],[21094276480000000,1,3],[21094276480000000,1,4],[21094276480000000,1,5],[21094276480000000,1,6]]⟩
def wire : List Int := (([8,2,-17088138592910,31,0,0,0,2091116043493,0,0,1,1,0,2186827963150,0,1,0,-95711919657,2,1,1,2337832680455,0,1,0,-246716636962,3,2,1,2433544600112,0,2,2,-191423839314,1,-493433273924,5,2,1,2184718535502,0,1,1,4218855296,7,3,1,4617214494327] ++ ([0,2,5,-7297487876475,3,-6551009682645,9,2,1,743197362582,0,1,1,2887261201136,11,3,1,989913999544,0,2,9,-740149910886,3,4330891801704,13,3,1,741087934934,0,2,9,6328282944,5,4330891801704,15,4,1,3173583893759,0,3,13,-9729983835300,11,-8734679576860,7,5774522402272,18,2] ++ [1,1356356391502,0,1,2,1962952577906,19,3,1,1452068311159,0,2,18,-287135758971,3,2944428866859,23,4,1,3635738205374,0,2,19,-8734679576860,7,3925905155812,27,4,1,8437710591,0,2,19,5774522402272,11,3925905155812,31,5,1,2192107604806,0,3,27,-10918349471075,23,7218153002840,15,4907381444765])) ++ (([39,4,1,2429325744817,0,1,7,8751554998040,47,5,1,985695144249,0,2,39,7218153002840,15,10939443747550,55,5,1,1447849455864,0,2,39,4907381444765,23,10939443747550,63,6,1,4218855296,0,3,55,8661783603408,47,5888857733718,31,13127332497060,71,4,1,5472556535267,0,1,7,-3421368163760] ++ [79,5,1,4028925934699,0,2,71,7218153002840,15,-4276710204700,87,5,1,4491080246314,0,2,71,4907381444765,23,-4276710204700,95,6,1,3047449645746,0,3,87,8661783603408,79,5888857733718,31,-5132052245640,103,5,1,3284667785757,0,2,71,10939443747550,39,-4276710204700,111,6,1,1841037185189,0,3]) ++ ([103,8661783603408,79,13127332497060,47,-5132052245640,119,6,1,2303191496804,0,3,103,5888857733718,87,13127332497060,55,-5132052245640,127,7,1,859560896236,0,4,119,10105414203976,111,6870334022671,95,15315221246570,63,-5987394286580,231,6,1,2425106889521,0,1,103,5157365377416,239,7,1,981476288953,0,2,231,10105414203976] ++ [111,6016926273652,247,7,1,1443630600568,0,2,231,6870334022671,119,6016926273652,255,8,1,0,0,3,247,11549044804544,239,7851810311624,127,6876487169888])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255],31,255,-17088138592910,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2091116043493,0,9075380435698,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,2186827963150,0,9171092355355,[(0, -95711919657)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,2337832680455,0,10548415130500,[(0, -246716636962)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2433544600112,0,11354872866809,[(2, -191423839314),(1, -493433273924)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2184718535502,0,12318302330980,[(1, 4218855296)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4617214494327,0,22747658617906,[(5, -7297487876475),(3, -6551009682645)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,743197362582,0,6283831154219,[(1, 2887261201136)],[9,11,13,15,27,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,989913999544,0,7023981065105,[(9, -740149910886),(3, 4330891801704)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,741087934934,0,7987410529276,[(9, 6328282944),(5, 4330891801704)],[13,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3173583893759,0,17717394364576,[(13, -9729983835300),(11, -8734679576860),(7, 5774522402272)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1356356391502,0,8585462552594,[(2, 1962952577906)],[18,19,23,27,31,55,63,87,95,119,127,247,255]⟩] [⟨11,1452068311159,0,8872598311565,[(18, -287135758971),(3, 2944428866859)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3635738205374,0,20490320234266,[(19, -8734679576860),(7, 3925905155812)],[23,31,55,63,87,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,8437710591,0,3098075909293,[(19, 5774522402272),(11, 3925905155812)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2192107604806,0,14016425380368,[(27, -10918349471075),(23, 7218153002840),(15, 4907381444765)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2429325744817,0,13996103619866,[(7, 8751554998040)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,985695144249,0,6777950617026,[(39, 7218153002840),(15, 10939443747550)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1447849455864,0,9550876486716,[(39, 4907381444765),(23, 10939443747550)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4218855296,0,889092883308,[(55, 8661783603408),(47, 5888857733718),(31, 13127332497060)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5472556535267,0,33348048543517,[(7, -3421368163760)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4028925934699,0,26874153689619,[(71, 7218153002840),(15, -4276710204700)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4491080246314,0,30109233870924,[(71, 4907381444765),(23, -4276710204700)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,3047449645746,0,22191708416458,[(87, 8661783603408),(79, 5888857733718),(31, -5132052245640)],[95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3284667785757,0,22408604795967,[(71, 10939443747550),(39, -4276710204700)],[103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1841037185189,0,13746821192559,[(103, 8661783603408),(79, 13127332497060),(47, -5132052245640)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2303191496804,0,16981901373864,[(103, 5888857733718),(87, 13127332497060),(55, -5132052245640)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,859560896236,0,6876487169888,[(119, 10105414203976),(111, 6870334022671),(95, 15315221246570),(63, -5987394286580)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 103 (default : Site)) [⟨27,2425106889521,0,17957224515600,[(103, 5157365377416)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,981476288953,0,7851810311624,[(231, 10105414203976),(111, 6016926273652)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1443630600568,0,11549044804544,[(231, 6870334022671),(119, 6016926273652)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 11549044804544),(239, 7851810311624),(127, 6876487169888)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(30, 196, 311707971851252),(29, 30, -219829879305216),(28, 34, -191849264481576),(27, 6, -78642450113540),(26, 132, -797742085518708),(25, 24, -326815663895350),(24, 28, -342313235254148),(23, 6, -109586642378036),(22, 40, -793938473727661),(21, 9, -226167691690651),(20, 11, -265446689182790),(19, 3, -83046806245993),(18, 40, -142687084571361),(17, 9, -98351998491751),(16, 11, -107198688079390),(15, 3, -46528036760593),(14, 20, -342416535442990),(13, 6, -57450979333230),(12, 6, -132182768550753),(11, 3, -44973743532896),(10, 1, -15371902651966),(9, 8, -169840660307717),(8, 2, -27139000884054),(7, 3, -41578518474586),(6, 1, -14296589311431),(5, 3, -72782701754713),(4, 1, -17179631657271),(3, 2, -35203562855677),(2, 1, -17334855229872),(1, 1, -17183850512567),(0, 1, -17088138592910)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,31,[]⟩,⟨3,20,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,37,[]⟩,⟨11,17,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨18,15,[]⟩]
def batchB009 : List Choice := [⟨19,11,[]⟩,⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R02020

namespace NOTTKernel.R02020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02020

namespace NOTTKernel.R02020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02020

namespace NOTTKernel.R02020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02020

namespace NOTTKernel.R02020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02020

namespace NOTTKernel.R02020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02020

namespace NOTTKernel.R02020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02020

namespace NOTTKernel.R02020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB009))
end NOTTKernel.R02020

namespace NOTTKernel.R02020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,7,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02020
