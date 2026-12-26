import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10314
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032835129957,[],[[396736183662400000,4,4,5],[30163190816880000000,32,8,200,1849,9245,3],[36483477730000000,1,0],[36483477730000000,1,1],[36483477730000000,1,2],[36483477730000000,1,3],[36483477730000000,1,4],[36483477730000000,1,5],[36483477730000000,1,6],[36483477730000000,1,7],[36483477730000000,1,8]]⟩
def wire : List Int := (([9,7,-54437664238708,21,0,0,0,6065473293331,0,0,1,1,0,6061824945558,0,1,0,3648347773,2,1,0,6061824945558,0,1,0,3648347773,3,2,1,6058176597785,0,2,2,7296695546,1,7296695546,5,2,1,6058176597785,0,1,1,7296695546,7,3,1,6343352191719] ++ [0,2,5,-855526781802,3,-855526781802,15,4,1,6628527785653,0,1,7,-1140702375736,23,4,1,2083518065616,0,1,7,17039336504412,31,5,1,2368693659550,0,2,23,-1425877969670,15,21299170630515,47,5,1,10303417332798,0,1,15,-18374447735725,63,6,1,6043583206695,0,2,47,25559004756618]) ++ ([31,-22049337282870,79,5,1,6624879437880,0,1,15,18241738865,95,6,1,2365045311777,0,2,79,25559004756618,31,21890086638,111,6,1,10299768985025,0,2,79,-22049337282870,47,21890086638,127,7,1,6039934858922,0,3,111,29818838882721,95,-25724226830015,63,25538434411,175,6,1,10299768985025,0,1] ++ ([47,21890086638,191,7,1,6039934858922,0,2,175,29818838882721,63,25538434411,239,7,1,10296120637252,0,2,175,25538434411,111,25538434411,255,8,1,6036286511149,0,3,239,34078673008824,191,29186782184,127,29186782184,495,8,1,4259834126103,0,1,239,48290292089192,511,9,1,0,0,2] ++ [495,38338507134927,255,54326578600341])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511],21,511,-54437664238708,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,6065473293331,0,43422305435407,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] [⟨1,6061824945558,0,43418657087634,[(0, 3648347773)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend [⟨2,6061824945558,0,43418657087634,[(0, 3648347773)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] [⟨3,6058176597785,0,43411360392088,[(2, 7296695546),(1, 7296695546)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6058176597785,0,43411360392088,[(1, 7296695546)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6343352191719,0,44266887173890,[(5, -855526781802),(3, -855526781802)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6628527785653,0,49952599269663,[(7, -1140702375736)],[15,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,2083518065616,0,27227550669478,[(7, 17039336504412)],[23,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2368693659550,0,28653428639148,[(23, -1425877969670),(15, 21299170630515)],[31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,10303417332798,0,79940308573554,[(15, -18374447735725)],[47,63,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6043583206695,0,54381303816936,[(47, 25559004756618),(31, -22049337282870)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6624879437880,0,54190543309128,[(15, 18241738865)],[79,95,111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,2365045311777,0,28631538552510,[(79, 25559004756618),(31, 21890086638)],[95,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,10299768985025,0,84174604265246,[(79, -22049337282870),(47, 21890086638)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,6039934858922,0,54355765382525,[(111, 29818838882721),(95, -25724226830015),(63, 25538434411)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,10299768985025,0,84174604265246,[(47, 21890086638)],[175,191,239,255,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6039934858922,0,54355765382525,[(175, 29818838882721),(63, 25538434411)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,10296120637252,0,86628799224119,[(175, 25538434411),(111, 25538434411)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6036286511149,0,54326578600341,[(239, 34078673008824),(191, 29186782184),(127, 29186782184)],[255,511]⟩] (List.replicate 239 (default : Site))) (HAppend.hAppend [⟨19,4259834126103,0,38338507134927,[(239, 48290292089192)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(495, 38338507134927),(255, 54326578600341)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495]⟩
def initial : Sparse.Cells := [(20, 54, 192278153352069),(19, 9, -249172692990453),(18, 45, -2348291754887166),(17, 9, -683785321793181),(16, 12, -639029048636085),(15, 3, -224326518006042),(14, 24, -1333236165695940),(13, 6, -459688649696838),(12, 9, -316783460547087),(11, 3, -169214119842186),(10, 9, -504388893187905),(9, 3, -224392188265956),(8, 6, -224377695494583),(7, 3, -114728728418337),(6, 3, -169268845058781),(5, 3, -165846737931573),(4, 1, -54426719195389),(3, 2, -108853438390778),(2, 1, -54434015890935),(1, 1, -54434015890935),(0, 1, -54437664238708)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,4,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10314

namespace NOTTKernel.R10314
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10314

namespace NOTTKernel.R10314
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10314

namespace NOTTKernel.R10314
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10314

namespace NOTTKernel.R10314
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10314

namespace NOTTKernel.R10314
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10314

namespace NOTTKernel.R10314
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10314
