import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002044337009,[],[[254442685594200000,0,0,1],[466973238822000000,0,1,2],[250374001028400000,0,4,5],[2635431594630000000,1,5],[188983089250000,7,4,5],[3407228350000000,1,0],[3407228350000000,1,1],[3407228350000000,1,2],[3407228350000000,1,3],[3407228350000000,1,4]]⟩
def wire : List Int := ([6,1,-5183672431043,13,0,0,0,265246773637,0,0,1,1,1,264906050802,0,1,0,340722835,2,1,1,264906050802,0,1,0,2544767578777,3,2,1,269262502651,0,2,2,-8712903698,1,-8712903698,5,2,1,264565327967,0,1,1,4670413833890,7,3,1,268921779816] ++ ([0,2,5,-13069355547,3,1022168505,13,3,1,264224605132,0,1,5,1022168505,15,4,1,268581056981,0,2,13,-17425807396,7,1362891340,31,5,1,244644850538,0,1,15,119681032215,35,3,1,24617652113,0,1,3,3237674561898,39,4,1,24276929278,0,2,35,1362891340] ++ [7,3482319412436,47,5,1,23936206443,0,2,39,1703614175,15,3726964262974,63,6,1,0,0,2,47,143617238658,31,1467869103228]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,31,35,39,47,63],13,63,-5183672431043,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,265246773637,0,1581563014425,[],[0,1,2,3,5,7,13,15,31,35,39,47,63]⟩] [⟨1,264906050802,0,1581222291590,[(0, 340722835)],[1,3,5,7,13,15,31,35,39,47,63]⟩]) (HAppend.hAppend [⟨2,264906050802,0,1581222291590,[(0, 2544767578777)],[2,3,7,15,31,35,39,47,63]⟩] (HAppend.hAppend [⟨3,269262502651,0,1589935195288,[(2, -8712903698),(1, -8712903698)],[3,7,15,31,35,39,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,264565327967,0,1571146496552,[(1, 4670413833890)],[5,7,13,15,31,39,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,268921779816,0,1588913026783,[(5, -13069355547),(3, 1022168505)],[7,15,31,39,47,63]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,264224605132,0,1570124328047,[(5, 1022168505)],[13,15,31,47,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,268581056981,0,1587550135443,[(13, -17425807396),(7, 1362891340)],[15,31,47,63]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,244644850538,0,1467869103228,[(15, 119681032215)],[31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,24617652113,0,146683744173,[(3, 3237674561898)],[35,39,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,24276929278,0,145320852833,[(35, 1362891340),(7, 3482319412436)],[39,47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,23936206443,0,143617238658,[(39, 1703614175),(15, 3726964262974)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,0,0,0,[(47, 143617238658),(31, 1467869103228)],[63]⟩])))))).toArray,[1,2,3,5,7,13,15,31,35,39,47]⟩
def initial : Sparse.Cells := [(12, 13, 5503220127826),(11, 9, 6749302538046),(10, 5, 721765515189),(9, 2, -1364313244074),(8, 4, -8410113971054),(7, 4, -8888838099914),(6, 1, -511895705813),(5, 3, -8363605260725),(4, 1, -512917874318),(3, 2, -7839662367870),(2, 1, -2638904852266),(1, 1, -5183331708208),(0, 1, -5183672431043)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,83,[1,22,23,24,25,26,30,31,42,44,53,55,56,57,70,72,73,74,75,76]⟩]
def hB001P00000_1 : List Nat := [1,2,19,20,22,33,34,36,42,43,48,49,51,52,63,64,66,72,73,78,79,81,82,85,90,91,93,95,96]
def hB001P00000_2 : List Nat := [98,99,100]
def batchB001 : List Choice := [⟨2,104,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,77,[1,2,3,14,15,17,20,21,26,27,30,36,37,42,43,44,49,50,53,54,59,60,62,64,65,67,68,69,71,72]⟩,⟨5,5,[]⟩,⟨7,8,[6,7]⟩]
def batchB005 : List Choice := [⟨13,3,[]⟩,⟨15,3,[2]⟩,⟨31,2,[1]⟩,⟨35,24,[1,2,3,4,5,6,7]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R07531

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07531

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07531

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07531

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07531

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(70368744177664, 9, 76548497542467711081494453255151664849346642425731174605214609094142864610366596001767313476856767436619758227349811322905654546290305963379881423341609235982290369806170752947882549840380580912373396596235355609442152669916730747840425182554598782267138222201116246074108141580)] 6 1261553382309500930)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(140737488355328, 2, 871570374666318366703775183064901221894048676882446250391842828)] 1 31),(Sparse.frame 127 [(70368744177664, 9, 76548497542467711081494453255151664849346642425731174605214609094142864610366596001767313476856767436619758227349811322905654546290305963379881423341609235982290369806170752947882549840380580912373396596235355609442152669916730747840425182554598782267138222201116246074108141580)] 2 71711)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 104 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07531

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07531

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07531

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07531

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R07531

namespace NOTTKernel.R07531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07531
