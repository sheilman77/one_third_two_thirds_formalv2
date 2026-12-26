import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002135327031,[],[[94387051431700000,0,4,5],[542796596440700000,0,5,6],[315337672861600000,0,6,7],[6591551916100000,4,6,7],[20443563674900000000,25,7,20,173],[2669158790000000,1,0],[2669158790000000,1,1],[2669158790000000,1,2],[2669158790000000,1,3],[2669158790000000,1,4],[2669158790000000,1,5],[2669158790000000,1,6],[2669158790000000,1,7]]⟩
def wire : List Int := (([8,1,-6702178644056,21,0,0,0,411006600528,0,0,1,1,1,410739684649,0,1,0,266915879,2,1,1,410739684649,0,1,0,266915879,3,2,1,410472768770,0,2,2,533831758,1,533831758,5,2,1,410472768770,0,1,1,533831758,7,3,1,415004502686] ++ [0,2,5,-13595201748,3,-13595201748,15,4,1,414737586807,0,1,7,1067663516,23,4,1,414737586807,0,1,7,1067663516,31,5,1,419269320723,0,2,23,-22658669580,15,-22658669580,47,5,1,414470670928,0,1,15,945205093712,63,6,1,419002404844,0,2,47,-27190403496]) ++ ([31,1601495274,71,4,1,344023417852,0,1,7,5711890303743,79,5,1,343756501973,0,2,71,1334579395,15,5782871388577,87,5,1,343756501973,0,2,71,1334579395,23,5782871388577,95,6,1,348288235889,0,3,87,-27190403496,79,-27190403496,31,5853852473411,111,6,1,343489586094,0,2] ++ ([79,945472009591,47,425886509004,127,7,1,348021320010,0,3,111,-31722137412,95,1868411153,63,496867593838,159,6,1,71248000713,0,1,31,5241504648676,191,7,1,70981084834,0,2,159,1868411153,63,5589525968686,223,7,1,266915879,0,2,159,5924833558245,95,2436149240070,255,8,1,0] ++ [0,3,223,2135327032,191,567848678672,127,2784170560080])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255],21,255,-6702178644056,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,411006600528,0,3248254189017,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255]⟩] [⟨1,410739684649,0,3247987273138,[(0, 266915879)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,410739684649,0,3247987273138,[(0, 266915879)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255]⟩] [⟨3,410472768770,0,3247453441380,[(2, 533831758),(1, 533831758)],[3,7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,410472768770,0,3247453441380,[(1, 533831758)],[5,7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,415004502686,0,3261048643128,[(5, -13595201748),(3, -13595201748)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,414737586807,0,3259980979612,[(7, 1067663516)],[15,31,47,63,79,95,111,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,414737586807,0,3259980979612,[(7, 1067663516)],[23,31,63,87,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,419269320723,0,3282639649192,[(23, -22658669580),(15, -22658669580)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,414470670928,0,3178334931672,[(15, 945205093712)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,419002404844,0,3281038153918,[(47, -27190403496),(31, 1601495274)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,344023417852,0,2412428743001,[(7, 5711890303743)],[71,79,87,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,343756501973,0,2411094163606,[(71, 1334579395),(15, 5782871388577)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,343756501973,0,2411094163606,[(71, 1334579395),(23, 5782871388577)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,348288235889,0,2438284567102,[(87, -27190403496),(79, -27190403496),(31, 5853852473411)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,343489586094,0,2752448422668,[(79, 945472009591),(47, 425886509004)],[111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,348021320010,0,2784170560080,[(111, -31722137412),(95, 1868411153),(63, 496867593838)],[127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,71248000713,0,569717089825,[(31, 5241504648676)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,70981084834,0,567848678672,[(159, 1868411153),(63, 5589525968686)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,266915879,0,2135327032,[(159, 5924833558245),(95, 2436149240070)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 2135327032),(191, 567848678672),(127, 2784170560080)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,159,191,223]⟩
def initial : Sparse.Cells := [(20, 75, 58607628706836),(19, 24, 53210082743910),(18, 15, -16450860435285),(17, 6, -8970356733330),(16, 36, -86950711793517),(15, 9, -16153956221568),(14, 18, -17219248193490),(13, 6, -5798346783309),(12, 6, -5798346783309),(11, 3, -3009248383272),(10, 9, -57797447887047),(9, 3, -17306101022817),(8, 6, -40419384625386),(7, 3, -20141716303953),(6, 3, -20141716303953),(5, 3, -20144919294501),(4, 1, -6701377896419),(3, 2, -13402755792838),(2, 1, -6701911728177),(1, 1, -6701911728177),(0, 1, -6702178644056)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [154,156,157,161,162,164,165,166,168,169]
def batchB000 : List Choice := [⟨1,170,(HAppend.hAppend [] hB000P00000_2)⟩]
def hB001P00000_2 : List Nat := [114,116,117,121,122,124,125,126,128,129]
def batchB001 : List Choice := [⟨2,130,(HAppend.hAppend [] hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,90,[74,76,77,81,82,84,85,86,88,89]⟩]
def batchB003 : List Choice := [⟨5,90,[73,75,76,80,81,82,84,85,86,88,89]⟩]
def batchB004 : List Choice := [⟨7,59,[42,44,45,49,50,51,53,54,55,57,58]⟩,⟨15,32,[14,16,17,21,22,23,25,26,27,29,30,31]⟩]
def batchB006 : List Choice := [⟨23,32,[9,11,13,14,18,19,20,21,23,24,25,26,28,29,30,31]⟩,⟨31,31,[4,6,8,9,10,12,13,14,15,17,18,19,20,22,23,24,25,27,28,29,30]⟩,⟨47,10,[6,9]⟩,⟨63,7,[1,4,5,6]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def batchB016 : List Choice := [⟨159,44,[1,2,3,4,6,7,8,9,10,11,13,14,15,16,17,18,20,21,22,23,24,25,26,28,29,30,31,32,33,34,36,37,38,39,40,41,42,43]⟩,⟨191,7,[1,2,3,4,5,6]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB006 batchB016)))⟩
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 114454393743874267770722445752509976606510700914016949538545660750777528150340141516298174579564533839485336844571755735682452702815282802109642361182750957268287433123592181328234435740250161576345900298298846234544383786852303022560868249482923816974114528547432621724179263526804773359278070184958628303409529443852665349082788874624262580821357668601093602382020338051984922750175693736273952959657858930184263729163567554039374522649121821941621577032505461745816175044253040266727972965645316902916871611058321895474999038579409399246960346231044818926320677779464068437481110670991124809633859356365103487224163076588376248656089162444820)] 11 248032972722416509659916878049449985)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 17, 10219177617815282931795037827642047778948896712391213898524198159997987435289636188935012383721012874316200717123325640779630542885752719650251759065236244634973755697843854284421094140734987732373703090523412597264240723290193409234665949011112927381555163764774794705007978992248516175153487294690473646082550156643191339239459196989770262195856740851785358456582458905782238153222953327106148513491523778145921011419747231800465128208187083278345780317725568464354883588226323867305358664898092264770234021409439647479063419062046290603337874733575833978444839112857436987714731860713356165140)] 6 5729687437593065487),(Sparse.frame 127 [(2251799813685248, 19, 114454393743874267770722445752509976606510700914016949538545660750777528150340141516298174579564533839485336844571755735682452702815282802109642361182750957268287433123592181328234435740250161576345900298298846234544383786852303022560868249482923816974114528547432621724179263526804773359278070184958628303409529443852665349082788874624262580821357668601093602382020338051984922750175693736273952959657858930184263729163567554039374522649121821941621577032505461745816175044253040266727972965645316902916871611058321895474999038579409399246960346231044818926320677779464068437481110670991124809633859356365103487224163076588376248656089162444820)] 8 28874838343171462144227335)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 170 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 74 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 11021557208900728183406121093710587445115777307823413774787367920907519294976120249652242690631555375456184127391433266454394793791192306942228063627077828357780907053901808605094640610007146566669903524483597965931755093008218831736096420175646113864270663164251822129009357561457146333140157370734579135570872054053207492898554484181019339446010677024244033300188682781184599672823653475157702638191244649250416571211614964008996511611934945885996209866193021584629319004706272072367144645260640628174691603647469864821516435790491303235681182360974832549400282183136217121392791254768057219411928476387692564)] 10 121109849962117436357381288105986)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 12, 43740137428367748089452875196585044173260479207532519786047313252445036905581946227388851511885464386782936185107519851090070864685442297440468616968152291294230028313487250180510885131715119853160699362621166404900713801490277048956289715952587468816426778183362021605288334103350388474554667800767871501645352609594751637290828481772579733304511691202760950332391940071118947252926621917273346267233970532519956)] 4 1366063937567),(Sparse.frame 127 [(2251799813685248, 18, 11021557208900728183406121093710587445115777307823413774787367920907519294976120249652242690631555375456184127391433266454394793791192306942228063627077828357780907053901808605094640610007146566669903524483597965931755093008218831736096420175646113864270663164251822129009357561457146333140157370734579135570872054053207492898554484181019339446010677024244033300188682781184599672823653475157702638191244649250416571211614964008996511611934945885996209866193021584629319004706272072367144645260640628174691603647469864821516435790491303235681182360974832549400282183136217121392791254768057219411928476387692564)] 6 6884297929566255127)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 130 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 34 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB006 passB016)))
end NOTTKernel.R07688

namespace NOTTKernel.R07688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07688
