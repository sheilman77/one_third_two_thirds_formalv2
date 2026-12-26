import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,31,31,479],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026928151171,[],[[70033274983700000,4,5,6],[34756151480540000,7,6,7],[29120260510550000,7,7,8],[16568959848370000000,1,9],[1257822881335000000000,5,8,9],[26928151170000000,1,0],[26928151170000000,1,1],[26928151170000000,1,2],[26928151170000000,1,3],[26928151170000000,1,4],[26928151170000000,1,5],[26928151170000000,1,6],[26928151170000000,1,7],[26928151170000000,1,8]]⟩
def wire : List Int := ((([10,2,-16576073063178,35,0,0,0,1681131320886,0,0,1,1,0,1678438505769,0,1,0,2692815117,2,1,1,1729422729958,0,1,0,-48291409072,3,2,1,1726729914841,0,2,2,5385630234,1,-96582818144,5,2,1,1675745690652,0,1,1,5385630234,7,3,1,1724037099724] ++ [0,2,5,-144874227216,3,8078445351,9,2,1,1675745690652,0,1,1,5385630234,11,3,1,1724037099724,0,2,9,-144874227216,3,8078445351,13,3,1,1673052875535,0,2,9,8078445351,5,8078445351,15,4,1,1721344284607,0,3,13,-193165636288,11,10771260468,7,10771260468,23,4]) ++ ([1,1721344284607,0,1,7,10771260468,31,5,1,4615106795053,0,2,23,-14468812552230,15,-14468812552230,34,2,1,975412940816,0,1,2,1508019578284,35,3,1,972720125699,0,2,34,8078445351,3,2262029367426,39,4,1,970027310582,0,2,35,10771260468,7,3016039156568,43,4,1,970027310582] ++ [0,2,35,10771260468,11,3016039156568,47,5,1,967334495465,0,3,43,13464075585,39,13464075585,15,3770048945710,55,5,1,967334495465,0,2,39,13464075585,23,3770048945710,63,6,1,3861097005911,0,3,55,-17362575062676,47,-17362575062676,31,4524058734852,95,6,1,922283212483,0,1,31,22156941495420])) ++ (([127,7,1,168273423341,0,2,95,5278068523994,63,25849765077990,159,6,1,4452219001946,0,1,31,977326758642,191,7,1,3698209212804,0,2,159,5278068523994,63,1140214551749,223,7,1,759395419376,0,2,159,25849765077990,95,1140214551749,255,8,1,5385630234,0,3,223,6032078313136,191,29542588660560] ++ [127,1303102344856,287,6,1,5008794268321,0,1,31,-2362124839608,319,7,1,4254784479179,0,2,287,5278068523994,63,-2755812312876,351,7,1,1315970685751,0,2,287,25849765077990,95,-2755812312876,383,8,1,561960896609,0,3,351,6032078313136,319,29542588660560,127,-3149499786144,415,7,1,4845906475214,0,2]) ++ ([287,1140214551749,159,-2755812312876,447,8,1,4091896686072,0,3,415,6032078313136,319,1303102344856,191,-3149499786144,479,8,1,1153082892644,0,3,415,29542588660560,351,1303102344856,223,-3149499786144,511,9,1,399073103502,0,4,479,6786088102278,447,33235412243130,383,1465990137963,255,-3543187259412,991,9,1,754009789142,0,1] ++ [479,3591657931518,1023,10,1,0,0,2,991,7540097891420,511,3990731035020])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023],35,1023,-16576073063178,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1681131320886,0,11729878086394,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] [⟨1,1678438505769,0,12427518021113,[(0, 2692815117)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend [⟨2,1729422729958,0,11778169495466,[(0, -48291409072)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] [⟨3,1726729914841,0,12524100839257,[(2, 5385630234),(1, -96582818144)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1675745690652,0,13122465140715,[(1, 5385630234)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1724037099724,0,13267339367931,[(5, -144874227216),(3, 8078445351)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1675745690652,0,13122465140715,[(1, 5385630234)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1724037099724,0,13267339367931,[(9, -144874227216),(3, 8078445351)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1673052875535,0,13814719445200,[(9, 8078445351),(5, 8078445351)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1721344284607,0,14007885081488,[(13, -193165636288),(11, 10771260468),(7, 10771260468)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1721344284607,0,14007885081488,[(7, 10771260468)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4615106795053,0,29185656139878,[(23, -14468812552230),(15, -14468812552230)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,975412940816,0,10270149917182,[(2, 1508019578284)],[34,35,39,43,47,55,63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend [⟨13,972720125699,0,10262071471831,[(34, 8078445351),(3, 2262029367426)],[35,39,43,47,55,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,970027310582,0,10251300211363,[(35, 10771260468),(7, 3016039156568)],[39,47,55,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,970027310582,0,10251300211363,[(35, 10771260468),(11, 3016039156568)],[43,47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,967334495465,0,10237836135778,[(43, 13464075585),(39, 13464075585),(15, 3770048945710)],[47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,967334495465,0,10237836135778,[(39, 13464075585),(23, 3770048945710)],[55,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3861097005911,0,27600411198454,[(55, -17362575062676),(47, -17362575062676),(31, 4524058734852)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,922283212483,0,7028714644458,[(31, 22156941495420)],[95,127,223,255,351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,168273423341,0,1750646120464,[(95, 5278068523994),(63, 25849765077990)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,4452219001946,0,32329387166734,[(31, 977326758642)],[159,191,223,255,415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,3698209212804,0,29990132436168,[(159, 5278068523994),(63, 1140214551749)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,759395419376,0,6479622088744,[(159, 25849765077990),(95, 1140214551749)],[223,255,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5385630234,0,447543775608,[(223, 6032078313136),(191, 29542588660560),(127, 1303102344856)],[255,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,5008794268321,0,37338564564109,[(31, -2362124839608)],[287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,4254784479179,0,34999309833543,[(287, 5278068523994),(63, -2755812312876)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨27,1315970685751,0,11488799486119,[(287, 25849765077990),(95, -2755812312876)],[351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,561960896609,0,5456721172983,[(351, 6032078313136),(319, 29542588660560),(127, -3149499786144)],[383,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨29,4845906475214,0,40319407797858,[(287, 1140214551749),(159, -2755812312876)],[415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,4091896686072,0,37226143278150,[(415, 6032078313136),(319, 1303102344856),(191, -3149499786144)],[447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,1153082892644,0,10776819137298,[(415, 29542588660560),(351, 1303102344856),(223, -3149499786144)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,399073103502,0,3990731035020,[(479, 6786088102278),(447, 33235412243130),(383, 1465990137963),(255, -3543187259412)],[511,1023]⟩] (List.replicate 479 (default : Site))) (HAppend.hAppend [⟨33,754009789142,0,7540097891420,[(479, 3591657931518)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,0,0,0,[(991, 7540097891420),(511, 3990731035020)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991]⟩
def initial : Sparse.Cells := [(34, 504, 1576262930230494),(33, 66, -218634265220046),(32, 438, -450689458721940),(31, 66, -455683688700234),(30, 124, -3712819693365165),(29, 22, -718050598134087),(28, 124, -546467290216854),(27, 22, -213269780240878),(26, 51, -1612941795390066),(25, 11, -368506495171220),(24, 124, -47219276278479),(23, 22, -133679517149253),(22, 51, -1420366753224316),(21, 11, -331772527590470),(20, 51, -199008970070118),(19, 11, -98796765485912),(18, 40, -1192261561467740),(17, 9, -123340781023956),(16, 20, -272647627774020),(15, 6, -84778372233438),(14, 6, -84778372233438),(13, 3, -43873149621984),(12, 1, -15116344893966),(11, 11, -342523121935532),(10, 3, -49953340081158),(9, 8, -133412843779844),(8, 2, -33119832344952),(7, 3, -49985653862562),(6, 1, -16567994617827),(5, 3, -49985653862562),(4, 1, -16567994617827),(3, 2, -33288941908221),(2, 1, -16624364472250),(1, 1, -16573380248061),(0, 1, -16576073063178)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,41,[]⟩,⟨3,21,[]⟩,⟨5,12,[]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨34,23,[]⟩,⟨35,16,[]⟩,⟨39,7,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩]
def batchB015 : List Choice := [⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,10,[]⟩,⟨127,4,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB015))⟩
end NOTTKernel.R04148

namespace NOTTKernel.R04148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04148

namespace NOTTKernel.R04148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04148

namespace NOTTKernel.R04148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04148

namespace NOTTKernel.R04148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04148

namespace NOTTKernel.R04148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04148

namespace NOTTKernel.R04148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04148

namespace NOTTKernel.R04148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB015))
end NOTTKernel.R04148

namespace NOTTKernel.R04148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,31,31,479],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04148
