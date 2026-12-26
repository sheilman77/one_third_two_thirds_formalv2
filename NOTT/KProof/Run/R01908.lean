import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,7,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006296060168,[],[[231059970174700000,0,3,4],[482411315069800000,0,4,5],[200726274345300000,0,5,6],[42901220205100000,4,5,6],[4297992095720000000,1,7],[7870075210000000,1,0],[7870075210000000,1,1],[7870075210000000,1,2],[7870075210000000,1,3],[7870075210000000,1,4],[7870075210000000,1,5],[7870075210000000,1,6]]⟩
def wire : List Int := (([8,2,-6936283544762,30,0,0,0,435308262217,0,0,1,1,0,434521254696,0,1,0,787007521,2,1,1,434521254696,0,1,0,787007521,3,2,1,433734247175,0,2,2,1574015042,1,1574015042,5,2,1,464966335485,0,1,1,-60890161578,7,3,1,495411416274] ++ ([0,2,5,-91335242367,3,-185031507297,9,2,1,433734247175,0,1,1,1574015042,11,3,1,432947239654,0,2,9,2361022563,3,2361022563,13,3,1,464179327964,0,2,9,-91335242367,5,2361022563,15,4,1,494624408753,0,3,13,-121780323156,11,-246708676396,7,3148030084,18,2] ++ [1,433734247175,0,1,2,2312173716789,19,3,1,432947239654,0,2,18,2361022563,3,2312960724310,23,4,1,494624408753,0,2,19,-246708676396,7,2313747731831,27,4,1,432160232133,0,2,19,3148030084,11,3148030084,31,5,1,493837401232,0,3,27,-308385845495,23,3935037605,15,3935037605])) ++ (([37,3,1,3935037604,0,1,5,6207207044341,39,4,1,34380118393,0,2,37,-121780323156,7,6668238342222,45,4,1,3148030083,0,2,37,3148030084,13,6668238342222,47,5,1,33593110872,0,3,45,-152225403945,39,3935037605,15,7129269640103,55,5,1,33593110872,0,2,39,2314534739352] ++ [23,2305156489405,63,6,1,32806103351,0,3,55,4722045126,47,4722045126,31,2766187787286,71,4,1,892404522495,0,1,7,419290318569,79,5,1,891617514974,0,2,71,3935037605,15,22297212348,87,5,1,891617514974,0,2,71,2314534739352,23,22297212348,95,6,1,890830507453,0,3]) ++ ([87,4722045126,79,4722045126,31,-374695893873,103,5,1,431373224614,0,2,71,7129269640103,39,-1984965531105,111,6,1,430586217093,0,3,103,4722045126,79,7590300937984,47,-2381958637326,119,6,1,430586217093,0,3,103,2315321746873,87,2766187787286,55,-2381958637326,127,7,1,429799209572,0,4,119,5509052647] ++ [111,5509052647,95,3227219085167,63,-2778951743547,255,8,1,0,0,1,127,3438393676576])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,255],30,255,-6936283544762,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,435308262217,0,3125113950030,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,434521254696,0,3124326942509,[(0, 787007521)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,255]⟩] [⟨2,434521254696,0,3124326942509,[(0, 787007521)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,433734247175,0,3122752927467,[(2, 1574015042),(1, 1574015042)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,464966335485,0,3310145457327,[(1, -60890161578)],[5,7,13,15,23,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,495411416274,0,3432712788004,[(5, -91335242367),(3, -185031507297)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,433734247175,0,3122752927467,[(1, 1574015042)],[9,11,13,15,27,31,45,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,432947239654,0,3120391904904,[(9, 2361022563),(3, 2361022563)],[11,15,27,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,464179327964,0,3307784434764,[(9, -91335242367),(5, 2361022563)],[13,15,31,45,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,494624408753,0,3429564757920,[(13, -121780323156),(11, -246708676396),(7, 3148030084)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,433734247175,0,2724972813727,[(2, 2312173716789)],[18,19,23,27,31,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend [⟨11,432947239654,0,2722611791164,[(18, 2361022563),(3, 2312960724310)],[19,23,27,31,55,63,87,95,119,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,494624408753,0,2969320467560,[(19, -246708676396),(7, 2313747731831)],[23,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,432160232133,0,3117243874820,[(19, 3148030084),(11, 3148030084)],[27,31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,493837401232,0,3425629720315,[(27, -308385845495),(23, 3935037605),(15, 3935037605)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,3935037604,0,515086604294,[(5, 6207207044341)],[37,39,45,47,55,63,103,111,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,34380118393,0,668099015760,[(37, -121780323156),(7, 6668238342222)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3148030083,0,511938574210,[(37, 3148030084),(13, 6668238342222)],[45,47,63,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,33593110872,0,664163978155,[(45, -152225403945),(39, 3935037605),(15, 7129269640103)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,33593110872,0,664163978155,[(39, 2314534739352),(23, 2305156489405)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,32806103351,0,659441933029,[(55, 4722045126),(47, 4722045126),(31, 2766187787286)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,892404522495,0,6674269844474,[(7, 419290318569)],[71,79,87,95,103,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,891617514974,0,6670334806869,[(71, 3935037605),(15, 22297212348)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,891617514974,0,6210090516509,[(71, 2314534739352),(23, 22297212348)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,890830507453,0,6665612761743,[(87, 4722045126),(79, 4722045126),(31, -374695893873)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,431373224614,0,3448624774349,[(71, 7129269640103),(39, -1984965531105)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,430586217093,0,3443902729223,[(103, 4722045126),(79, 7590300937984),(47, -2381958637326)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,430586217093,0,3443902729223,[(103, 2315321746873),(87, 2766187787286),(55, -2381958637326)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,429799209572,0,3438393676576,[(119, 5509052647),(111, 5509052647),(95, 3227219085167),(63, -2778951743547)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨29,0,0,0,[(127, 3438393676576)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(29, 144, 87197235730547),(28, 144, -407931453696397),(27, 26, -41676296324018),(26, 33, -42267451681605),(25, 7, -8851687199728),(24, 40, -248903808524102),(23, 9, -41977769779867),(22, 11, -76991416758028),(21, 3, -20067759044471),(20, 45, -79444866219910),(19, 10, -8130195284848),(18, 15, -4221332797665),(17, 3, -1468838380772),(16, 4, -2231874951146),(15, 1, -789179654478),(14, 20, -122535145011267),(13, 6, -34638681712071),(12, 6, -28987398227540),(11, 3, -13862885393667),(10, 1, -4623322820452),(9, 8, -57113840525156),(8, 2, -14019283440822),(7, 3, -20794684498908),(6, 1, -6933922522199),(5, 3, -21325630000178),(4, 1, -6996386698819),(3, 2, -13867845044398),(2, 1, -6935496537241),(1, 1, -6935496537241),(0, 1, -6936283544762)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,153,[]⟩]
def batchB001 : List Choice := [⟨3,85,[]⟩]
def batchB002 : List Choice := [⟨5,60,[]⟩,⟨7,32,[]⟩]
def batchB004 : List Choice := [⟨9,65,[]⟩,⟨11,28,[]⟩]
def batchB006 : List Choice := [⟨13,22,[]⟩,⟨15,12,[]⟩,⟨18,37,[]⟩]
def batchB009 : List Choice := [⟨19,27,[]⟩,⟨23,14,[]⟩,⟨27,8,[]⟩,⟨31,4,[]⟩,⟨37,9,[]⟩,⟨39,4,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB006 batchB009)))⟩
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 23, 48393526087678573219214466213164501196185768523686766352811609629889069801460253016396358291309634057088042221383384019765370252586547544402391660266869144938471803352051657814380124730155052977084075944162771547788069930061894953493467789069322041635583112589818113111618453340205775525782518030511998193957930570997518081836677446691722523362655830407069195131966639441036459752895179936621206907078000579328128371546394480028868982998510155551412977567896120801286632302069832215605777410333473165988640715707262109267214081448952091089044208215994486732667041585239319569271303319378814014952538514646145939537009881780992111124307664265899725843429636288611864824467064156091255847295011802339087349571716600107706778412028239440848517992310710849622173208699784734474333180470034062680093)] 14 702773047234681209902905384643763387949389826)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 17, 37001460086875161876740922459296568506098097363898293296583733178640127111941460778606614610623836083984030305742097531702937296812158496344012437250067092485962672477139669540761606244185587472977516097515222473451884634361482661359828523405368576985991734209709811013808872037334233353005561109977394103876203114649267150451276883441532164123324784697048920499769344853874999545962663615770839253394723141479122114333201483437877079971832551218468047040348503201760870631452974659674525034270093129617470927264496623056494254769256980330754903208349120382369110474409635412617213024587260821533)] 1 63),(Sparse.frame 127 [(4503599627370496, 23, 48393526087678573219214466213164501196185768523686766352811609629889069801460253016396358291309634057088042221383384019765370252586547544402391660266869144938471803352051657814380124730155052977084075944162771547788069930061894953493467789069322041635583112589818113111618453340205775525782518030511998193957930570997518081836677446691722523362655830407069195131966639441036459752895179936621206907078000579328128371546394480028868982998510155551412977567896120801286632302069832215605777410333473165988640715707262109267214081448952091089044208215994486732667041585239319569271303319378814014952538514646145939537009881780992111124307664265899725843429636288611864824467064156091255847295011802339087349571716600107706778412028239440848517992310710849622173208699784734474333180470034062680093)] 11 81813550465121074801183466874501131)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 153 :=
  Sparse.segment view sB000P00000_1 96 [] [] 57 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB006 passB009)))
end NOTTKernel.R01908

namespace NOTTKernel.R01908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,7,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01908
