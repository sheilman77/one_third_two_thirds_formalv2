import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,1,21],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002614977322,[],[[147109397622700000,0,3,4],[485872309902300000,0,4,5],[336895112095400000,0,5,6],[3016053719840000000,1,6],[3735681890000000,1,0],[3735681890000000,1,1],[3735681890000000,1,2],[3735681890000000,1,3],[3735681890000000,1,4],[3735681890000000,1,5]]⟩
def wire : List Int := (([7,3,-5768793115254,26,0,0,0,303846781118,0,0,1,1,1,303473212929,0,1,0,373568189,2,1,1,303473212929,0,1,0,373568189,3,2,1,303099644740,0,2,2,747136378,1,747136378,5,2,1,303099644740,0,1,1,747136378,7,3,1,302726076551] ++ ([0,2,5,1120704567,3,1120704567,11,3,1,302726076551,0,1,3,1120704567,15,4,1,302352508362,0,2,11,1494272756,7,1494272756,21,3,1,302726076551,0,1,5,1472214680794,23,4,1,302352508362,0,2,21,1494272756,7,1472588248983,31,5,1,301978940173,0,2] ++ [23,1867840945,15,1867840945,33,2,1,303099644740,0,1,1,4859470235401,35,3,1,302726076551,0,2,33,1120704567,3,4859843803590,37,3,1,302726076551,0,2,33,1120704567,5,4859843803590,39,4,1,302352508362,0,3,37,1494272756,35,1494272756,7,4860217371779,43,4,1,302352508362])) ++ ([0,2,35,1494272756,11,4860217371779,47,5,1,301978940173,0,3,43,1867840945,39,1867840945,15,4860590939968,53,4,1,302352508362,0,2,37,1472588248983,21,1494272756,55,5,1,301978940173,0,3,53,1867840945,39,1472961817172,23,1867840945,63,6,1,301605371984,0,3,55,2241409134] ++ ([47,2241409134,31,2241409134,85,4,1,1120704567,0,1,21,4575372608890,87,5,1,747136378,0,2,85,1867840945,23,4876977980874,95,6,1,373568189,0,2,87,2241409134,31,5178583352858,117,5,1,747136378,0,2,85,1867840945,53,1508026859920,119,6,1,373568189,0,3] ++ [117,2241409134,87,2241409134,55,1809632231904,127,7,1,0,0,3,119,2614977323,95,2614977323,63,2111237603888])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,85,87,95,117,119,127],26,127,-5768793115254,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,303846781118,0,2119082535857,[],[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,85,87,95,117,119,127]⟩] (HAppend.hAppend [⟨1,303473212929,0,2118708967668,[(0, 373568189)],[1,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,85,87,95,117,119,127]⟩] [⟨2,303473212929,0,2118708967668,[(0, 373568189)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,303099644740,0,2117961831290,[(2, 747136378),(1, 747136378)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,303099644740,0,2117961831290,[(1, 747136378)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,302726076551,0,2116841126723,[(5, 1120704567),(3, 1120704567)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,302726076551,0,2116841126723,[(3, 1120704567)],[11,15,31,43,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,302352508362,0,2115346853967,[(11, 1494272756),(7, 1494272756)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,302726076551,0,1514377519133,[(5, 1472214680794)],[21,23,31,53,55,63,85,87,95,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,302352508362,0,1814115050172,[(21, 1494272756),(7, 1472588248983)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,301978940173,0,2113479013022,[(23, 1867840945),(15, 1867840945)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,303099644740,0,2117961831290,[(1, 4859470235401)],[33,35,37,39,43,47,53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,302726076551,0,2116841126723,[(33, 1120704567),(3, 4859843803590)],[35,39,43,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,302726076551,0,2116841126723,[(33, 1120704567),(5, 4859843803590)],[37,39,47,53,55,63,117,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,302352508362,0,2115346853967,[(37, 1494272756),(35, 1494272756),(7, 4860217371779)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,302352508362,0,2115346853967,[(35, 1494272756),(11, 4860217371779)],[43,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,301978940173,0,2113479013022,[(43, 1867840945),(39, 1867840945),(15, 4860590939968)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,302352508362,0,1512883246377,[(37, 1472588248983),(21, 1494272756)],[53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,301978940173,0,1812247209227,[(53, 1867840945),(39, 1472961817172),(23, 1867840945)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,301605371984,0,2111237603888,[(55, 2241409134),(47, 2241409134),(31, 2241409134)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨20,1120704567,0,6724227402,[(21, 4575372608890)],[85,87,95,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,747136378,0,4856386457,[(85, 1867840945),(23, 4876977980874)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,373568189,0,2614977323,[(87, 2241409134),(31, 5178583352858)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨23,747136378,0,4856386457,[(85, 1867840945),(53, 1508026859920)],[117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,373568189,0,2614977323,[(117, 2241409134),(87, 2241409134),(55, 1809632231904)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 2614977323),(95, 2614977323),(63, 2111237603888)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,85,87,95,117,119]⟩
def initial : Sparse.Cells := [(25, 80, 29680237583319),(24, 24, 15625712849343),(23, 4, 1641419126337),(22, 14, 3247967609419),(21, 5, 2613840814890),(20, 1, 279914878997),(19, 42, -77964791377013),(18, 15, -15794203252650),(17, 3, -3164444173365),(16, 18, -16280396881128),(15, 5, -4531671671705),(14, 8, -7250674674728),(13, 2, -1815657214194),(12, 3, -2723485821291),(11, 1, -908949311664),(10, 9, -45984330426863),(9, 4, -17175853828548),(8, 1, -4295457729893),(7, 5, -28825287166820),(6, 2, -11533103412240),(5, 3, -17299655118360),(4, 1, -5767672410687),(3, 2, -11535344821374),(2, 1, -5768419547065),(1, 1, -5768419547065),(0, 1, -5768793115254)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [105,106,114,119]
def batchB000 : List Choice := [⟨1,122,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,89,[81,86]⟩]
def batchB002 : List Choice := [⟨3,50,[44,47]⟩]
def batchB003 : List Choice := [⟨5,45,[30,31,39,44]⟩,⟨7,15,[9,12]⟩,⟨11,15,[13,14]⟩,⟨15,7,[4,5]⟩]
def batchB007 : List Choice := [⟨21,20,[1,2,12,17]⟩,⟨23,6,[1,4]⟩,⟨31,6,[1]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 24, 85314836504011259354375694771377361361421698648348299815066342239374659141621850056449337703516163856445441710109856633457353103478729656010045238086972824764828676084998644455022557951307588250651184426866601810698305069729013593717237125216119541037633227464764025979001102296722840715615603518274733889425962872153472920054576738303018547687559100108156358544001008803765255490555320128893627714526160412442492587241400178484628607115733809060635287745788046915232733328032846765443381466589991169552170236826093426397058290594435469383660341129011978339456915834893866506808337445626713701484466884252958977284482241858117596162579110112487351759902623048915154638876439188770333764037712974968878504583131166920619745136238069315755685549815619339637362976820551156274519094244165114374092079129)] 9 9597512516260216910429296641)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 8, 5548635532775030379997207004528304036591885775473786916357124515130406893264962802728508063230774116873735990579455544024265683247904812992284312194477861606440636799556455724925059678745274134103752213806673317869298858632789490640166078678118834940079793777164313)] 3 130054155),(Sparse.frame 127 [(1125899906842624, 24, 85314836504011259354375694771377361361421698648348299815066342239374659141621850056449337703516163856445441710109856633457353103478729656010045238086972824764828676084998644455022557951307588250651184426866601810698305069729013593717237125216119541037633227464764025979001102296722840715615603518274733889425962872153472920054576738303018547687559100108156358544001008803765255490555320128893627714526160412442492587241400178484628607115733809060635287745788046915232733328032846765443381466589991169552170236826093426397058290594435469383660341129011978339456915834893866506808337445626713701484466884252958977284482241858117596162579110112487351759902623048915154638876439188770333764037712974968878504583131166920619745136238069315755685549815619339637362976820551156274519094244165114374092079129)] 4 266384484367)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 122 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 26 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R06805

namespace NOTTKernel.R06805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,1,21],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06805
