import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,5,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006454396621,[],[[332751953145700000,0,3,4],[304482597144900000,0,4,5],[329320586197400000,0,5,6],[2710063715500000,4,4,5],[4411204414800000,4,5,6],[13161797690900000000,25,6,20,157],[9220566600000000,1,0],[9220566600000000,1,1],[9220566600000000,1,2],[9220566600000000,1,3],[9220566600000000,1,4],[9220566600000000,1,5],[9220566600000000,1,6]]⟩
def wire : List Int := (([7,1,-5298697692063,23,0,0,0,269690350435,0,0,1,1,1,268768293775,0,1,0,922056660,2,1,1,268768293775,0,1,0,922056660,3,2,1,269819163500,0,2,2,-2101739450,1,-2101739450,5,2,1,273030520314,0,1,1,-8524453078,7,3,1,277292746853] ++ [0,2,5,-12786679617,3,-22420750059,15,4,1,276370690193,0,1,7,3688226640,19,3,1,239823543301,0,1,3,3417506392054,23,4,1,247297126654,0,2,19,-29894333412,7,3447502012253,31,5,1,246375069994,0,2,23,4610283300,15,149978100995,37,3,1,249912773463,0,1]) ++ ([5,3114179212002,39,4,1,254175000002,0,2,37,-17048906156,7,3137296958853,47,5,1,253252943342,0,2,39,4610283300,15,3160414705704,55,5,1,224179379803,0,2,39,3477497632452,23,115588734255,63,6,1,223257323143,0,3,55,5532339960,47,179973721194,31,138706481106,71,4,1,54035423710] ++ ([0,1,7,4186235154546,79,5,1,53113367050,0,2,71,4610283300,15,4409492477689,87,5,1,24039803511,0,2,71,3477497632452,23,4409492477689,95,6,1,23117746851,0,3,87,5532339960,79,179973721194,31,4632749800832,103,5,1,30917676859,0,2,71,3160414705704,39,1116286615715,111,6] ++ [1,29995620199,0,3,103,5532339960,79,3183532452555,47,1339543938858,119,6,1,922056660,0,3,103,3507493252651,87,138706481106,55,1339543938858,127,7,1,0,0,4,119,6454396620,111,209969341393,95,161824227957,63,1562801262001])))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127],23,127,-5298697692063,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,269690350435,0,1831573637893,[],[0,1,2,3,5,7,15,19,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩] [⟨1,268768293775,0,1830651581233,[(0, 922056660)],[1,3,5,7,15,19,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,268768293775,0,1830651581233,[(0, 922056660)],[2,3,7,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,269819163500,0,1832753320683,[(2, -2101739450),(1, -2101739450)],[3,7,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,273030520314,0,1842387391125,[(1, -8524453078)],[5,7,15,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,277292746853,0,1855174070742,[(5, -12786679617),(3, -22420750059)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,276370690193,0,1851485844102,[(7, 3688226640)],[15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,239823543301,0,1431692736321,[(3, 3417506392054)],[19,23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,247297126654,0,1461587069733,[(19, -29894333412),(7, 3447502012253)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,246375069994,0,1701507743107,[(23, 4610283300),(15, 149978100995)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,249912773463,0,1314739390912,[(5, 3114179212002)],[37,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,254175000002,0,1331788297068,[(37, -17048906156),(7, 3137296958853)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,253252943342,0,1549513280251,[(39, 4610283300),(15, 3160414705704)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,224179379803,0,1345998335478,[(39, 3477497632452),(23, 115588734255)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,223257323143,0,1562801262001,[(55, 5532339960),(47, 179973721194),(31, 138706481106)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,54035423710,0,346408232451,[(7, 4186235154546)],[71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,53113367050,0,341797949151,[(71, 4610283300),(15, 4409492477689)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,24039803511,0,145160877726,[(71, 3477497632452),(23, 4409492477689)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,23117746851,0,161824227957,[(87, 5532339960),(79, 179973721194),(31, 4632749800832)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,30917676859,0,215501681353,[(71, 3160414705704),(39, 1116286615715)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,29995620199,0,209969341393,[(103, 5532339960),(79, 3183532452555),(47, 1339543938858)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,922056660,0,6454396620,[(103, 3507493252651),(87, 138706481106),(55, 1339543938858)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 6454396620),(111, 209969341393),(95, 161824227957),(63, 1562801262001)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,19,23,31,37,39,47,55,63,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(22, 90, 95134668854373),(21, 24, 55408985950249),(20, 20, 8967997147739),(19, 7, 1780451101690),(18, 22, 26774741730011),(17, 8, 19629270117932),(16, 6, -6115287609319),(15, 3, -3404977554284),(14, 24, -41438711623444),(13, 9, -3718735336500),(12, 7, -15213895011688),(11, 4, -8760961923998),(10, 1, -2192120876479),(9, 8, -24925340232102),(8, 5, -9445707613585),(7, 2, -3764741965598),(6, 3, -15952618338002),(5, 3, -15963683017922),(4, 1, -5306300088481),(3, 2, -10599754749706),(2, 1, -5297775635403),(1, 1, -5297775635403),(0, 1, -5298697692063)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [80,91,92]
def hB000P00000_2 : List Nat := [99,108,114,118,119,120,121,123,124,125,126]
def batchB000 : List Choice := [⟨1,129,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,91,[51,62,63,76,80,81,82,83,85,86,87,88]⟩]
def batchB002 : List Choice := [⟨3,65,[26,37,38,51,55,56,57,58,60,61,62,63,64]⟩]
def batchB003 : List Choice := [⟨5,71,[24,35,36,44,51,55,61,62,63,64,66,67,68,69,70]⟩]
def batchB004 : List Choice := [⟨7,50,[10,21,22,34,40,41,42,43,45,46,47,48,49]⟩,⟨15,41,[1,2,10,13,15,18,19,21,22,26,30,31,34,36,37,38,39,40]⟩]
def batchB006 : List Choice := [⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,5,[4]⟩,⟨37,17,[1,11]⟩,⟨39,10,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,26,[1,2,6,7,8,9,10,12,13,14,15,16,17,19,20,21,22,23,24,25]⟩,⟨79,9,[1,2,3,4,5,6]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 21, 9866479027146210094069848004406121779194165695726269624430016189263999091430970512051266644789944700021931222121947866683222665607635984098693588452911847435669210521501070914785691564798519470993885360321079354570925089437834976366771296569076981130853979326910703348333881374548979717574605345538749348372876268915701099386448201068807303959627049409285272522358449513738038430555433550485768550110137043536479589733950588865181047136790949242616493042975505169110240182226514250136473334390227215467684096468818793741811781731041711937257226308760771889267308661730233195130459682772823633101857509388839817443831397812280282331064238685945472242544400912756058497871595110438740498276215934645378224564305942)] 13 430305723197686405991981678998930858186753)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 4, 735608556089356956621487677625471805593297376343587141384260810384640136700495370442979974748739712544927836649170706650331811733526)] 2 129055),(Sparse.frame 127 [(2251799813685248, 21, 9866479027146210094069848004406121779194165695726269624430016189263999091430970512051266644789944700021931222121947866683222665607635984098693588452911847435669210521501070914785691564798519470993885360321079354570925089437834976366771296569076981130853979326910703348333881374548979717574605345538749348372876268915701099386448201068807303959627049409285272522358449513738038430555433550485768550110137043536479589733950588865181047136790949242616493042975505169110240182226514250136473334390227215467684096468818793741811781731041711937257226308760771889267308661730233195130459682772823633101857509388839817443831397812280282331064238685945472242544400912756058497871595110438740498276215934645378224564305942)] 5 1390392780077093)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 129 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 33 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB006)))
end NOTTKernel.R07565

namespace NOTTKernel.R07565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,5,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07565
