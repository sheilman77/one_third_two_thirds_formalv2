import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,27,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003867369688,[],[[312704641578400000,0,2,3],[458848981728600000,0,3,4],[21662171290500000,0,5,6],[176438466149100000,0,6,7],[3039408137450000000,1,7],[4834212110000000,1,0],[4834212110000000,1,1],[4834212110000000,1,2],[4834212110000000,1,3],[4834212110000000,1,4],[4834212110000000,1,5],[4834212110000000,1,6]]⟩
def wire : List Int := (([8,2,-6098760258606,27,0,0,0,307324762222,0,0,1,1,0,306841341011,0,1,0,483421211,2,1,1,306841341011,0,1,0,483421211,3,2,1,306357919800,0,2,2,966842422,1,966842422,5,2,1,306357919800,0,1,1,966842422,7,3,1,305874498589] ++ ([0,2,5,1450263633,3,1450263633,9,2,1,306357919800,0,1,1,3128013258206,11,3,1,305874498589,0,2,9,1450263633,3,3128496679417,13,3,1,305874498589,0,2,9,1450263633,5,1450263633,15,4,1,305391077378,0,3,13,1933684844,11,1933684844,7,1933684844,19,3] ++ [1,305874498589,0,1,3,4589940080919,23,4,1,305391077378,0,2,19,1933684844,7,4590423502130,27,4,1,305391077378,0,2,19,3128980100628,11,1933684844,31,5,1,304907656167,0,3,27,2417106055,23,2417106055,15,2417106055,39,4,1,305391077378,0,1,7,1933684844,47,5])) ++ ([1,304907656167,0,2,39,2417106055,15,2417106055,55,5,1,304907656167,0,2,39,4590906923341,23,2417106055,63,6,1,304424234956,0,3,55,2900527266,47,2900527266,31,2900527266,91,5,1,304907656167,0,1,27,219038818960,95,6,1,304424234956,0,2,91,2900527266,31,219522240171] ++ ([127,7,1,303940813745,0,2,95,3383948477,63,3383948477,151,5,1,1450263633,0,1,23,3284088730216,159,6,1,966842422,0,2,151,2900527266,31,3588029543961,183,6,1,966842422,0,2,151,2900527266,55,3588029543961,191,7,1,483421211,0,3,183,3383948477,159,3383948477] ++ [63,3891970357706,223,7,1,483421211,0,2,159,220005661382,95,2127585696215,255,8,1,0,0,3,223,3867369688,191,3867369688,127,2431526509960])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,151,159,183,191,223,255],27,255,-6098760258606,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,307324762222,0,2358226624239,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨1,306841341011,0,2357743203028,[(0, 483421211)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,151,159,183,191,223,255]⟩] [⟨2,306841341011,0,2357743203028,[(0, 483421211)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,306357919800,0,2356776360606,[(2, 966842422),(1, 966842422)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,306357919800,0,2356776360606,[(1, 966842422)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,305874498589,0,2355326096973,[(5, 1450263633),(3, 1450263633)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,306357919800,0,2356776360606,[(1, 3128013258206)],[9,11,13,15,27,31,47,63,91,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,305874498589,0,2355326096973,[(9, 1450263633),(3, 3128496679417)],[11,15,27,31,47,63,91,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,305874498589,0,2355326096973,[(9, 1450263633),(5, 1450263633)],[13,15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,305391077378,0,2353392412129,[(13, 1933684844),(11, 1933684844),(7, 1933684844)],[15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,305874498589,0,2355326096973,[(3, 4589940080919)],[19,23,27,31,55,63,91,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,305391077378,0,2353392412129,[(19, 1933684844),(7, 4590423502130)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,305391077378,0,2353392412129,[(19, 3128980100628),(11, 1933684844)],[27,31,63,91,95,127,159,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,304907656167,0,2350975306074,[(27, 2417106055),(23, 2417106055),(15, 2417106055)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,305391077378,0,2440228091758,[(7, 1933684844)],[39,47,55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,304907656167,0,2437810985703,[(39, 2417106055),(15, 2417106055)],[47,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,304907656167,0,2437810985703,[(39, 4590906923341),(23, 2417106055)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,304424234956,0,2434910458437,[(55, 2900527266),(47, 2900527266),(31, 2900527266)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 27 (default : Site)) [⟨18,304907656167,0,2134353593169,[(27, 219038818960)],[91,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,304424234956,0,2131453065903,[(91, 2900527266),(31, 219522240171)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,303940813745,0,2431526509960,[(95, 3383948477),(63, 3383948477)],[127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,1450263633,0,10151845431,[(23, 3284088730216)],[151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,966842422,0,7251318165,[(151, 2900527266),(31, 3588029543961)],[159,191,223,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,966842422,0,7251318165,[(151, 2900527266),(55, 3588029543961)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,483421211,0,3867369688,[(183, 3383948477),(159, 3383948477),(63, 3891970357706)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,483421211,0,3867369688,[(159, 220005661382),(95, 2127585696215)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 3867369688),(191, 3867369688),(127, 2431526509960)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(26, 179, 86917591442175),(25, 46, 28121947762849),(24, 73, 78020995732887),(23, 13, 25587848507808),(22, 23, 24107982467778),(21, 5, 8893262505030),(20, 60, -165577159644033),(19, 23, -49980635929660),(18, 5, -4562224424188),(17, 37, -115799560622993),(16, 8, -12024152985240),(15, 11, -54498412681715),(14, 3, -18281778139488),(13, 18, -49384314464880),(12, 5, -5657418518988),(11, 5, -7527181146050),(10, 2, -3014739828108),(9, 8, -36243222708832),(8, 2, -9064673046896),(7, 3, -8906439946668),(6, 1, -2970263579189),(5, 3, -18287579194020),(4, 1, -6097309994973),(3, 2, -12194619989946),(2, 1, -6098276837395),(1, 1, -6098276837395),(0, 1, -6098760258606)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,81,[]⟩]
def batchB001 : List Choice := [⟨3,54,[]⟩]
def hB002P00000_1 : List Nat := [1,43,64,84]
def hB002P00000_2 : List Nat := [108,109,128,130,132,143,152,155,157,171,173,189,191]
def batchB002 : List Choice := [⟨5,192,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,35,[]⟩,⟨9,36,[]⟩,⟨11,21,[]⟩]
def batchB006 : List Choice := [⟨13,46,[1,20,22,24,36,45]⟩,⟨15,16,[15]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,10,[]⟩,⟨47,7,[6]⟩,⟨55,3,[]⟩]
def batchB015 : List Choice := [⟨63,2,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB015)))⟩
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 10145217639721205865660205254256174609963767876385781583428183266779287907583820984240592828495948997737141884539218847738171681390808154613401942001829866683661531954927610343662617669128619077546866389327770573224053471020902325631231713609033251996173477361503595304210388275471660900320471103248018741823421186231513864934373636703981563198368232222238667131500237753577223464529917919652408153585986560529596103184064686969966833311048526941007269315738973972143242939072043106905911164902803421940648740855236962825913869577675362184669525276587163831409871004141514481726858094064259940985395348273664026)] 12 337747267927781521921144327426902341637)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 10, 8296245023746891493600757508822587835047945869169046899388095250987333381539338952588673550707428303383217728564751037453569703170539545505341503784334668746908995303706979388035215723596104417272154688646134225441164411080993060170940384992336785771177545499516600007113038199110471936981614875611357728240908807438708681143899225664813178906)] 1 63),(Sparse.frame 126 [(4503599627370496, 16, 42684038663905164600327426680966171801828411011682989890811601591722486081145655874288619760842787616963697521562026854770711097875311771797319786974590614706142468853207343726869816721409958315507365669958632438929303983600762751469901764555012857558781258700813189675673491476662901890138622730709951826411750627971209327314300819557365748895980425869272834811711763681891110972175630266426142676164647448110948199186887282718542974364843035873291411251922251973851695663798359261817827328728331655342704777038854318918570984767999229531070464081946)] 8 19198709419912434095814679),(Sparse.frame 127 [(2251799813685248, 18, 10145217639721205865660205254256174609963767876385781583428183266779287907583820984240592828495948997737141884539218847738171681390808154613401942001829866683661531954927610343662617669128619077546866389327770573224053471020902325631231713609033251996173477361503595304210388275471660900320471103248018741823421186231513864934373636703981563198368232222238667131500237753577223464529917919652408153585986560529596103184064686969966833311048526941007269315738973972143242939072043106905911164902803421940648740855236962825913869577675362184669525276587163831409871004141514481726858094064259940985395348273664026)] 10 80525223714776401977811891419149)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 192 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 96 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB015)))
end NOTTKernel.R02962

namespace NOTTKernel.R02962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,27,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02962
