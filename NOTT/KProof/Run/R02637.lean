import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,9,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015372431288,[],[[34937946352950000,7,2,3],[57689447319400000,4,4,5],[91646562235800000,4,5,6],[2081869935019000000000,5,3,6],[23303118765450000000,1,7],[602585011500000000000,5,6,7],[19215539110000000,1,0],[19215539110000000,1,1],[19215539110000000,1,2],[19215539110000000,1,3],[19215539110000000,1,4],[19215539110000000,1,5],[19215539110000000,1,6]]⟩
def wire : List Int := (([8,2,-20139090453309,28,0,0,0,2343762753918,0,0,1,1,0,5292093791629,0,1,0,-2948331037711,2,1,1,2341841200007,0,1,0,1921553911,3,2,1,5332170155367,0,2,2,-5980657910720,1,-80152727476,5,2,1,927994945821,0,1,1,8728197691616,7,3,1,1076787924516] ++ ([0,2,5,-446378936085,3,12766146692553,9,2,1,5289530711783,0,1,1,5126159692,11,3,1,5329607075521,0,2,9,-120229091214,3,7689239538,13,3,1,925431865975,0,2,9,13092296537424,5,7689239538,15,4,1,1074224844670,0,3,13,-595171914780,11,17021528923404,7,10252319384,19,3] ++ [1,4711356210614,0,1,3,1862441834259,23,4,1,455973979763,0,2,19,17021528923404,7,2483255779012,27,4,1,4708793130768,0,2,19,10252319384,11,2483255779012,31,5,1,453410899917,0,3,27,21276911154255,23,12815399230,15,3104069723765,39,4,1,626578606485,0,1,7,1800837272124,47,5])) ++ ([1,624015526639,0,2,39,12815399230,15,2251046590155,55,5,1,5764661732,0,2,39,3104069723765,23,2251046590155,63,6,1,3201581886,0,3,55,15378479076,47,3724883668518,31,2701255908186,73,3,1,7014055994942,0,1,9,-5173575849477,75,4,1,7054132358680,0,2,73,-160305454952,11,-6898101132636] ++ ([77,4,1,2649957149134,0,2,73,17456395383232,13,-6898101132636,79,5,1,2798750127829,0,3,77,-743964893475,75,21276911154255,15,-8622626415795,91,5,1,6433318413927,0,2,75,3104069723765,27,-8622626415795,95,6,1,2177936183076,0,3,91,25532293385106,79,3724883668518,31,-10347151698954,111,6,1,2348540809798] ++ [0,2,79,2701255908186,47,-10347151698954,127,7,1,1727726865045,0,3,111,4345697613271,95,3151465226217,63,-12071676982113,223,7,1,450209318031,0,1,95,12094088055315,255,8,1,0,0,2,223,3601674544248,127,13821814920360])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,223,255],28,255,-20139090453309,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2343762753918,0,11833306504310,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,223,255]⟩] (HAppend.hAppend [⟨1,5292093791629,0,14781637542021,[(0, -2948331037711)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,223,255]⟩] [⟨2,2341841200007,0,13285307568323,[(0, 1921553911)],[2,3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,223,255]⟩])) (HAppend.hAppend [⟨3,5332170155367,0,19265965479043,[(2, -5980657910720),(1, -80152727476)],[3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,927994945821,0,6053439850405,[(1, 8728197691616)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1076787924516,0,6499818786490,[(5, -446378936085),(3, 12766146692553)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5289530711783,0,20052588192842,[(1, 5126159692)],[9,11,13,15,27,31,47,63,73,75,77,79,91,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5329607075521,0,24576992493602,[(9, -120229091214),(3, 7689239538)],[11,15,27,31,47,63,75,79,91,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,925431865975,0,6960291655418,[(9, 13092296537424),(5, 7689239538)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1074224844670,0,7555463570198,[(13, -595171914780),(11, 17021528923404),(7, 10252319384)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,4711356210614,0,21038091930882,[(3, 1862441834259)],[19,23,27,31,55,63,91,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,455973979763,0,4016563007478,[(19, 17021528923404),(7, 2483255779012)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4708793130768,0,25728305000688,[(19, 10252319384),(11, 2483255779012)],[27,31,63,91,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,453410899917,0,4451393846433,[(27, 21276911154255),(23, 12815399230),(15, 3104069723765)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,626578606485,0,4869586141088,[(7, 1800837272124)],[39,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,624015526639,0,5475021606765,[(39, 12815399230),(15, 2251046590155)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,5764661732,0,1765516417323,[(39, 3104069723765),(23, 2251046590155)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3201581886,0,1750137938247,[(55, 15378479076),(47, 3724883668518),(31, 2701255908186)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,7014055994942,0,36133076757838,[(9, -5173575849477)],[73,75,77,79,91,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,7054132358680,0,40697557422336,[(73, -160305454952),(11, -6898101132636)],[75,79,91,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,2649957149134,0,18676681374606,[(73, 17456395383232),(13, -6898101132636)],[77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2798750127829,0,19420646268081,[(77, -743964893475),(75, 21276911154255),(15, -8622626415795)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,6433318413927,0,41228055984669,[(75, 3104069723765),(27, -8622626415795)],[91,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,2177936183076,0,15695762599563,[(91, 25532293385106),(79, 3724883668518),(31, -10347151698954)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2348540809798,0,18167512533631,[(79, 2701255908186),(47, -10347151698954)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1727726865045,0,13821814920360,[(111, 4345697613271),(95, 3151465226217),(63, -12071676982113)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,450209318031,0,3601674544248,[(95, 12094088055315)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 3601674544248),(127, 13821814920360)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,223]⟩
def initial : Sparse.Cells := [(27, 147, 293997976898274),(26, 42, -4944895088537),(25, 105, -1303618025509405),(24, 26, -415970291133610),(23, 42, -512896593411767),(22, 9, -262842672546032),(21, 15, -242093290618168),(20, 3, -48937211416615),(19, 4, -121583027005745),(18, 1, -28255871180805),(17, 37, -173448770072007),(16, 8, -55215158995804),(15, 11, -100577170449738),(14, 3, -33156198562625),(13, 18, -107375795160119),(12, 5, -110562792356372),(11, 5, -42626402555249),(10, 2, -45560517360096),(9, 8, -85467790806043),(8, 2, -24341533353770),(7, 3, -72472546972080),(6, 1, -23082295331328),(5, 3, -38558710378997),(4, 1, -14359223799404),(3, 2, -49285401028614),(2, 1, -20137168899398),(1, 1, -23087421491020),(0, 1, -20139090453309)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,55,[]⟩]
def batchB001 : List Choice := [⟨3,54,[]⟩]
def batchB002 : List Choice := [⟨5,193,[]⟩]
def batchB003 : List Choice := [⟨7,82,[]⟩,⟨9,10,[]⟩]
def batchB005 : List Choice := [⟨11,8,[]⟩,⟨13,20,[]⟩,⟨15,12,[]⟩,⟨19,14,[]⟩,⟨23,20,[]⟩,⟨27,3,[]⟩,⟨31,4,[]⟩]
def batchB012 : List Choice := [⟨39,20,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB012)))⟩
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 17, 1436174486023495369026350811312297132340929462539716142473989461063508656056826007000835951748256263422761486706016738709077569934254024614740613007093429948491709678060866191235068941448331240541521579011755504507933989647131156219706922741555729196652609352933075672094794832394158992955108162856349216259042599927386015668131654568004294558675400921483415724464172907158185251754815908647407053709145480286017797574846320998183364325044619880634969508172878181362727364452346530970157627658564451878483968355362841370202722368568584717023915316280597697839786123500063226285374480978646560243664641052699)] 10 39948022688047399734827875842053)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 14, 210563483499167660103896681545584164825833230899597215652123121672729544375871083082067595691479196362561758077394068165028471104745586344141178460614922578555972069260037403810642829458937790285096480803914630760993215875954585084023175526012120138457479361782577717640694427583332264931974142267379114697959484591443488701856555476904009839434724553745778178873473880657317174431731101815532648104195650279162724317015706704324393391949026161288264616477489122988456452382968372797898528195820969924173851)] 7 4650561917578731632655),(Sparse.frame 127 [(18014398509481984, 17, 1436174486023495369026350811312297132340929462539716142473989461063508656056826007000835951748256263422761486706016738709077569934254024614740613007093429948491709678060866191235068941448331240541521579011755504507933989647131156219706922741555729196652609352933075672094794832394158992955108162856349216259042599927386015668131654568004294558675400921483415724464172907158185251754815908647407053709145480286017797574846320998183364325044619880634969508172878181362727364452346530970157627658564451878483968355362841370202722368568584717023915316280597697839786123500063226285374480978646560243664641052699)] 8 9524350807201242383677453)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB002P00000_2 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 17, 1436174486023495369026350811312297132340929462539716142473989461063508656056826007000835951748256263422761486706016738709077569934254024614740613007093429948491709678060866191235068941448331240541521579011755504507933989647131156219706922741555729196652609352933075672094794832394158992955108162856349216259042599927386015668131654568004294558675400921483415724464172907158185251754815908647407053709145480286017797574846320998183364325044619880634969508172878181362727364452346530970157627658564451878483968355362841370202722368568584717023915316280597697839786123500063226285374480978646560243664641052699)] 1 63)]
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] sB002P00000_2 192 :=
  FilterStep.segment view sB002P00000_1 96 [] sB002P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_3 : Sparse.Segment view sB002P00000_2 192 [] [] 193 :=
  FilterStep.segment view sB002P00000_2 192 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 (Sparse.join passB002P00000_2 passB002P00000_3))
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB012)))
end NOTTKernel.R02637

namespace NOTTKernel.R02637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,9,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02637
