import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,9,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015139890497,[],[[33462346283260000,7,2,3],[91040907051800000,4,4,5],[95847074458500000,4,5,6],[1948431205857000000000,5,3,6],[23581666533660000000,1,7],[480180183661000000000,5,6,7],[18924863120000000,1,0],[18924863120000000,1,1],[18924863120000000,1,2],[18924863120000000,1,3],[18924863120000000,1,4],[18924863120000000,1,5],[18924863120000000,1,6]]⟩
def wire : List Int := (([8,2,-20301840545427,28,0,0,0,2371414057546,0,0,1,1,0,5149659393962,0,1,0,-2778245336416,2,1,1,2369521571234,0,1,0,1892486312,3,2,1,5214044687984,0,2,2,-5689046233500,1,-128770588044,5,2,1,969825662454,0,1,1,8359667463016,7,3,1,1170265407016] ++ ([0,2,5,-601319233686,3,12131337842904,9,2,1,5147095978129,0,1,1,5126831666,11,3,1,5211481272151,0,2,9,-193155882066,3,7690247499,13,3,1,967262246621,0,2,9,12539501194524,5,7690247499,15,4,1,1167701991183,0,3,13,-801758978248,11,16175117123872,7,10253663332,19,3] ++ [1,4235465350821,0,1,3,2935738011489,23,4,1,191686069853,0,2,19,16175117123872,7,3914317348652,27,4,1,4232901934988,0,2,19,10253663332,11,3914317348652,31,5,1,189122654020,0,3,27,20218896404840,23,12817079165,15,4892896685815,39,4,1,984256796098,0,1,7,744034443672,47,5])) ++ ([1,981693380265,0,2,39,12817079165,15,930043054590,55,5,1,5677458935,0,2,39,4892896685815,23,930043054590,63,6,1,3114043102,0,3,55,15380494998,47,5871476022978,31,1116051665508,73,3,1,7021968404732,0,1,9,-5624617279809,75,4,1,7086353698754,0,2,73,-257541176088,11,-7499489706412] ++ ([77,4,1,2842134673224,0,2,73,16719334926032,13,-7499489706412,79,5,1,3042574417786,0,3,77,-1002198722810,75,20218896404840,15,-9374362133015,91,5,1,6107774361591,0,2,75,4892896685815,27,-9374362133015,95,6,1,2063995080623,0,3,91,24262675685808,79,5871476022978,31,-11249234559618,111,6,1,2856565806868] ++ [0,2,79,1116051665508,47,-11249234559618,127,7,1,1877986469705,0,3,111,6850055360141,95,1302060276426,63,-13124106986221,239,7,1,978579337163,0,1,111,13145905287935,255,8,1,0,0,2,239,7828634697304,127,15023891757640])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,239,255],28,255,-20301840545427,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2371414057546,0,11739628562573,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,239,255]⟩] (HAppend.hAppend [⟨1,5149659393962,0,14517873898989,[(0, -2778245336416)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,239,255]⟩] [⟨2,2369521571234,0,13201817279063,[(0, 1892486312)],[2,3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,5214044687984,0,18890863512563,[(2, -5689046233500),(1, -128770588044)],[3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,969825662454,0,6158206435973,[(1, 8359667463016)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1170265407016,0,6759525669659,[(5, -601319233686),(3, 12131337842904)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5147095978129,0,19646475339018,[(1, 5126831666)],[9,11,13,15,27,31,47,63,73,75,77,79,91,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5211481272151,0,24083850246614,[(9, -193155882066),(3, 7690247499)],[11,15,27,31,47,63,75,79,91,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,967262246621,0,7106974144494,[(9, 12539501194524),(5, 7690247499)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1167701991183,0,7908733122742,[(13, -801758978248),(11, 16175117123872),(7, 10253663332)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,4235465350821,0,19020325444879,[(3, 2935738011489)],[19,23,27,31,55,63,91,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,191686069853,0,2845208321007,[(19, 16175117123872),(7, 3914317348652)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4232901934988,0,23234732841767,[(19, 10253663332),(11, 3914317348652)],[27,31,63,91,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,189122654020,0,3015836436927,[(27, 20218896404840),(23, 12817079165),(15, 4892896685815)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,984256796098,0,6808061952232,[(7, 744034443672)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,981693380265,0,7771260794397,[(39, 12817079165),(15, 930043054590)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,5677458935,0,1915165266417,[(39, 4892896685815),(23, 930043054590)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3114043102,0,1899784771419,[(55, 15380494998),(47, 5871476022978),(31, 1116051665508)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,7021968404732,0,37807727853969,[(9, -5624617279809)],[73,75,77,79,91,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,7086353698754,0,42309488055587,[(73, -257541176088),(11, -7499489706412)],[75,79,91,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,2842134673224,0,21088392927937,[(73, 16719334926032),(13, -7499489706412)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3042574417786,0,22090591650747,[(77, -1002198722810),(75, 20218896404840),(15, -9374362133015)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,6107774361591,0,40588627719874,[(75, 4892896685815),(27, -9374362133015)],[91,95,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,2063995080623,0,16325952034066,[(91, 24262675685808),(79, 5871476022978),(31, -11249234559618)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2856565806868,0,20974539985239,[(79, 1116051665508),(47, -11249234559618)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1877986469705,0,15023891757640,[(111, 6850055360141),(95, 1302060276426),(63, -13124106986221)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨26,978579337163,0,7828634697304,[(111, 13145905287935)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 7828634697304),(127, 15023891757640)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,239]⟩
def initial : Sparse.Cells := [(27, 131, 185538446290021),(26, 26, -151018946794488),(25, 105, -1444495743597595),(24, 26, -492812484280798),(23, 42, -509737423088486),(22, 9, -255219896313523),(21, 15, -264262575832825),(20, 3, -52227406843759),(19, 4, -123906171825057),(18, 1, -28699576329986),(17, 37, -189141848711692),(16, 8, -58186005242827),(15, 11, -121549103274795),(14, 3, -38024809398191),(13, 18, -94204950385956),(12, 5, -104013500566651),(11, 5, -39490101175031),(10, 2, -43326374739524),(9, 8, -91003089550819),(8, 2, -25248186026981),(7, 3, -72450585199747),(6, 1, -23074959050177),(5, 3, -40256912729207),(4, 1, -14720418418827),(3, 2, -49197850762502),(2, 1, -20299948059115),(1, 1, -23080085881843),(0, 1, -20301840545427)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,79,[]⟩]
def batchB001 : List Choice := [⟨3,67,[]⟩]
def batchB002 : List Choice := [⟨5,178,[]⟩]
def batchB003 : List Choice := [⟨7,82,[]⟩,⟨9,8,[]⟩]
def batchB005 : List Choice := [⟨11,6,[]⟩,⟨13,22,[]⟩,⟨15,14,[]⟩,⟨19,27,[]⟩,⟨23,20,[]⟩]
def batchB010 : List Choice := [⟨27,3,[]⟩,⟨31,4,[]⟩,⟨39,14,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB010)))⟩
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 17, 1470323430542562750932377063092836300938261135939138663603503097130412709150726348537022340766829747759982869065230670514360369616149410862156585641969609154294067442324343866374867161606629672323495655586006818435929455987286859010785095150973858324921912974526217370318412871429243024671748956725923411166626892074366964911145752683906788658392728994400926522933237780228170283960971685173561042744041377730043245959796571817781947283468438986015951736570679703954527195216344988225604391739815428951739183116711772224011999142047073805159996836121852120436849497972943285711574059289479941666268626305051)] 10 39948022688047399734827875842053)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(18014398509481984, 10, 8719610427086925929223456869604030219287811089530227489957269903102586659377983335500917153619348705366779086171922898170561441300658112000448431366818011883765008461892333346699555698379926550833113387754409388480595386995906500735033747305760290072886057376986896172953698447104995862842434300978668117975607531482586414594775437836751893959519218159643)] 3 264337439),(Sparse.frame 126 [(36028797018963968, 14, 228842797276557642983008835356628753095529177685582894129914502785989807916568512971974314943429189065808741810119271653359882253451015905789049341706308947954707039776715209443525036646776550154673654590218498355108988485972002059580460644254732864683727336839347935975941053969805733724261371214396392937412143598346383881920638558489520923128138504640694962089634365935563051208009316356386503039192211019695086701218352379669001989518445967012932285348281703451366039879713577849852158247154862287638555)] 6 2270782186317740055),(Sparse.frame 127 [(18014398509481984, 17, 1470323430542562750932377063092836300938261135939138663603503097130412709150726348537022340766829747759982869065230670514360369616149410862156585641969609154294067442324343866374867161606629672323495655586006818435929455987286859010785095150973858324921912974526217370318412871429243024671748956725923411166626892074366964911145752683906788658392728994400926522933237780228170283960971685173561042744041377730043245959796571817781947283468438986015951736570679703954527195216344988225604391739815428951739183116711772224011999142047073805159996836121852120436849497972943285711574059289479941666268626305051)] 8 9524350807201242383677453)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 178 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 82 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB010)))
end NOTTKernel.R02638

namespace NOTTKernel.R02638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,9,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02638
