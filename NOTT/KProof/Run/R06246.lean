import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005818841783,[],[[329089472884200000,0,5,6],[144094208112300000,3,5,6,5],[24953760163550000,7,7,8],[277278717367900000,6,8],[6465379760000000,1,0],[6465379760000000,1,1],[6465379760000000,1,2],[6465379760000000,1,3],[6465379760000000,1,4],[6465379760000000,1,5],[6465379760000000,1,6],[6465379760000000,1,7],[6465379760000000,1,8]]⟩
def wire : List Int := ((([9,2,-28902350700578,35,0,0,0,2778606015461,0,0,1,1,0,2777959477485,0,1,0,646537976,2,1,1,3656054393503,0,1,0,-877448378042,3,2,1,3655407855527,0,2,2,1293075952,1,-1754896756084,5,2,1,2777312939509,0,1,1,1293075952,7,3,1,3788768931096] ++ [0,2,5,-3034367974761,3,-400083226707,9,2,1,2777312939509,0,1,1,1293075952,11,3,1,3654761317551,0,2,9,-2632345134126,3,1939613928,13,3,1,2776666401533,0,2,9,1939613928,5,1939613928,15,4,1,3788122393120,0,3,13,-4045823966348,11,-533444302276,7,2586151904,23,4]) ++ ([1,3788122393120,0,1,7,2586151904,31,5,1,3787475855144,0,2,23,3232689880,15,3232689880,39,4,1,2213172698453,0,1,7,6302384930572,47,5,1,2212526160477,0,2,39,3232689880,15,7877981163215,55,5,1,2212526160477,0,2,39,3232689880,23,7877981163215,63,6,1,2211879622501] ++ [0,3,55,3879227856,47,3879227856,31,9453577395858,95,6,1,5227771398291,0,1,31,-5350878530040,127,7,1,3652175165648,0,2,95,11029173628501,63,-10082068802029,223,7,1,2111523135095,0,1,95,21813737842372,255,8,1,535926902452,0,2,223,12604769861144,127,24929986105568,258,2,1,3120127491051])) ++ (([0,1,2,1071853804904,259,3,1,3119480953075,0,2,258,1939613928,3,1607780707356,263,4,1,3252842028644,0,2,259,-533444302276,7,2143707609808,267,4,1,3118834415099,0,2,259,2586151904,11,2143707609808,271,5,1,3252195490668,0,3,267,-666805377845,263,3232689880,15,2679634512260,279,5] ++ [1,3252195490668,0,2,263,3232689880,23,2679634512260,287,6,1,3251548952692,0,3,279,3879227856,271,3879227856,31,3215561414712,295,5,1,1677245796001,0,2,263,7877981163215,39,2679634512260,303,6,1,1676599258025,0,3,295,3879227856,271,9453577395858,47,3215561414712,311,6,1,1676599258025,0,3]) ++ ([295,3879227856,279,9453577395858,55,3215561414712,319,7,1,1675952720049,0,4,311,4525765832,303,4525765832,287,11029173628501,63,3751488317164,351,7,1,4691844495839,0,2,287,-6791174073187,95,3751488317164,383,8,1,3116248263196,0,3,351,12604769861144,319,-11522364345176,127,4287415219616,479,8,1,1575596232643,0,2] ++ [351,24929986105568,223,4287415219616,511,9,1,0,0,3,479,14180366093787,383,28046234368764,255,4823342122068])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,258,259,263,267,271,279,287,295,303,311,319,351,383,479,511],35,511,-28902350700578,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2778606015461,0,22481866099275,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,258,259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩] [⟨1,2777959477485,0,22481219561299,[(0, 646537976)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,3656054393503,0,24950605297047,[(0, -877448378042)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,258,259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩] [⟨3,3655407855527,0,25114211233401,[(2, 1293075952),(1, -1754896756084)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2777312939509,0,22479926485347,[(1, 1293075952)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,263,271,279,287,295,303,311,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3788768931096,0,25514294460108,[(5, -3034367974761),(3, -400083226707)],[7,15,23,31,39,47,55,63,95,127,223,255,263,271,279,287,295,303,311,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2777312939509,0,23509235464258,[(1, 1293075952)],[9,11,13,15,31,47,63,95,127,223,255,267,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3654761317551,0,27019675514402,[(9, -2632345134126),(3, 1939613928)],[11,15,31,47,63,95,127,223,255,267,271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2776666401533,0,23507295850330,[(9, 1939613928),(5, 1939613928)],[13,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3788122393120,0,27553119816678,[(13, -4045823966348),(11, -533444302276),(7, 2586151904)],[15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3788122393120,0,27553119816678,[(7, 2586151904)],[23,31,55,63,95,127,223,255,279,287,311,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3787475855144,0,29124836821465,[(23, 3232689880),(15, 3232689880)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2213172698453,0,19211909529536,[(7, 6302384930572)],[39,47,55,63,127,255,295,303,311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2212526160477,0,19675138653463,[(39, 3232689880),(15, 7877981163215)],[47,63,127,255,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2212526160477,0,19675138653463,[(39, 3232689880),(23, 7877981163215)],[55,63,127,255,311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2211879622501,0,19671259425607,[(55, 3879227856),(47, 3879227856),(31, 9453577395858)],[63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,5227771398291,0,39241849825584,[(31, -5350878530040)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,3652175165648,0,29753328227636,[(95, 11029173628501),(63, -10082068802029)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨18,2111523135095,0,17428111983212,[(95, 21813737842372)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,535926902452,0,4823342122068,[(223, 12604769861144),(127, 24929986105568)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,3120127491051,0,23878751492143,[(2, 1071853804904)],[258,259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩]) (HAppend.hAppend [⟨21,3119480953075,0,23876811878215,[(258, 1939613928),(3, 1607780707356)],[259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,3252842028644,0,24410256180491,[(259, -533444302276),(7, 2143707609808)],[263,271,279,287,295,303,311,319,351,383,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨23,3118834415099,0,25315167807433,[(259, 2586151904),(11, 2143707609808)],[267,271,287,303,319,351,383,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3252195490668,0,25981973185278,[(267, -666805377845),(263, 3232689880),(15, 2679634512260)],[271,287,303,319,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,3252195490668,0,25981973185278,[(263, 3232689880),(23, 2679634512260)],[279,287,311,319,351,383,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,3251548952692,0,27553043652089,[(279, 3879227856),(271, 3879227856),(31, 3215561414712)],[287,319,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,1677245796001,0,16532275017276,[(263, 7877981163215),(39, 2679634512260)],[295,303,311,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,1676599258025,0,16528395789420,[(295, 3879227856),(271, 9453577395858),(47, 3215561414712)],[303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨29,1676599258025,0,16528395789420,[(295, 3879227856),(279, 9453577395858),(55, 3215561414712)],[311,319,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,1675952720049,0,16523870023588,[(311, 4525765832),(303, 4525765832),(287, 11029173628501),(63, 3751488317164)],[319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,4691844495839,0,39110352199355,[(287, -6791174073187),(95, 3751488317164)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,3116248263196,0,28046234368764,[(351, 12604769861144),(319, -11522364345176),(127, 4287415219616)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨33,1575596232643,0,14180366093787,[(351, 24929986105568),(223, 4287415219616)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,0,0,0,[(479, 14180366093787),(383, 28046234368764),(255, 4823342122068)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,258,259,263,267,271,279,287,295,303,311,319,351,383,479]⟩
def initial : Sparse.Cells := [(34, 334, 176434480326948),(33, 62, -631543916247972),(32, 222, -6270015523859574),(31, 51, -1785484291411872),(30, 132, -2558740239064638),(29, 24, -491960800756773),(28, 40, -813462865412522),(27, 9, -193220920808406),(26, 40, -1150502100071260),(25, 9, -259368807984420),(24, 20, -580875029185000),(23, 6, -171450653795568),(22, 6, -174264813680013),(21, 3, -85925551166430),(20, 1, -28707945273716),(19, 50, -268619913349308),(18, 11, -164650483635844),(17, 39, -1214891356303200),(16, 11, -404601599901936),(15, 28, -649312739857963),(14, 6, -143781550065645),(13, 11, -263844551948812),(12, 3, -74262897644463),(11, 11, -345741936071496),(10, 3, -93162293980467),(9, 8, -252615201679709),(8, 2, -57796942945444),(7, 3, -91963983914274),(6, 1, -28900411086650),(5, 3, -93170052436179),(4, 1, -28900411086650),(3, 2, -60435106921354),(2, 1, -29779799078620),(1, 1, -28901704162602),(0, 1, -28902350700578)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,20,[]⟩,⟨3,18,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨9,12,[]⟩]
def batchB005 : List Choice := [⟨11,10,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨39,10,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨258,11,[]⟩,⟨259,10,[]⟩]
def batchB020 : List Choice := [⟨263,8,[]⟩,⟨267,5,[]⟩,⟨271,4,[]⟩,⟨279,4,[]⟩,⟨287,2,[]⟩,⟨295,4,[]⟩,⟨303,2,[]⟩,⟨311,2,[]⟩,⟨319,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB020))⟩
end NOTTKernel.R06246

namespace NOTTKernel.R06246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06246

namespace NOTTKernel.R06246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06246

namespace NOTTKernel.R06246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06246

namespace NOTTKernel.R06246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06246

namespace NOTTKernel.R06246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06246

namespace NOTTKernel.R06246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06246

namespace NOTTKernel.R06246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB020))
end NOTTKernel.R06246

namespace NOTTKernel.R06246
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06246
