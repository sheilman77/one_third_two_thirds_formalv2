import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005257437303,[],[[682405781449200000,0,1,2],[26924111712100000,4,1,2],[14533505341930000,7,2,3],[625721456035000000000,5,3,5],[827629078158000000,27,7958],[7510624720000000,1,0],[7510624720000000,1,1],[7510624720000000,1,2],[7510624720000000,1,3],[7510624720000000,1,4],[7510624720000000,1,5],[7510624720000000,1,6]]⟩
def wire : List Int := (([7,6,-8302748569718,17,0,0,0,852487268787,-4965774468948,0,1,1,0,1858288690951,-4965774468948,1,0,-1005801422164,2,1,1,562894335868,0,1,0,289592932919,3,2,1,1568695758032,0,2,2,-2011602844328,1,579185865838,5,2,1,292597182807,-4965774468948,1,1,9955440830780,7,3,1,3004249888] ++ [0,2,5,868778798757,3,4697074524432,9,2,1,2059445250602,-4965774468948,1,1,-402313119302,11,3,1,1769852317683,0,2,9,868778798757,3,-603469678953,13,3,1,493753742458,-4965774468948,2,9,11521132338924,5,-603469678953,15,4,1,204160809539,0,3,13,1158371731676,11,6262766032576,7,-804626238604,21,3]) ++ ([1,291846120335,-4965774468948,1,5,2253187416,23,4,1,2253187416,0,2,21,1158371731676,7,3004249888,29,4,1,493002679986,-4965774468948,2,21,-804626238604,13,3004249888,31,5,1,203409747067,0,3,29,1447964664595,23,-1005782798255,15,3755312360,47,5,1,829131203102,0,1,15,-3124851967815,63,6] ++ [1,828380140630,0,2,47,4506374832,31,-3749822361378,127,7,1,0,0,1,63,5798660984410]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,127],17,127,-8302748569718,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,852487268787,-4965774468948,4021124687688,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,127]⟩] (HAppend.hAppend [⟨1,1858288690951,-4965774468948,6322320464935,[(0, -1005801422164)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,127]⟩] [⟨2,562894335868,0,3731531754769,[(0, 289592932919)],[2,3,7,11,15,23,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1568695758032,0,5743134599097,[(2, -2011602844328),(1, 579185865838)],[3,7,11,15,23,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,292597182807,-4965774468948,1914838873422,[(1, 9955440830780)],[5,7,13,15,21,23,29,31,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3004249888,0,1046060074665,[(5, 868778798757),(3, 4697074524432)],[7,15,23,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2059445250602,-4965774468948,9184138766725,[(1, -402313119302)],[9,11,13,15,29,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1769852317683,0,8315359967968,[(9, 868778798757),(3, -603469678953)],[11,15,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,493753742458,-4965774468948,3210965667068,[(9, 11521132338924),(5, -603469678953)],[13,15,29,31,47,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,204160809539,0,2052593935392,[(13, 1158371731676),(11, 6262766032576),(7, -804626238604)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,291846120335,-4965774468948,2201427556453,[(5, 2253187416)],[21,23,29,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,2253187416,0,1043055824777,[(21, 1158371731676),(7, 3004249888)],[23,31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,493002679986,-4965774468948,3496803287627,[(21, -804626238604),(13, 3004249888)],[29,31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,203409747067,0,2048838623032,[(29, 1447964664595),(23, -1005782798255),(15, 3755312360)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,829131203102,0,5803167359242,[(15, -3124851967815)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,828380140630,0,5798660984410,[(47, 4506374832),(31, -3749822361378)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(63, 5798660984410)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63]⟩
def initial : Sparse.Cells := [(16, 23, 15981155108308),(15, 23, -117388047533122),(14, 8, -41101412707723),(13, 15, -20075350403385),(12, 3, -13193106731673),(11, 4, -6027775412998),(10, 1, -4316630442634),(9, 8, -16102596965203),(8, 2, -8077858550211),(7, 3, -28803146277504),(6, 1, -14676637580132),(5, 3, -7844303920652),(4, 1, -4318883630050),(3, 2, -18754122607171),(2, 1, -8013155636799),(1, 1, -14274324460830),(0, 1, -13268523038666)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,51,[]⟩,⟨3,28,[]⟩]
def batchB002 : List Choice := [⟨5,48,[]⟩,⟨7,11,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨21,7,[]⟩,⟨23,1,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R03606

namespace NOTTKernel.R03606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03606

namespace NOTTKernel.R03606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03606

namespace NOTTKernel.R03606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03606

namespace NOTTKernel.R03606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03606

namespace NOTTKernel.R03606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03606

namespace NOTTKernel.R03606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R03606

namespace NOTTKernel.R03606
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03606
