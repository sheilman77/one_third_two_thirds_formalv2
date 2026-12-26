import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,47,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033116305167,[],[[183547988955800000,4,4,5],[40822600552210000,7,5,6],[21160364815920000000,1,8],[1969903163092000000000,5,6,8],[36795894630000000,1,0],[36795894630000000,1,1],[36795894630000000,1,2],[36795894630000000,1,3],[36795894630000000,1,4],[36795894630000000,1,5],[36795894630000000,1,6],[36795894630000000,1,7]]⟩
def wire : List Int := (([9,7,-20020814046906,27,0,0,0,2145473197294,0,0,1,1,0,2141793607831,0,1,0,3679589463,2,1,0,2141793607831,0,1,0,3679589463,3,2,1,2138114018368,0,2,2,7359178926,1,7359178926,5,2,1,5256285854146,0,1,1,-6228984492630,7,3,1,5252606264683] ++ ([0,2,5,11038768389,3,-9343476738945,11,3,1,2134434428905,0,1,3,11038768389,15,4,1,5382549611180,0,2,11,-12992460729100,7,-519773385988,21,3,1,3283503439166,0,1,5,5918347244940,23,4,1,3279823849703,0,2,21,14718357852,7,7891129659920,31,5,1,3409767196200,0,2] ++ [23,-649716732485,15,9863912074900,47,5,1,1983821183369,0,1,15,16993642139055,63,6,1,11038768389,0,2,47,11836694489880,31,20392370566866,69,3,1,5395059993720,0,1,5,-416322418722,71,4,1,5391380404257,0,2,69,14718357852,7,-555096558296,79,5,1,5521323750754,0,2,71,-649716732485])) ++ ([15,-693870697870,85,4,1,3422277578740,0,2,69,7891129659920,21,-555096558296,87,5,1,3418597989277,0,3,85,18397947315,71,9863912074900,23,-693870697870,95,6,1,3548541335774,0,3,87,-779660078982,79,11836694489880,31,-832644837444,111,6,1,2122595322943,0,2,79,20392370566866,47,-832644837444,127,7] ++ ([1,149812907963,0,3,111,13809476904860,95,23791098994677,63,-971418977018,175,6,1,1980141593906,0,1,47,22077536778,191,7,1,7359178926,0,2,175,13809476904860,63,25757126241,239,7,1,2118915733480,0,2,175,-971418977018,111,25757126241,255,8,1,146133318500,0,3,239,15782259319840,191,-1110193116592] ++ [127,29436715704,495,8,1,1972782414980,0,1,239,1169066548000,511,9,1,0,0,2,495,17755041734820,255,1315199866500])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,495,511],27,511,-20020814046906,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2145473197294,0,16090717312762,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend [⟨1,2141793607831,0,16087037723299,[(0, 3679589463)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,495,511]⟩] [⟨2,2141793607831,0,16087037723299,[(0, 3679589463)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,495,511]⟩])) (HAppend.hAppend [⟨3,2138114018368,0,16079678544373,[(2, 7359178926),(1, 7359178926)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5256285854146,0,25906483313322,[(1, -6228984492630)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5252606264683,0,27864547370450,[(5, 11038768389),(3, -9343476738945)],[7,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2134434428905,0,16068639775984,[(3, 11038768389)],[11,15,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5382549611180,0,29061100505084,[(11, -12992460729100),(7, -519773385988)],[15,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3283503439166,0,19988136068382,[(5, 5918347244940)],[21,23,31,63,85,87,95,127,191,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3279823849703,0,19973417710530,[(21, 14718357852),(7, 7891129659920)],[23,31,63,87,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3409767196200,0,20623134443015,[(23, -649716732485),(15, 9863912074900)],[31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1983821183369,0,12067458366029,[(15, 16993642139055)],[47,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,11038768389,0,230763876149,[(47, 11836694489880),(31, 20392370566866)],[63,127,191,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,5395059993720,0,32265603105134,[(5, -416322418722)],[69,71,79,85,87,95,111,127,239,255,495,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5391380404257,0,34219987572799,[(69, 14718357852),(7, -555096558296)],[71,79,87,95,111,127,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5521323750754,0,35546484053930,[(71, -649716732485),(15, -693870697870)],[79,95,111,127,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,3422277578740,0,24374473445214,[(69, 7891129659920),(21, -555096558296)],[85,87,95,127,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3418597989277,0,24356075497899,[(85, 18397947315),(71, 9863912074900),(23, -693870697870)],[87,95,127,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3548541335774,0,25135735576881,[(87, -779660078982),(79, 11836694489880),(31, -832644837444)],[95,127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,2122595322943,0,15154113487064,[(79, 20392370566866),(47, -832644837444)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,149812907963,0,1344636582204,[(111, 13809476904860),(95, 23791098994677),(63, -971418977018)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,1980141593906,0,14014483654768,[(47, 22077536778)],[175,191,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,7359178926,0,205006749908,[(175, 13809476904860),(63, 25757126241)],[191,255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2118915733480,0,17097459186340,[(175, -971418977018),(111, 25757126241)],[239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,146133318500,0,1315199866500,[(239, 15782259319840),(191, -1110193116592),(127, 29436715704)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 239 (default : Site)) [⟨25,1972782414980,0,17755041734820,[(239, 1169066548000)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(495, 17755041734820),(255, 1315199866500)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,495]⟩
def initial : Sparse.Cells := [(26, 113, 397858296647621),(25, 19, -209642024597515),(24, 94, 146525740832556),(23, 19, -231854289009515),(22, 19, -10140850781345),(21, 5, -67404700473863),(20, 56, 108103166682280),(19, 14, -159953093417936),(18, 28, -565683188141372),(17, 10, -197773064056122),(16, 2, -39654179972304),(15, 9, -271806116174757),(14, 4, -113254596902439),(13, 1, -26662441368795),(12, 14, -12144134599156),(11, 5, -67515088157753),(10, 9, -187343853992597),(9, 4, -81581248584129),(8, 1, -20327771705133),(7, 5, -152483298853028),(6, 2, -39997473020256),(5, 3, -84941584216608),(4, 1, -26246118950073),(3, 2, -40019550557034),(2, 1, -20017134457443),(1, 1, -20017134457443),(0, 1, -20020814046906)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09082

namespace NOTTKernel.R09082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09082

namespace NOTTKernel.R09082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09082

namespace NOTTKernel.R09082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09082

namespace NOTTKernel.R09082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09082

namespace NOTTKernel.R09082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09082

namespace NOTTKernel.R09082
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09082
