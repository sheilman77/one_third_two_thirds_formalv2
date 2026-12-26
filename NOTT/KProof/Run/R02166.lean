import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008136067051,[],[[89526831004400000,4,1,2],[42199222581300000,7,2,3],[2442404715913000000000,5,3,5],[17786798375100000000,1,6],[664887173696000000000,5,5,6],[11622952930000000,1,0],[11622952930000000,1,1],[11622952930000000,1,2],[11622952930000000,1,3],[11622952930000000,1,4],[11622952930000000,1,5]]⟩
def wire : List Int := (([7,2,-13149619036264,19,0,0,0,1850829142237,0,0,1,1,0,5406108773088,0,1,0,-3555279630851,2,1,1,889223003929,0,1,0,961606138308,3,2,1,4444502634780,0,2,2,-7110559261702,1,1923212276616,5,2,1,966255319480,0,1,1,8879706907216,7,3,1,4649181172] ++ [0,2,5,2884818414924,3,13319560360824,9,2,1,4740059304099,0,1,1,1332098937978,11,3,1,3778453165791,0,2,9,2884818414924,3,1998148406967,13,3,1,965093024187,0,2,9,11324898839736,5,3486885879,15,4,1,3486885879,0,3,13,3846424553232,11,15099865119648,7,4649181172,18,2]) ++ ([1,888060708636,0,1,2,2324590586,19,3,1,4443340339487,0,2,18,-10665838892553,3,3486885879,23,4,1,3486885879,0,2,19,17759413814432,7,4649181172,27,4,1,3777290870498,0,2,19,2664197875956,11,4649181172,31,5,1,2324590586,0,3,27,18874831399560,23,5811476465,15,5811476465] ++ [45,4,1,2076561097415,0,1,13,-4445872292912,47,5,1,1114954959107,0,2,45,4808030691540,15,-5557340366140,63,6,1,1113792663814,0,2,47,6973771758,31,-6668808439368,127,7,1,0,0,1,63,7796548646698]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,127],19,127,-13149619036264,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1850829142237,0,8308808102397,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,127]⟩] [⟨1,5406108773088,0,12902726187107,[(0, -3555279630851)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,127]⟩]) (HAppend.hAppend [⟨2,889223003929,0,7347201964089,[(0, 961606138308)],[2,3,7,11,15,18,19,23,27,31,47,63,127]⟩] [⟨3,4444502634780,0,14457761225791,[(2, -7110559261702),(1, 1923212276616)],[3,7,11,15,19,23,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,966255319480,0,4023019279891,[(1, 8879706907216)],[5,7,13,15,23,31,45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4649181172,0,1138200864967,[(5, 2884818414924),(3, 13319560360824)],[7,15,23,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4740059304099,0,16304875076763,[(1, 1332098937978)],[9,11,13,15,27,31,45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3778453165791,0,16233416803443,[(9, 2884818414924),(3, 1998148406967)],[11,15,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,965093024187,0,4979976237027,[(9, 11324898839736),(5, 3486885879)],[13,15,31,45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3486885879,0,1133551683795,[(13, 3846424553232),(11, 15099865119648),(7, 4649181172)],[15,31,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,888060708636,0,8227126605674,[(2, 2324590586)],[18,19,23,27,31,63,127]⟩]) (HAppend.hAppend [⟨11,4443340339487,0,18892965498227,[(18, -10665838892553),(3, 3486885879)],[19,23,27,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3486885879,0,1133551683795,[(19, 17759413814432),(7, 4649181172)],[23,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,3777290870498,0,20002571606890,[(19, 2664197875956),(11, 4649181172)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2324590586,0,1127740207330,[(27, 18874831399560),(23, 5811476465),(15, 5811476465)],[31,63,127]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨15,2076561097415,0,12611553109996,[(13, -4445872292912)],[45,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1114954959107,0,7803522418456,[(45, 4808030691540),(15, -5557340366140)],[47,63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,1113792663814,0,7796548646698,[(47, 6973771758),(31, -6668808439368)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(63, 7796548646698)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63]⟩
def initial : Sparse.Cells := [(18, 30, 23178681524543),(17, 30, -210717777876397),(16, 10, -69420679873702),(15, 2, -20761350349245),(14, 20, -7990666932915),(13, 6, -91490213857374),(12, 6, -16014134164994),(11, 3, -56924811978322),(10, 1, -12185688307370),(9, 8, -13816667978417),(8, 2, -11869605763421),(7, 3, -42571943050436),(6, 1, -15372799729137),(5, 3, -12381511173484),(4, 1, -7825191759899),(3, 2, -34080258550157),(2, 1, -12188012897956),(1, 1, -16704898667115),(0, 1, -13149619036264)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,13,[]⟩,⟨5,58,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,7,[]⟩,⟨15,3,[]⟩,⟨18,1,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R02166

namespace NOTTKernel.R02166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02166

namespace NOTTKernel.R02166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02166

namespace NOTTKernel.R02166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02166

namespace NOTTKernel.R02166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02166

namespace NOTTKernel.R02166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02166

namespace NOTTKernel.R02166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R02166

namespace NOTTKernel.R02166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02166
