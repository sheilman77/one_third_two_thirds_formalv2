import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023259578022,[],[[141509868442000000,4,5,6],[29574796312850000,7,6,7],[286432097652600000,4,7,8],[13815503538845000000,32,8,200,1849,9245,3],[25843975580000000,1,0],[25843975580000000,1,1],[25843975580000000,1,2],[25843975580000000,1,3],[25843975580000000,1,4],[25843975580000000,1,5],[25843975580000000,1,6],[25843975580000000,1,7],[25843975580000000,1,8]]⟩
def wire : List Int := (([9,7,-22427203317067,26,0,0,0,2786360285788,0,0,1,1,0,2783775888230,0,1,0,2584397558,2,1,0,2783775888230,0,1,0,2584397558,3,2,1,2781191490672,0,2,2,5168795116,1,5168795116,5,2,1,2781191490672,0,1,1,5168795116,7,3,1,2778607093114] ++ ([0,2,5,7753192674,3,7753192674,15,4,1,3822646009229,0,1,7,-4176155664460,31,5,1,4131603362989,0,1,15,-1544786768800,47,5,1,2301943743026,0,1,15,7603511331015,63,6,1,2610901096786,0,2,47,-1853744122560,31,9124213597218,95,6,1,1748537271985,0,1,31,14298396546024] ++ [127,7,1,227835005782,0,2,95,10644915863421,63,16681462637028,143,5,1,3704697699339,0,1,15,589741549450,159,6,1,4013655053099,0,2,143,-1853744122560,31,707689859340,175,6,1,2183995433136,0,2,143,9124213597218,47,707689859340,191,7,1,2492952786896,0,3,175,-2162701476320,159,10644915863421])) ++ ([63,825638169230,223,7,1,1630588962095,0,2,159,16681462637028,95,825638169230,255,8,1,109886695892,0,3,223,12165618129624,191,19064528728032,127,943586479120,287,6,1,4021716667097,0,1,31,659320175352,319,7,1,2501014400894,0,2,287,10644915863421,63,769206871244,351,7,1,1638650576093,0,2] ++ ([287,16681462637028,95,769206871244,383,8,1,117948309890,0,3,351,12165618129624,319,19064528728032,127,879093567136,415,7,1,3903768357207,0,2,287,825638169230,159,769206871244,447,8,1,2383066091004,0,3,415,12165618129624,319,943586479120,191,879093567136,479,8,1,1520702266203,0,3,415,19064528728032,351,943586479120] ++ [223,879093567136,511,9,1,0,0,4,479,13686320395827,447,21447594819036,383,1061534789010,255,988980263028])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,287,319,351,383,415,447,479,511],26,511,-22427203317067,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2786360285788,0,20203147308519,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2783775888230,0,20200562910961,[(0, 2584397558)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨2,2783775888230,0,20200562910961,[(0, 2584397558)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2781191490672,0,20195394115845,[(2, 5168795116),(1, 5168795116)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2781191490672,0,20195394115845,[(1, 5168795116)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2778607093114,0,20187640923171,[(5, 7753192674),(3, 7753192674)],[7,15,31,47,63,95,127,143,159,175,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3822646009229,0,24363796587631,[(7, -4176155664460)],[15,31,47,63,95,127,143,159,175,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4131603362989,0,26875879151593,[(15, -1544786768800)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,2301943743026,0,16760285256616,[(15, 7603511331015)],[47,63,127,175,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,2610901096786,0,18614029379176,[(47, -1853744122560),(31, 9124213597218)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1748537271985,0,12577482605569,[(31, 14298396546024)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,227835005782,0,1932566742148,[(95, 10644915863421),(63, 16681462637028)],[127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,3704697699339,0,27015021111958,[(15, 589741549450)],[143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4013655053099,0,29836061029680,[(143, -1853744122560),(31, 707689859340)],[159,191,223,255,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,2183995433136,0,17890807514740,[(143, 9124213597218),(47, 707689859340)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,2492952786896,0,20053508991060,[(175, -2162701476320),(159, 10644915863421),(63, 825638169230)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1630588962095,0,13154598392652,[(159, 16681462637028),(95, 825638169230)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,109886695892,0,988980263028,[(223, 12165618129624),(191, 19064528728032),(127, 943586479120)],[255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,4021716667097,0,29908615555662,[(31, 659320175352)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,2501014400894,0,20126063517042,[(287, 10644915863421),(63, 769206871244)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,1638650576093,0,13227152918634,[(287, 16681462637028),(95, 769206871244)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,117948309890,0,1061534789010,[(351, 12165618129624),(319, 19064528728032),(127, 879093567136)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3903768357207,0,32750849123859,[(287, 825638169230),(159, 769206871244)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2383066091004,0,21447594819036,[(415, 12165618129624),(319, 943586479120),(191, 879093567136)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,1520702266203,0,13686320395827,[(415, 19064528728032),(351, 943586479120),(223, 879093567136)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 13686320395827),(447, 21447594819036),(383, 1061534789010),(255, 988980263028)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(25, 120, 300458410708320),(24, 24, -232342225980000),(23, 36, -607735671108234),(22, 9, -241158215858511),(21, 24, -13512608795172),(20, 6, -71570677500930),(19, 9, -165409502217609),(18, 3, -82419957568881),(17, 36, -7616310798666),(16, 9, -104767452151791),(15, 18, -334974478719258),(14, 6, -105451646566005),(13, 6, -165830414024784),(12, 3, -77994333140187),(11, 9, -29018738510889),(10, 3, -41502728456865),(9, 6, -119539533466455),(8, 3, -56953023795492),(7, 3, -84397918094937),(6, 3, -79763557788537),(5, 3, -67235090795157),(4, 1, -22419450124393),(3, 2, -44838900248786),(2, 1, -22424618919509),(1, 1, -22424618919509),(0, 1, -22427203317067)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,4,[1]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10610

namespace NOTTKernel.R10610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10610

namespace NOTTKernel.R10610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10610

namespace NOTTKernel.R10610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10610

namespace NOTTKernel.R10610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10610

namespace NOTTKernel.R10610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10610

namespace NOTTKernel.R10610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10610
