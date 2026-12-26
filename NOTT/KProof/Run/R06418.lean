import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,63,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002289849507,[],[[511474226138400000,0,5,6],[371125075940400000,0,6,7],[5871504983550000,7,7,8],[58685648085700000,6,8],[2544277230000000,1,0],[2544277230000000,1,1],[2544277230000000,1,2],[2544277230000000,1,3],[2544277230000000,1,4],[2544277230000000,1,5],[2544277230000000,1,6],[2544277230000000,1,7],[2544277230000000,1,8]]⟩
def wire : List Int := (([9,2,-8927115038352,33,0,0,0,589146330363,0,0,1,1,0,588891902640,0,1,0,254427723,2,1,1,789405811726,0,1,0,-200259481363,3,2,1,789151384003,0,2,2,508855446,1,-400518962726,5,2,1,588637474917,0,1,1,508855446,7,3,1,788896956280] ++ ([0,2,5,-600778444089,3,763283169,9,2,1,588637474917,0,1,1,508855446,11,3,1,788896956280,0,2,9,-600778444089,3,763283169,13,3,1,588383047194,0,2,9,763283169,5,763283169,15,4,1,788642528557,0,3,13,-801037925452,11,1017710892,7,1017710892,23,4] ++ [1,788642528557,0,1,7,1017710892,31,5,1,788388100834,0,2,23,1272138615,15,1272138615,55,5,1,788388100834,0,1,23,1272138615,63,6,1,788133673111,0,2,55,1526566338,31,1526566338,79,5,1,788388100834,0,1,15,5116014399999,95,6,1,788133673111,0,2])) ++ (([79,1526566338,31,5116268827722,127,7,1,787879245388,0,2,95,1780994061,63,1780994061,191,7,1,54792490667,0,1,63,8844639036512,255,8,1,54538062944,0,2,191,2035421784,127,5866729459552,258,2,1,734867748782,0,1,2,109076125888,259,3,1,734613321059,0,2,258,763283169] ++ [3,163614188832,263,4,1,734358893336,0,2,259,1017710892,7,218152251776,267,4,1,734358893336,0,2,259,1017710892,11,218152251776,271,5,1,734104465613,0,3,267,1272138615,263,1272138615,15,272690314720,279,5,1,734104465613,0,2,263,1272138615,23,272690314720,287,6,1,733850037890]) ++ ([0,3,279,1526566338,271,1526566338,31,327228377664,311,6,1,733850037890,0,2,279,1526566338,55,327228377664,319,7,1,733595610167,0,3,311,1780994061,287,1780994061,63,381766440608,335,6,1,733850037890,0,2,271,5116268827722,79,327228377664,351,7,1,733595610167,0,3,335,1780994061] ++ [287,5116523255445,95,381766440608,383,8,1,733341182444,0,3,351,2035421784,319,2035421784,127,436304503552,447,8,1,254427723,0,2,319,9577980218956,191,436304503552,511,9,1,0,0,3,447,2289849507,383,6600070641996,255,490842566496])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,258,259,263,267,271,279,287,311,319,335,351,383,447,511],33,511,-8927115038352,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,589146330363,0,5562640365948,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,258,259,263,267,271,279,287,311,319,335,351,383,447,511]⟩] (HAppend.hAppend [⟨1,588891902640,0,5562385938225,[(0, 254427723)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,259,263,267,271,279,287,311,319,335,351,383,447,511]⟩] [⟨2,789405811726,0,6364441574569,[(0, -200259481363)],[2,3,7,11,15,23,31,55,63,79,95,127,191,255,258,259,263,267,271,279,287,311,319,335,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,789151384003,0,6363932719123,[(2, 508855446),(1, -400518962726)],[3,7,11,15,23,31,55,63,79,95,127,191,255,259,263,267,271,279,287,311,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,588637474917,0,5561877082779,[(1, 508855446)],[5,7,13,15,23,31,55,63,79,95,127,191,255,263,271,279,287,311,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,788896956280,0,6363169435954,[(5, -600778444089),(3, 763283169)],[7,15,23,31,55,63,79,95,127,191,255,263,271,279,287,311,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,588637474917,0,5561877082779,[(1, 508855446)],[9,11,13,15,31,63,79,95,127,191,255,267,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,788896956280,0,6363169435954,[(9, -600778444089),(3, 763283169)],[11,15,31,63,79,95,127,191,255,267,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,588383047194,0,5561113799610,[(9, 763283169),(5, 763283169)],[13,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,788642528557,0,6362151725062,[(13, -801037925452),(11, 1017710892),(7, 1017710892)],[15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,788642528557,0,6362151725062,[(7, 1017710892)],[23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,788388100834,0,6360879586447,[(23, 1272138615),(15, 1272138615)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,788388100834,0,6360879586447,[(23, 1272138615)],[55,63,127,191,255,311,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,788133673111,0,6359353020109,[(55, 1526566338),(31, 1526566338)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,788388100834,0,6360879586447,[(15, 5116014399999)],[79,95,127,255,335,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,788133673111,0,6359353020109,[(79, 1526566338),(31, 5116268827722)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,787879245388,0,6357572026048,[(95, 1780994061),(63, 1780994061)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,54792490667,0,438594353059,[(63, 8844639036512)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,54538062944,0,490842566496,[(191, 2035421784),(127, 5866729459552)],[255,511]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨19,734867748782,0,6608466756855,[(2, 109076125888)],[258,259,263,267,271,279,287,311,319,335,351,383,447,511]⟩] [⟨20,734613321059,0,6607703473686,[(258, 763283169),(3, 163614188832)],[259,263,267,271,279,287,311,319,335,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,734358893336,0,6606685762794,[(259, 1017710892),(7, 218152251776)],[263,271,279,287,311,319,335,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,734358893336,0,6606685762794,[(259, 1017710892),(11, 218152251776)],[267,271,287,319,335,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,734104465613,0,6605413624179,[(267, 1272138615),(263, 1272138615),(15, 272690314720)],[271,287,319,335,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,734104465613,0,6605413624179,[(263, 1272138615),(23, 272690314720)],[279,287,311,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,733850037890,0,6603887057841,[(279, 1526566338),(271, 1526566338),(31, 327228377664)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,733850037890,0,6603887057841,[(279, 1526566338),(55, 327228377664)],[311,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,733595610167,0,6602106063780,[(311, 1780994061),(287, 1780994061),(63, 381766440608)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,733850037890,0,6603887057841,[(271, 5116268827722),(79, 327228377664)],[335,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,733595610167,0,6602106063780,[(335, 1780994061),(287, 5116523255445),(95, 381766440608)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,733341182444,0,6600070641996,[(351, 2035421784),(319, 2035421784),(127, 436304503552)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,254427723,0,2289849507,[(319, 9577980218956),(191, 436304503552)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨32,0,0,0,[(447, 2289849507),(383, 6600070641996),(255, 490842566496)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,258,259,263,267,271,279,287,311,319,335,351,383,447]⟩
def initial : Sparse.Cells := [(32, 313, 116134769516082),(31, 80, 32791515293422),(30, 186, -1140837247486734),(29, 87, -344759893803474),(28, 28, -111679363490852),(27, 66, -597967134841452),(26, 12, -108595538007207),(25, 40, -363487684816811),(24, 9, -81617982915204),(23, 20, -182143837995900),(22, 6, -54466890953172),(21, 6, -54466890953172),(20, 3, -27144551970618),(19, 1, -9018298393827),(18, 47, -26685426287734),(17, 14, -7496307365950),(16, 33, -212819686991976),(15, 19, -81557205918871),(14, 8, -34478729070704),(13, 14, -131321253877118),(12, 3, -27972979322037),(11, 11, -103369646483813),(10, 3, -27976795737882),(9, 8, -75406844270696),(8, 2, -17851176944028),(7, 3, -27979848870558),(6, 1, -8926351755183),(5, 3, -27979848870558),(4, 1, -8926351755183),(3, 2, -18454245237624),(2, 1, -9127374519715),(1, 1, -8926860610629),(0, 1, -8927115038352)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,117,[]⟩]
def batchB001 : List Choice := [⟨3,88,[]⟩]
def batchB002 : List Choice := [⟨5,75,[]⟩]
def batchB003 : List Choice := [⟨7,52,[]⟩]
def batchB004 : List Choice := [⟨9,52,[]⟩,⟨11,30,[]⟩]
def batchB006 : List Choice := [⟨13,24,[]⟩,⟨15,16,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩,⟨55,7,[]⟩,⟨63,3,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩]
def batchB017 : List Choice := [⟨258,40,[]⟩,⟨259,30,[]⟩,⟨263,16,[]⟩]
def batchB020 : List Choice := [⟨267,8,[]⟩,⟨271,3,[]⟩,⟨279,4,[]⟩,⟨287,2,[]⟩,⟨311,2,[]⟩,⟨319,1,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB006) (HAppend.hAppend batchB017 batchB020)))⟩
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 28, 9963594473945465770668230076811060524490613486096169481626591675092901411323394589460882528373557464316708811548666260195278235355129187341418799785385034048817512750999700068499329233002630373607251677860357679186643451436319879815072315029801547100667136660863632110774252220267709848882732106998938319260973734896833075895623865547866500545111155432613833294177205925864524827023282741851974013302526168689403844738334595919733551223297941453478610922154626750464839647424479694732684308696022311958604045356797246605148954408203291148022689000170847954975148807289335384687251930138777484981858423027142811090014174764387602036323230554092323220205964595606676224909956289307442997008398113943321094147606881764749867353118171815280883162804961981523441719102324290446742680852380467750633884424591937497510169465369357793690117232219120686822151919727033538550645895302883818033711926470059012455966019055135497842299647588989454644608000823479456596286784646024401892884283416516456332475834400)] 18 62604659235516848731784354550863034137554933126856662063106)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 13, 108071753950820189687158633865232920393196512507299456624497236253983211793155991682533437227874075161880302575871157196539174603185952810325734509434167476524487364583593537052505221118189113693204941275338051580839879031187170307537722075743297437358586014014529855234097379686930179427977641458161658027652433968911389983378777229218027552802246236570388352578224232183574038184088998594043377300762582015071382667461327863415690337465968615290037213661791027200966688)] 4 2741494151447),(Sparse.frame 127 [(18014398509481984, 28, 9963594473945465770668230076811060524490613486096169481626591675092901411323394589460882528373557464316708811548666260195278235355129187341418799785385034048817512750999700068499329233002630373607251677860357679186643451436319879815072315029801547100667136660863632110774252220267709848882732106998938319260973734896833075895623865547866500545111155432613833294177205925864524827023282741851974013302526168689403844738334595919733551223297941453478610922154626750464839647424479694732684308696022311958604045356797246605148954408203291148022689000170847954975148807289335384687251930138777484981858423027142811090014174764387602036323230554092323220205964595606676224909956289307442997008398113943321094147606881764749867353118171815280883162804961981523441719102324290446742680852380467750633884424591937497510169465369357793690117232219120686822151919727033538550645895302883818033711926470059012455966019055135497842299647588989454644608000823479456596286784646024401892884283416516456332475834400)] 7 23549255445281409358087)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 117 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 21 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB006) (Sparse.both passB017 passB020)))
end NOTTKernel.R06418

namespace NOTTKernel.R06418
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,63,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06418
