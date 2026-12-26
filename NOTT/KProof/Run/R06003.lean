import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,13,447],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075733531060,[],[[25000000000000000,7,7,8],[2500000000000000000000,5,8,9],[2500000000000000,12,6,8],[2500000000000000000,27,10450],[75733531060000000,1,0],[75733531060000000,1,1],[75733531060000000,1,2],[75733531060000000,1,3],[75733531060000000,1,4],[75733531060000000,1,5],[75733531060000000,1,6],[75733531060000000,1,7],[75733531060000000,1,8],[75733531060000000,1,9]]⟩
def wire : List Int := ((([10,6,-22400157033148,37,0,0,0,2575733531060,-15000000000000,0,1,1,0,2568160177954,-15000000000000,1,0,7573353106,2,1,1,2568160177954,0,1,0,7573353106,3,2,1,2560586824848,0,2,2,15146706212,1,15146706212,5,2,1,2560586824848,-15000000000000,1,1,15146706212,7,3,1,2553013471742] ++ [0,2,5,22720059318,3,22720059318,9,2,1,2560586824848,-15000000000000,1,1,15146706212,11,3,1,2553013471742,0,2,9,22720059318,3,22720059318,13,3,1,5674388471742,-15000000000000,2,9,-9341404940682,5,-9341404940682,15,4,1,5666815118636,0,3,13,30293412424,11,-12455206587576,7,-12455206587576,23,4]) ++ ([1,2545440118636,0,1,7,30293412424,31,5,1,5659241765530,0,2,23,-15569008234470,15,37866765530,39,4,1,2545440118636,0,1,7,30293412424,47,5,1,5659241765530,0,2,39,-15569008234470,15,37866765530,55,5,1,2537866765530,0,2,39,37866765530,23,37866765530,63,6,1,5651668412424] ++ [0,3,55,-18682809881364,47,45440118636,31,45440118636,87,5,1,37866765530,0,1,23,12537866765530,95,6,1,3151668412424,0,2,87,-18682809881364,31,15045440118636,119,6,1,30293412424,0,2,87,45440118636,55,15045440118636,127,7,1,3144095059318,0,3,119,-21796611528258,95,53013471742,63,17553013471742])) ++ (([159,6,1,2530293412424,0,1,31,18773690118636,191,7,1,2522720059318,0,2,159,53013471742,63,21902638471742,223,7,1,22720059318,0,2,159,17553013471742,95,21902638471742,255,8,1,15146706212,0,3,223,60586824848,191,20060586824848,127,25031586824848,269,4,1,5666815118636,-15000000000000,1,13,30293412424] ++ [271,5,1,5659241765530,0,2,269,37866765530,15,37866765530,287,6,1,5651668412424,0,2,271,45440118636,31,45440118636,303,6,1,5651668412424,0,2,271,45440118636,47,45440118636,319,7,1,5644095059318,0,3,303,53013471742,287,53013471742,63,53013471742,351,7,1,3144095059318,0,2]) ++ ([287,17553013471742,95,53013471742,383,8,1,3136521706212,0,3,351,60586824848,319,20060586824848,127,60586824848,415,7,1,2522720059318,0,2,287,21902638471742,159,53013471742,447,8,1,2515146706212,0,3,415,60586824848,319,25031586824848,191,60586824848,479,8,1,15146706212,0,3,415,20060586824848,351,25031586824848] ++ [223,60586824848,511,9,1,7573353106,0,4,479,68160177954,447,22568160177954,383,28160535177954,255,68160177954,959,9,1,2507573353106,0,1,447,68160177954,1023,10,1,0,0,2,959,25075733531060,511,75733531060])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023],37,1023,-22400157033148,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2575733531060,-15000000000000,16037909420830,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] [⟨1,2568160177954,-15000000000000,16030336067724,[(0, 7573353106)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend [⟨2,2568160177954,0,16030336067724,[(0, 7573353106)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] [⟨3,2560586824848,0,16015189361512,[(2, 15146706212),(1, 15146706212)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2560586824848,-15000000000000,16015189361512,[(1, 15146706212)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2553013471742,0,15992469302194,[(5, 22720059318),(3, 22720059318)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2560586824848,-15000000000000,24136564361512,[(1, 15146706212)],[9,11,13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2553013471742,0,24113844302194,[(9, 22720059318),(3, 22720059318)],[11,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5674388471742,-15000000000000,36599344302194,[(9, -9341404940682),(5, -9341404940682)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5666815118636,0,36569050889770,[(13, 30293412424),(11, -12455206587576),(7, -12455206587576)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2545440118636,0,15962175889770,[(7, 30293412424)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5659241765530,0,36531184124240,[(23, -15569008234470),(15, 37866765530)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2545440118636,0,18462175889770,[(7, 30293412424)],[39,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5659241765530,0,42152559124240,[(39, -15569008234470),(15, 37866765530)],[47,63,127,191,255,303,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2537866765530,0,18424309124240,[(39, 37866765530),(23, 37866765530)],[55,63,119,127,191,255,319,383,447,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5651668412424,0,42107119005604,[(55, -18682809881364),(47, 45440118636),(31, 45440118636)],[63,127,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,37866765530,0,3424309124240,[(23, 12537866765530)],[87,95,119,127,223,255,351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3151668412424,0,22107119005604,[(87, -18682809881364),(31, 15045440118636)],[95,127,223,255,351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,30293412424,0,3378869005604,[(87, 45440118636),(55, 15045440118636)],[119,127,255,383,511,1023]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,3144095059318,0,25175480533862,[(119, -21796611528258),(95, 53013471742),(63, 17553013471742)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,2530293412424,0,17757494005604,[(31, 18773690118636)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2522720059318,0,20204480533862,[(159, 53013471742),(63, 21902638471742)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,22720059318,0,204480533862,[(159, 17553013471742),(95, 21902638471742)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,15146706212,0,143893709014,[(223, 60586824848),(191, 20060586824848),(127, 25031586824848)],[255,511,1023]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨24,5666815118636,-15000000000000,42190425889770,[(13, 30293412424)],[269,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,5659241765530,0,42152559124240,[(269, 37866765530),(15, 37866765530)],[271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨26,5651668412424,0,42107119005604,[(271, 45440118636),(31, 45440118636)],[287,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5651668412424,0,47728494005604,[(271, 45440118636),(47, 45440118636)],[303,319,383,447,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5644095059318,0,47675480533862,[(303, 53013471742),(287, 53013471742),(63, 53013471742)],[319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,3144095059318,0,25175480533862,[(287, 17553013471742),(95, 53013471742)],[351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,3136521706212,0,28236268709014,[(351, 60586824848),(319, 20060586824848),(127, 60586824848)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨31,2522720059318,0,20204480533862,[(287, 21902638471742),(159, 53013471742)],[415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,2515146706212,0,22643893709014,[(415, 60586824848),(319, 25031586824848),(191, 60586824848)],[447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,15146706212,0,143893709014,[(415, 20060586824848),(351, 25031586824848),(223, 60586824848)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,7573353106,0,75733531060,[(479, 68160177954),(447, 22568160177954),(383, 28160535177954),(255, 68160177954)],[511,1023]⟩] (List.replicate 447 (default : Site))) (HAppend.hAppend [⟨35,2507573353106,0,25075733531060,[(447, 68160177954)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨36,0,0,0,[(959, 25075733531060),(511, 75733531060)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,959]⟩
def initial : Sparse.Cells := [(36, 645, 5781331165054890),(35, 141, -1705750466216298),(34, 504, 3913233503737488),(33, 92, 440132123437456),(32, 141, -1715361051307812),(31, 32, -438459675677760),(30, 156, -2796913046127792),(29, 35, -656061610116300),(28, 70, -2452123220232600),(27, 21, -719894823976362),(26, 21, -719894823976362),(25, 10, -335235067365580),(24, 2, -93377097004176),(23, 115, 396112248046820),(22, 25, 15094421345500),(21, 39, -581290897701020),(20, 11, -179103407797142),(19, 51, -1098179760455180),(18, 9, -72670049561298),(17, 14, -305522257650908),(16, 3, -29359670209674),(15, 28, -1016044515301816),(14, 6, -133719340419348),(13, 11, -385613999102138),(12, 3, -66973270506264),(11, 11, -385613999102138),(10, 3, -66973270506264),(9, 8, -272236638016704),(8, 2, -93437683829024),(7, 3, -67064150743536),(6, 1, -37377436973830),(5, 3, -67064150743536),(4, 1, -37377436973830),(3, 2, -44754873947660),(2, 1, -22392583680042),(1, 1, -37392583680042),(0, 1, -37400157033148)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,37,[]⟩,⟨3,32,[]⟩]
def batchB002 : List Choice := [⟨5,58,[]⟩,⟨7,22,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,12,[]⟩,⟨31,0,[]⟩,⟨39,3,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,0,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R06003

namespace NOTTKernel.R06003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06003

namespace NOTTKernel.R06003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06003

namespace NOTTKernel.R06003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06003

namespace NOTTKernel.R06003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06003

namespace NOTTKernel.R06003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06003

namespace NOTTKernel.R06003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06003

namespace NOTTKernel.R06003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R06003

namespace NOTTKernel.R06003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,13,447],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06003
