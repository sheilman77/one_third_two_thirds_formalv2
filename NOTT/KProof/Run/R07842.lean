import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060361332992,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[30770177543920000000,25,8,100,943],[67068147770000000,1,0],[67068147770000000,1,1],[67068147770000000,1,2],[67068147770000000,1,3],[67068147770000000,1,4],[67068147770000000,1,5],[67068147770000000,1,6],[67068147770000000,1,7],[67068147770000000,1,8]]⟩
def wire : List Int := (([9,1,-25170955581969,24,0,0,0,3137379087383,0,0,1,1,1,3130672272606,0,1,0,6706814777,2,1,1,3130672272606,0,1,0,6706814777,3,2,1,3123965457829,0,2,2,13413629554,1,13413629554,5,2,1,3888758220684,0,1,1,-1516171896156,7,3,1,3882051405907] ++ [0,2,5,20120444331,3,-2274257844234,15,4,1,3875344591130,0,1,7,26827259108,23,4,1,3875344591130,0,1,7,26827259108,31,5,1,3868637776353,0,2,23,33534073885,15,33534073885,47,5,1,3868637776353,0,1,15,33534073885,63,6,1,4817845435868,0,2,47,-5695245957090]) ++ ([31,-5695245957090,127,7,1,9259655585,0,1,63,33660100461981,191,7,1,4815292595060,0,1,63,17869885656,255,8,1,6706814777,0,2,191,38468686242264,127,20422726464,261,3,1,3882051405907,0,1,5,20120444331,263,4,1,3875344591130,0,2,261,26827259108,7,26827259108,271,5] ++ ([1,3868637776353,0,2,263,33534073885,15,33534073885,279,5,1,3868637776353,0,2,263,33534073885,23,33534073885,287,6,1,3861930961576,0,3,279,40240888662,271,40240888662,31,40240888662,303,6,1,3861930961576,0,2,271,40240888662,47,40240888662,319,7,1,4811138621091,0,3,303,-6644453616605] ++ [287,-6644453616605,63,46947703439,383,8,1,2552840808,0,2,319,38468686242264,127,53654518216,447,8,1,4808585780283,0,2,319,20422726464,191,53654518216,511,9,1,0,0,3,447,43277272022547,383,22975567272,255,60361332993])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447,511],24,511,-25170955581969,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3137379087383,0,25847708523469,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447,511]⟩] [⟨1,3130672272606,0,25841001708692,[(0, 6706814777)],[1,3,5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3130672272606,0,25841001708692,[(0, 6706814777)],[2,3,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,3123965457829,0,25827588079138,[(2, 13413629554),(1, 13413629554)],[3,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3888758220684,0,28121966367703,[(1, -1516171896156)],[5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3882051405907,0,28101845923372,[(5, 20120444331),(3, -2274257844234)],[7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3875344591130,0,28075018664264,[(7, 26827259108)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3875344591130,0,28075018664264,[(7, 26827259108)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,3868637776353,0,28041484590379,[(23, 33534073885),(15, 33534073885)],[31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3868637776353,0,28041484590379,[(15, 33534073885)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4817845435868,0,33736730547469,[(47, -5695245957090),(31, -5695245957090)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨11,9259655585,0,76630085488,[(63, 33660100461981)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,4815292595060,0,38529047575257,[(63, 17869885656)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,6706814777,0,60361332993,[(191, 38468686242264),(127, 20422726464)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,3882051405907,0,31947810414586,[(5, 20120444331)],[261,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3875344591130,0,31920983155478,[(261, 26827259108),(7, 26827259108)],[263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3868637776353,0,31887449081593,[(263, 33534073885),(15, 33534073885)],[271,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3868637776353,0,31887449081593,[(263, 33534073885),(23, 33534073885)],[279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3861930961576,0,31847208192931,[(279, 40240888662),(271, 40240888662),(31, 40240888662)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3861930961576,0,31847208192931,[(271, 40240888662),(47, 40240888662)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4811138621091,0,38491661809536,[(303, -6644453616605),(287, -6644453616605),(63, 46947703439)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨21,2552840808,0,22975567272,[(319, 38468686242264),(127, 53654518216)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,4808585780283,0,43277272022547,[(319, 20422726464),(191, 53654518216)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 43277272022547),(383, 22975567272),(255, 60361332993)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,261,263,271,279,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(23, 114, 743735767759650),(22, 48, -1598518923182817),(21, 48, 203743429120308),(20, 39, -1304713708984605),(19, 10, -270185736550750),(18, 20, -540371473101500),(17, 7, -189258743253588),(16, 7, -189258743253588),(15, 4, -108063477365346),(14, 1, -26660300219017),(13, 18, 59012873516973),(12, 9, -295084591194252),(11, 9, 7695483992673),(10, 9, -295245420165156),(9, 3, -81329402183782),(8, 6, -162658804367564),(7, 3, -81430004405437),(6, 3, -81430004405437),(5, 3, -81510486182761),(4, 1, -26680420663348),(3, 2, -50301670275276),(2, 1, -25164248767192),(1, 1, -25164248767192),(0, 1, -25170955581969)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07842

namespace NOTTKernel.R07842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07842

namespace NOTTKernel.R07842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07842

namespace NOTTKernel.R07842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07842

namespace NOTTKernel.R07842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07842

namespace NOTTKernel.R07842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07842

namespace NOTTKernel.R07842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07842
