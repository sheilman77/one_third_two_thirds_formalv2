import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012097980252,[],[[268240784310300000,4,4,5],[127131782293250000,2,6,7],[23781063993860000,7,7,8],[239685011164600000,6,8],[13442200280000000,1,0],[13442200280000000,1,1],[13442200280000000,1,2],[13442200280000000,1,3],[13442200280000000,1,4],[13442200280000000,1,5],[13442200280000000,1,6],[13442200280000000,1,7],[13442200280000000,1,8]]⟩
def wire : List Int := (([9,7,-21730574958264,29,0,0,0,2408948091895,0,0,1,1,0,2407603871867,0,1,0,1344220028,2,1,0,2407603871867,0,1,0,1344220028,3,2,1,2406259651839,0,2,2,2688440056,1,2688440056,5,2,1,3415524348768,0,1,1,-2015840953802,7,3,1,3414180128740] ++ ([0,2,5,4032660084,3,-3023761430703,11,3,1,2404915431811,0,1,3,4032660084,15,4,1,3608115199690,0,2,11,-4812799071516,7,-775740283800,21,3,1,536492994660,0,1,5,8637094062324,23,4,1,535148774632,0,2,21,5376880112,7,11516125416432,31,5,1,729083845582,0,2] ++ [23,-969675354750,15,14395156770540,47,5,1,6093899531788,0,1,15,-12428921660490,63,6,1,3214868177680,0,2,47,17274188124648,31,-14914705992588,111,6,1,3549919665895,0,1,47,15263879195358,127,7,1,670888311787,0,2,111,20153219478756,63,17807859061251,191,7,1,2786974858564,0,1,63,2995253233812])) ++ ([255,8,1,242994992671,0,2,191,20351838927144,127,3423146552928,261,3,1,3172529356097,0,1,5,728984978013,263,4,1,3171185136069,0,2,261,5376880112,7,971979970684,271,5,1,3365120207019,0,2,263,-969675354750,15,1214974963355,277,4,1,293498001989,0,2,261,11516125416432,21,971979970684] ++ ([279,5,1,292153781961,0,3,277,6721100140,263,14395156770540,23,1214974963355,287,6,1,486088852911,0,3,279,-1163610425700,271,17274188124648,31,1457969956026,303,6,1,5850904539117,0,2,271,-14914705992588,47,1457969956026,319,7,1,2971873185009,0,3,303,20153219478756,287,-17400490324686,63,1700964948697,367,7] ++ [1,3306924673224,0,2,303,17807859061251,111,1700964948697,383,8,1,427893319116,0,3,367,23032250832864,319,20351838927144,127,1943959941368,447,8,1,2543979865893,0,2,319,3423146552928,191,1943959941368,511,9,1,0,0,3,447,22895818793037,383,3851039872044,255,2186954934039])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,261,263,271,277,279,287,303,319,367,383,447,511],29,511,-21730574958264,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2408948091895,0,13240076448176,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,261,263,271,277,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨1,2407603871867,0,13238732228148,[(0, 1344220028)],[1,3,5,7,11,15,21,23,31,47,63,111,127,191,255,261,263,271,277,279,287,303,319,367,383,447,511]⟩] [⟨2,2407603871867,0,15348805437942,[(0, 1344220028)],[2,3,7,11,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,2406259651839,0,15346116997886,[(2, 2688440056),(1, 2688440056)],[3,7,11,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3415524348768,0,15254573181950,[(1, -2015840953802)],[5,7,15,21,23,31,47,63,111,127,191,255,261,263,271,277,279,287,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3414180128740,0,18369878428589,[(5, 4032660084),(3, -3023761430703)],[7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2404915431811,0,17842716129552,[(3, 4032660084)],[11,15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3608115199690,0,22655515201068,[(11, -4812799071516),(7, -775740283800)],[15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,536492994660,0,6617479119626,[(5, 8637094062324)],[21,23,31,63,127,191,255,277,279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,535148774632,0,6853753012157,[(21, 5376880112),(7, 11516125416432)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,729083845582,0,8260358430528,[(23, -969675354750),(15, 14395156770540)],[31,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6093899531788,0,40692148672866,[(15, -12428921660490)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,3214868177680,0,23417960548218,[(47, 17274188124648),(31, -14914705992588)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3549919665895,0,25763320965723,[(47, 15263879195358)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,670888311787,0,5610101486967,[(111, 20153219478756),(63, 17807859061251)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2786974858564,0,22538793861183,[(63, 2995253233812)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,242994992671,0,2186954934039,[(191, 20351838927144),(127, 3423146552928)],[255,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,3172529356097,0,17161624565374,[(5, 728984978013)],[261,263,271,277,279,287,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3171185136069,0,20033934819342,[(261, 5376880112),(7, 971979970684)],[263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3365120207019,0,24076576599150,[(263, -969675354750),(15, 1214974963355)],[271,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,293498001989,0,5645499148942,[(261, 11516125416432),(21, 971979970684)],[277,279,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,292153781961,0,5638778048802,[(277, 6721100140),(263, 14395156770540),(23, 1214974963355)],[279,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,486088852911,0,6802388474502,[(279, -1163610425700),(271, 17274188124648),(31, 1457969956026)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5850904539117,0,44356098277944,[(271, -14914705992588),(47, 1457969956026)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,2971873185009,0,24202878799188,[(303, 20153219478756),(287, -17400490324686),(63, 1700964948697)],[319,383,447,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3306924673224,0,26883290704908,[(303, 17807859061251),(111, 1700964948697)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,427893319116,0,3851039872044,[(367, 23032250832864),(319, 20351838927144),(127, 1943959941368)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,2543979865893,0,22895818793037,[(319, 3423146552928),(191, 1943959941368)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 22895818793037),(383, 3851039872044),(255, 2186954934039)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,191,255,261,263,271,277,279,287,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(28, 197, 250552968950170),(27, 70, -1451362799903640),(26, 94, -256501749999477),(25, 19, -394156170475111),(24, 56, -1359224211630612),(23, 14, -537506324990106),(22, 28, -287478959844124),(21, 10, -110314277222370),(20, 2, -25635958956623),(19, 9, -219779727774150),(18, 4, -93336416411581),(17, 1, -23016086714025),(16, 33, -78457057454726),(15, 14, -311050234416148),(14, 19, -117372352524226),(13, 5, -114464697086004),(12, 14, -352983779689516),(11, 5, -190784093062794),(10, 9, -114338273316670),(9, 4, -53795870990026),(8, 1, -15107977629714),(7, 5, -128639484760344),(6, 2, -43445019276192),(5, 3, -73241646489720),(4, 1, -23745071692038),(3, 2, -43453084596360),(2, 1, -21729230738236),(1, 1, -21729230738236),(0, 1, -21730574958264)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,50,[]⟩,⟨7,14,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩]
def batchB005 : List Choice := [⟨21,54,[]⟩,⟨23,19,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def batchB014 : List Choice := [⟨261,11,[]⟩,⟨263,6,[]⟩,⟨271,2,[]⟩,⟨277,13,[]⟩,⟨279,4,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB014))⟩
end NOTTKernel.R09613

namespace NOTTKernel.R09613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09613

namespace NOTTKernel.R09613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09613

namespace NOTTKernel.R09613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09613

namespace NOTTKernel.R09613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09613

namespace NOTTKernel.R09613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09613

namespace NOTTKernel.R09613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09613

namespace NOTTKernel.R09613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB014))
end NOTTKernel.R09613

namespace NOTTKernel.R09613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09613
