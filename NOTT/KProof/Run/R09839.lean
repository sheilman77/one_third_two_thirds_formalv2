import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,15,19],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001839846169,[],[[356893645910600000,0,1,2],[345114942933100000,0,3,4],[104122532657000000,0,4,5],[91627289705200000,0,5,6],[84336237043300000,0,6,7],[54685378950000000,1,6],[1740449411560000000,1,7],[2299807710000000,1,0],[2299807710000000,1,1],[2299807710000000,1,2],[2299807710000000,1,3],[2299807710000000,1,4],[2299807710000000,1,5]]⟩
def wire : List Int := (([8,7,-4958733716515,24,0,0,0,180893363677,0,0,1,1,0,180663382906,0,1,0,229980771,2,1,0,180663382906,0,1,0,229980771,3,2,1,180433402135,0,2,2,459961542,1,459961542,5,2,1,180433402135,0,1,1,3569396420648,7,3,1,180203421364] ++ [0,2,5,689942313,3,689942313,13,3,1,180203421364,0,1,5,689942313,15,4,1,179973440593,0,2,13,919923084,7,919923084,19,3,1,180203421364,0,1,3,3451839371644,23,4,1,179973440593,0,2,19,919923084,7,3452069352415,31,5,1,179743459822,0,2]) ++ ([23,1149903855,15,1149903855,45,4,1,179973440593,0,1,13,1042145249654,47,5,1,179743459822,0,2,45,1149903855,15,1042375230425,63,6,1,179513479051,0,2,47,1379884626,31,1379884626,79,5,1,174504902698,0,1,15,943615586527,95,6,1,174274921927,0,2,79,1379884626] ++ ([31,949084124422,111,6,1,174274921927,0,2,79,1042605211196,47,32811227370,127,7,1,174044941156,0,3,111,1609865397,95,1609865397,63,38279765265,147,4,1,6158480208,0,1,19,1539542135057,151,5,1,5928499437,0,2,147,1149903855,23,1713587076213,159,6,1,5698518666,0,2] ++ [151,1379884626,31,1887632017369,191,7,1,5468537895,0,2,159,1609865397,63,2061676958525,223,7,1,229980771,0,2,159,954552662317,95,1218314588092,255,8,1,0,0,3,223,1839846168,191,43748303160,127,1392359529248])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,147,151,159,191,223,255],24,255,-4958733716515,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,180893363677,0,1435468890704,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,147,151,159,191,223,255]⟩] [⟨1,180663382906,0,1435238909933,[(0, 229980771)],[1,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,147,151,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,180663382906,0,1435238909933,[(0, 229980771)],[2,3,7,15,19,23,31,47,63,79,95,111,127,147,151,159,191,223,255]⟩] (HAppend.hAppend [⟨3,180433402135,0,1434778948391,[(2, 459961542),(1, 459961542)],[3,7,15,19,23,31,47,63,79,95,111,127,147,151,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,180433402135,0,1434778948391,[(1, 3569396420648)],[5,7,13,15,23,31,45,47,63,79,95,111,127,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,180203421364,0,1434089006078,[(5, 689942313),(3, 689942313)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,180203421364,0,1434089006078,[(5, 689942313)],[13,15,31,45,47,63,79,95,111,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,179973440593,0,1433169082994,[(13, 919923084),(7, 919923084)],[15,31,47,63,79,95,111,127,159,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,180203421364,0,1434089006078,[(3, 3451839371644)],[19,23,31,63,95,127,147,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,179973440593,0,1433169082994,[(19, 919923084),(7, 3452069352415)],[23,31,63,95,127,151,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,179743459822,0,1432019179139,[(23, 1149903855),(15, 1149903855)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨11,179973440593,0,1427930525870,[(13, 1042145249654)],[45,47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,179743459822,0,1426780622015,[(45, 1149903855),(15, 1042375230425)],[47,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,179513479051,0,1430639294513,[(47, 1379884626),(31, 1379884626)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,174504902698,0,1221534318886,[(15, 943615586527)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,174274921927,0,1220154434260,[(79, 1379884626),(31, 949084124422)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,174274921927,0,1393969394645,[(79, 1042605211196),(47, 32811227370)],[111,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,174044941156,0,1392359529248,[(111, 1609865397),(95, 1609865397),(63, 38279765265)],[127,255]⟩] (List.replicate 19 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6158480208,0,47887957038,[(19, 1539542135057)],[147,151,159,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,5928499437,0,46738053183,[(147, 1149903855),(23, 1713587076213)],[151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5698518666,0,45358168557,[(151, 1379884626),(31, 1887632017369)],[159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,5468537895,0,43748303160,[(159, 1609865397),(63, 2061676958525)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,229980771,0,1839846168,[(159, 954552662317),(95, 1218314588092)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 1839846168),(191, 43748303160),(127, 1392359529248)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,147,151,159,191,223]⟩
def initial : Sparse.Cells := [(23, 95, 23744809863296),(22, 29, 19152581552728),(21, 30, 8452842658942),(20, 16, 5042772543635),(19, 7, 4679424715509),(18, 2, 66675464998),(17, 36, -55351362034974),(16, 9, -13442407403848),(15, 13, -17001123233175),(14, 4, -8913400370900),(13, 14, -25479165150395),(12, 5, -8863484014582),(11, 1, -346272123129),(10, 9, -16634999520577),(9, 5, -3957485938264),(8, 2, -3012408805116),(7, 4, -12687862717008),(6, 1, -1388417372783),(5, 3, -11303125036561),(4, 1, -1389107315096),(3, 2, -9916087548404),(2, 1, -4958503735744),(1, 1, -4958503735744),(0, 1, -4958733716515)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,54,55,73,87,88]
def hB000P00000_2 : List Nat := [122,123,124,125,142,151,152,168,169,170,177]
def batchB000 : List Choice := [⟨3,180,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,23,[]⟩,⟨7,32,[12]⟩,⟨13,21,[6,18]⟩]
def batchB004 : List Choice := [⟨15,27,[1,2,20,21]⟩,⟨19,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,5,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨79,6,[1,2]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨147,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R09839

namespace NOTTKernel.R09839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09839

namespace NOTTKernel.R09839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09839

namespace NOTTKernel.R09839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09839

namespace NOTTKernel.R09839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 487194384233767820853368289793394342857361393286525254073192097785646249899091788338681391733271406305906694497669609715861996493825925130239993957731638930377219713995753764786573814073264982069411609212559267880561064402398355383763983757640672248854691808897135437619984749318400785199015192540328747827487769919892218050313034430917352208532694021269645409697650445555175016276739011036072807444102671824432801838846045981602131867738913301474736405373455705428633339077425352842466225969613244939597934500342907075294709519949496450707636805504639214081273033149089524002492481119154978114912279)] 12 337768057405055323560976194660288444419)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 15, 1409535128578918492340609762325267793556104831339935354171557367549581352702561293712205907948324061532385211067912954083784393561878898169213469490052612528847951368741033708939610767980736353476477644842425672182388405930802935404246159205702656056909548538805218486581722274461389507608324251829958249320641527098066619024703278711853650682088768521288626285139604292318141127655484133552748928918153785875803438205308281558995904628776783096787331665488934035621542438116712283224395319047835527124557847)] 10 80530180312408285989994095474695),(Sparse.frame 127 [(1125899906842624, 18, 487194384233767820853368289793394342857361393286525254073192097785646249899091788338681391733271406305906694497669609715861996493825925130239993957731638930377219713995753764786573814073264982069411609212559267880561064402398355383763983757640672248854691808897135437619984749318400785199015192540328747827487769919892218050313034430917352208532694021269645409697650445555175016276739011036072807444102671824432801838846045981602131867738913301474736405373455705428633339077425352842466225969613244939597934500342907075294709519949496450707636805504639214081273033149089524002492481119154978114912279)] 10 80530180312408285989994095482895)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 180 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 84 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09839

namespace NOTTKernel.R09839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09839

namespace NOTTKernel.R09839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09839

namespace NOTTKernel.R09839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09839

namespace NOTTKernel.R09839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R09839

namespace NOTTKernel.R09839
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,15,19],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09839
