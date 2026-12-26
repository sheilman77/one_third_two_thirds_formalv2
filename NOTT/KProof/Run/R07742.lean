import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051910983503,[],[[367852173102000000,4,4,5],[21362802946000000,4,6,7],[29430528290420000,7,7,8],[31647974104770000000,25,8,100,943],[57678870560000000,1,0],[57678870560000000,1,1],[57678870560000000,1,2],[57678870560000000,1,3],[57678870560000000,1,4],[57678870560000000,1,5],[57678870560000000,1,6],[57678870560000000,1,7],[57678870560000000,1,8]]⟩
def wire : List Int := ((([9,1,-26453982545511,34,0,0,0,3216708393977,0,0,1,1,1,3210940506921,0,1,0,5767887056,2,1,1,3210940506921,0,1,0,5767887056,3,2,1,3936668400524,0,2,2,-1451455787206,1,-1451455787206,5,2,1,3205172619865,0,1,1,11535774112,7,3,1,4198696895487] ++ [0,2,5,-2980572826866,3,-786085484889,15,4,1,4476277510995,0,1,7,-1110322462032,23,4,1,246610895393,0,1,7,15808344000376,31,5,1,524191510901,0,2,23,-1387903077540,15,19760430000470,47,5,1,7896787093486,0,1,15,-17102547912455,63,6,1,3944701093392,0,2,47,23712516000564]) ++ ([31,-20523057494946,79,5,1,4241329473935,0,1,15,1174740185300,95,6,1,289243473841,0,2,79,23712516000564,31,1409688222360,111,6,1,7661839056426,0,2,79,-20523057494946,47,1409688222360,127,7,1,3709753056332,0,3,111,27664602000658,95,-23943567077437,63,1644636259420,175,6,1,4414546505645,0,1] ++ [47,20893443527046,191,7,1,462460505551,0,2,175,27664602000658,63,24375684114887,239,7,1,4179598468585,0,2,175,1644636259420,111,24375684114887,255,8,1,227512468491,0,3,239,31616688000752,191,1879584296480,127,27857924702728,259,3,1,3709155932033,0,1,3,682537405473,263,4,1,3971184426996,0,2])) ++ (([259,-1048113979852,7,910049873964,271,5,1,4248765042504,0,2,263,-1387903077540,15,1137562342455,279,5,1,19098426902,0,2,263,19760430000470,23,1137562342455,287,6,1,296679042410,0,3,279,-1665483693048,271,23712516000564,31,1365074810946,303,6,1,7669274624995,0,2,271,-20523057494946,47,1365074810946,319,7] ++ [1,3717188624901,0,3,303,27664602000658,287,-23943567077437,63,1592587279437,335,6,1,4013817005444,0,2,271,1409688222360,79,1365074810946,351,7,1,61731005350,0,3,335,27664602000658,287,1644636259420,95,1592587279437,367,7,1,7434326587935,0,3,335,-23943567077437,303,1644636259420,111,1592587279437,383,8,1,3482240587841]) ++ ([0,4,367,31616688000752,351,-27364076659928,319,1879584296480,127,1820099747928,431,7,1,4187034037154,0,2,303,24375684114887,175,1592587279437,447,8,1,234948037060,0,3,431,31616688000752,319,27857924702728,191,1820099747928,495,8,1,3952086000094,0,3,431,1879584296480,367,27857924702728,239,1820099747928,511,9,1,0] ++ [0,4,495,35568774000846,447,2114532333540,383,31340165290569,255,2047612216419])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511],34,511,-26453982545511,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3216708393977,0,17937878374146,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨1,3210940506921,0,17932110487090,[(0, 5767887056)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,3210940506921,0,18663606267749,[(0, 5767887056)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨3,3936668400524,0,20115062054955,[(2, -1451455787206),(1, -1451455787206)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3205172619865,0,17920574712978,[(1, 11535774112)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4198696895487,0,20901147539844,[(5, -2980572826866),(3, -786085484889)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4476277510995,0,26738794132908,[(7, -1110322462032)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,246610895393,0,5092803539468,[(7, 15808344000376)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,524191510901,0,6978364132438,[(23, -1387903077540),(15, 19760430000470)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,7896787093486,0,52015396628350,[(15, -17102547912455)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3944701093392,0,28302880627786,[(47, 23712516000564),(31, -20523057494946)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4241329473935,0,29281191910642,[(15, 1174740185300)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,289243473841,0,5568675910078,[(79, 23712516000564),(31, 1409688222360)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,7661839056426,0,57570138919805,[(79, -20523057494946),(47, 1409688222360)],[111,127,239,255,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3709753056332,0,29905536919147,[(111, 27664602000658),(95, -23943567077437),(63, 1644636259420)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,4414546505645,0,31591798513557,[(47, 20893443527046)],[175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,462460505551,0,3927196512899,[(175, 27664602000658),(63, 24375684114887)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,4179598468585,0,33664300217171,[(175, 1644636259420),(111, 24375684114887)],[239,255,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,227512468491,0,2047612216419,[(239, 31616688000752),(191, 1879584296480),(127, 27857924702728)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3709155932033,0,22667557217631,[(3, 682537405473)],[259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,3971184426996,0,23715671197483,[(259, -1048113979852),(7, 910049873964)],[263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4248765042504,0,29333240890625,[(263, -1387903077540),(15, 1137562342455)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,19098426902,0,3955241197013,[(263, 19760430000470),(23, 1137562342455)],[279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,296679042410,0,5620724890061,[(279, -1665483693048),(271, 23712516000564),(31, 1365074810946)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,7669274624995,0,57637059036926,[(271, -20523057494946),(47, 1365074810946)],[303,319,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3717188624901,0,29972457036268,[(303, 27664602000658),(287, -23943567077437),(63, 1592587279437)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,4013817005444,0,31640690631299,[(271, 1409688222360),(79, 1365074810946)],[335,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,61731005350,0,3976088630641,[(335, 27664602000658),(287, 1644636259420),(95, 1592587279437)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,7434326587935,0,62956853291321,[(335, -23943567077437),(303, 1644636259420),(111, 1592587279437)],[367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3482240587841,0,31340165290569,[(367, 31616688000752),(351, -27364076659928),(319, 1879584296480),(127, 1820099747928)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨30,4187034037154,0,33731220334292,[(303, 24375684114887),(175, 1592587279437)],[431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,234948037060,0,2114532333540,[(431, 31616688000752),(319, 27857924702728),(191, 1820099747928)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨32,3952086000094,0,35568774000846,[(431, 1879584296480),(367, 27857924702728),(239, 1820099747928)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(495, 35568774000846),(447, 2114532333540),(383, 31340165290569),(255, 2047612216419)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(33, 300, 1682664820160805),(32, 51, -1094100521818287),(31, 68, 35318754038792),(30, 14, -341589034544301),(29, 136, -3620135825877260),(28, 28, -1362306433269359),(27, 42, -233771101374254),(26, 11, -305458447500024),(25, 42, -1213433743413922),(24, 11, -535752277531737),(23, 22, -201772844276192),(22, 8, -77738002531963),(21, 8, -234235667309237),(20, 5, -140589107990497),(19, 2, -54434266080376),(18, 45, 49381711837455),(17, 9, -212922023563083),(16, 12, -44166134503225),(15, 3, -78747044114632),(14, 24, -669225526526237),(13, 6, -285362992916033),(12, 9, -81365714827449),(11, 3, -86595510402505),(10, 9, -267794053424550),(9, 3, -141427374695770),(8, 6, -74365881760796),(7, 3, -39363731571181),(6, 3, -90119730958405),(5, 3, -86788763572309),(4, 1, -26436678884343),(3, 2, -55799340891322),(2, 1, -26448214658455),(1, 1, -26448214658455),(0, 1, -26453982545511)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,95,[]⟩]
def batchB001 : List Choice := [⟨2,82,[]⟩]
def batchB002 : List Choice := [⟨3,81,[]⟩]
def batchB003 : List Choice := [⟨5,85,[]⟩]
def batchB004 : List Choice := [⟨7,81,[]⟩]
def batchB005 : List Choice := [⟨15,22,[]⟩]
def batchB006 : List Choice := [⟨23,85,[]⟩]
def batchB007 : List Choice := [⟨31,21,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨259,15,[]⟩,⟨263,14,[]⟩,⟨271,4,[]⟩,⟨279,13,[]⟩,⟨287,4,[]⟩,⟨303,0,[]⟩]
def batchB024 : List Choice := [⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB005) (HAppend.hAppend batchB006 (HAppend.hAppend batchB007 batchB024))))⟩
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB006 (Sparse.both passB007 passB024))))
end NOTTKernel.R07742

namespace NOTTKernel.R07742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07742
