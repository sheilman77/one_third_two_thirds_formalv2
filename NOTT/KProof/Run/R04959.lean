import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,13,175],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087932100510,[],[[50000000000000000,7,6,7],[27033252298960000000,1,8],[2306445003494000000000,5,7,8],[97702333900000000,1,0],[97702333900000000,1,1],[97702333900000000,1,2],[97702333900000000,1,3],[97702333900000000,1,4],[97702333900000000,1,5],[97702333900000000,1,6],[97702333900000000,1,7]]⟩
def wire : List Int := (([9,2,-26798727933134,30,0,0,0,2781487097016,0,0,1,1,0,2771716863626,0,1,0,9770233390,2,1,1,2771716863626,0,1,0,9770233390,3,2,1,2761946630236,0,2,2,19540466780,1,19540466780,5,2,1,2761946630236,0,1,1,19540466780,7,3,1,2752176396846] ++ ([0,2,5,29310700170,3,29310700170,9,2,1,2761946630236,0,1,1,19540466780,11,3,1,2752176396846,0,2,9,29310700170,3,29310700170,13,3,1,6301371400340,0,2,9,-10618274310312,5,-10618274310312,15,4,1,6291601166950,0,3,13,39080933560,11,-14157699080416,7,-14157699080416,23,4] ++ [1,2742406163456,0,1,7,39080933560,31,5,1,6281830933560,0,2,23,-17697123850520,15,48851166950,35,3,1,2752176396846,0,1,3,29310700170,39,4,1,2742406163456,0,2,35,39080933560,7,39080933560,43,4,1,2742406163456,0,2,35,39080933560,11,39080933560,47,5,1,6281830933560])) ++ (([0,3,43,-17697123850520,39,-17697123850520,15,48851166950,55,5,1,2732635930066,0,2,39,48851166950,23,48851166950,63,6,1,6272060700170,0,3,55,-21236548620624,47,58621400340,31,58621400340,95,6,1,29310700170,0,1,31,37515121400340,127,7,1,19540466780,0,2,95,68391633730,63,43767641633730] ++ [141,4,1,6678711159962,0,1,13,-1509359038488,143,5,1,6668940926572,0,2,141,48851166950,15,-1886698798110,159,6,1,6659170693182,0,2,143,58621400340,31,-2264038557732,175,6,1,6659170693182,0,2,143,58621400340,47,-2264038557732,191,7,1,6649400459792,0,3,175,68391633730,159,68391633730]) ++ ([63,-2641378317354,223,7,1,406650459792,0,2,159,43767641633730,95,-2641378317354,255,8,1,396880226402,0,3,223,78161867120,191,50020161867120,127,-3018718076976,431,7,1,6262290466780,0,1,175,2778161584814,447,8,1,6252520233390,0,2,431,78161867120,191,3175041811216,511,9,1,0,0,2] ++ [447,56272682100510,255,3571922037618])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511],30,511,-26798727933134,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2781487097016,0,20537295478092,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,2771716863626,0,20527525244702,[(0, 9770233390)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] [⟨2,2771716863626,0,20527525244702,[(0, 9770233390)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2761946630236,0,20507984777922,[(2, 19540466780),(1, 19540466780)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2761946630236,0,20507984777922,[(1, 19540466780)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2752176396846,0,20478674077752,[(5, 29310700170),(3, 29310700170)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2761946630236,0,24057179781416,[(1, 19540466780)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2752176396846,0,24027869081246,[(9, 29310700170),(3, 29310700170)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6301371400340,0,38224649095222,[(9, -10618274310312),(5, -10618274310312)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6291601166950,0,38185568161662,[(13, 39080933560),(11, -14157699080416),(7, -14157699080416)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2742406163456,0,20439593144192,[(7, 39080933560)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6281830933560,0,38136716994712,[(23, -17697123850520),(15, 48851166950)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2752176396846,0,23172229074258,[(3, 29310700170)],[35,39,43,47,55,63,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2742406163456,0,23133148140698,[(35, 39080933560),(7, 39080933560)],[39,47,55,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2742406163456,0,26682343144192,[(35, 39080933560),(11, 39080933560)],[43,47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6281830933560,0,44379466994712,[(43, -17697123850520),(39, -17697123850520),(15, 48851166950)],[47,63,127,175,191,255,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2732635930066,0,23084296973748,[(39, 48851166950),(23, 48851166950)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6272060700170,0,44320845594372,[(55, -21236548620624),(47, 58621400340),(31, 58621400340)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,29310700170,0,621595594372,[(31, 37515121400340)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,19540466780,0,553203960642,[(95, 68391633730),(63, 43767641633730)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨20,6678711159962,0,47525198105758,[(13, -1509359038488)],[141,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6668940926572,0,47476346938808,[(141, 48851166950),(15, -1886698798110)],[143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6659170693182,0,47417725538468,[(143, 58621400340),(31, -2264038557732)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6659170693182,0,53660475538468,[(143, 58621400340),(47, -2264038557732)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6649400459792,0,53592083904738,[(175, 68391633730),(159, 68391633730),(63, -2641378317354)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,406650459792,0,3650083904738,[(159, 43767641633730),(95, -2641378317354)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,396880226402,0,3571922037618,[(223, 78161867120),(191, 50020161867120),(127, -3018718076976)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨27,6262290466780,0,56350843967630,[(175, 2778161584814)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,6252520233390,0,56272682100510,[(431, 78161867120),(191, 3175041811216)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 56272682100510),(255, 3571922037618)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(29, 280, 2647107901127748),(28, 114, -4662831829633412),(27, 28, -1138926739834816),(26, 166, 301914913058432),(25, 32, -40235993848384),(24, 86, -3799147217842532),(23, 28, -1216715264209608),(22, 21, -890079948157206),(21, 10, -412874044113200),(20, 2, -77794101163528),(19, 48, -18038507875964),(18, 11, -40221358508614),(17, 37, -1597972197786390),(16, 8, -213217395458272),(15, 18, -763674740060632),(14, 5, -133505127996170),(13, 5, -133505127996170),(12, 2, -53480213065588),(11, 11, -452887693912354),(10, 3, -80103076797702),(9, 8, -320084054898692),(8, 2, -74775383086552),(7, 3, -80220319598382),(6, 1, -26769417232964),(5, 3, -80220319598382),(4, 1, -26769417232964),(3, 2, -53538834465928),(2, 1, -26788957699744),(1, 1, -26788957699744),(0, 1, -26798727933134)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04959

namespace NOTTKernel.R04959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04959

namespace NOTTKernel.R04959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04959

namespace NOTTKernel.R04959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04959

namespace NOTTKernel.R04959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04959

namespace NOTTKernel.R04959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04959

namespace NOTTKernel.R04959
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,13,175],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04959
