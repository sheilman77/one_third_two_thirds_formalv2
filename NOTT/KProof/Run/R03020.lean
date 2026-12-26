import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000338978367,[],[[174476044582500000,0,1,2],[428748184316600000,0,2,3],[364600138576000000,0,3,4],[13021433520600000,0,5,6],[1915904155240000000,1,6],[484254810000000,1,0],[484254810000000,1,1],[484254810000000,1,2],[484254810000000,1,3],[484254810000000,1,4],[484254810000000,1,5]]⟩
def wire : List Int := (([7,2,-4876190408730,19,0,0,0,191880968410,0,0,1,1,0,191832542929,0,1,0,48425481,2,1,1,191832542929,0,1,0,48425481,3,2,1,191784117448,0,2,2,96850962,1,96850962,5,2,1,191784117448,0,1,1,1744857296787,7,3,1,191735691967] ++ [0,2,5,145276443,3,145276443,9,2,1,191784117448,0,1,1,4287578694128,11,3,1,191735691967,0,2,9,145276443,3,4287627119609,13,3,1,191735691967,0,2,9,1744905722268,5,145276443,15,4,1,191687266486,0,3,13,193701924,11,193701924,7,193701924,19,3]) ++ ([1,191735691967,0,1,3,3646146662203,23,4,1,191687266486,0,2,19,193701924,7,3646195087684,27,4,1,191687266486,0,2,19,4287675545090,11,193701924,31,5,1,191638841005,0,3,27,242127405,23,242127405,15,242127405,47,5,1,191638841005,0,1,15,242127405,63,6] ++ [1,191590415524,0,2,47,290552886,31,290552886,87,5,1,96850962,0,1,23,1088166412826,95,6,1,48425481,0,2,87,290552886,31,1279756828350,127,7,1,0,0,2,95,338978367,63,1341132908668]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,87,95,127],19,127,-4876190408730,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,191880968410,0,1280822188932,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,87,95,127]⟩] [⟨1,191832542929,0,1280773763451,[(0, 48425481)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,87,95,127]⟩]) (HAppend.hAppend [⟨2,191832542929,0,1280773763451,[(0, 48425481)],[2,3,7,11,15,19,23,27,31,47,63,87,95,127]⟩] [⟨3,191784117448,0,1280676912489,[(2, 96850962),(1, 96850962)],[3,7,11,15,19,23,27,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,191784117448,0,1280676912489,[(1, 1744857296787)],[5,7,13,15,23,31,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,191735691967,0,1280531636046,[(5, 145276443),(3, 145276443)],[7,15,23,31,47,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,191784117448,0,1280676912489,[(1, 4287578694128)],[9,11,13,15,27,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,191735691967,0,1280531636046,[(9, 145276443),(3, 4287627119609)],[11,15,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,191735691967,0,1280531636046,[(9, 1744905722268),(5, 145276443)],[13,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,191687266486,0,1280337934122,[(13, 193701924),(11, 193701924),(7, 193701924)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,191735691967,0,1088989646003,[(3, 3646146662203)],[19,23,27,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,191687266486,0,1088795944079,[(19, 193701924),(7, 3646195087684)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,191687266486,0,1280337934122,[(19, 4287675545090),(11, 193701924)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,191638841005,0,1280095806717,[(27, 242127405),(23, 242127405),(15, 242127405)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,191638841005,0,1341423461554,[(15, 242127405)],[47,63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,191590415524,0,1341132908668,[(47, 290552886),(31, 290552886)],[63,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,96850962,0,629531253,[(23, 1088166412826)],[87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,48425481,0,338978367,[(87, 290552886),(31, 1279756828350)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 338978367),(63, 1341132908668)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,47,63,87,95]⟩
def initial : Sparse.Cells := [(18, 49, 8999518534437),(17, 23, 7404179938729),(16, 5, 1037068669155),(15, 26, -33281913532101),(14, 8, -16619503501981),(13, 18, -16669964405156),(12, 5, 4350881217750),(11, 5, -4403763394975),(10, 2, -2459796940168),(9, 8, -16621440521221),(8, 2, -1974796976872),(7, 3, -1765254038034),(6, 1, -588563289121),(5, 3, -12882939121707),(4, 1, -3131284686462),(3, 2, -9752090264574),(2, 1, -4876141983249),(1, 1, -4876141983249),(0, 1, -4876190408730)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,68,[45]⟩]
def batchB001 : List Choice := [⟨3,39,[17]⟩]
def batchB002 : List Choice := [⟨5,88,[1,12,13,18,25,26,35,39,44,53,57,58,64,72,73,79,85]⟩]
def batchB003 : List Choice := [⟨7,45,[1,14,15,25,29,30,36,42]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R03020

namespace NOTTKernel.R03020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03020

namespace NOTTKernel.R03020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03020

namespace NOTTKernel.R03020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03020

namespace NOTTKernel.R03020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03020

namespace NOTTKernel.R03020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03020

namespace NOTTKernel.R03020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03020

namespace NOTTKernel.R03020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03020

namespace NOTTKernel.R03020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R03020

namespace NOTTKernel.R03020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03020
