import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,27,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002283275905,[],[[421855475458100000,0,2,3],[486922896603700000,0,3,4],[58730084471000000,0,6,7],[2285523175110000000,1,6],[969339361380000000,1,7],[2854094880000000,1,0],[2854094880000000,1,1],[2854094880000000,1,2],[2854094880000000,1,3],[2854094880000000,1,4],[2854094880000000,1,5]]⟩
def wire : List Int := (([8,2,-6054897286766,24,0,0,0,327198710577,0,0,1,1,0,326913301089,0,1,0,285409488,2,1,1,326913301089,0,1,0,285409488,3,2,1,326627891601,0,2,2,570818976,1,570818976,5,2,1,326627891601,0,1,1,570818976,7,3,1,326342482113] ++ [0,2,5,856228464,3,856228464,9,2,1,326627891601,0,1,1,4219125573557,11,3,1,326342482113,0,2,9,856228464,3,4219410983045,13,3,1,326342482113,0,2,9,856228464,5,856228464,15,4,1,326057072625,0,3,13,1141637952,11,1141637952,7,1141637952,19,3]) ++ ([1,326342482113,0,1,3,4870085194501,23,4,1,326057072625,0,2,19,1141637952,7,4870370603989,27,4,1,326057072625,0,2,19,4219696392533,11,1141637952,31,5,1,325771663137,0,3,27,1427047440,23,1427047440,15,1427047440,39,4,1,326057072625,0,1,7,1141637952,47,5] ++ ([1,325771663137,0,2,39,1427047440,15,1427047440,55,5,1,325771663137,0,2,39,4870656013477,23,1427047440,63,6,1,325486253649,0,3,55,1712456928,47,1712456928,31,1712456928,91,5,1,97504755114,0,1,27,1142761587555,95,6,1,97219345626,0,2,91,1712456928,31,1371313905066] ++ [127,7,1,96933936138,0,2,95,1997866416,63,1599866222577,183,6,1,228837726999,0,1,55,1168904461538,191,7,1,228552317511,0,2,183,1997866416,63,1265838397676,255,8,1,0,0,2,191,1828418540088,127,775471489104])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,183,191,255],24,255,-6054897286766,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,327198710577,0,2153064402906,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,183,191,255]⟩] [⟨1,326913301089,0,2152778993418,[(0, 285409488)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,326913301089,0,2152778993418,[(0, 285409488)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,326627891601,0,2152208174442,[(2, 570818976),(1, 570818976)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,326627891601,0,2152208174442,[(1, 570818976)],[5,7,13,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,326342482113,0,2151351945978,[(5, 856228464),(3, 856228464)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,326627891601,0,1923941266419,[(1, 4219125573557)],[9,11,13,15,27,31,47,63,91,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,326342482113,0,1923085037955,[(9, 856228464),(3, 4219410983045)],[11,15,27,31,47,63,91,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,326342482113,0,2151351945978,[(9, 856228464),(5, 856228464)],[13,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,326057072625,0,2150210308026,[(13, 1141637952),(11, 1141637952),(7, 1141637952)],[15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,326342482113,0,2151351945978,[(3, 4870085194501)],[19,23,27,31,55,63,91,95,127,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,326057072625,0,2150210308026,[(19, 1141637952),(7, 4870370603989)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,326057072625,0,1921943400003,[(19, 4219696392533),(11, 1141637952)],[27,31,63,91,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,325771663137,0,2148783260586,[(27, 1427047440),(23, 1427047440),(15, 1427047440)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,326057072625,0,2378477216049,[(7, 1141637952)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,325771663137,0,2377050168609,[(39, 1427047440),(15, 1427047440)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,325771663137,0,2377050168609,[(39, 4870656013477),(23, 1427047440)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,325486253649,0,2375337711681,[(55, 1712456928),(47, 1712456928),(31, 1712456928)],[63,127,191,255]⟩] (List.replicate 27 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,97504755114,0,779181812448,[(27, 1142761587555)],[91,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,97219345626,0,777469355520,[(91, 1712456928),(31, 1371313905066)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,96933936138,0,775471489104,[(95, 1997866416),(63, 1599866222577)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨21,228837726999,0,1830416406504,[(55, 1168904461538)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,228552317511,0,1828418540088,[(183, 1997866416),(63, 1265838397676)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 1828418540088),(127, 775471489104)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,183,191]⟩
def initial : Sparse.Cells := [(23, 105, 37058227659985),(22, 45, -49177648227686),(21, 8, -99861734968),(20, 60, -42571247762529),(19, 23, -5882458787388),(18, 5, 6284823683324),(17, 37, -95929790138058),(16, 8, -9451097427272),(15, 11, -49682558570582),(14, 3, -18156129575658),(13, 18, -36859495046540),(12, 5, 571015745549),(11, 5, -5914071129245),(10, 2, -2367911727602),(9, 8, -31542126516764),(8, 2, -7887814905095),(7, 3, -5503890225771),(6, 1, -1835486303721),(5, 3, -18159554489514),(4, 1, -6054041058302),(3, 2, -12108082116604),(2, 1, -6054611877278),(1, 1, -6054611877278),(0, 1, -6054897286766)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,65,[]⟩]
def batchB001 : List Choice := [⟨3,38,[]⟩]
def hB002P00000_1 : List Nat := [1,30,31,44,47,49,57,60,65,68,70,81,84,96]
def hB002P00000_2 : List Nat := [99,116,117,118,131,132,136,138,143,146,151,152,155,157,158,160,171,172,175,177,178,183,186,189,190]
def hB002P00000_3 : List Nat := [193,195,196,198,199,210,213,221,224,231,237]
def batchB002 : List Choice := [⟨5,242,(HAppend.hAppend hB002P00000_1 (HAppend.hAppend hB002P00000_2 hB002P00000_3))⟩]
def batchB003 : List Choice := [⟨7,27,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,23,[]⟩,⟨15,13,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,9,[]⟩]
def batchB013 : List Choice := [⟨47,6,[1]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB013)))⟩
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 16689045802465997050287236468969926384158681727006154414720415993562101607614022543488947394362017252053286812998632837658915688519203295275293987409116925600468584199797216152816571193235065437172490205304195164451106743836086339473584720778210320350744364845278957821314333712844704751118545368569193912559498234284026008945250446579712803270517507550662310717731583395918087587691925132974248436055764129096059433637866868501161818830275955735390147364077323584517452940884132803782161185770844183)] 12 337747267927781521921144327426902341637)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 3, 120179170925396641084368525881885359637335763314203761352750621783304973906530906776881975438716518423)] 2 260191),(Sparse.frame 126 [(2251799813685248, 15, 8448892379004857276669711654318206519349341031276826958199313688683138457587573286640532157598195842323451596285745361179268721153801704488012962836485040177124880239093490210933570055063699150235932890708286308796239699827929212072955827098647343109058066995664666088677581059465413819915005708607355019214098011917216234416161404841576498194931444461182056803090712430228405053801416829351643875364216954020204167553809609224459460597906376652346166681450214921618590643759558410943037076565198197046763543)] 1 127),(Sparse.frame 127 [(1125899906842624, 15, 16689045802465997050287236468969926384158681727006154414720415993562101607614022543488947394362017252053286812998632837658915688519203295275293987409116925600468584199797216152816571193235065437172490205304195164451106743836086339473584720778210320350744364845278957821314333712844704751118545368569193912559498234284026008945250446579712803270517507550662310717731583395918087587691925132974248436055764129096059433637866868501161818830275955735390147364077323584517452940884132803782161185770844183)] 11 164915658167862071250558753626417159)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB002P00000_2 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 3, 109814775529377108910148368433907865257238705929054230935869246192652764292164165489956681811767058455)] 1 127),(Sparse.frame 126 [(2251799813685248, 9, 14947171694588638424924912981921031912932373561097670206563616615781745736284705949478822844802888320769608806478228474469678577505367582259239181745084157564144968549245119208863754798657275485593380473924627490428132363572313564741396940489568841657703699383461649232049974306514328160243872907718590487)] 1 127),(Sparse.frame 127 [(1125899906842624, 15, 16689045802465997050287236468969926384158681727006154414720415993562101607614022543488947394362017252053286812998632837658915688519203295275293987409116925600468584199797216152816571193235065437172490205304195164451106743836086339473584720778210320350744364845278957821314333712844704751118545368569193912559498234284026008945250446579712803270517507550662310717731583395918087587691925132974248436055764129096059433637866868501161818830275955735390147364077323584517452940884132803782161185770844183)] 9 39318956891980665028228462607)]
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 sB002P00000_2 192 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 sB002P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_3 : Sparse.Segment view sB002P00000_2 192 hB002P00000_3 [] 242 :=
  FilterStep.segment view sB002P00000_2 192 hB002P00000_3 [] 50 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 (Sparse.join passB002P00000_2 passB002P00000_3))
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB013)))
end NOTTKernel.R02967

namespace NOTTKernel.R02967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,27,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02967
