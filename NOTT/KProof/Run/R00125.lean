import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,7,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000152976102,[],[[27449917979700000,0,0,1],[171352561971700000,0,1,2],[387612730517400000,0,2,3],[259647700837300000,0,3,4],[125046825851600000,0,4,5],[2038496650180000000,1,5],[850784594220000,7,4,5],[254960170000000,1,0],[254960170000000,1,1],[254960170000000,1,2],[254960170000000,1,3],[254960170000000,1,4]]⟩
def wire : List Int := (([6,3,-4713138661843,20,0,0,0,203977145102,0,0,1,1,1,203951649085,0,1,0,25496017,2,1,1,203951649085,0,1,0,274524675814,3,2,1,203926153068,0,2,2,50992034,1,50992034,5,2,1,225072404158,0,1,1,1671284109571,7,3,1,225046908141] ++ [0,2,5,76488051,3,-63362265219,8,1,1,203951649085,0,1,0,3876152801191,9,2,1,203926153068,0,2,8,50992034,1,3876178297208,10,2,1,203926153068,0,2,8,274550171831,2,3876178297208,11,3,1,203900657051,0,3,10,76488051,9,76488051,3,3876203793225,13,3]) ++ ([1,225046908141,0,2,9,1650163354498,5,76488051,15,4,1,225021412124,0,3,13,101984068,11,-84483020292,7,101984068,23,4,1,118796701613,0,1,7,3021477834485,31,5,1,118771205596,0,2,23,127480085,15,531251032640,37,3,1,106301198562,0,1,5,1606781875304,39,4] ++ ([1,106275702545,0,2,37,101984068,7,1725553080900,45,4,1,106275702545,0,2,37,101984068,13,1725553080900,47,5,1,106250206528,0,3,45,127480085,39,127480085,15,1844324286496,55,5,1,25496017,0,2,39,3127728041013,23,593856027980,63,6,1,0,0,3,55,152976102] ++ [47,637501239168,31,712627233576])))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,23,31,37,39,45,47,55,63],20,63,-4713138661843,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,203977145102,0,1180694473116,[],[0,1,2,3,5,7,8,9,10,11,13,15,23,31,37,39,45,47,55,63]⟩] [⟨1,203951649085,0,1180668977099,[(0, 25496017)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63]⟩]) (HAppend.hAppend [⟨2,203951649085,0,1180668977099,[(0, 274524675814)],[2,3,7,10,11,15,23,31,39,47,55,63]⟩] [⟨3,203926153068,0,1180617985065,[(2, 50992034),(1, 50992034)],[3,7,11,15,23,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,225072404158,0,1244056738335,[(1, 1671284109571)],[5,7,13,15,23,31,37,39,45,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,225046908141,0,1243980250284,[(5, 76488051),(3, -63362265219)],[7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,203951649085,0,1159522726009,[(0, 3876152801191)],[8,9,10,11,13,15,31,45,47,63]⟩] [⟨7,203926153068,0,1159471733975,[(8, 50992034),(1, 3876178297208)],[9,11,13,15,31,45,47,63]⟩]) (HAppend.hAppend [⟨8,203926153068,0,1159471733975,[(8, 274550171831),(2, 3876178297208)],[10,11,15,31,47,63]⟩] [⟨9,203900657051,0,1159395245924,[(10, 76488051),(9, 76488051),(3, 3876203793225)],[11,15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,225046908141,0,1243980250284,[(9, 1650163354498),(5, 76488051)],[13,15,31,45,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,225021412124,0,1243878266216,[(13, 101984068),(11, -84483020292),(7, 101984068)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,118796701613,0,594009004082,[(7, 3021477834485)],[23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,118771205596,0,712627233576,[(23, 127480085),(15, 531251032640)],[31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,106301198562,0,637730703321,[(5, 1606781875304)],[37,39,45,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,106275702545,0,637628719253,[(37, 101984068),(7, 1725553080900)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,106275702545,0,637628719253,[(37, 101984068),(13, 1725553080900)],[45,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,106250206528,0,637501239168,[(45, 127480085),(39, 127480085),(15, 1844324286496)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,25496017,0,152976102,[(39, 3127728041013),(23, 593856027980)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,0,0,0,[(55, 152976102),(47, 637501239168),(31, 712627233576)],[63]⟩])))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,23,31,37,39,45,47,55]⟩
def initial : Sparse.Cells := [(19, 42, 8020921312018),(18, 7, 2458423264406),(17, 20, -2558395316835),(16, 4, 2326418449373),(15, 4, -8578388220612),(14, 1, -1435047180951),(13, 15, -15319610755267),(12, 3, -3255668762974),(11, 12, -18439336824228),(10, 3, -1415295596444),(9, 6, -4197652744011),(8, 2, -1124871377642),(7, 2, -1673869737236),(6, 1, -836985860652),(5, 3, -12320102266429),(4, 1, -3041829056255),(3, 2, -9151625167787),(2, 1, -4438613986029),(1, 1, -4713113165826),(0, 1, -4713138661843)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,89,[26,43,45,47,48,61,70,72,73,79,80,83,86,87,88]⟩]
def hB001P00000_1 : List Nat := [1,2,30,31,34,35,39,50,51,54,55,70,71,72,75,77,78,79,83,84,95]
def hB001P00000_2 : List Nat := [98,100,101,105,113,116,118,119,125,126,127,130,132,133,134,138,139,147,149,151,152,154,155,160,161,164,166,167,169,170,171,178,179,180,183,185,186,188,189,190,191]
def batchB001 : List Choice := [⟨2,194,(HAppend.hAppend hB001P00000_1 (HAppend.hAppend hB001P00000_2 []))⟩]
def hB002P00000_1 : List Nat := [1,2,13,16,18,19,23,31,34,36,37,43,44,47,49,50,52,53,54,58,59,67,69,71,72,74,75,78,79,82,84,85,87,88,89,95,96]
def hB002P00000_2 : List Nat := [97,100,102,103,105,106,107,108]
def batchB002 : List Choice := [⟨3,109,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨5,51,[1,16,22,31,33,39,41,43,44,47,48]⟩]
def batchB004 : List Choice := [⟨7,50,[1,2,11,12,14,21,23,25,26,28,29,36,37,40,42,43,45,46,47]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,3,[2]⟩,⟨23,7,[1,2,3,6]⟩,⟨31,2,[1]⟩,⟨37,9,[5,6]⟩,⟨39,6,[1,2,3]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB004)))⟩
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 12, 1194630290692376628371760763212874132871503307375660942861197044629208243464399459145079017029348877313664791113697948041210509798514065940820930702654577432032284098464116063308648236704991820660395365499071893586528810777655642215193982574204856261190297273272252730680136571243507716418492831124755915739316142644711882962298527927864295897848321977720853779566743072572923923)] 9 12074601668224544704856856578)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(562949953421312, 4, 13441176028965593361849597326171782361725835540681697119578213669526817478008668363506071480286973315545196014631229998747040628755)] 1 31),(Sparse.frame 125 [(562949953421312, 10, 553951489357354457055085984729742516799118040908026369592325384470583442280954138176203178056316320664511676269487333183579646230655889954557057468196779171092995589969240799334276559481118414314085083963935499337500264666235107312317636323928206397318391889661443207300279734773861621287002728505208822720091398984155166785555)] 2 79903),(Sparse.frame 126 [(281474976710656, 10, 1111568112678581978041658146649956291346322193287266034129016435154219972562437409969606657636892148358625603345788482246400169772901903672238877780175632528623130814082476712419343828200927746854284028549005274074914736217935246250650696107058555975236721484026225002740023071342298188175729676123412578635720333987905555)] 6 1405668639138404359),(Sparse.frame 127 [(140737488355328, 12, 1194630290692376628371760763212874132871503307375660942861197044629208243464399459145079017029348877313664791113697948041210509798514065940820930702654577432032284098464116063308648236704991820660395365499071893586528810777655642215193982574204856261190297273272252730680136571243507716418492831124755915739316142644711882962298527927864295897848321977720853779566743072572923923)] 7 2878809372955452133383)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB001P00000_2 : Sparse.Jobs := [(Sparse.frame 122 [(140737488355328, 4, 40893319240276040275823761497306301686570597610518440867716728991811109218654397466099389889312284316091574477646458765680659)] 2 96295)]
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 sB001P00000_2 192 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 sB001P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_3 : Sparse.Segment view sB001P00000_2 192 [] [] 194 :=
  FilterStep.segment view sB001P00000_2 192 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 (Sparse.join passB001P00000_2 passB001P00000_3))
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 10, 1499044460886433619483949221147769480426948322617981066040708295989316446069683112470385064433037278568150445442610398792123370367971376322666707736395329802657116691082789270947968339146263921174439307366095831837840300801781199872492175896410235491655175031082998836253670936738187556951385340023504497983904972819)] 7 2878809372955452127235)]
theorem rootB002 : Sparse.beginGate view 3 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(140737488355328, 4, 246516542913748400385456737627075537217149259767564121832831394416315225281321090044145577360015985764556533870120886599057427)] 2 63511),(Sparse.frame 126 [(140737488355328, 4, 283085514578331619318438334599504071188750788531821984019177709664139455106162383563412807136660901806904591110583742693900307)] 1 31),(Sparse.frame 127 [(140737488355328, 10, 1499044460886433619483949221147769480426948322617981066040708295989316446069683112470385064433037278568150445442610398792123370367971376322666707736395329802657116691082789270947968339146263921174439307366095831837840300801781199872492175896410235491655175031082998836253670936738187556951385340023504497983904972819)] 2 79903)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 109 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 13 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004)))
end NOTTKernel.R00125

namespace NOTTKernel.R00125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,7,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00125
