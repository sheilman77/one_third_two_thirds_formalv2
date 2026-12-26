import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,63,43],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3099600000000000,31003463933209958400,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,16,2,9,25,41],[[545295799341720000000,0,4,5],[967063256488720440000000,15],[15579796761258156000000000,1,6],[4225356545216436000000000,1,7],[9329916512448000000000,1,0],[9329916512448000000000,1,1],[9329916512448000000000,1,2],[9329916512448000000000,1,3],[9329916512448000000000,1,4],[9329916512448000000000,1,5],[1,33,5,0,29011897694661613200000000000],[1,34,5,1,29011897694661613200000000000],[1,33,7,0,29011897694661613200000000000],[1,34,7,1,9670632564887204400000000000],[1,33,15,0,29011897694661613200000000000],[1,34,15,1,5802379538932322640000000000],[1,33,21,0,29011897694661613200000000000],[1,34,21,1,29011897694661613200000000000],[1,33,23,0,58023795389323226400000000000],[1,34,23,1,14505948847330806600000000000],[1,33,31,0,87035693083984839600000000000],[1,34,31,1,9670632564887204400000000000],[1,33,47,0,29011897694661613200000000000],[1,34,47,1,4144556813523087600000000000],[1,33,63,0,116047590778646452800000000000],[1,34,63,1,7252974423665403300000000000],[1,33,127,0,116047590778646452800000000000],[1,34,127,1,7252974423665403300000000000],[1,33,175,0,29011897694661613200000000000],[1,34,175,1,3223544188295734800000000000],[1,33,191,0,145059488473308066000000000000],[1,34,191,1,5802379538932322640000000000],[1,33,255,0,261107079251954518800000000000],[1,34,255,1,6368465347608646800000000000]]⟩
def wire : List Int := (([8,7,-2374278089149,19,0,0,0,640764382680,0,0,1,1,0,640463378792,0,1,0,301003888,2,1,0,640463378792,0,1,0,301003888,3,2,1,640162374904,0,2,2,602007776,1,602007776,5,2,1,640162374904,-9359884402717,1,1,602007776,7,3,1,639861371016] ++ [-3119961467573,2,5,903011664,3,903011664,11,3,1,639861371016,0,1,3,903011664,15,4,1,639560367128,-1871976880544,2,11,1204015552,7,1204015552,21,3,1,639861371016,-9359884402717,1,5,903011664,23,4,1,639560367128,-4679942201359,2,21,1204015552,7,1204015552,31,5,1,639259363240,-3119961467573,2]) ++ ([23,1505019440,15,1505019440,43,4,1,639560367128,0,1,11,2963261259,47,5,1,639259363240,-1337126343246,2,43,1505019440,15,3264265147,63,6,1,638958359352,-2339971100680,2,47,1806023328,31,1806023328,127,7,1,136319413641,-2339971100680,1,63,3518472619977,171,5,1,503240953487,0,1,43,681597068205] ++ [175,6,1,502939949599,-1039987155858,2,171,1806023328,47,817916481846,191,7,1,502638945711,-1871976880544,2,175,2107027216,63,954235895487,255,8,1,0,-2054608771329,2,191,4021111565688,127,1090555309128]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,171,175,191,255],19,255,-2374278089149,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,640764382680,0,4615349010753,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,171,175,191,255]⟩] [⟨1,640463378792,0,4615048006865,[(0, 301003888)],[1,3,5,7,11,15,21,23,31,43,47,63,127,171,175,191,255]⟩]) (HAppend.hAppend [⟨2,640463378792,0,4615048006865,[(0, 301003888)],[2,3,7,11,15,23,31,43,47,63,127,171,175,191,255]⟩] [⟨3,640162374904,0,4614445999089,[(2, 602007776),(1, 602007776)],[3,7,11,15,23,31,43,47,63,127,171,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,640162374904,-9359884402717,4614445999089,[(1, 602007776)],[5,7,15,21,23,31,47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,639861371016,-3119961467573,4613542987425,[(5, 903011664),(3, 903011664)],[7,15,23,31,47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,639861371016,0,4613542987425,[(3, 903011664)],[11,15,31,43,47,63,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,639560367128,-1871976880544,4612338971873,[(11, 1204015552),(7, 1204015552)],[15,31,47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,639861371016,-9359884402717,4613542987425,[(5, 903011664)],[21,23,31,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,639560367128,-4679942201359,4612338971873,[(21, 1204015552),(7, 1204015552)],[23,31,63,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,639259363240,-3119961467573,4610833952433,[(23, 1505019440),(15, 1505019440)],[31,63,127,191,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,639560367128,0,4612338971873,[(11, 2963261259)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,639259363240,-1337126343246,4610833952433,[(43, 1505019440),(15, 3264265147)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,638958359352,-2339971100680,4609027929105,[(47, 1806023328),(31, 1806023328)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,136319413641,-2339971100680,1090555309128,[(63, 3518472619977)],[127,255]⟩] (List.replicate 43 (default : Site))) (HAppend.hAppend [⟨15,503240953487,0,4025024616232,[(43, 681597068205)],[171,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,502939949599,-1039987155858,4023218592904,[(171, 1806023328),(47, 817916481846)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,502638945711,-1871976880544,4021111565688,[(175, 2107027216),(63, 954235895487)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,-2054608771329,0,[(191, 4021111565688),(127, 1090555309128)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,127,171,175,191]⟩
def initial : Sparse.Cells := [(18, 41, 15347196607003),(17, 25, -83610504389921),(16, 9, -23582706951712),(15, 2, -3375823472714),(14, 16, -19018973091315),(13, 16, -75314535010947),(12, 7, -25935910898576),(11, 2, -4739017609124),(10, 9, -49407520485618),(9, 4, -28204841006512),(8, 1, -11732356468538),(7, 5, -21216224654065),(6, 2, -4744944131642),(5, 3, -16477300600182),(4, 1, -11733259480202),(3, 2, -4746750154970),(2, 1, -2373977085261),(1, 1, -2373977085261),(0, 1, -2374278089149)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,46,[1,23,45]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,13,[12]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08980

namespace NOTTKernel.R08980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08980

namespace NOTTKernel.R08980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08980

namespace NOTTKernel.R08980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08980

namespace NOTTKernel.R08980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08980

namespace NOTTKernel.R08980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08980

namespace NOTTKernel.R08980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,63,43],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08980
