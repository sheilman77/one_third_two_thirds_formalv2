import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002217234558,[],[[345581384403100000,0,2,3],[308441696125700000,0,3,4],[323538622772500000,0,4,5],[2246997147810000000,1,6],[3167477940000000,1,0],[3167477940000000,1,1],[3167477940000000,1,2],[3167477940000000,1,3],[3167477940000000,1,4],[3167477940000000,1,5]]⟩
def wire : List Int := (([7,2,-5149849395161,20,0,0,0,226600201545,0,0,1,1,0,226283453751,0,1,0,316747794,2,1,1,226283453751,0,1,0,316747794,3,2,1,225966705957,0,2,2,633495588,1,633495588,5,2,1,225966705957,0,1,1,633495588,7,3,1,225649958163] ++ [0,2,5,950243382,3,950243382,9,2,1,225966705957,0,1,1,3456447339619,11,3,1,225649958163,0,2,9,950243382,3,3456764087413,13,3,1,225649958163,0,2,9,950243382,5,950243382,15,4,1,225333210369,0,3,13,1266991176,11,1266991176,7,1266991176,19,3]) ++ ([1,225649958163,0,1,3,3085367204639,23,4,1,225333210369,0,2,19,1266991176,7,3085683952433,27,4,1,225333210369,0,2,19,3457080835207,11,1266991176,31,5,1,225016462575,0,3,27,1583738970,23,1583738970,15,1583738970,39,4,1,225333210369,0,1,7,3236653218901,47,5] ++ [1,225016462575,0,2,39,1583738970,15,3236969966695,55,5,1,225016462575,0,2,39,3086000700227,23,1583738970,63,6,1,224699714781,0,3,55,1900486764,47,1900486764,31,1900486764,119,6,1,316747794,0,1,55,1348198288686,127,7,1,0,0,2,119,2217234558,63,1572898003467]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,119,127],20,127,-5149849395161,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,226600201545,0,1579549707141,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,119,127]⟩] [⟨1,226283453751,0,1579232959347,[(0, 316747794)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,226283453751,0,1579232959347,[(0, 316747794)],[2,3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] [⟨3,225966705957,0,1578599463759,[(2, 633495588),(1, 633495588)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,225966705957,0,1578599463759,[(1, 633495588)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,225649958163,0,1577649220377,[(5, 950243382),(3, 950243382)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,225966705957,0,1578599463759,[(1, 3456447339619)],[9,11,13,15,27,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,225649958163,0,1577649220377,[(9, 950243382),(3, 3456764087413)],[11,15,27,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,225649958163,0,1577649220377,[(9, 950243382),(5, 950243382)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,225333210369,0,1576382229201,[(13, 1266991176),(11, 1266991176),(7, 1266991176)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,225649958163,0,1353266253390,[(3, 3085367204639)],[19,23,27,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,225333210369,0,1351999262214,[(19, 1266991176),(7, 3085683952433)],[23,31,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,225333210369,0,1576382229201,[(19, 3457080835207),(11, 1266991176)],[27,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,225016462575,0,1574798490231,[(27, 1583738970),(23, 1583738970),(15, 1583738970)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,225333210369,0,1576382229201,[(7, 3236653218901)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,225016462575,0,1574798490231,[(39, 1583738970),(15, 3236969966695)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,225016462575,0,1350415523244,[(39, 3086000700227),(23, 1583738970)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,224699714781,0,1572898003467,[(55, 1900486764),(47, 1900486764),(31, 1900486764)],[63,127]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨18,316747794,0,2217234558,[(55, 1348198288686)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,0,0,0,[(119, 2217234558),(63, 1572898003467)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,119]⟩
def initial : Sparse.Cells := [(19, 45, 8410186255843),(18, 8, 4006295256711),(17, 37, -53811073005611),(16, 8, -6779291052777),(15, 11, -7183576079662),(14, 3, -5733887068488),(13, 18, -39918523883440),(12, 5, -2285506443436),(11, 5, -10311324779820),(10, 2, -4127063894280),(9, 8, -27350199961644),(8, 2, -6840083972763),(7, 3, -5076405193098),(6, 1, -1693085307748),(5, 3, -15443846725191),(4, 1, -5148899151779),(3, 2, -10297798303558),(2, 1, -5149532647367),(1, 1, -5149532647367),(0, 1, -5149849395161)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,44,[]⟩,⟨3,25,[]⟩]
def batchB002 : List Choice := [⟨5,41,[]⟩,⟨7,13,[]⟩,⟨9,11,[]⟩,⟨11,6,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,2,[]⟩,⟨23,2,[]⟩]
def batchB010 : List Choice := [⟨27,2,[]⟩,⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB010))⟩
end NOTTKernel.R02992

namespace NOTTKernel.R02992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02992

namespace NOTTKernel.R02992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02992

namespace NOTTKernel.R02992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02992

namespace NOTTKernel.R02992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02992

namespace NOTTKernel.R02992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02992

namespace NOTTKernel.R02992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02992

namespace NOTTKernel.R02992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB010))
end NOTTKernel.R02992

namespace NOTTKernel.R02992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02992
