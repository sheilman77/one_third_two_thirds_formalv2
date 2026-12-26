import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016100605151,[],[[122222222222200000,2,4,5],[188888888888900000,2,6,7],[1333333333333000000000,5,7,8],[12222222222220000000,32,8,200,1849,9245,3],[17889561280000000,1,0],[17889561280000000,1,1],[17889561280000000,1,2],[17889561280000000,1,3],[17889561280000000,1,4],[17889561280000000,1,5],[17889561280000000,1,6],[17889561280000000,1,7],[17889561280000000,1,8]]⟩
def wire : List Int := ([9,7,-18565688747668,16,0,0,0,2460545049596,0,0,1,1,0,2458756093468,0,1,0,1788956128,2,1,0,2458756093468,0,1,0,1788956128,3,2,1,2456967137340,0,2,2,3577912256,1,3577912256,5,2,1,2456967137340,0,1,1,3577912256,7,3,1,2455178181212] ++ ([0,2,5,5366868384,3,5366868384,15,4,1,2453389225084,0,1,7,7155824512,23,4,1,8944780640,0,1,7,9784933602288,31,5,1,7155824512,0,2,23,8944780640,15,12231167002860,47,5,1,4896044713400,0,1,15,-12213277441580,63,6,1,3783144646161,0,2,47,6677400403434] ++ [31,-22655932929894,111,6,1,1116477979494,0,1,47,22677400403436,127,7,1,3577912255,0,2,111,7790300470673,63,26456967137342,191,7,1,4892466801145,0,1,63,-7765255084888,255,8,1,1112900067239,0,2,191,30236533871248,127,-8874577239872,511,9,1,0,0,1,255,10016100605151]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,511],16,511,-18565688747668,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2460545049596,0,14747169692423,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,511]⟩] (HAppend.hAppend [⟨1,2458756093468,0,14745380736295,[(0, 1788956128)],[1,3,5,7,15,23,31,47,63,111,127,191,255,511]⟩] [⟨2,2458756093468,0,14745380736295,[(0, 1788956128)],[2,3,7,15,23,31,47,63,111,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2456967137340,0,14741802824039,[(2, 3577912256),(1, 3577912256)],[3,7,15,23,31,47,63,111,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2456967137340,0,14741802824039,[(1, 3577912256)],[5,7,15,23,31,47,63,111,127,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2455178181212,0,14736435955655,[(5, 5366868384),(3, 5366868384)],[7,15,23,31,47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2453389225084,0,17173724575587,[(7, 7155824512)],[15,31,47,63,111,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,8944780640,0,4951502353367,[(7, 9784933602288)],[23,31,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,7155824512,0,4942557572727,[(23, 8944780640),(15, 12231167002860)],[31,63,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4896044713400,0,31609224239388,[(15, -12213277441580)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3783144646161,0,27598490502621,[(47, 6677400403434),(31, -22655932929894)],[63,127,191,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨11,1116477979494,0,8931823835952,[(47, 22677400403436)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3577912255,0,1141523365279,[(111, 7790300470673),(63, 26456967137342)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,4892466801145,0,40252634476399,[(63, -7765255084888)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,1112900067239,0,10016100605151,[(191, 30236533871248),(127, -8874577239872)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨15,0,0,0,[(255, 10016100605151)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255]⟩
def initial : Sparse.Cells := [(15, 21, 36477766506516),(14, 21, -173860346201655),(13, 9, -323307048451458),(12, 12, -16187175712965),(11, 3, -24251028673596),(10, 9, -253419752687466),(9, 3, -92283229883904),(8, 6, -45233126434500),(7, 3, -26310064225836),(6, 3, -55643397559164),(5, 3, -55664865032700),(4, 1, -18560321879284),(3, 2, -37120643758568),(2, 1, -18563899791540),(1, 1, -18563899791540),(0, 1, -18565688747668)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,2,[]⟩,⟨23,6,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10436

namespace NOTTKernel.R10436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10436

namespace NOTTKernel.R10436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10436

namespace NOTTKernel.R10436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10436

namespace NOTTKernel.R10436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10436

namespace NOTTKernel.R10436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10436

namespace NOTTKernel.R10436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10436
