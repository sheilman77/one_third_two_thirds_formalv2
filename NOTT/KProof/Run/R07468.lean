import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003492223042,[],[[478579444187700000,0,1,2],[492903822034500000,0,3,4],[14258366888900000000,25,6,20,157],[4988890060000000,1,0],[4988890060000000,1,1],[4988890060000000,1,2],[4988890060000000,1,3],[4988890060000000,1,4],[4988890060000000,1,5],[4988890060000000,1,6]]⟩
def wire : List Int := ([7,1,-5499121586450,15,0,0,0,288659560820,0,0,1,1,1,288160671814,0,1,0,498889006,2,1,1,288160671814,0,1,0,498889006,3,2,1,287661782808,0,2,2,997778012,1,997778012,5,2,1,287661782808,0,1,1,4786792219889,7,3,1,287162893802] ++ ([0,2,5,1496667018,3,1496667018,13,3,1,287162893802,0,1,5,1496667018,15,4,1,286664004796,0,2,13,1995556024,7,1995556024,19,3,1,287162893802,0,1,3,4930534887363,23,4,1,286664004796,0,2,19,1995556024,7,4931033776369,31,5,1,286165115790,0,2] ++ [23,2494445030,15,2494445030,47,5,1,286165115790,0,1,15,2494445030,63,6,1,285666226784,0,2,47,2993334036,31,2993334036,95,6,1,498889006,0,1,31,1713997360704,127,7,1,0,0,2,95,3492223042,63,1999663587488]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,95,127],15,127,-5499121586450,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,288659560820,0,1724972918836,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,95,127]⟩] (HAppend.hAppend [⟨1,288160671814,0,1724474029830,[(0, 498889006)],[1,3,5,7,13,15,19,23,31,47,63,95,127]⟩] [⟨2,288160671814,0,1724474029830,[(0, 498889006)],[2,3,7,15,19,23,31,47,63,95,127]⟩])) (HAppend.hAppend [⟨3,287661782808,0,1723476251818,[(2, 997778012),(1, 997778012)],[3,7,15,19,23,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,287661782808,0,1723476251818,[(1, 4786792219889)],[5,7,13,15,23,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,287162893802,0,1721979584800,[(5, 1496667018),(3, 1496667018)],[7,15,23,31,47,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,287162893802,0,1721979584800,[(5, 1496667018)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,286664004796,0,1719984028776,[(13, 1995556024),(7, 1995556024)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,287162893802,0,1721979584800,[(3, 4930534887363)],[19,23,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,286664004796,0,1719984028776,[(19, 1995556024),(7, 4931033776369)],[23,31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,286165115790,0,1717489583746,[(23, 2494445030),(15, 2494445030)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,286165115790,0,2002656921524,[(15, 2494445030)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,285666226784,0,1999663587488,[(47, 2993334036),(31, 2993334036)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,498889006,0,3492223042,[(31, 1713997360704)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,0,0,0,[(95, 3492223042),(63, 1999663587488)],[127]⟩])))))).toArray,[1,2,3,5,7,13,15,19,23,31,47,63,95]⟩
def initial : Sparse.Cells := [(14, 22, 8252642442072),(13, 9, 5003806411452),(12, 13, -22778220614102),(11, 4, -12394964121686),(10, 9, -10422169834884),(9, 5, 1960322061652),(8, 2, -1134180064138),(7, 4, -12404941901806),(6, 1, -710333810537),(5, 3, -11702590315365),(4, 1, -711830477555),(3, 2, -10995249838864),(2, 1, -5498622697444),(1, 1, -5498622697444),(0, 1, -5499121586450)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,34,[]⟩]
def hB001P00000_1 : List Nat := [1,46,53,77,93]
def batchB001 : List Choice := [⟨2,99,(HAppend.hAppend hB001P00000_1 [])⟩]
def batchB002 : List Choice := [⟨3,31,[25]⟩,⟨5,7,[]⟩,⟨7,9,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07468

namespace NOTTKernel.R07468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07468

namespace NOTTKernel.R07468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07468

namespace NOTTKernel.R07468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07468

namespace NOTTKernel.R07468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07468

namespace NOTTKernel.R07468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 11, 75992605548107885068251804707969216967667743060316371562514085167654252790507398756004163439361766779923337894485237873685337091812269488724794173984042385309581455683653478968586083900374630694759046848619232326135358921856938458339609299583453757841319956046333028543271917903952476130193600551499910498109767859998749707150540888404683279540926545934)] 5 826961622472706)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 6, 761290720600817685639835594792923537074168358039267233259119380200523209933323159063964077066608310874919291830325921493400231844899282310110175214260930154607544646426204717389473213098296262670)] 1 47),(Sparse.frame 126 [(562949953421312, 6, 9253930846581306341161501751396007179906626390276440778816317329859293051201833026446803192319064768469848854592060418583948105390483359020676230363542389964464558150721605277621726552802547056654)] 1 47),(Sparse.frame 127 [(281474976710656, 11, 75992605548107885068251804707969216967667743060316371562514085167654252790507398756004163439361766779923337894485237873685337091812269488724794173984042385309581455683653478968586083900374630694759046848619232326135358921856938458339609299583453757841319956046333028543271917903952476130193600551499910498109767859998749707150540888404683279540926545934)] 1 47)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07468

namespace NOTTKernel.R07468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07468

namespace NOTTKernel.R07468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07468

namespace NOTTKernel.R07468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07468

namespace NOTTKernel.R07468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07468
