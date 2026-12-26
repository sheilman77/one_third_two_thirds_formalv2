import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,15,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002082400121,[],[[265163910335700000,0,2,3],[246531124008400000,0,3,4],[273723759557700000,0,4,5],[199021343989400000,0,5,6],[1558589211040000000,1,7],[2603000150000000,1,0],[2603000150000000,1,1],[2603000150000000,1,2],[2603000150000000,1,3],[2603000150000000,1,4],[2603000150000000,1,5],[2603000150000000,1,6]]⟩
def wire : List Int := (([8,2,-4753682708242,26,0,0,0,157681021209,0,0,1,1,0,157420721194,0,1,0,260300015,2,1,1,157420721194,0,1,0,260300015,3,2,1,157160421179,0,2,2,520600030,1,520600030,5,2,1,157160421179,0,1,1,520600030,7,3,1,156900121164] ++ ([0,2,5,780900045,3,780900045,9,2,1,157160421179,0,1,1,2652159703387,11,3,1,156900121164,0,2,9,780900045,3,2652420003402,13,3,1,156900121164,0,2,9,780900045,5,780900045,15,4,1,156639821149,0,3,13,1041200060,11,1041200060,7,1041200060,19,3] ++ [1,156900121164,0,1,3,2466092140129,23,4,1,156639821149,0,2,19,1041200060,7,2466352440144,27,4,1,156639821149,0,2,19,2652680303417,11,1041200060,31,5,1,156379521134,0,3,27,1301500075,23,1301500075,15,1301500075,37,3,1,156900121164,0,1,5,2738018495622,39,4])) ++ ([1,156639821149,0,2,37,1041200060,7,2738278795637,45,4,1,156639821149,0,2,37,1041200060,13,2738278795637,47,5,1,156379521134,0,3,45,1301500075,39,1301500075,15,2738539095652,55,5,1,156379521134,0,2,39,2466612740159,23,1301500075,63,6,1,156119221119,0,3,55,1561800090] ++ ([47,1561800090,31,1561800090,79,5,1,156379521134,0,1,15,1991514939969,95,6,1,156119221119,0,2,79,1561800090,31,1991775239984,111,6,1,156119221119,0,2,79,2738799395667,47,1561800090,127,7,1,155858921104,0,3,111,1822100105,95,1822100105,63,1822100105,223,7,1,260300015] ++ [0,1,95,1091012447728,255,8,1,0,0,2,223,2082400120,127,1246871368832])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,223,255],26,255,-4753682708242,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,157681021209,0,1254159769252,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨1,157420721194,0,1253899469237,[(0, 260300015)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,223,255]⟩] [⟨2,157420721194,0,1253899469237,[(0, 260300015)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend [⟨3,157160421179,0,1253378869207,[(2, 520600030),(1, 520600030)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,157160421179,0,1253378869207,[(1, 520600030)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,156900121164,0,1252597969162,[(5, 780900045),(3, 780900045)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,157160421179,0,1253378869207,[(1, 2652159703387)],[9,11,13,15,27,31,45,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,156900121164,0,1252597969162,[(9, 780900045),(3, 2652420003402)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,156900121164,0,1252597969162,[(9, 780900045),(5, 780900045)],[13,15,31,45,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,156639821149,0,1251556769102,[(13, 1041200060),(11, 1041200060),(7, 1041200060)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,156900121164,0,1252597969162,[(3, 2466092140129)],[19,23,27,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,156639821149,0,1251556769102,[(19, 1041200060),(7, 2466352440144)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,156639821149,0,1251556769102,[(19, 2652680303417),(11, 1041200060)],[27,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,156379521134,0,1250255269027,[(27, 1301500075),(23, 1301500075),(15, 1301500075)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,156900121164,0,1252597969162,[(5, 2738018495622)],[37,39,45,47,55,63,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,156639821149,0,1251556769102,[(37, 1041200060),(7, 2738278795637)],[39,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,156639821149,0,1251556769102,[(37, 1041200060),(13, 2738278795637)],[45,47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,156379521134,0,1250255269027,[(45, 1301500075),(39, 1301500075),(15, 2738539095652)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,156379521134,0,1250255269027,[(39, 2466612740159),(23, 1301500075)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,156119221119,0,1248693468937,[(55, 1561800090),(47, 1561800090),(31, 1561800090)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,156379521134,0,1094656647938,[(15, 1991514939969)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,156119221119,0,1093094847848,[(79, 1561800090),(31, 1991775239984)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,156119221119,0,1248693468937,[(79, 2738799395667),(47, 1561800090)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,155858921104,0,1246871368832,[(111, 1822100105),(95, 1822100105),(63, 1822100105)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,260300015,0,2082400120,[(95, 1091012447728)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 2082400120),(127, 1246871368832)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(25, 117, 24776690664743),(24, 26, 8386733496299),(23, 91, -97129479798388),(22, 23, -6466053234685),(21, 26, -19979590144629),(20, 8, -11469961731556),(19, 42, -70849647528629),(18, 9, -9611252329089),(17, 15, -16929913669815),(16, 3, -3389887234188),(15, 4, -8055368450060),(14, 1, -2014883312575),(13, 18, -44374077133505),(12, 5, -5566580543507),(11, 5, -11428842340040),(10, 2, -4573619336136),(9, 8, -27402081251308),(8, 2, -6852602712947),(7, 3, -6301445414385),(6, 1, -2101262704840),(5, 3, -14256362724456),(4, 1, -4752901808197),(3, 2, -9505803616394),(2, 1, -4753422408227),(1, 1, -4753422408227),(0, 1, -4753682708242)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,129,[]⟩]
def batchB001 : List Choice := [⟨3,77,[]⟩]
def batchB002 : List Choice := [⟨5,100,[]⟩]
def batchB003 : List Choice := [⟨7,41,[]⟩,⟨9,29,[]⟩,⟨11,17,[]⟩]
def batchB006 : List Choice := [⟨13,23,[]⟩,⟨15,11,[]⟩,⟨19,18,[]⟩,⟨23,10,[]⟩,⟨27,8,[]⟩,⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,1,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩]
def batchB017 : List Choice := [⟨63,1,[]⟩,⟨79,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB017)))⟩
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 608374843079003891929384949076438060068247393471819348798267029737323974471076786038035848337028518406659009417756741824365093525845811876197965407371447748474139448425130164630399542131256965884246778430865847491715771361387191944571065248122579265111599942008607157568366984434822097468075080621396878784458814331416795019221365546938801919894475795366556049209760657717164103450629482878321167836532511976083437788192143911954715672282633859745420179439606138356485860620238461640120114005352640672577940357607908201475464090661047860458791662857992380392139842796407094703694844343147821991225042435024421231188076577441180557337)] 14 881222586243929673275183774789403056143341570)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 12, 1315069987767480189618355382592736825787636416649349393671978558920667528628628827821808304288776525007772059622599842707612419973948467591962419617596454136085529618664979830940448595600727355975646919439987006212902274139542844607662827082418562135752820681802207987839843417901382525246230607318882317214270128722489988051267016645486061321410555231872784600807564717485090111943653931043321944529399833)] 4 541363075099),(Sparse.frame 127 [(1125899906842624, 19, 608374843079003891929384949076438060068247393471819348798267029737323974471076786038035848337028518406659009417756741824365093525845811876197965407371447748474139448425130164630399542131256965884246778430865847491715771361387191944571065248122579265111599942008607157568366984434822097468075080621396878784458814331416795019221365546938801919894475795366556049209760657717164103450629482878321167836532511976083437788192143911954715672282633859745420179439606138356485860620238461640120114005352640672577940357607908201475464090661047860458791662857992380392139842796407094703694844343147821991225042435024421231188076577441180557337)] 10 50091704579468209503555941341199)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 129 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 33 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 234324193558824461536543878197970944637117544711677065158261108183406396076719708826080357497331134841767320788285819678703828620156487461653234348392397201140694792468064733416054399610407175079260041518769326002280417506353260179556648687991507629499252851385150434803954409419049575248079381825021628436200681958417125564447526766969458304019168617627483377061296587989524107432259455411769875336787481910310433045077945434954915153783935115889240720235302368222776231002320708680627530793757603342510430532332180131086817591850227318336902063467159005133508636947108782154735856467706534943121433)] 13 430284465939420643898621233282623020742661)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 234324193558824461536543878197970944637117544711677065158261108183406396076719708826080357497331134841767320788285819678703828620156487461653234348392397201140694792468064733416054399610407175079260041518769326002280417506353260179556648687991507629499252851385150434803954409419049575248079381825021628436200681958417125564447526766969458304019168617627483377061296587989524107432259455411769875336787481910310433045077945434954915153783935115889240720235302368222776231002320708680627530793757603342510430532332180131086817591850227318336902063467159005133508636947108782154735856467706534943121433)] 4 678869186607)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 100 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB017)))
end NOTTKernel.R02432

namespace NOTTKernel.R02432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,15,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02432
