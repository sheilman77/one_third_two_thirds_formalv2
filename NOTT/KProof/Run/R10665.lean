import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,95,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002226249324,[],[[515337423312900000,0,5,6],[392638036809800000,0,7,8],[4601226993865000000,32,8,200,1849,9245,3],[2473610360000000,1,0],[2473610360000000,1,1],[2473610360000000,1,2],[2473610360000000,1,3],[2473610360000000,1,4],[2473610360000000,1,5],[2473610360000000,1,6],[2473610360000000,1,7],[2473610360000000,1,8]]⟩
def wire : List Int := ([9,7,-11551741777789,16,0,0,0,922471648097,0,0,1,1,0,922224287061,0,1,0,247361036,2,1,0,922224287061,0,1,0,247361036,3,2,1,921976926025,0,2,2,494722072,1,494722072,5,2,1,921976926025,0,1,1,494722072,7,3,1,921729564989] ++ ([0,2,5,742083108,3,742083108,15,4,1,921482203953,0,1,7,989444144,31,5,1,921234842917,0,1,15,1236805180,47,5,1,921234842917,0,1,15,1236805180,63,6,1,920987481881,0,2,47,1484166216,31,1484166216,95,6,1,920987481881,0,1,31,5154858399345] ++ [127,7,1,920740120845,0,2,95,1731527252,63,1731527252,223,7,1,920740120845,0,1,95,1731527252,255,8,1,920492759809,0,2,223,1978888288,127,1978888288,383,8,1,247361036,0,1,127,11290322446570,511,9,1,0,0,2,383,2226249324,255,8284434838281]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,223,255,383,511],16,511,-11551741777789,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,922471648097,0,8293339835577,[],[0,1,2,3,5,7,15,31,47,63,95,127,223,255,383,511]⟩] (HAppend.hAppend [⟨1,922224287061,0,8293092474541,[(0, 247361036)],[1,3,5,7,15,31,47,63,95,127,223,255,383,511]⟩] [⟨2,922224287061,0,8293092474541,[(0, 247361036)],[2,3,7,15,31,47,63,95,127,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,921976926025,0,8292597752469,[(2, 494722072),(1, 494722072)],[3,7,15,31,47,63,95,127,223,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,921976926025,0,8292597752469,[(1, 494722072)],[5,7,15,31,47,63,95,127,223,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,921729564989,0,8291855669361,[(5, 742083108),(3, 742083108)],[7,15,31,47,63,95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,921482203953,0,8290866225217,[(7, 989444144)],[15,31,47,63,95,127,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,921234842917,0,8289629420037,[(15, 1236805180)],[31,63,95,127,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,921234842917,0,8289629420037,[(15, 1236805180)],[47,63,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,920987481881,0,8288145253821,[(47, 1484166216),(31, 1484166216)],[63,127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,920987481881,0,8288145253821,[(31, 5154858399345)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,920740120845,0,8286413726569,[(95, 1731527252),(63, 1731527252)],[127,255,383,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,920740120845,0,8286413726569,[(95, 1731527252)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,920492759809,0,8284434838281,[(223, 1978888288),(127, 1978888288)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,247361036,0,2226249324,[(127, 11290322446570)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 2226249324),(255, 8284434838281)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,223,255,383]⟩
def initial : Sparse.Cells := [(15, 21, 5009142035634),(14, 9, 13169683699488),(13, 12, -107593795967142),(12, 3, -19174324306956),(11, 9, -88443218319642),(10, 3, -19179518888712),(9, 6, -69279283176198),(8, 3, -34644094086747),(7, 3, -34644094086747),(6, 3, -34647804502287),(5, 3, -34650772834719),(4, 1, -11550999694681),(3, 2, -23101999389362),(2, 1, -11551494416753),(1, 1, -11551494416753),(0, 1, -11551741777789)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,26,[]⟩,⟨7,19,[]⟩,⟨15,13,[]⟩,⟨31,4,[]⟩]
def batchB005 : List Choice := [⟨47,7,[]⟩,⟨63,3,[]⟩,⟨95,0,[]⟩,⟨127,2,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R10665

namespace NOTTKernel.R10665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10665

namespace NOTTKernel.R10665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10665

namespace NOTTKernel.R10665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10665

namespace NOTTKernel.R10665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10665

namespace NOTTKernel.R10665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10665

namespace NOTTKernel.R10665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R10665

namespace NOTTKernel.R10665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,95,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10665
