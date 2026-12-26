import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003460161185,[],[[247816605513000000,0,5,6],[242938945341000000,0,6,7],[56930948294250000,2,1,2],[10479930135830000,7,4,5],[8393680778360000,7,5,6],[9278454682720000,7,6,7],[113861896588500000,6,7],[4325201480000000,1,0],[4325201480000000,1,1],[4325201480000000,1,2],[4325201480000000,1,3],[4325201480000000,1,4],[4325201480000000,1,5],[4325201480000000,1,6],[4325201480000000,1,7]]⟩
def wire : List Int := (([8,7,-11063266806898,24,0,0,0,1142079127066,0,0,1,1,0,1141646606918,0,1,0,432520148,2,1,0,3027641033,0,1,0,1139051486033,3,2,1,2595120885,0,2,2,865040296,1,2278102972066,5,2,1,2616340607622,0,1,1,-2949388001408,7,3,1,1477289121589] ++ [0,2,5,3417154458099,3,-4424082002112,15,4,1,1945960200715,0,1,7,-1874684316504,31,5,1,637056003458,0,1,15,6544520986285,47,5,1,1945527680568,0,1,15,2162600735,63,6,1,636623483311,0,2,47,7853425183542,31,2595120882,79,5,1,1626434298992,0,1,15,4075795563745]) ++ ([95,6,1,317530101735,0,2,79,7853425183542,31,4395321465468,111,6,1,1626001778845,0,2,79,2595120882,47,1917155410338,127,7,1,317097581588,0,3,111,9162329380799,95,3027641029,63,2236681312061,133,3,1,2299243026034,0,1,5,3380682198174,135,4,1,1160191540001,0,2,133,4556205944132] ++ ([7,3697779779762,143,5,1,1628862619127,0,2,135,-2343355395630,15,4014877361350,159,6,1,319958421870,0,2,143,7853425183542,31,4331974942938,175,6,1,1628430098980,0,2,143,2595120882,47,4331974942938,191,7,1,319525901723,0,3,175,9162329380799,159,3027641029,63,4649072524526,207,6,1,1309336717404] ++ [0,2,143,4395321465468,79,1902585489528,223,7,1,432520147,0,3,207,9162329380799,159,4714847367191,95,2219683071116,239,7,1,1308904197257,0,3,207,3027641029,175,2236681312061,111,2219683071116,255,8,1,0,0,4,239,10471233578056,223,3460161176,191,2556207213784,127,2536780652704])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239,255],24,255,-11063266806898,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1142079127066,0,6161728279645,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239,255]⟩] [⟨1,1141646606918,0,7299914725382,[(0, 432520148)],[1,3,5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3027641033,0,5022676793612,[(0, 1139051486033)],[2,3,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2595120885,0,5021811753316,[(2, 865040296),(1, 2278102972066)],[3,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2616340607622,0,12863048213527,[(1, -2949388001408)],[5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1477289121589,0,9445893755428,[(5, 3417154458099),(3, -4424082002112)],[7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,1945960200715,0,11320578071932,[(7, -1874684316504)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,637056003458,0,4776057085647,[(15, 6544520986285)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,1945527680568,0,12626887148307,[(15, 2162600735)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,636623483311,0,4773461964765,[(47, 7853425183542),(31, 2595120882)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,1626434298992,0,10076568415834,[(15, 4075795563745)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,317530101735,0,2223143232292,[(79, 7853425183542),(31, 4395321465468)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1626001778845,0,11699110033503,[(79, 2595120882),(47, 1917155410338)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,317097581588,0,2536780652704,[(111, 9162329380799),(95, 3027641029),(63, 2236681312061)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,2299243026034,0,12625510586857,[(5, 3380682198174)],[133,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,1160191540001,0,8069304642725,[(133, 4556205944132),(7, 3697779779762)],[135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1628862619127,0,10412660038355,[(135, -2343355395630),(15, 4014877361350)],[143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,319958421870,0,2559234854813,[(143, 7853425183542),(31, 4331974942938)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1628430098980,0,11718536594583,[(143, 2595120882),(47, 4331974942938)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,319525901723,0,2556207213784,[(175, 9162329380799),(159, 3027641029),(63, 4649072524526)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1309336717404,0,9165789541975,[(143, 4395321465468),(79, 1902585489528)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,432520147,0,3460161176,[(207, 9162329380799),(159, 4714847367191),(95, 2219683071116)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,1308904197257,0,10471233578056,[(207, 3027641029),(175, 2236681312061),(111, 2219683071116)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 10471233578056),(223, 3460161176),(191, 2556207213784),(127, 2536780652704)],[255]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(23, 96, 85119112908072),(22, 26, -208145107803448),(21, 26, 33426519250842),(20, 10, -69310437074573),(19, 26, -60196234154008),(18, 10, -104992252015475),(17, 10, -30409366420205),(16, 7, -74237464113620),(15, 4, -33133308236102),(14, 1, -10631540089984),(13, 18, -64431540912402),(12, 6, -69557606670996),(11, 6, -18943543160976),(10, 3, -31547979687813),(9, 6, -44342621083764),(8, 3, -43768878576843),(7, 3, -24141803420193),(6, 3, -43775366379048),(5, 3, -38151313429536),(4, 1, -14012222288158),(3, 2, -18708081595253),(2, 1, -9924215320865),(1, 1, -11062834286750),(0, 1, -11063266806898)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,21,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨31,23,[1,5,6,8,10,11,13,14,17,19,20,21]⟩,⟨47,5,[4]⟩,⟨63,7,[4,5,6]⟩,⟨79,2,[]⟩,⟨95,5,[1,4]⟩,⟨111,2,[]⟩,⟨127,3,[1,2]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩]
def batchB013 : List Choice := [⟨143,0,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R10567

namespace NOTTKernel.R10567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10567

namespace NOTTKernel.R10567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10567

namespace NOTTKernel.R10567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10567

namespace NOTTKernel.R10567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10567

namespace NOTTKernel.R10567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10567

namespace NOTTKernel.R10567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R10567

namespace NOTTKernel.R10567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10567
