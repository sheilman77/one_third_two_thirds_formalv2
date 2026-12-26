import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005892914042,[],[[16365666098670000,7,5,6],[236926326328100000,4,6,7],[273624810195900000,4,7,8],[162896101244600000000,26,8,20,177],[6547682270000000,1,0],[6547682270000000,1,1],[6547682270000000,1,2],[6547682270000000,1,3],[6547682270000000,1,4],[6547682270000000,1,5],[6547682270000000,1,6],[6547682270000000,1,7],[6547682270000000,1,8]]⟩
def wire : List Int := (([9,1,-26339333327595,28,0,0,0,3263814938931,0,0,1,1,1,3263160170704,0,1,0,654768227,2,1,1,3263160170704,0,1,0,654768227,3,2,1,3262505402477,0,2,2,1309536454,1,1309536454,5,2,1,3262505402477,0,1,1,1309536454,7,3,1,3261850634250] ++ ([0,2,5,1964304681,3,1964304681,15,4,1,3840446862473,0,1,7,-2314384912892,23,4,1,3632877093413,0,1,7,-1484105836652,31,5,1,4410672183459,0,2,23,-3888975450230,15,-2851126604930,47,5,1,1796456853497,0,1,15,10219950044880,63,6,1,2366682174483,0,2,47,-3421351925916] ++ [31,12263940053856,79,5,1,2934613075266,0,1,15,4529168936035,95,6,1,3504838396252,0,2,79,-3421351925916,31,5435002723242,111,6,1,890623066290,0,2,79,12263940053856,47,5435002723242,127,7,1,1460848387276,0,3,111,-3991577246902,95,14307930062832,63,6340836510449,151,5,1,2893556259119,0,1])) ++ ([23,3696604171470,159,6,1,3671351349165,0,2,151,-4666770540276,31,4435925005764,191,7,1,1627361340189,0,2,159,14307930062832,63,5175245840058,223,7,1,2765517561958,0,2,159,6340836510449,95,5175245840058,255,8,1,721527552982,0,3,223,16351920071808,191,7246670297656,127,5914566674352,287,6,1,3689144630477] ++ ([0,1,31,4329165317892,319,7,1,1645154621501,0,2,287,14307930062832,63,5050692870874,351,7,1,2783310843270,0,2,287,6340836510449,95,5050692870874,383,8,1,739320834294,0,3,351,16351920071808,319,7246670297656,127,5772220423856,415,7,1,2949823796183,0,2,287,5175245840058,159,5050692870874,447,8] ++ [1,905833787207,0,3,415,16351920071808,319,5914566674352,191,5772220423856,479,8,1,2043990008976,0,3,415,7246670297656,351,5914566674352,223,5772220423856,511,9,1,0,0,4,479,18395910080784,447,8152504084863,383,6653887508646,255,6493747976838])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511],28,511,-26339333327595,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3263814938931,0,21761233868880,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3263160170704,0,21760579100653,[(0, 654768227)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨2,3263160170704,0,21760579100653,[(0, 654768227)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3262505402477,0,21759269564199,[(2, 1309536454),(1, 1309536454)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3262505402477,0,21759269564199,[(1, 1309536454)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3261850634250,0,21757305259518,[(5, 1964304681),(3, 1964304681)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3840446862473,0,24071690172410,[(7, -2314384912892)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3632877093413,0,27078181968520,[(7, -1484105836652)],[23,31,63,95,127,151,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4410672183459,0,31013091215495,[(23, -3888975450230),(15, -2851126604930)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1796456853497,0,13851740127530,[(15, 10219950044880)],[47,63,111,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,2366682174483,0,18749151161639,[(47, -3421351925916),(31, 12263940053856)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2934613075266,0,20680677458144,[(15, 4529168936035)],[79,95,111,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3504838396252,0,26716244714022,[(79, -3421351925916),(31, 5435002723242)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,890623066290,0,8416737404288,[(79, 12263940053856),(47, 5435002723242)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1460848387276,0,12408314651190,[(111, -3991577246902),(95, 14307930062832),(63, 6340836510449)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨15,2893556259119,0,23381577797050,[(23, 3696604171470)],[151,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,3671351349165,0,28048348337326,[(151, -4666770540276),(31, 4435925005764)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,1627361340189,0,13740418274494,[(159, 14307930062832),(63, 5175245840058)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,2765517561958,0,22845668048646,[(159, 6340836510449),(95, 5175245840058)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,721527552982,0,6493747976838,[(223, 16351920071808),(191, 7246670297656),(127, 5914566674352)],[255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,3689144630477,0,28208487869134,[(31, 4329165317892)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1645154621501,0,13900557806302,[(287, 14307930062832),(63, 5050692870874)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2783310843270,0,23005807580454,[(287, 6340836510449),(95, 5050692870874)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,739320834294,0,6653887508646,[(351, 16351920071808),(319, 7246670297656),(127, 5772220423856)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2949823796183,0,24504424156671,[(287, 5175245840058),(159, 5050692870874)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,905833787207,0,8152504084863,[(415, 16351920071808),(319, 5914566674352),(191, 5772220423856)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2043990008976,0,18395910080784,[(415, 7246670297656),(351, 5914566674352),(223, 5772220423856)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 18395910080784),(447, 8152504084863),(383, 6653887508646),(255, 6493747976838)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(27, 210, 131329917727542),(26, 48, -740385791903601),(25, 48, -368208707385138),(24, 15, -336527191397943),(23, 54, -375138828004854),(22, 15, -319796068162674),(21, 15, -213947539538157),(20, 6, -163653214816158),(19, 60, -408195439007085),(18, 18, -385381054552512),(17, 18, -255631245270846),(16, 9, -249381687459999),(15, 3, -72368719150245),(14, 24, -333907366018527),(13, 6, -74554552512711),(12, 9, -239644108247076),(11, 3, -72361862085270),(10, 9, -181598140936857),(9, 3, -55289518758735),(8, 6, -189628206723510),(7, 3, -83458531664655),(6, 3, -85949368893375),(5, 3, -79006214154699),(4, 1, -26337369022914),(3, 2, -52674738045828),(2, 1, -26338678559368),(1, 1, -26338678559368),(0, 1, -26339333327595)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07710

namespace NOTTKernel.R07710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07710

namespace NOTTKernel.R07710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07710

namespace NOTTKernel.R07710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07710

namespace NOTTKernel.R07710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07710

namespace NOTTKernel.R07710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07710

namespace NOTTKernel.R07710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07710
