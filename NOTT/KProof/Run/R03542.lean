import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,31,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005068178248,[],[[509813076156100000,0,1,2],[89641298405400000,0,5,6],[133683810576500000,4,1,2],[12038826503100000,4,5,6],[12113917778240000,7,6,7],[1336838105765000000,27,8688],[6335222810000000,1,0],[6335222810000000,1,1],[6335222810000000,1,2],[6335222810000000,1,3],[6335222810000000,1,4],[6335222810000000,1,5],[6335222810000000,1,6],[6335222810000000,1,7]]⟩
def wire : List Int := (([8,6,-12674237738952,26,0,0,0,1439228098108,-8021028634590,0,1,1,0,1535916389927,-8021028634590,1,0,-96688291819,2,1,1,4434655963,0,1,0,1434793442145,3,2,1,101122947782,0,2,2,-193376583638,1,2869586884290,5,2,1,2774799159312,-8021028634590,1,1,2620365222791,7,3,1,1348769982862] ++ ([0,2,5,4278087529350,3,-3742941105240,9,2,1,1535282867646,-8021028634590,1,1,1267044562,11,3,1,100489425501,0,2,9,4304380326435,3,1900566843,13,3,1,2774165637031,-8021028634590,2,9,1381482453406,5,1900566843,15,4,1,1649227886960,0,3,13,4499751000284,11,-6194953845836,7,-1201831616392,21,3] ++ [1,2774165637031,-8021028634590,1,5,1900566843,23,4,1,1348136460581,0,2,21,5704116705800,7,2534089124,29,4,1,2773532114750,-8021028634590,2,21,2534089124,13,2534089124,31,5,1,1657358630374,0,3,29,5580867421880,23,-1546110848965,15,-40653717070,39,4,1,1218983929856,0,1,7,519144212024,47,5])) ++ ([1,1519441833954,0,2,39,-1502289520490,15,648930265030,55,5,1,1218350407575,0,2,39,3167611405,23,648930265030,63,6,1,1527572577368,0,3,55,-1855333018758,47,-48784460484,31,778716318036,95,6,1,255865903228,0,1,31,9305369346930,127,7,1,126079850222,0,2,95,908502371042,63,9810449090022] ++ ([143,5,1,1523148036738,0,1,15,630399251110,159,6,1,1531278780152,0,2,143,-48784460484,31,756479101332,175,6,1,1393361983732,0,2,143,778716318036,47,756479101332,191,7,1,1401492727146,0,3,175,-56915203898,159,908502371042,63,882558951554,223,7,1,129786053006,0,2,159,10706862074076] ++ [95,882558951554,255,8,1,0,0,3,223,1038288424048,191,11211941817168,127,1008638801776])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,143,159,175,191,223,255],26,255,-12674237738952,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1439228098108,-8021028634590,6230220382192,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend [⟨1,1535916389927,-8021028634590,7858390407975,[(0, -96688291819)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩] [⟨2,4434655963,0,4795426940047,[(0, 1434793442145)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend [⟨3,101122947782,0,4988803523685,[(2, -193376583638),(1, 2869586884290)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2774799159312,-8021028634590,13764154225819,[(1, 2620365222791)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1348769982862,0,9486066696469,[(5, 4278087529350),(3, -3742941105240)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1535282867646,-8021028634590,9291283283277,[(1, 1267044562)],[9,11,13,15,29,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,100489425501,0,4986902956842,[(9, 4304380326435),(3, 1900566843)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2774165637031,-8021028634590,15681607802962,[(9, 1381482453406),(5, 1900566843)],[13,15,29,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1649227886960,0,11181856802678,[(13, 4499751000284),(11, -6194953845836),(7, -1201831616392)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,2774165637031,-8021028634590,15316801843870,[(5, 1900566843)],[21,23,29,31,55,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1348136460581,0,9612685138070,[(21, 5704116705800),(7, 2534089124)],[23,31,55,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,2773532114750,-8021028634590,16803377941628,[(21, 2534089124),(13, 2534089124)],[29,31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1657358630374,0,11222510519748,[(29, 5580867421880),(23, -1546110848965),(15, -40653717070)],[31,63,95,127,159,191,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1218983929856,0,8966922484445,[(7, 519144212024)],[39,47,55,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,1519441833954,0,10770303431314,[(39, -1502289520490),(15, 648930265030)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1218350407575,0,8963754873040,[(39, 3167611405),(23, 648930265030)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1527572577368,0,10819087891798,[(55, -1855333018758),(47, -48784460484),(31, 778716318036)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,255865903228,0,1917141172818,[(31, 9305369346930)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,126079850222,0,1008638801776,[(95, 908502371042),(63, 9810449090022)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1523148036738,0,11696366037640,[(15, 630399251110)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1531278780152,0,11745150498124,[(143, -48784460484),(31, 756479101332)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1393361983732,0,11155026613270,[(143, 778716318036),(47, 756479101332)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1401492727146,0,11211941817168,[(175, -56915203898),(159, 908502371042),(63, 882558951554)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,129786053006,0,1038288424048,[(159, 10706862074076),(95, 882558951554)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 1038288424048),(191, 11211941817168),(127, 1008638801776)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(25, 161, 110934666731758),(24, 38, -3719520458294),(23, 75, -768314549435722),(22, 19, -211288003111586),(21, 23, -243006006011710),(20, 8, -94172650220226),(19, 48, -45796522260898),(18, 15, -20209726423642),(17, 33, -362959151373612),(16, 7, -69659315769630),(15, 11, -131666353550300),(14, 3, -33135082879964),(13, 15, -159790266627592),(12, 3, -55740980651475),(11, 4, -39129456784001),(10, 1, -18169688875727),(9, 8, -99215844229106),(8, 2, -37578894043120),(7, 3, -29795637553014),(6, 1, -20790687620799),(5, 3, -34692515516036),(4, 1, -18171589442570),(3, 2, -21334160026926),(2, 1, -11239444296807),(1, 1, -20791954665361),(0, 1, -20695266373542)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,50,[48]⟩,⟨3,16,[]⟩,⟨5,7,[]⟩,⟨7,4,[]⟩,⟨9,9,[]⟩,⟨11,3,[]⟩]
def batchB006 : List Choice := [⟨13,1,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R03542

namespace NOTTKernel.R03542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03542

namespace NOTTKernel.R03542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03542

namespace NOTTKernel.R03542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03542

namespace NOTTKernel.R03542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03542

namespace NOTTKernel.R03542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03542

namespace NOTTKernel.R03542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R03542

namespace NOTTKernel.R03542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,31,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03542
