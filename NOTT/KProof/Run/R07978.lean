import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07978
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021028731119,[],[[37528169138410000,7,5,6],[30770177543920000,7,6,7],[158508266588300000000,25,7,20,173],[26285913900000000,1,0],[26285913900000000,1,1],[26285913900000000,1,2],[26285913900000000,1,3],[26285913900000000,1,4],[26285913900000000,1,5],[26285913900000000,1,6],[26285913900000000,1,7]]⟩
def wire : List Int := (([8,1,-24488087311286,18,0,0,0,3191194062884,0,0,1,1,1,3188565471494,0,1,0,2628591390,2,1,1,3188565471494,0,1,0,2628591390,3,2,1,3185936880104,0,2,2,5257182780,1,5257182780,5,2,1,3185936880104,0,1,1,5257182780,7,3,1,3183308288714] ++ [0,2,5,7885774170,3,7885774170,15,4,1,4878235104115,0,1,7,-6779707261604,31,5,1,4875606512725,0,1,15,13142956950,63,6,1,187398363559,0,1,31,28129248894996,79,5,1,4786612909320,0,1,15,458110973975,95,6,1,4783984317930,0,2,79,15771548340,31,549733168770]) ++ ([127,7,1,95776168764,0,2,95,32817457044162,63,641355363565,143,5,1,4782458935351,0,1,15,478880843820,159,6,1,4779830343961,0,2,143,15771548340,31,574657012584,191,7,1,91622194795,0,2,159,32817457044162,63,670433181348,207,6,1,4690836740556,0,2,143,549733168770,79,574657012584] ++ [223,7,1,4688208149166,0,3,207,18400139730,159,641355363565,95,670433181348,255,8,1,0,0,3,223,37505665193328,191,732977558360,127,766209350112]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,143,159,191,207,223,255],18,255,-24488087311286,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3191194062884,0,22781866878390,[],[0,1,2,3,5,7,15,31,63,79,95,127,143,159,191,207,223,255]⟩] [⟨1,3188565471494,0,22779238287000,[(0, 2628591390)],[1,3,5,7,15,31,63,79,95,127,143,159,191,207,223,255]⟩]) (HAppend.hAppend [⟨2,3188565471494,0,22779238287000,[(0, 2628591390)],[2,3,7,15,31,63,79,95,127,143,159,191,207,223,255]⟩] [⟨3,3185936880104,0,22773981104220,[(2, 5257182780),(1, 5257182780)],[3,7,15,31,63,79,95,127,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3185936880104,0,22773981104220,[(1, 5257182780)],[5,7,15,31,63,79,95,127,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3183308288714,0,22766095330050,[(5, 7885774170),(3, 7885774170)],[7,15,31,63,79,95,127,143,159,191,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4878235104115,0,29545802591654,[(7, -6779707261604)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4875606512725,0,29532659634704,[(15, 13142956950)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,187398363559,0,1403410739708,[(31, 28129248894996)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4786612909320,0,33599437942614,[(15, 458110973975)],[79,95,127,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4783984317930,0,33583666394274,[(79, 15771548340),(31, 549733168770)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,95776168764,0,766209350112,[(95, 32817457044162),(63, 641355363565)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4782458935351,0,33566206150862,[(15, 478880843820)],[143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4779830343961,0,33550434602522,[(143, 15771548340),(31, 574657012584)],[159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,91622194795,0,732977558360,[(159, 32817457044162),(63, 670433181348)],[191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4690836740556,0,37524065333058,[(143, 549733168770),(79, 574657012584)],[207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4688208149166,0,37505665193328,[(207, 18400139730),(159, 641355363565),(95, 670433181348)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 37505665193328),(191, 732977558360),(127, 766209350112)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,79,95,127,143,159,191,207,223]⟩
def initial : Sparse.Cells := [(17, 36, 157001572212390),(16, 18, -542013503307408),(15, 6, -181327992149853),(14, 9, 5322367228986),(13, 6, -184264781062218),(12, 3, -92319426542190),(11, 9, 5098052634660),(10, 6, -184401862203195),(9, 3, -92381736151725),(8, 3, -9328893517812),(7, 3, -93716640202800),(6, 3, -93756069073650),(5, 3, -73416947288838),(4, 1, -24480201537116),(3, 2, -48960403074232),(2, 1, -24485458719896),(1, 1, -24485458719896),(0, 1, -24488087311286)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,5,[1,2,3,4]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07978

namespace NOTTKernel.R07978
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07978

namespace NOTTKernel.R07978
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07978

namespace NOTTKernel.R07978
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07978

namespace NOTTKernel.R07978
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07978

namespace NOTTKernel.R07978
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07978

namespace NOTTKernel.R07978
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07978
