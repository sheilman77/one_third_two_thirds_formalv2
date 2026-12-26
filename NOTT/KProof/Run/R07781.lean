import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07781
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021121529743,[],[[30703656971670000,7,3,4],[32434195200700000,2,5,6],[29754777191620000,7,6,7],[165273633982800000000,25,7,20,173],[26401912180000000,1,0],[26401912180000000,1,1],[26401912180000000,1,2],[26401912180000000,1,3],[26401912180000000,1,4],[26401912180000000,1,5],[26401912180000000,1,6],[26401912180000000,1,7]]⟩
def wire : List Int := (([8,1,-25031206344590,22,0,0,0,3326594209398,0,0,1,1,1,3323954018180,0,1,0,2640191218,2,1,1,3323954018180,0,1,0,2640191218,3,2,1,4060868814060,0,2,2,-1473829591760,1,-1473829591760,5,2,1,3321313826962,0,1,1,5280382436,7,3,1,4821368016873] ++ [0,2,5,-4500162569733,3,-2281497608439,15,4,1,985222734458,0,1,7,15344581129660,23,4,1,7889093522822,0,1,7,-12270902023796,31,5,1,4052948240407,0,2,23,19180726412075,15,-15338627529745,47,5,1,333898639226,0,1,15,3256620476160,63,6,1,3401624145175,0,2,47,-18406353035694]) ++ ([31,3907944571392,95,6,1,983959246944,0,1,31,18413933960778,127,7,1,332635151712,0,2,95,4559268666624,63,21482922954241,131,3,1,3728233662348,0,1,3,997905455136,135,4,1,4488732865161,0,2,131,-3041996811252,7,1330540606848,143,5,1,652587582746,0,2,135,19180726412075,15,1663175758560] ++ ([151,5,1,7556458371110,0,2,135,-15338627529745,23,1663175758560,159,6,1,3720313088695,0,3,151,23016871694490,143,-18406353035694,31,1995810910272,175,6,1,1263487514,0,2,143,3907944571392,47,1995810910272,191,7,1,3068988993463,0,3,175,-21474078541643,159,4559268666624,63,2328446061984,223,7,1,651324095232] ++ [0,2,159,21482922954241,95,2328446061984,255,8,1,0,0,3,223,5210592761856,191,24551911947704,127,2661081213696])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,131,135,143,151,159,175,191,223,255],22,255,-25031206344590,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3326594209398,0,19182603926074,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,131,135,143,151,159,175,191,223,255]⟩] [⟨1,3323954018180,0,19179963734856,[(0, 2640191218)],[1,3,5,7,15,23,31,47,63,95,127,131,135,143,151,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,3323954018180,0,19919518721954,[(0, 2640191218)],[2,3,7,15,23,31,47,63,95,127,131,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend [⟨3,4060868814060,0,21393348313714,[(2, -1473829591760),(1, -1473829591760)],[3,7,15,23,31,47,63,95,127,131,135,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3321313826962,0,19174683352420,[(1, 5280382436)],[5,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4821368016873,0,23674845922153,[(5, -4500162569733),(3, -2281497608439)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,985222734458,0,8330264792493,[(7, 15344581129660)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,7889093522822,0,44815010253173,[(7, -12270902023796)],[23,31,63,95,127,151,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4052948240407,0,25634283841098,[(23, 19180726412075),(15, -15338627529745)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,333898639226,0,5073644316333,[(15, 3256620476160)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3401624145175,0,24144004167937,[(47, -18406353035694),(31, 3907944571392)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,983959246944,0,7220349880320,[(31, 18413933960778)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,332635151712,0,2661081213696,[(95, 4559268666624),(63, 21482922954241)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,3728233662348,0,23124507578276,[(3, 997905455136)],[131,135,143,151,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4488732865161,0,26166504389528,[(131, -3041996811252),(7, 1330540606848)],[135,143,151,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,652587582746,0,6985777977453,[(135, 19180726412075),(15, 1663175758560)],[143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,7556458371110,0,49710387410587,[(135, -15338627529745),(23, 1663175758560)],[151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3720313088695,0,26693515716097,[(151, 23016871694490),(143, -18406353035694),(31, 1995810910272)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,1263487514,0,3077833406061,[(143, 3907944571392),(47, 1995810910272)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3068988993463,0,24551911947704,[(175, -21474078541643),(159, 4559268666624),(63, 2328446061984)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,651324095232,0,5210592761856,[(159, 21482922954241),(95, 2328446061984)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 5210592761856),(191, 24551911947704),(127, 2661081213696)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,131,135,143,151,159,175,191,223]⟩
def initial : Sparse.Cells := [(21, 85, 174583776918510),(20, 28, -77089731074752),(19, 42, -926575837529134),(18, 11, -74393560680938),(17, 22, -520733180073586),(16, 8, -335800138922007),(15, 8, -80356919752539),(14, 5, -140192587429763),(13, 2, -51008980579992),(12, 15, -38743771818580),(11, 6, -42951532366372),(10, 9, -216494158040121),(9, 3, -31287630230351),(8, 6, -153435136131040),(7, 3, -123903941119199),(6, 3, -41057491658831),(5, 3, -87091235047811),(4, 1, -25023285770936),(3, 2, -53004791490264),(2, 1, -25028566153372),(1, 1, -25028566153372),(0, 1, -25031206344590)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,18,[]⟩,⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,15,[]⟩,⟨7,14,[]⟩]
def batchB005 : List Choice := [⟨15,20,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,4,[]⟩,⟨135,3,[]⟩,⟨143,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07781

namespace NOTTKernel.R07781
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07781

namespace NOTTKernel.R07781
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07781

namespace NOTTKernel.R07781
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07781

namespace NOTTKernel.R07781
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07781

namespace NOTTKernel.R07781
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07781

namespace NOTTKernel.R07781
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07781

namespace NOTTKernel.R07781
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07781
