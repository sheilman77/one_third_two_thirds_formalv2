import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048693157030,[],[[168359451510500000,4,6,7],[41582027424480000,7,7,8],[41582027424480000000,25,8,100,943],[54103507810000000,1,0],[54103507810000000,1,1],[54103507810000000,1,2],[54103507810000000,1,3],[54103507810000000,1,4],[54103507810000000,1,5],[54103507810000000,1,6],[54103507810000000,1,7],[54103507810000000,1,8]]⟩
def wire : List Int := (([9,1,-35749177936964,29,0,0,0,4206895899475,0,0,1,1,1,4201485548694,0,1,0,5410350781,2,1,1,5235006840330,0,1,0,-1028110940855,3,2,1,5229596489549,0,2,2,10820701562,1,-2056221881710,5,2,1,4196075197913,0,1,1,10820701562,7,3,1,5224186138768] ++ ([0,2,5,-3084332822565,3,16231052343,15,4,1,5218775787987,0,1,7,21641403124,23,4,1,5218775787987,0,1,7,21641403124,31,5,1,5335931117906,0,2,23,-585776649595,15,-585776649595,47,5,1,5335931117906,0,1,15,-585776649595,63,6,1,5453086447825,0,2,47,-702931979514] ++ [31,-702931979514,95,6,1,3524360571321,0,1,31,10869423279510,127,7,1,3641515901240,0,2,95,-820087309433,63,12680993826095,175,6,1,1699825567447,0,1,47,21816633302754,191,7,1,1816980897366,0,2,175,-820087309433,63,25452738853213,255,8,1,5410350781,0,2,191,14492564372680,127,29088844403672])) ++ ([258,2,1,5229596489549,0,1,2,10820701562,259,3,1,5224186138768,0,2,258,16231052343,3,16231052343,263,4,1,5218775787987,0,2,259,21641403124,7,21641403124,271,5,1,5213365437206,0,2,263,27051753905,15,27051753905,279,5,1,5213365437206,0,2,263,27051753905,23,27051753905] ++ ([287,6,1,5330520767125,0,3,279,-702931979514,271,-702931979514,31,32462104686,303,6,1,5330520767125,0,2,271,-702931979514,47,32462104686,319,7,1,5447676097044,0,3,303,-820087309433,287,-820087309433,63,37872455467,351,7,1,3518950220540,0,2,287,12680993826095,95,37872455467,383,8,1,3636105550459] ++ [0,3,351,-937242639352,319,14492564372680,127,43282806248,431,7,1,1694415216666,0,2,303,25452738853213,175,37872455467,447,8,1,1811570546585,0,3,431,-937242639352,319,29088844403672,191,43282806248,511,9,1,0,0,3,447,16304134919265,383,32724949954131,255,48693157029])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,258,259,263,271,279,287,303,319,351,383,431,447,511],29,511,-35749177936964,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4206895899475,0,31905566506337,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,258,259,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4201485548694,0,31900156155556,[(0, 5410350781)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩] [⟨2,5235006840330,0,35000720030464,[(0, -1028110940855)],[2,3,7,15,23,31,47,63,95,127,175,191,255,258,259,263,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,5229596489549,0,34989899328902,[(2, 10820701562),(1, -2056221881710)],[3,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4196075197913,0,31889335453994,[(1, 10820701562)],[5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5224186138768,0,34973668276559,[(5, -3084332822565),(3, 16231052343)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5218775787987,0,34952026873435,[(7, 21641403124)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5218775787987,0,38601096881183,[(7, 21641403124)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5335931117906,0,39186873530778,[(23, -585776649595),(15, -585776649595)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5335931117906,0,35537803523030,[(15, -585776649595)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5453086447825,0,39993996382922,[(47, -702931979514),(31, -702931979514)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3524360571321,0,28317450251268,[(31, 10869423279510)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,3641515901240,0,29137537560701,[(95, -820087309433),(63, 12680993826095)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,1699825567447,0,13721170220276,[(47, 21816633302754)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1816980897366,0,14541257529709,[(175, -820087309433),(63, 25452738853213)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨15,5410350781,0,48693157029,[(191, 14492564372680),(127, 29088844403672)],[255,511]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨16,5229596489549,0,40181623362984,[(2, 10820701562)],[258,259,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨17,5224186138768,0,40165392310641,[(258, 16231052343),(3, 16231052343)],[259,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5218775787987,0,40143750907517,[(259, 21641403124),(7, 21641403124)],[263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5213365437206,0,40116699153612,[(263, 27051753905),(15, 27051753905)],[271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5213365437206,0,43765769161360,[(263, 27051753905),(23, 27051753905)],[279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5330520767125,0,44468701140874,[(279, -702931979514),(271, -702931979514),(31, 32462104686)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5330520767125,0,40819631133126,[(271, -702931979514),(47, 32462104686)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5447676097044,0,45392979322937,[(303, -820087309433),(287, -820087309433),(63, 37872455467)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,3518950220540,0,31787707314779,[(287, 12680993826095),(95, 37872455467)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3636105550459,0,32724949954131,[(351, -937242639352),(319, 14492564372680),(127, 43282806248)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,1694415216666,0,15366892279913,[(303, 25452738853213),(175, 37872455467)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1811570546585,0,16304134919265,[(431, -937242639352),(319, 29088844403672),(191, 43282806248)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 16304134919265),(383, 32724949954131),(255, 48693157029)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,258,259,263,271,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(28, 189, 992726640659685),(27, 72, -838950000062298),(26, 15, -202868524703892),(25, 90, -2317468066512288),(24, 30, -777942190198080),(23, 45, -1757103403507344),(22, 12, -458821227231048),(21, 24, -917642454462096),(20, 9, -337548544743417),(19, 9, -337548544743417),(18, 6, -224505659491284),(17, 3, -111284232663378),(16, 1, -36766468176257),(15, 27, 28686781935618),(14, 12, -174436824100998),(13, 3, -49593781077801),(12, 15, -407119832490624),(11, 6, -164870822295066),(10, 9, -351457430773815),(9, 3, -115043680986063),(8, 6, -230087361972126),(7, 3, -113286351037278),(6, 3, -113286351037278),(5, 3, -113351275246650),(4, 1, -35732946884621),(3, 2, -74566457644150),(2, 1, -36777288877819),(1, 1, -35743767586183),(0, 1, -35749177936964)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07788

namespace NOTTKernel.R07788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07788

namespace NOTTKernel.R07788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07788

namespace NOTTKernel.R07788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07788

namespace NOTTKernel.R07788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07788

namespace NOTTKernel.R07788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07788

namespace NOTTKernel.R07788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07788
