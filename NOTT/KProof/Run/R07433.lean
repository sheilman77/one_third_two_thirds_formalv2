import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,3,13],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002085281121,[],[[229828801937100000,0,1,2],[261422522052600000,0,3,4],[289843184624700000,0,4,5],[187639370191000000,0,5,6],[7039615050700000,4,5,6],[12113253071950000000,25,6,20,157],[2978973030000000,1,0],[2978973030000000,1,1],[2978973030000000,1,2],[2978973030000000,1,3],[2978973030000000,1,4],[2978973030000000,1,5],[2978973030000000,1,6]]⟩
def wire : List Int := (([7,1,-5118245739749,22,0,0,0,244350342558,0,0,1,1,1,244052445255,0,1,0,297897303,2,1,1,244052445255,0,1,0,297897303,3,2,1,248879387709,0,2,2,-9653884908,1,-9653884908,5,2,1,243754547952,0,1,1,2298883813977,7,3,1,248581490406] ++ [0,2,5,-14480827362,3,893691909,13,3,1,248581490406,0,1,5,-14480827362,15,4,1,253408432860,0,2,13,-19307769816,7,-19307769816,19,3,1,248581490406,0,1,3,2615118912435,23,4,1,248283593103,0,2,19,1191589212,7,2615416809738,31,5,1,253110535557,0,2]) ++ ([23,-24134712270,15,1489486515,35,3,1,173060500143,0,1,3,3125888508945,39,4,1,172762602840,0,2,35,1191589212,7,3201707396511,47,5,1,177589545294,0,2,39,-24134712270,15,3277526284077,51,4,1,172762602840,0,2,35,2615416809738,19,303275550264,55,5,1,172464705537,0,3] ++ ([51,1489486515,39,2615714707041,23,379094437830,63,6,1,177291647991,0,3,55,-28961654724,47,1787383818,31,454913325396,77,4,1,71289842415,0,1,13,2585560293874,79,5,1,76116784869,0,2,77,-24134712270,15,2762851941865,95,6,1,75818887566,0,2,79,1787383818,31,2940143589856,111,6] ++ [1,297897303,0,2,79,3353345171643,47,1063749887946,127,7,1,0,0,3,111,2085281121,95,530732212962,63,1241041535937])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,77,79,95,111,127],22,127,-5118245739749,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,244350342558,0,1669674282336,[],[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,77,79,95,111,127]⟩] [⟨1,244052445255,0,1669376385033,[(0, 297897303)],[1,3,5,7,13,15,19,23,31,35,39,47,51,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,244052445255,0,1669376385033,[(0, 297897303)],[2,3,7,15,19,23,31,35,39,47,51,55,63,79,95,111,127]⟩] (HAppend.hAppend [⟨3,248879387709,0,1679030269941,[(2, -9653884908),(1, -9653884908)],[3,7,15,19,23,31,35,39,47,51,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,243754547952,0,1663655750670,[(1, 2298883813977)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,248581490406,0,1678136578032,[(5, -14480827362),(3, 893691909)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,248581490406,0,1678136578032,[(5, -14480827362)],[13,15,31,47,63,77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,253408432860,0,1697444347848,[(13, -19307769816),(7, -19307769816)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,248581490406,0,1516844917992,[(3, 2615118912435)],[19,23,31,51,55,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,248283593103,0,1591174319043,[(19, 1191589212),(7, 2615416809738)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,253110535557,0,1695954861333,[(23, -24134712270),(15, 1489486515)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,173060500143,0,1042892046009,[(3, 3125888508945)],[35,39,47,51,55,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,172762602840,0,1041700456797,[(35, 1191589212),(7, 3201707396511)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,177589545294,0,1065835169067,[(39, -24134712270),(15, 3277526284077)],[47,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,172762602840,0,1213569367728,[(35, 2615416809738),(19, 303275550264)],[51,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,172464705537,0,1212079881213,[(51, 1489486515),(39, 2615714707041),(23, 379094437830)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,177291647991,0,1241041535937,[(55, -28961654724),(47, 1787383818),(31, 454913325396)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨17,71289842415,0,508384884510,[(13, 2585560293874)],[77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,76116784869,0,532519596780,[(77, -24134712270),(15, 2762851941865)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,75818887566,0,530732212962,[(79, 1787383818),(31, 2940143589856)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,297897303,0,2085281121,[(79, 3353345171643),(47, 1063749887946)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 2085281121),(95, 530732212962),(63, 1241041535937)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(21, 60, 13560380586619),(20, 14, 10630839198706),(19, 14, -5123964566816),(18, 5, -5218448368583),(17, 1, -247984561957),(16, 32, -39119268112417),(15, 14, -5957178620740),(14, 4, -3191007346652),(13, 9, -10491187282440),(12, 5, -7482881995582),(11, 2, -4003426436818),(10, 9, -26375745426027),(9, 5, -10263292948921),(8, 2, -5024965629838),(7, 4, -15997736861816),(6, 1, -2833544855831),(5, 3, -13086960926721),(4, 1, -2819064028469),(3, 2, -10255203454708),(2, 1, -5117947842446),(1, 1, -5117947842446),(0, 1, -5118245739749)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,79,[]⟩]
def hB001P00000_1 : List Nat := [1,64,65,69]
def hB001P00000_2 : List Nat := [104,105,107,121,122,137,138,144,148,149]
def batchB001 : List Choice := [⟨2,152,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,61,[1,30,53,59,60]⟩,⟨5,23,[]⟩]
def batchB004 : List Choice := [⟨7,15,[14]⟩,⟨13,14,[8]⟩,⟨15,12,[5]⟩,⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨35,11,[1,2,8]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,2,[]⟩,⟨79,3,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R07433

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07433

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07433

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07433

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07433

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11143416872479608775759496834279017807890010286072031863827645498024692117511019282863792535685568795564627809167867673321291861150301096396547873482041851021288464975766369244966325912442766545213565393563181409096409202848515692750736000695797681389627653898445443894832564089973556770518123867755324330727450696026795507068418888476446179213137797132181152306005107726024873857658352689106159421688509401526814620800855690338992008509105707966938060046333715893719606503962555058389128167053070923833236559219354126253153146061113023335865892169265307669)] 11 102577664820374930772946009767024642)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 8, 17649850298287130787745303133677350371995342012637885557441371177856547512579957692078144461677867223792922679220171563306824377534918431940228724608117686326052776762410991566029547812754814364130466580336811852246587064864472587284739034599072257058456519522582549)] 1 79),(Sparse.frame 126 [(1125899906842624, 16, 105109247654160003129937875308132054590597676665936355491271383570919071255929575659327273137241805523336182985432139591883475588656463385977686519277572298416274066089463405657243468160690353878587322516359952043812777278059331199629032588745895150749736541066647949750408787359245184397757971683886708290025333240383151361361847090421569412816244670287797535244182213075051841439386268335939011816436758904064717750932636273271509461238834832664877295099660626881572261441331121761146657500651831310687620410486059695881666450669589)] 7 5830865167148143130643),(Sparse.frame 127 [(562949953421312, 17, 11143416872479608775759496834279017807890010286072031863827645498024692117511019282863792535685568795564627809167867673321291861150301096396547873482041851021288464975766369244966325912442766545213565393563181409096409202848515692750736000695797681389627653898445443894832564089973556770518123867755324330727450696026795507068418888476446179213137797132181152306005107726024873857658352689106159421688509401526814620800855690338992008509105707966938060046333715893719606503962555058389128167053070923833236559219354126253153146061113023335865892169265307669)] 9 24456421094030125325428488199)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 152 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 56 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07433

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07433

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07433

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07433

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R07433

namespace NOTTKernel.R07433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,3,13],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07433
