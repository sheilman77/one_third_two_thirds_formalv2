import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,9,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061691549976,[],[[126842503872700000,4,1,2],[30497301841310000,7,4,5],[284092238857100000,4,5,6],[104403897780000000000,5,3,6],[3397738784000000000,1,7],[2404456056138000000,27,8688],[77114437470000000,1,0],[77114437470000000,1,1],[77114437470000000,1,2],[77114437470000000,1,3],[77114437470000000,1,4],[77114437470000000,1,5],[77114437470000000,1,6]]⟩
def wire : List Int := (([8,6,-21745388271681,30,0,0,0,2890551383582,-14426736336828,0,1,1,0,3079585180435,-14426736336828,1,0,-189033796853,2,1,1,1522073558289,0,1,0,1368477825293,3,2,1,1711107355142,0,2,2,-378067593706,1,2736955650586,5,2,1,5212787019750,-14426736336828,1,1,-4266403678630,7,3,1,3844309194457] ++ ([0,2,5,4105433475879,3,-6399605517945,9,2,1,3069885091016,-14426736336828,1,1,19400178838,11,3,1,1701407265723,0,2,9,4105433475879,3,29100268257,13,3,1,5203086930331,-14426736336828,2,9,-6399605517945,5,29100268257,15,4,1,3834609105038,0,3,13,5473911301172,11,-8532807357260,7,38800357676,23,4] ++ [1,28857129314,0,1,7,15261808260572,31,5,1,19157039895,0,2,23,48500447095,15,19077260325715,37,3,1,5207064221676,-14426736336828,1,5,17168394222,39,4,1,3838586396383,0,2,37,5473911301172,7,22891192296,45,4,1,5197364132257,-14426736336828,2,37,38800357676,13,22891192296,47,5,1,3828886306964])) ++ (([0,3,45,6842389126465,39,48500447095,15,28613990370,55,5,1,23134331240,0,2,39,19077260325715,23,28613990370,63,6,1,13434241821,0,3,55,58200536514,47,22892712390858,31,34336788444,73,3,1,5800680783733,-14426736336828,1,9,-8192387078151,75,4,1,4432202958440,0,2,73,5473911301172,11,-10923182770868] ++ [77,4,1,7933882623048,-14426736336828,2,73,-8532807357260,13,-10923182770868,79,5,1,6565404797755,0,3,77,6842389126465,75,-10666009196575,15,-13653978463585,95,6,1,2749952732612,0,2,79,22892712390858,31,-16384774156302,109,5,1,7928159824974,-14426736336828,2,77,28613990370,45,-13653978463585,111,6,1,6559681999681,0,3]) ++ ([109,8210866951758,79,34336788444,47,-16384774156302,127,7,1,2744229934538,0,3,111,26708164456001,95,40059586518,63,-19115569849019,207,6,1,3821174863217,0,1,79,16465379607228,223,7,1,5722798074,0,2,207,26708164456001,95,19209609541766,239,7,1,3815452065143,0,2,207,40059586518,111,19209609541766,255,8] ++ [1,0,0,3,239,30523616521144,223,45782384592,127,21953839476304])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,207,223,239,255],30,255,-21745388271681,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2890551383582,-14426736336828,12771731191365,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3079585180435,-14426736336828,14518276610364,[(0, -189033796853)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,207,223,239,255]⟩] [⟨2,1522073558289,0,11403253366072,[(0, 1368477825293)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1711107355142,0,11781320959778,[(2, -378067593706),(1, 2736955650586)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5212787019750,-14426736336828,22286359953602,[(1, -4266403678630)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3844309194457,0,18180926477723,[(5, 4105433475879),(3, -6399605517945)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3069885091016,-14426736336828,17520504214390,[(1, 19400178838)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1701407265723,0,13415070738511,[(9, 4105433475879),(3, 29100268257)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5203086930331,-14426736336828,27421789396943,[(9, -6399605517945),(5, 29100268257)],[13,15,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3834609105038,0,21947878095771,[(13, 5473911301172),(11, -8532807357260),(7, 38800357676)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,28857129314,0,2919118217151,[(7, 15261808260572)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,19157039895,0,2870617770056,[(23, 48500447095),(15, 19077260325715)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5207064221676,-14426736336828,27447641790686,[(5, 17168394222)],[37,39,45,47,55,63,109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3838586396383,0,21973730489514,[(37, 5473911301172),(7, 22891192296)],[39,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,5197364132257,-14426736336828,32573371144608,[(37, 38800357676),(13, 22891192296)],[45,47,63,109,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3828886306964,0,25730982018143,[(45, 6842389126465),(39, 48500447095),(15, 28613990370)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,23134331240,0,2896470163799,[(39, 19077260325715),(23, 28613990370)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,13434241821,0,2838269627285,[(55, 58200536514),(47, 22892712390858),(31, 34336788444)],[63,127,255]⟩] (List.replicate 9 (default : Site))) (HAppend.hAppend [⟨18,5800680783733,-14426736336828,36956006421813,[(9, -8192387078151)],[73,75,77,79,95,109,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4432202958440,0,31482095120641,[(73, 5473911301172),(11, -10923182770868)],[75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,7933882623048,-14426736336828,48990493443681,[(73, -8532807357260),(13, -10923182770868)],[77,79,95,109,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6565404797755,0,42148104317216,[(77, 6842389126465),(75, -10666009196575),(15, -13653978463585)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,2749952732612,0,19255391926358,[(79, 22892712390858),(31, -16384774156302)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨23,7928159824974,-14426736336828,56872870884063,[(77, 28613990370),(45, -13653978463585)],[109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6559681999681,0,48662003932305,[(109, 8210866951758),(79, 34336788444),(47, -16384774156302)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,2744229934538,0,21953839476304,[(111, 26708164456001),(95, 40059586518),(63, -19115569849019)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3821174863217,0,26753946840593,[(79, 16465379607228)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5722798074,0,45782384592,[(207, 26708164456001),(95, 19209609541766)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,3815452065143,0,30523616521144,[(207, 40059586518),(111, 19209609541766)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 30523616521144),(223, 45782384592),(127, 21953839476304)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(29, 187, 1137771366608086),(28, 51, -976033064232154),(27, 41, 106301825623649),(26, 15, -316039247458698),(25, 95, -1636693665378905),(24, 36, -1352140654074802),(23, 6, -322994873691226),(22, 26, -477731241843584),(21, 15, -563019941567118),(20, 3, -158253143763875),(19, 4, -115106878314624),(18, 1, -44534145304675),(17, 33, -138543434108396),(16, 7, -48154859949630),(15, 15, -356694898030104),(14, 3, -123865636507706),(13, 4, -95488120240099),(12, 1, -40610393689770),(11, 11, -77869470420014),(10, 3, -29061622983501),(9, 8, -201571431383518),(8, 2, -83339825560204),(7, 3, -57703832335345),(6, 1, -36341758226524),(5, 3, -74847047765217),(4, 1, -40627562083992),(3, 2, -39952444458042),(2, 1, -20376910446388),(1, 1, -36361158405362),(0, 1, -36172124608509)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,89,[]⟩]
def batchB001 : List Choice := [⟨3,59,[]⟩]
def batchB002 : List Choice := [⟨5,75,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,28,[]⟩,⟨11,5,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨23,20,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,1,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R05480

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05480

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05480

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05480

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05480

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05480

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05480

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05480

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05480

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R05480

namespace NOTTKernel.R05480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,9,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05480
