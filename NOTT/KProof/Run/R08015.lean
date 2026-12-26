import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060361332992,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[30770177543920000000,25,8,100,943],[67068147770000000,1,0],[67068147770000000,1,1],[67068147770000000,1,2],[67068147770000000,1,3],[67068147770000000,1,4],[67068147770000000,1,5],[67068147770000000,1,6],[67068147770000000,1,7],[67068147770000000,1,8]]⟩
def wire : List Int := (([9,1,-25170955581969,20,0,0,0,3137379087383,0,0,1,1,1,3130672272606,0,1,0,6706814777,2,1,1,3130672272606,0,1,0,6706814777,3,2,1,3123965457829,0,2,2,13413629554,1,13413629554,5,2,1,3888758220684,0,1,1,-1516171896156,7,3,1,3882051405907] ++ [0,2,5,20120444331,3,-2274257844234,15,4,1,3875344591130,0,1,7,26827259108,31,5,1,3868637776353,0,1,15,33534073885,63,6,1,4817845435868,0,1,31,-5695245957090,127,7,1,9259655585,0,1,63,33660100461981,191,7,1,4815292595060,0,1,63,17869885656,255,8]) ++ ([1,6706814777,0,2,191,38468686242264,127,20422726464,261,3,1,3882051405907,0,1,5,20120444331,263,4,1,3875344591130,0,2,261,26827259108,7,26827259108,271,5,1,3868637776353,0,2,263,33534073885,15,33534073885,287,6,1,3861930961576,0,2,271,40240888662,31,40240888662,319,7] ++ [1,4811138621091,0,2,287,-6644453616605,63,46947703439,383,8,1,2552840808,0,2,319,38468686242264,127,53654518216,447,8,1,4808585780283,0,2,319,20422726464,191,53654518216,511,9,1,0,0,3,447,43277272022547,383,22975567272,255,60361332993]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,261,263,271,287,319,383,447,511],20,511,-25170955581969,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3137379087383,0,25847708523469,[],[0,1,2,3,5,7,15,31,63,127,191,255,261,263,271,287,319,383,447,511]⟩] [⟨1,3130672272606,0,25841001708692,[(0, 6706814777)],[1,3,5,7,15,31,63,127,191,255,261,263,271,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3130672272606,0,25841001708692,[(0, 6706814777)],[2,3,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩] [⟨3,3123965457829,0,25827588079138,[(2, 13413629554),(1, 13413629554)],[3,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3888758220684,0,28121966367703,[(1, -1516171896156)],[5,7,15,31,63,127,191,255,261,263,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3882051405907,0,28101845923372,[(5, 20120444331),(3, -2274257844234)],[7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3875344591130,0,28075018664264,[(7, 26827259108)],[15,31,63,127,191,255,271,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,3868637776353,0,28041484590379,[(15, 33534073885)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4817845435868,0,33736730547469,[(31, -5695245957090)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨9,9259655585,0,76630085488,[(63, 33660100461981)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,4815292595060,0,38529047575257,[(63, 17869885656)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,6706814777,0,60361332993,[(191, 38468686242264),(127, 20422726464)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3882051405907,0,31947810414586,[(5, 20120444331)],[261,263,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3875344591130,0,31920983155478,[(261, 26827259108),(7, 26827259108)],[263,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3868637776353,0,31887449081593,[(263, 33534073885),(15, 33534073885)],[271,287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3861930961576,0,31847208192931,[(271, 40240888662),(31, 40240888662)],[287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,4811138621091,0,38491661809536,[(287, -6644453616605),(63, 46947703439)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2552840808,0,22975567272,[(319, 38468686242264),(127, 53654518216)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,4808585780283,0,43277272022547,[(319, 20422726464),(191, 53654518216)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 43277272022547),(383, 22975567272),(255, 60361332993)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,127,191,255,261,263,271,287,319,383,447]⟩
def initial : Sparse.Cells := [(19, 38, 247911922586550),(18, 16, -532839641060939),(17, 16, 67914476373436),(16, 13, -434904569661535),(15, 10, -270185736550750),(14, 7, -189258743253588),(13, 4, -108063477365346),(12, 1, -26660300219017),(11, 6, 19670957838991),(10, 3, -98361530398084),(9, 3, 2565161330891),(8, 3, -98415140055052),(7, 3, -81329402183782),(6, 3, -81430004405437),(5, 3, -81510486182761),(4, 1, -26680420663348),(3, 2, -50301670275276),(2, 1, -25164248767192),(1, 1, -25164248767192),(0, 1, -25170955581969)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08015

namespace NOTTKernel.R08015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08015

namespace NOTTKernel.R08015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08015

namespace NOTTKernel.R08015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08015

namespace NOTTKernel.R08015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08015

namespace NOTTKernel.R08015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08015

namespace NOTTKernel.R08015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08015
