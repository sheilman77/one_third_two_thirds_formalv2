import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,0,3],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003953898755,[],[[550276030295700000,0,2,3],[406027486558400000,0,3,4],[4149020106830000000,1,4],[2285360052700000,4,3,4],[7907797510000000,1,0],[7907797510000000,1,1],[7907797510000000,1,2],[7907797510000000,1,3]]⟩
def wire : List Int := ([5,3,-5833283507801,12,0,0,0,419728871804,0,0,1,1,1,418938092053,0,1,0,790779751,3,2,1,419811054421,0,1,1,-1745924736,7,3,1,419020274670,0,1,3,2372339253,8,1,1,394420749408,0,1,0,5528068425353,9,2,1,393629969657,0,2] ++ ([8,1581559502,1,5553376547749,11,3,1,394502932025,0,2,9,-2618887104,3,5578684670145,15,4,1,393712152274,0,2,11,3163119004,7,101232489584,19,3,1,26098902147,0,1,3,5241411322406,23,4,1,25308122396,0,2,19,3163119004,7,5635123474680,27,4,1,790779751,0,2] ++ [19,5603992792541,11,1574848609096,31,5,1,0,0,3,27,3953898755,23,126540611980,15,1968560761370]))
def view : Image := ⟨[0,1,3,7,8,9,11,15,19,23,27,31],12,31,-5833283507801,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,419728871804,0,2071210445222,[],[0,1,3,7,8,9,11,15,19,23,27,31]⟩] [⟨1,418938092053,0,2070419665471,[(0, 790779751)],[1,3,7,9,11,15,19,23,27,31]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,419811054421,0,2072165590207,[(1, -1745924736)],[3,7,11,15,19,23,27,31]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,419020274670,0,2069793250954,[(3, 2372339253)],[7,15,23,31]⟩] [⟨4,394420749408,0,1577765180249,[(0, 5528068425353)],[8,9,11,15,27,31]⟩]) (HAppend.hAppend [⟨5,393629969657,0,1576183620747,[(8, 1581559502),(1, 5553376547749)],[9,11,15,27,31]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,394502932025,0,1578802507851,[(9, -2618887104),(3, 5578684670145)],[11,15,27,31]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,393712152274,0,1968560761370,[(11, 3163119004),(7, 101232489584)],[15,31]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,26098902147,0,129703730984,[(3, 5241411322406)],[19,23,27,31]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,25308122396,0,126540611980,[(19, 3163119004),(7, 5635123474680)],[23,31]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,790779751,0,3953898755,[(19, 5603992792541),(11, 1574848609096)],[27,31]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,0,0,0,[(27, 3953898755),(23, 126540611980),(15, 1968560761370)],[31]⟩])))))).toArray,[1,3,7,8,9,11,15,19,23,27]⟩
def initial : Sparse.Cells := [(11, 10, 9684216716551),(10, 4, 8892169829353),(9, 2, -786407050229),(8, 1, -592827330380),(7, 4, -6564685927033),(6, 3, -843541460096),(5, 2, -582749703247),(4, 1, -305215082448),(3, 1, -5831866313533),(2, 1, -5834238652786),(1, 1, -5832492728050),(0, 1, -5833283507801)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,18,[10,14,15]⟩,⟨3,22,[4,8,9,10,12,13,15,16,18,19,21]⟩,⟨7,8,[1,7]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def hB007P00000_1 : List Nat := (steps [(4,88,0,31928451936430461076507825093585943570010013605139797)])
def hB007P00000_2 : List Nat := [97,98,99,100]
def batchB007 : List Choice := [⟨19,101,(HAppend.hAppend hB007P00000_1 hB007P00000_2)⟩]
def batchB008 : List Choice := [⟨23,10,[1,2,3,4,5,6,7,8,9]⟩,⟨27,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB007 batchB008))⟩
end NOTTKernel.R10986

namespace NOTTKernel.R10986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10986

namespace NOTTKernel.R10986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10986

namespace NOTTKernel.R10986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10986

namespace NOTTKernel.R10986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10986

namespace NOTTKernel.R10986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB007P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(70368744177664, 4, 170366188361281348514673581475777351329999204797340209845862394093851744660911981372538959339899937841990159887994007396363)] 2 47123)]
theorem rootB007 : Sparse.beginGate view 19 = some sB007P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB007P00000_1 : Sparse.Jobs := [(Sparse.frame 119 [(70368744177664, 2, 2022604786781902472363794732458214996378735540510883288621067)] 1 23)]
theorem passB007P00000_1 : Sparse.Segment view sB007P00000_0 0 hB007P00000_1 sB007P00000_1 96 :=
  Sparse.segment view sB007P00000_0 0 hB007P00000_1 sB007P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB007P00000_2 : Sparse.Segment view sB007P00000_1 96 hB007P00000_2 [] 101 :=
  Sparse.segment view sB007P00000_1 96 hB007P00000_2 [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10986

namespace NOTTKernel.R10986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 19 rootB007 (Sparse.join passB007P00000_1 passB007P00000_2)
end NOTTKernel.R10986

namespace NOTTKernel.R10986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10986

namespace NOTTKernel.R10986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB007 passB008))
end NOTTKernel.R10986

namespace NOTTKernel.R10986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,0,3],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10986
