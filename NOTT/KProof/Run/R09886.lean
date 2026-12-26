import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,13,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019506026928,[],[[369272768582400000,4,1,2],[1710656100458000000000,5,2,3],[22983081068590000,7,5,6],[17130943538240000000,1,7],[587652006401000000000,5,6,7],[24382533660000000,1,0],[24382533660000000,1,1],[24382533660000000,1,2],[24382533660000000,1,3],[24382533660000000,1,4],[24382533660000000,1,5],[24382533660000000,1,6]]⟩
def wire : List Int := (([8,7,-13924263285288,20,0,0,0,1998992702911,0,0,1,1,0,3976041125531,0,1,0,-1977048422620,2,1,0,-1965003811806,0,1,0,3963996514717,3,2,1,12044610814,0,2,2,-3954096845240,1,7927993029434,5,2,1,3976187781546,0,1,1,-293312030,7,3,1,12191266829] ++ [0,2,5,11891989544151,3,-439968045,13,3,1,6843302114999,0,1,5,-8601343000359,15,4,1,2879305600282,0,2,13,15855986058868,7,-11468457333812,19,3,1,9606357448,0,1,3,7314760098,23,4,1,9753013463,0,2,19,-586624060,7,9753013464,31,5,1,2876867346916,0,2]) ++ ([23,-14335571667265,15,12191266830,47,5,1,7314760098,0,1,15,14359954200920,63,6,1,4876506732,0,2,47,14629520196,31,17231945041104,77,4,1,7963867955690,0,1,13,-4482263362764,79,5,1,3999871440973,0,2,77,19819982573585,15,-5602829203455,95,6,1,3997433187607,0,2,79,14629520196] ++ [31,-6723395044146,111,6,1,1127880600789,0,2,79,17231945041104,47,-6723395044146,127,7,1,1125442347423,0,3,111,17067773562,95,20103935881288,63,-7843960884837,223,7,1,2871990840184,0,1,95,7878096431961,255,8,1,0,0,2,223,22975926721472,127,9003538779384]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,223,255],20,255,-13924263285288,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1998992702911,0,4072579073901,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,223,255]⟩] [⟨1,3976041125531,0,11990672433858,[(0, -1977048422620)],[1,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,-1965003811806,0,108582559184,[(0, 3963996514717)],[2,3,7,15,19,23,31,47,63,79,95,111,127,223,255]⟩] [⟨3,12044610814,0,4062679404424,[(2, -3954096845240),(1, 7927993029434)],[3,7,15,19,23,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3976187781546,0,15957693826001,[(1, -293312030)],[5,7,13,15,23,31,47,63,77,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,12191266829,0,4065704281850,[(5, 11891989544151),(3, -439968045)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6843302114999,0,31390147674531,[(5, -8601343000359)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2879305600282,0,15534161615663,[(13, 15855986058868),(7, -11468457333812)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,9606357448,0,4055364644326,[(3, 7314760098)],[19,23,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨9,9753013463,0,4055951268386,[(19, -586624060),(7, 9753013464)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2876867346916,0,18391522935651,[(23, -14335571667265),(15, 12191266830)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7314760098,0,1174207414743,[(15, 14359954200920)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4876506732,0,1159577894547,[(47, 14629520196),(31, 17231945041104)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨13,7963867955690,0,46072534167635,[(13, -4482263362764)],[77,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,3999871440973,0,26252551594050,[(77, 19819982573585),(15, -5602829203455)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3997433187607,0,29107474660672,[(79, 14629520196),(31, -6723395044146)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,1127880600789,0,9020606552946,[(79, 17231945041104),(47, -6723395044146)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1125442347423,0,9003538779384,[(111, 17067773562),(95, 20103935881288),(63, -7843960884837)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,2871990840184,0,22975926721472,[(95, 7878096431961)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 22975926721472),(127, 9003538779384)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(19, 50, 139687483404387),(18, 14, -238993864667214),(17, 36, -267109022086831),(16, 9, -52771607128734),(15, 14, -349287214714668),(14, 5, -100527057292323),(13, 1, -28985211383061),(12, 13, -44687421040638),(11, 4, -11510694865347),(10, 9, -188322749626011),(9, 5, -47743144687979),(8, 2, -21873052774089),(7, 4, -68950511669027),(6, 1, -24502948020297),(5, 3, -25898177706162),(4, 1, -15901605019938),(3, 2, -21887682294285),(2, 1, -9960266770571),(1, 1, -15901311707908),(0, 1, -13924263285288)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,60,[]⟩,⟨5,13,[]⟩,⟨7,16,[]⟩,⟨13,0,[]⟩]
def batchB004 : List Choice := [⟨15,6,[]⟩,⟨19,11,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09886

namespace NOTTKernel.R09886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09886

namespace NOTTKernel.R09886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09886

namespace NOTTKernel.R09886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09886

namespace NOTTKernel.R09886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09886

namespace NOTTKernel.R09886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09886

namespace NOTTKernel.R09886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09886

namespace NOTTKernel.R09886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,13,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09886
