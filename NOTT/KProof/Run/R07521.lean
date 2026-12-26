import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,15,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002298947986,[],[[250657146660100000,0,0,1],[449769139342400000,0,1,2],[86163394164400000,0,4,5],[190580192540400000,0,5,6],[11415063646300000000,25,6,20,157],[3284211410000000,1,0],[3284211410000000,1,1],[3284211410000000,1,2],[3284211410000000,1,3],[3284211410000000,1,4],[3284211410000000,1,5],[3284211410000000,1,6]]⟩
def wire : List Int := (([7,1,-5065303228906,16,0,0,0,230600220913,0,0,1,1,1,230271799772,0,1,0,328421141,2,1,1,230271799772,0,1,0,2506899887742,3,2,1,229943378631,0,2,2,656842282,1,656842282,5,2,1,229943378631,0,1,1,4498348235706,7,3,1,229614957490] ++ [0,2,5,985263423,3,985263423,13,3,1,229614957490,0,1,5,985263423,15,4,1,229286536349,0,2,13,1313684564,7,1313684564,23,4,1,229286536349,0,1,7,1313684564,31,5,1,228958115208,0,2,23,1642105705,15,1642105705,47,5,1,228958115208,0,1]) ++ ([15,863276047349,63,6,1,228629694067,0,2,47,1970526846,31,1970526846,79,5,1,656842282,0,1,15,3048950395739,95,6,1,328421141,0,2,79,1970526846,31,3277580089806,111,6,1,328421141,0,2,79,863604468490,47,1371778164402,127,7,1,0,0,3,111,2298947987] ++ [95,2298947987,63,1600407858469]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,47,63,79,95,111,127],16,127,-5065303228906,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,230600220913,0,1607304702430,[],[0,1,2,3,5,7,13,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,230271799772,0,1606976281289,[(0, 328421141)],[1,3,5,7,13,15,23,31,47,63,79,95,111,127]⟩] [⟨2,230271799772,0,1606976281289,[(0, 2506899887742)],[2,3,7,15,23,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,229943378631,0,1606319439007,[(2, 656842282),(1, 656842282)],[3,7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,229943378631,0,1606319439007,[(1, 4498348235706)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,229614957490,0,1605334175584,[(5, 985263423),(3, 985263423)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,229614957490,0,1605334175584,[(5, 985263423)],[13,15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,229286536349,0,1604020491020,[(13, 1313684564),(7, 1313684564)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,229286536349,0,1604020491020,[(7, 1313684564)],[23,31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,228958115208,0,1602378385315,[(23, 1642105705),(15, 1642105705)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,228958115208,0,1374077112389,[(15, 863276047349)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,228629694067,0,1600407858469,[(47, 1970526846),(31, 1970526846)],[63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,656842282,0,4269474833,[(15, 3048950395739)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,328421141,0,2298947987,[(79, 1970526846),(31, 3277580089806)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,328421141,0,2298947987,[(79, 863604468490),(47, 1371778164402)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(111, 2298947987),(95, 2298947987),(63, 1600407858469)],[127]⟩])))))).toArray,[1,2,3,5,7,13,15,23,31,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(15, 30, 12042797258250),(14, 8, 7098192670850),(13, 11, 9484201233384),(12, 4, 3449679766421),(11, 11, -22187763100896),(10, 4, -5293017627139),(9, 7, -16916421269063),(8, 3, -8181794192463),(7, 4, -8746121816535),(6, 1, -565641308636),(5, 3, -8185735246155),(4, 1, -566626572059),(3, 2, -7622064464365),(2, 1, -2558403341164),(1, 1, -5064974807765),(0, 1, -5065303228906)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,44,[]⟩]
def hB001P00000_1 : List Nat := [1,35,37,62,64,79,86,92]
def hB001P00000_2 : List Nat := [98]
def batchB001 : List Choice := [⟨2,99,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,85,[1,2,25,39,42,48,50,65,72,78,84]⟩,⟨5,8,[]⟩]
def batchB004 : List Choice := [⟨7,14,[13]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,7,[6]⟩,⟨31,3,[2]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R07521

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07521

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07521

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07521

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07521

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 12, 5509499538462079014300958826359031078085341617487935345017149992317159480522159808529835080177309188115841347126678219793654123045745686200072076501955380970963753936257767886737057267115311283089176822826715587713959393731853240108348833579034584644724368482408748867376772717501255910116679789175947865736680531087455658428014997896623259361130438871440911513039369618977722701873167)] 8 9523759934648518891804674)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 12, 5509499538462079014300958826359031078085341617487935345017149992317159480522159808529835080177309188115841347126678219793654123045745686200072076501955380970963753936257767886737057267115311283089176822826715587713959393731853240108348833579034584644724368482408748867376772717501255910116679789175947865736680531087455658428014997896623259361130438871440911513039369618977722701873167)] 2 129071)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 99 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07521

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07521

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07521

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07521

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R07521

namespace NOTTKernel.R07521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,15,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07521
