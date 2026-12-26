import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019245673344,[],[[256333636615400000,4,1,2],[23099909015380000,7,4,5],[256333636615400000,4,5,6],[2563336366154000000,27,8688],[24057091680000000,1,0],[24057091680000000,1,1],[24057091680000000,1,2],[24057091680000000,1,3],[24057091680000000,1,4],[24057091680000000,1,5],[24057091680000000,1,6],[24057091680000000,1,7]]⟩
def wire : List Int := (([8,6,-19619709510520,22,0,0,0,2769192926951,-15380018196924,0,1,1,0,2953398105240,-15380018196924,1,0,-184205178289,2,1,1,16839964173,0,1,0,2752352962778,3,2,1,201045142462,0,2,2,-368410356578,1,5504705925556,5,2,1,5327717874770,-15380018196924,1,1,-4748639539060,7,3,1,3336124038026] ++ [0,2,5,5974781510232,3,-9405236686692,9,2,1,2950992396072,-15380018196924,1,1,4811418336,11,3,1,198639433294,0,2,9,8257058888334,3,7217127504,13,3,1,5511923053059,-15380018196924,2,9,-7682791970961,5,-552615534867,15,4,1,3520329216315,0,3,13,7966375346976,11,-13286759132084,7,-736820713156,23,4]) ++ ([1,449579188743,0,1,7,11546179397132,31,5,1,633784367032,0,2,23,-921025891445,15,14432724246415,39,4,1,2893761976786,0,1,7,1769448244960,47,5,1,3077967155075,0,2,39,-921025891445,15,2211810306200,55,5,1,7217127503,0,2,39,14432724246415,23,2211810306200,63,6,1,191422305792] ++ ([0,3,55,-1105231069734,47,17319269095698,31,2654172367440,77,4,1,7886242822589,-15380018196924,1,13,-9497279078120,79,5,1,5894648985845,0,2,77,9957969183720,15,-11871598847650,95,6,1,3008104136562,0,2,79,17319269095698,31,-14245918617180,111,6,1,5452286924605,0,2,79,2654172367440,47,-14245918617180,127,7] ++ [1,2565742075322,0,3,111,20205813944981,95,3096534428680,63,-16620238386710,255,8,1,0,0,1,127,20525936602576])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,255],22,255,-19619709510520,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2769192926951,-15380018196924,9537162768972,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩] [⟨1,2953398105240,-15380018196924,12657926088328,[(0, -184205178289)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,16839964173,0,6784809806194,[(0, 2752352962778)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,201045142462,0,7153220162772,[(2, -368410356578),(1, 5504705925556)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5327717874770,-15380018196924,22533238359696,[(1, -4748639539060)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3336124038026,0,16558456849464,[(5, 5974781510232),(3, -9405236686692)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2950992396072,-15380018196924,15962894585971,[(1, 4811418336)],[9,11,13,15,31,47,63,77,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,198639433294,0,7705835697637,[(9, 8257058888334),(3, 7217127504)],[11,15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5511923053059,-15380018196924,28958970176697,[(9, -7682791970961),(5, -552615534867)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3520329216315,0,20992594829721,[(13, 7966375346976),(11, -13286759132084),(7, -736820713156)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,449579188743,0,5012277452332,[(7, 11546179397132)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,633784367032,0,6559870583306,[(23, -921025891445),(15, 14432724246415)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2893761976786,0,17233191392547,[(7, 1769448244960)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,3077967155075,0,21224967311564,[(39, -921025891445),(15, 2211810306200)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,7217127503,0,2800467146132,[(39, 14432724246415),(23, 2211810306200)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,191422305792,0,3905698215866,[(55, -1105231069734),(47, 17319269095698),(31, 2654172367440)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,7886242822589,-15380018196924,50899709310674,[(13, -9497279078120)],[77,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,5894648985845,0,40941740126954,[(77, 9957969183720),(15, -11871598847650)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,3008104136562,0,23622471031256,[(79, 17319269095698),(31, -14245918617180)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5452286924605,0,40731750547557,[(79, 2654172367440),(47, -14245918617180)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2565742075322,0,20525936602576,[(111, 20205813944981),(95, 3096534428680),(63, -16620238386710)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 20525936602576)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩
def initial : Sparse.Cells := [(21, 70, 134151922414708),(20, 70, -1302663639765612),(19, 21, -706907051735671),(18, 21, -433158579474855),(17, 10, -337349336973406),(16, 2, -102341659554258),(15, 28, -186580649574087),(14, 6, -47965956933067),(13, 11, -239394333647685),(12, 3, -63614877023714),(11, 11, -112296828669449),(10, 3, -34284683567198),(9, 8, -190710861399236),(8, 2, -83347101398018),(7, 3, -43062585794704),(6, 1, -35179121467397),(5, 3, -68923221758594),(4, 1, -39932572424793),(3, 2, -31534975667573),(2, 1, -16867356547742),(1, 1, -35183932885733),(0, 1, -34999727707444)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,108,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩,⟨5,41,[]⟩]
def batchB003 : List Choice := [⟨7,26,[]⟩,⟨9,21,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,18,[]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R05750

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05750

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05750

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05750

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 16, 2711035431298276240714480610697288120568011428003409532403885288396899627437755832570993451301068591877544701918559086228975266950797900667034403432913636735777006909996093943024534766563859417703934986797563814767169591168457120091294049864726303688466556938943293281330605987152859071894990105470629945362698913124242358507529025709197032880202738138509280768533221876154866450643244098535015504930621626068628395545187108500193737031682105113569319773051745821264938934763700290901587298462999769786824671828048188233758540149725751569931157925816044801137019235098645)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 4, 85876653840811430430655528995346124765414003242243125339231631936109728963029262653241118546427058363909939692097984027402758145167381)] 2 129079),(Sparse.frame 126 [(18014398509481984, 7, 25730328248354588496742180316799311184814539802360293848362271113960213405948052756397696422819187879308853799213292090652998512948931098185113893440547132200273386162598882470972991428631262472357799092825924901702273734405777439625921458699378709)] 1 63),(Sparse.frame 127 [(18014398509481984, 16, 2711035431298276240714480610697288120568011428003409532403885288396899627437755832570993451301068591877544701918559086228975266950797900667034403432913636735777006909996093943024534766563859417703934986797563814767169591168457120091294049864726303688466556938943293281330605987152859071894990105470629945362698913124242358507529025709197032880202738138509280768533221876154866450643244098535015504930621626068628395545187108500193737031682105113569319773051745821264938934763700290901587298462999769786824671828048188233758540149725751569931157925816044801137019235098645)] 5 1108780364412959)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 108 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 12 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05750

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05750

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05750

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05750

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05750

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB010))
end NOTTKernel.R05750

namespace NOTTKernel.R05750
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05750
