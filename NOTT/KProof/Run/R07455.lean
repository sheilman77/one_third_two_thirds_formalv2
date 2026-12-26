import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003973499516,[],[[472889721135500000,0,1,2],[490125579517500000,0,3,4],[8562239826200000,0,5,6],[14211229760400000000,25,6,20,157],[5676427880000000,1,0],[5676427880000000,1,1],[5676427880000000,1,2],[5676427880000000,1,3],[5676427880000000,1,4],[5676427880000000,1,5],[5676427880000000,1,6]]⟩
def wire : List Int := (([7,1,-5494615292372,16,0,0,0,288198094724,0,0,1,1,1,287630451936,0,1,0,567642788,2,1,1,287630451936,0,1,0,567642788,3,2,1,287062809148,0,2,2,1135285576,1,1135285576,5,2,1,287062809148,0,1,1,4730032496931,7,3,1,286495166360] ++ [0,2,5,1702928364,3,1702928364,13,3,1,286495166360,0,1,5,1702928364,15,4,1,285927523572,0,2,13,2270571152,7,2270571152,19,3,1,286495166360,0,1,3,4902958723539,23,4,1,285927523572,0,2,19,2270571152,7,4903526366327,31,5,1,285359880784,0,2]) ++ ([23,2838213940,15,2838213940,45,4,1,285927523572,0,1,13,2270571152,47,5,1,285359880784,0,2,45,2838213940,15,2838213940,63,6,1,284792237996,0,2,47,3405856728,31,3405856728,95,6,1,567642788,0,1,31,1794375826238,127,7,1,0,0,2,95,3973499516] ++ [63,1993545665972]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,95,127],16,127,-5494615292372,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,288198094724,0,1806863967574,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,95,127]⟩] (HAppend.hAppend [⟨1,287630451936,0,1806296324786,[(0, 567642788)],[1,3,5,7,13,15,19,23,31,45,47,63,95,127]⟩] [⟨2,287630451936,0,1806296324786,[(0, 567642788)],[2,3,7,15,19,23,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,287062809148,0,1805161039210,[(2, 1135285576),(1, 1135285576)],[3,7,15,19,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,287062809148,0,1805161039210,[(1, 4730032496931)],[5,7,13,15,23,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,286495166360,0,1803458110846,[(5, 1702928364),(3, 1702928364)],[7,15,23,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,286495166360,0,1803458110846,[(5, 1702928364)],[13,15,31,45,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,285927523572,0,1801187539694,[(13, 2270571152),(7, 2270571152)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,286495166360,0,1803458110846,[(3, 4902958723539)],[19,23,31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,285927523572,0,1801187539694,[(19, 2270571152),(7, 4903526366327)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,285359880784,0,1798349325754,[(23, 2838213940),(15, 2838213940)],[31,63,95,127]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨11,285927523572,0,1999789736640,[(13, 2270571152)],[45,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,285359880784,0,1996951522700,[(45, 2838213940),(15, 2838213940)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,284792237996,0,1993545665972,[(47, 3405856728),(31, 3405856728)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,567642788,0,3973499516,[(31, 1794375826238)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(95, 3973499516),(63, 1993545665972)],[127]⟩])))))).toArray,[1,2,3,5,7,13,15,19,23,31,45,47,63,95]⟩
def initial : Sparse.Cells := [(15, 23, 9534783140835),(14, 9, 5467447191114),(13, 14, -23878064869531),(12, 5, -13243811618695),(11, 1, -760041653137),(10, 9, -10681935245028),(9, 5, 1790481864770),(8, 2, -1179907280938),(7, 4, -12497961035258),(6, 1, -762312224289),(5, 3, -11744731095577),(4, 1, -764015152653),(3, 2, -10985824728016),(2, 1, -5494047649584),(1, 1, -5494047649584),(0, 1, -5494615292372)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[]⟩]
def hB001P00000_1 : List Nat := [1,45,52,76,91]
def batchB001 : List Choice := [⟨2,97,(HAppend.hAppend hB001P00000_1 [])⟩]
def batchB002 : List Choice := [⟨3,30,[25]⟩,⟨5,8,[]⟩,⟨7,9,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07455

namespace NOTTKernel.R07455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07455

namespace NOTTKernel.R07455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07455

namespace NOTTKernel.R07455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07455

namespace NOTTKernel.R07455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07455

namespace NOTTKernel.R07455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 11, 75933613271447171936479006505329186809377414344347438159834862339891340354287835774188382488472247029603430748673001772675929672306323819644792224623206720765662759409087062550908257405190770899174935172972143139042075728619066317842342832459983328697455437987057198929456327617026211462792127195633594170088208053655780641392118116203561633441477308431)] 5 826961622472706)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 11, 75933613271447171936479006505329186809377414344347438159834862339891340354287835774188382488472247029603430748673001772675929672306323819644792224623206720765662759409087062550908257405190770899174935172972143139042075728619066317842342832459983328697455437987057198929456327617026211462792127195633594170088208053655780641392118116203561633441477308431)] 1 47)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 97 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07455

namespace NOTTKernel.R07455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07455

namespace NOTTKernel.R07455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07455

namespace NOTTKernel.R07455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07455

namespace NOTTKernel.R07455
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07455
