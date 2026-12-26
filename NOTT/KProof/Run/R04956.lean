import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,13,141],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090597775131,[],[[50000000000000000,7,6,7],[27600063299570000000,1,8],[2250060089502000000000,5,7,8],[100664194590000000,1,0],[100664194590000000,1,1],[100664194590000000,1,2],[100664194590000000,1,3],[100664194590000000,1,4],[100664194590000000,1,5],[100664194590000000,1,6],[100664194590000000,1,7]]⟩
def wire : List Int := (([9,2,-27399829332684,34,0,0,0,2840537685629,0,0,1,1,0,2830471266170,0,1,0,10066419459,2,1,1,2830471266170,0,1,0,10066419459,3,2,1,2820404846711,0,2,2,20132838918,1,20132838918,5,2,1,2820404846711,0,1,1,20132838918,7,3,1,2810338427252] ++ ([0,2,5,30199258377,3,30199258377,9,2,1,2820404846711,0,1,1,20132838918,11,3,1,2810338427252,0,2,9,30199258377,3,30199258377,13,3,1,6303148516754,0,2,9,-10448231010129,5,-10448231010129,15,4,1,6293082097295,0,3,13,40265677836,11,-13930974680172,7,-13930974680172,23,4] ++ [1,2800272007793,0,1,7,40265677836,31,5,1,6283015677836,0,2,23,-17413718350215,15,50332097295,35,3,1,2810338427252,0,1,3,30199258377,39,4,1,2800272007793,0,2,35,40265677836,7,40265677836,43,4,1,2800272007793,0,2,35,40265677836,11,40265677836,47,5,1,6283015677836])) ++ (([0,3,43,-17413718350215,39,-17413718350215,15,50332097295,55,5,1,2790205588334,0,2,39,50332097295,23,50332097295,63,6,1,6272949258377,0,3,55,-20896462020258,47,60398516754,31,60398516754,95,6,1,30199258377,0,1,31,37516898516754,127,7,1,20132838918,0,2,95,70464936213,63,43769714936213] ++ [141,4,1,6792961918291,0,1,13,-1959253606148,143,5,1,6782895498832,0,2,141,50332097295,15,-2449067007685,159,6,1,6772829079373,0,2,143,60398516754,31,-2938880409222,175,6,1,6772829079373,0,2,143,60398516754,47,-2938880409222,191,7,1,6762762659914,0,3,175,70464936213,159,70464936213]) ++ ([63,-3428693810759,223,7,1,520012659914,0,2,159,43769714936213,95,-3428693810759,255,8,1,509946240455,0,3,223,80531355672,191,50022531355672,127,-3918507212296,397,5,1,6283015677836,0,1,141,2549731202275,399,6,1,6272949258377,0,2,397,60398516754,143,3059677442730,415,7,1,6262882838918,0,2] ++ [399,70464936213,159,3569623683185,431,7,1,6262882838918,0,2,399,70464936213,175,3569623683185,447,8,1,6252816419459,0,3,431,80531355672,415,80531355672,191,4079569923640,479,8,1,10066419459,0,2,415,50022531355672,223,4079569923640,511,9,1,0,0,3,479,90597775131,447,56275347775131,255,4589516164095])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511],34,511,-27399829332684,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2840537685629,0,20945318249141,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩] [⟨1,2830471266170,0,20935251829682,[(0, 10066419459)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,2830471266170,0,20935251829682,[(0, 10066419459)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨3,2820404846711,0,20915118990764,[(2, 20132838918),(1, 20132838918)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2820404846711,0,20915118990764,[(1, 20132838918)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2810338427252,0,20884919732387,[(5, 30199258377),(3, 30199258377)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2820404846711,0,24407929080266,[(1, 20132838918)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2810338427252,0,24377729821889,[(9, 30199258377),(3, 30199258377)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6303148516754,0,38348970179897,[(9, -10448231010129),(5, -10448231010129)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6293082097295,0,38308704502061,[(13, 40265677836),(11, -13930974680172),(7, -13930974680172)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2800272007793,0,20844654054551,[(7, 40265677836)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6283015677836,0,38258372404766,[(23, -17413718350215),(15, 50332097295)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2810338427252,0,23634859642885,[(3, 30199258377)],[35,39,43,47,55,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2800272007793,0,23594593965049,[(35, 40265677836),(7, 40265677836)],[39,47,55,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2800272007793,0,27087404054551,[(35, 40265677836),(11, 40265677836)],[43,47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6283015677836,0,44501122404766,[(43, -17413718350215),(39, -17413718350215),(15, 50332097295)],[47,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2790205588334,0,23544261867754,[(39, 50332097295),(23, 50332097295)],[55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6272949258377,0,44440723888012,[(55, -20896462020258),(47, 60398516754),(31, 60398516754)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,30199258377,0,741473888012,[(31, 37516898516754)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,20132838918,0,671008951799,[(95, 70464936213),(63, 43769714936213)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨20,6792961918291,0,48050613249033,[(13, -1959253606148)],[141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6782895498832,0,48000281151738,[(141, 50332097295),(15, -2449067007685)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6772829079373,0,47939882634984,[(143, 60398516754),(31, -2938880409222)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,6772829079373,0,54682512455980,[(143, 60398516754),(47, -2938880409222)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6762762659914,0,54612047519767,[(175, 70464936213),(159, 70464936213),(63, -3428693810759)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,520012659914,0,4170167698771,[(159, 43769714936213),(95, -3428693810759)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,509946240455,0,4589516164095,[(223, 80531355672),(191, 50022531355672),(127, -3918507212296)],[255,511]⟩]) (HAppend.hAppend (List.replicate 141 (default : Site)) [⟨27,6283015677836,0,50243992583770,[(141, 2549731202275)],[397,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,6272949258377,0,50183594067016,[(397, 60398516754),(143, 3059677442730)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,6262882838918,0,50113129130803,[(399, 70464936213),(159, 3569623683185)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,6262882838918,0,56355879130803,[(399, 70464936213),(175, 3569623683185)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,6252816419459,0,56275347775131,[(431, 80531355672),(415, 80531355672),(191, 4079569923640)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,10066419459,0,90597775131,[(415, 50022531355672),(223, 4079569923640)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 90597775131),(447, 56275347775131),(255, 4589516164095)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(33, 390, 3799023660901414),(32, 65, 406635092575154),(31, 159, -6442803293720282),(30, 40, -1609589267320812),(29, 33, -1301014285820390),(28, 12, -465960920553680),(27, 2, -74454766976618),(26, 166, 119663027177428),(25, 32, -73640393898112),(24, 86, -3888921542976176),(23, 28, -1244423389130868),(22, 21, -910861041848151),(21, 10, -422223725037870),(20, 2, -79554229381168),(19, 48, -34201389727372),(18, 11, -44227733792085),(17, 37, -1610228222873511),(16, 8, -217990664326392),(15, 18, -769903801894542),(14, 5, -136495825690470),(13, 5, -136495825690470),(12, 2, -54678861631860),(11, 11, -456913617476379),(10, 3, -81897495414282),(9, 8, -323177623789812),(8, 2, -75635722168872),(7, 3, -82018292447790),(6, 1, -27369630074307),(5, 3, -82018292447790),(4, 1, -27369630074307),(3, 2, -54739260148614),(2, 1, -27389762913225),(1, 1, -27389762913225),(0, 1, -27399829332684)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,7,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,9,[1,2]⟩,⟨127,1,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨397,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04956

namespace NOTTKernel.R04956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04956

namespace NOTTKernel.R04956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04956

namespace NOTTKernel.R04956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04956

namespace NOTTKernel.R04956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04956

namespace NOTTKernel.R04956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04956

namespace NOTTKernel.R04956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,13,141],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04956
