import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,11,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨360360000000000,3603917984393727000,[1,1,1,2,1,3,2,5,3,8,2,7,15,3,11,26],[[143852751405735372000000,0,3,4],[69292808303242524000000,15],[14094023606863200000000,1,5],[849696871686062400000000,1,6],[454263419610000000000,1,0],[454263419610000000000,1,1],[454263419610000000000,1,2],[454263419610000000000,1,3],[454263419610000000000,1,4],[1,33,5,0,2078784249097275720000000000],[1,34,5,1,2078784249097275720000000000],[1,33,7,0,2078784249097275720000000000],[1,34,7,1,692928083032425240000000000],[1,33,15,0,2078784249097275720000000000],[1,34,15,1,415756849819455144000000000],[1,33,23,0,2078784249097275720000000000],[1,34,23,1,692928083032425240000000000],[1,33,31,0,4157568498194551440000000000],[1,34,31,1,519696062274318930000000000],[1,33,47,0,2078784249097275720000000000],[1,34,47,1,296969178442467960000000000],[1,33,63,0,6236352747291827160000000000],[1,34,63,1,415756849819455144000000000],[1,33,87,0,2078784249097275720000000000],[1,34,87,1,692928083032425240000000000],[1,33,95,0,6236352747291827160000000000],[1,34,95,1,566941158844711560000000000],[1,33,127,0,12472705494583654320000000000],[1,34,127,1,479719442099371320000000000]]⟩
def wire : List Int := (([7,7,-1416203446981,16,0,0,0,240332504271,0,0,1,1,0,240206446046,0,1,0,126058225,2,1,0,240206446046,0,1,0,126058225,3,2,1,240080387821,0,2,2,252116450,1,252116450,5,2,1,240080387821,-5768632059877,1,1,252116450,7,3,1,239954329596] ++ [-1922877353293,2,5,378174675,3,378174675,11,3,1,239954329596,0,1,3,378174675,15,4,1,239828271371,-1153726411976,2,11,504232900,7,504232900,23,4,1,239828271371,-1922877353293,1,7,3992422076327,31,5,1,239702213146,-1442158014970,2,23,630291125,15,630291125,43,4,1,236043234134,0,1]) ++ ([11,15644381848,47,5,1,235917175909,-824090294269,2,43,630291125,15,19555477310,63,6,1,235791117684,-1153726411976,2,47,756349350,31,23466572772,87,5,1,4037153687,-1922877353293,1,23,1178955588420,95,6,1,3911095462,-1573263289058,2,87,756349350,31,1414746706104,127,7,1,0,-1331222783049,2,95,27377668234] ++ [63,1650537823788]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,43,47,63,87,95,127],16,127,-1416203446981,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,240332504271,0,1444015247713,[],[0,1,2,3,5,7,11,15,23,31,43,47,63,87,95,127]⟩] (HAppend.hAppend [⟨1,240206446046,0,1443889189488,[(0, 126058225)],[1,3,5,7,11,15,23,31,43,47,63,87,95,127]⟩] [⟨2,240206446046,0,1443889189488,[(0, 126058225)],[2,3,7,11,15,23,31,43,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,240080387821,0,1443637073038,[(2, 252116450),(1, 252116450)],[3,7,11,15,23,31,43,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,240080387821,-5768632059877,1443637073038,[(1, 252116450)],[5,7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,239954329596,-1922877353293,1443258898363,[(5, 378174675),(3, 378174675)],[7,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,239954329596,0,1443258898363,[(3, 378174675)],[11,15,31,43,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,239828271371,-1153726411976,1442754665463,[(11, 504232900),(7, 504232900)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,239828271371,-1922877353293,1207089606004,[(7, 3992422076327)],[23,31,63,87,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,239702213146,-1442158014970,1442124374338,[(23, 630291125),(15, 630291125)],[31,63,95,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,236043234134,0,1651924464263,[(11, 15644381848)],[43,47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,235917175909,-824090294269,1651294173138,[(43, 630291125),(15, 19555477310)],[47,63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,235791117684,-1153726411976,1650537823788,[(47, 756349350),(31, 23466572772)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,4037153687,-1922877353293,28134017584,[(23, 1178955588420)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3911095462,-1573263289058,27377668234,[(87, 756349350),(31, 1414746706104)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,-1331222783049,0,[(95, 27377668234),(63, 1650537823788)],[127]⟩])))))).toArray,[3,5,7,11,15,23,31,43,47,63,87,95]⟩
def initial : Sparse.Cells := [(15, 26, 4775714870421),(14, 11, 5943391160025),(13, 3, 5499159641469),(12, 15, -26226897997002),(11, 7, -15543913846304),(10, 2, -2799605431566),(9, 8, -10876011178327),(8, 3, 1962292876209),(7, 5, -12843346383535),(6, 2, -2830894195262),(5, 3, -10014973352772),(4, 1, -7184457332183),(3, 2, -2831650544612),(2, 1, -1416077388756),(1, 1, -1416077388756),(0, 1, -1416203446981)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩]
def hB001P00000_1 : List Nat := [1,2,3,28,29,30,31,41,47,63,64,65,66,76,82]
def hB001P00000_2 : List Nat := [99,100,101,102,106,107,108,119,125,126,144,145,146,147,151,160,166]
def batchB001 : List Choice := [⟨5,169,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,8,[5]⟩,⟨11,5,[]⟩,⟨15,7,[1]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,2,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09748

namespace NOTTKernel.R09748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09748

namespace NOTTKernel.R09748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09748

namespace NOTTKernel.R09748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09748

namespace NOTTKernel.R09748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09748

namespace NOTTKernel.R09748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 10, 624192937938740763616627278354603713084183423477163070612788374004986207453570986754977709528241219788760254629440663540313253807563978211558650586301611707752843352381607531233455184581150722068627920367826440882466412777885294746040017931043077657586090885563582854464262603809437371549540345630207585286315403161100303)] 7 4650273405590097115141)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 9, 87113316741138409104988441082012024844424897258395927692184847750553303377405202633138175671953541487141669132730760021789728631516193370771643909395433016244242168591525521871780838871413886994768668820488985883253954244762254295859305132252427143187854561599882945165050312752149391023800335)] 2 129071),(Sparse.frame 126 [(562949953421312, 10, 315942971474547080266165159780784400873990064951016639309296035591943064704125153285481593529881074218895990979127122188618386530492034736192855671796844476600380203534013028051188375275539083220425890601741747049362727475085822565763047276540867914462155886041875775358930993059827444702473607485881827448453438049282694815759)] 5 1108711577794575),(Sparse.frame 127 [(281474976710656, 10, 624192937938740763616627278354603713084183423477163070612788374004986207453570986754977709528241219788760254629440663540313253807563978211558650586301611707752843352381607531233455184581150722068627920367826440882466412777885294746040017931043077657586090885563582854464262603809437371549540345630207585286315403161100303)] 6 2270641311323289607)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 169 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 73 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09748

namespace NOTTKernel.R09748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09748

namespace NOTTKernel.R09748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09748

namespace NOTTKernel.R09748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09748

namespace NOTTKernel.R09748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,11,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09748
