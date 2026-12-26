import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,47,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004765233680,[],[[350939496584000000,0,6,7],[574368269538300000,0,7,8],[3734611693880000000,32,8,200,1849,9245,3],[5294704090000000,1,0],[5294704090000000,1,1],[5294704090000000,1,2],[5294704090000000,1,3],[5294704090000000,1,4],[5294704090000000,1,5],[5294704090000000,1,6],[5294704090000000,1,7],[5294704090000000,1,8]]⟩
def wire : List Int := (([9,7,-10023355933751,20,0,0,0,751687572457,0,0,1,1,0,751158102048,0,1,0,529470409,2,1,0,751158102048,0,1,0,529470409,3,2,1,750628631639,0,2,2,1058940818,1,1058940818,5,2,1,750628631639,0,1,1,1058940818,7,3,1,750099161230] ++ [0,2,5,1588411227,3,1588411227,15,4,1,749569690821,0,1,7,2117881636,23,4,1,749569690821,0,1,7,2117881636,31,5,1,749040220412,0,2,23,2647352045,15,2647352045,47,5,1,749040220412,0,1,15,2647352045,63,6,1,748510750003,0,2,47,3176822454]) ++ ([31,3176822454,127,7,1,747981279594,0,1,63,3706292863,175,6,1,748510750003,0,1,47,3512571788294,191,7,1,747981279594,0,2,175,3706292863,63,3513101258703,255,8,1,747451809185,0,2,191,4235763272,127,4235763272,287,6,1,1588411227,0,1,31,10228393550493,319,7] ++ [1,1058940818,0,2,287,3706292863,63,10975845359678,383,8,1,529470409,0,2,319,4235763272,127,11723297168863,447,8,1,529470409,0,2,319,3513630729112,191,5979614473480,511,9,1,0,0,3,447,4765233681,383,4765233681,255,6727066282665]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,287,319,383,447,511],20,511,-10023355933751,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,751687572457,0,6746127217389,[],[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,287,319,383,447,511]⟩] [⟨1,751158102048,0,6745597746980,[(0, 529470409)],[1,3,5,7,15,23,31,47,63,127,175,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,751158102048,0,6745597746980,[(0, 529470409)],[2,3,7,15,23,31,47,63,127,175,191,255,287,319,383,447,511]⟩] [⟨3,750628631639,0,6744538806162,[(2, 1058940818),(1, 1058940818)],[3,7,15,23,31,47,63,127,175,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,750628631639,0,6744538806162,[(1, 1058940818)],[5,7,15,23,31,47,63,127,175,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,750099161230,0,6742950394935,[(5, 1588411227),(3, 1588411227)],[7,15,23,31,47,63,127,175,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,749569690821,0,6740832513299,[(7, 2117881636)],[15,31,47,63,127,175,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,749569690821,0,6740832513299,[(7, 2117881636)],[23,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,749040220412,0,6738185161254,[(23, 2647352045),(15, 2647352045)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,749040220412,0,6738185161254,[(15, 2647352045)],[47,63,127,175,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,748510750003,0,6735008338800,[(47, 3176822454),(31, 3176822454)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,747981279594,0,6731302045937,[(63, 3706292863)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨12,748510750003,0,5988086000024,[(47, 3512571788294)],[175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,747981279594,0,5984379707161,[(175, 3706292863),(63, 3513101258703)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,747451809185,0,6727066282665,[(191, 4235763272),(127, 4235763272)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1588411227,0,12707289816,[(31, 10228393550493)],[287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,1058940818,0,9000996953,[(287, 3706292863),(63, 10975845359678)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,529470409,0,4765233681,[(319, 4235763272),(127, 11723297168863)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,529470409,0,4765233681,[(319, 3513630729112),(191, 5979614473480)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 4765233681),(383, 4765233681),(255, 6727066282665)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,175,191,255,287,319,383,447]⟩
def initial : Sparse.Cells := [(19, 72, 55445783703465),(18, 27, 56442795596016),(17, 24, 25469024643240),(16, 15, 9972590535084),(15, 6, 1277878037262),(14, 21, -167977455389487),(13, 12, -77989629557508),(12, 3, -19508526267966),(11, 9, -90076776860691),(10, 9, -90110133496458),(9, 3, -30046241632848),(8, 6, -60092483265696),(7, 3, -30054183688983),(6, 3, -30054183688983),(5, 3, -30060537333891),(4, 1, -10021767522524),(3, 2, -20043535045048),(2, 1, -10022826463342),(1, 1, -10022826463342),(0, 1, -10023355933751)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,43,[]⟩,⟨5,43,[]⟩]
def batchB002 : List Choice := [⟨7,34,[]⟩,⟨15,21,[]⟩,⟨23,15,[]⟩,⟨31,10,[]⟩,⟨47,11,[]⟩]
def batchB007 : List Choice := [⟨63,6,[]⟩,⟨127,3,[2]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R10474

namespace NOTTKernel.R10474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10474

namespace NOTTKernel.R10474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10474

namespace NOTTKernel.R10474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10474

namespace NOTTKernel.R10474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10474

namespace NOTTKernel.R10474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10474

namespace NOTTKernel.R10474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10474

namespace NOTTKernel.R10474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R10474

namespace NOTTKernel.R10474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,47,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10474
