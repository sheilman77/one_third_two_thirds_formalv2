import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003613210705,[],[[406088646811200000,0,4,5],[74581978159200000,0,6,7],[448429977622700000,0,7,8],[2285301157900000,4,7,8],[34307048124550000000,26,8,20,177],[4014678560000000,1,0],[4014678560000000,1,1],[4014678560000000,1,2],[4014678560000000,1,3],[4014678560000000,1,4],[4014678560000000,1,5],[4014678560000000,1,6],[4014678560000000,1,7],[4014678560000000,1,8]]⟩
def wire : List Int := (([9,1,-9186848722777,25,0,0,0,689754173193,0,0,1,1,1,689352705337,0,1,0,401467856,2,1,1,689352705337,0,1,0,401467856,3,2,1,688951237481,0,2,2,802935712,1,802935712,5,2,1,688951237481,0,1,1,802935712,7,3,1,688549769625] ++ [0,2,5,1204403568,3,1204403568,15,4,1,688148301769,0,1,7,1605871424,23,4,1,688148301769,0,1,7,1605871424,31,5,1,689410533156,0,2,23,-6311156935,15,-6311156935,47,5,1,689410533156,0,1,15,4054575311177,63,6,1,690672764543,0,2,47,-7573388322]) ++ ([31,-7573388322,79,5,1,687746833913,0,1,15,2007339280,95,6,1,689009065300,0,2,79,-7573388322,31,2408807136,111,6,1,689009065300,0,2,79,4053313079790,47,2408807136,127,7,1,690271296687,0,3,111,-8835619709,95,-8835619709,63,2810274992,175,6,1,664492354479,0,1] ++ ([47,895328853654,191,7,1,665754585866,0,2,175,-8835619709,63,920247032331,239,7,1,664090886623,0,2,175,2810274992,111,174427250739,255,8,1,665353118010,0,3,239,-10097851096,191,3211742848,127,199345429416,287,6,1,24057415146,0,1,31,8476418484287,319,7,1,25319646533,0,2] ++ [287,-8835619709,63,9141771602297,351,7,1,23655947290,0,2,287,2810274992,95,9141771602297,383,8,1,24918178677,0,3,351,-10097851096,319,3211742848,127,9807124720307,447,8,1,401467856,0,2,319,945165211008,191,5322824944080,511,9,1,0,0,3,447,3613210704,383,224263608093,255,5988178062090])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,287,319,351,383,447,511],25,511,-9186848722777,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,689754173193,0,6177136501315,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,287,319,351,383,447,511]⟩] [⟨1,689352705337,0,6176735033459,[(0, 401467856)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,689352705337,0,6176735033459,[(0, 401467856)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,688951237481,0,6175932097747,[(2, 802935712),(1, 802935712)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,688951237481,0,6175932097747,[(1, 802935712)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,688549769625,0,6174727694179,[(5, 1204403568),(3, 1204403568)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,688148301769,0,6173121822755,[(7, 1605871424)],[15,31,47,63,79,95,111,127,175,191,239,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,688148301769,0,6174785521998,[(7, 1605871424)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,689410533156,0,6181096678933,[(23, -6311156935),(15, -6311156935)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,689410533156,0,6154916268869,[(15, 4054575311177)],[47,63,111,127,175,191,239,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,690672764543,0,6190333766498,[(47, -7573388322),(31, -7573388322)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,687746833913,0,6171114483475,[(15, 2007339280)],[79,95,111,127,239,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,689009065300,0,6178687871797,[(79, -7573388322),(31, 2408807136)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,689009065300,0,6152507461733,[(79, 4053313079790),(47, 2408807136)],[111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,690271296687,0,6187523491506,[(111, -8835619709),(95, -8835619709),(63, 2810274992)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,664492354479,0,5317602535075,[(47, 895328853654)],[175,191,239,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,665754585866,0,5326438154784,[(175, -8835619709),(63, 920247032331)],[191,255,447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨17,664090886623,0,5978080210994,[(175, 2810274992),(111, 174427250739)],[239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,665353118010,0,5988178062090,[(239, -10097851096),(191, 3211742848),(127, 199345429416)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,24057415146,0,216976031989,[(31, 8476418484287)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,25319646533,0,227475350941,[(287, -8835619709),(63, 9141771602297)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,23655947290,0,214165756997,[(287, 2810274992),(95, 9141771602297)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,24918178677,0,224263608093,[(351, -10097851096),(319, 3211742848),(127, 9807124720307)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,401467856,0,3613210704,[(319, 945165211008),(191, 5322824944080)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 3613210704),(383, 224263608093),(255, 5988178062090)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 126, 49028019950565),(23, 27, 10379258887143),(22, 54, 53816532270846),(21, 15, -4669172874438),(20, 15, 7358762500299),(19, 6, -4276360301190),(18, 45, -296843575527504),(17, 9, -42403885961901),(16, 12, -75030881107236),(15, 3, -12698789638158),(14, 24, -184140759018663),(13, 6, -30760090653153),(12, 9, -82685618643873),(11, 3, -27542480114811),(10, 9, -70587807900930),(9, 3, -15384776199120),(8, 6, -55134871206912),(7, 3, -27548502132651),(6, 3, -27548502132651),(5, 3, -27553319746923),(4, 1, -9185644319209),(3, 2, -18371288638418),(2, 1, -9186447254921),(1, 1, -9186447254921),(0, 1, -9186848722777)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,59,[]⟩]
def batchB001 : List Choice := [⟨2,49,[]⟩,⟨3,40,[]⟩]
def batchB003 : List Choice := [⟨5,40,[]⟩,⟨7,32,[]⟩,⟨15,19,[]⟩]
def batchB006 : List Choice := [⟨23,24,[19,22]⟩,⟨31,17,[11]⟩,⟨47,4,[]⟩,⟨63,4,[]⟩,⟨79,4,[]⟩,⟨95,3,[]⟩,⟨111,2,[]⟩,⟨127,2,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def batchB018 : List Choice := [⟨287,28,[1,2,3,4,5,15,17,21,25]⟩,⟨319,0,[]⟩,⟨351,1,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB018)))⟩
end NOTTKernel.R07747

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07747

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07747

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07747

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07747

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07747

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07747

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07747

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07747

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB006 passB018)))
end NOTTKernel.R07747

namespace NOTTKernel.R07747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07747
