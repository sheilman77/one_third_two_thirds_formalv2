import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065814999000,[],[[50000000000000000,8,6,7],[250000000000000000000,25,7,20,173],[82268748750000000,1,0],[82268748750000000,1,1],[82268748750000000,1,2],[82268748750000000,1,3],[82268748750000000,1,4],[82268748750000000,1,5],[82268748750000000,1,6],[82268748750000000,1,7]]⟩
def wire : List Int := (([8,1,-32837175904206,19,0,0,0,5065814999000,0,0,1,1,1,5057588124125,0,1,0,8226874875,2,1,1,5057588124125,0,1,0,8226874875,3,2,1,5049361249250,0,2,2,16453749750,1,16453749750,5,2,1,5049361249250,0,1,1,16453749750,7,3,1,5041134374375] ++ [0,2,5,24680624625,3,24680624625,15,4,1,5032907499500,0,1,7,32907499500,23,4,1,5032907499500,0,1,7,32907499500,31,5,1,5024680624625,0,2,23,41134374375,15,41134374375,47,5,1,5024680624625,0,1,15,41134374375,63,6,1,5016453749750,0,2,47,49361249250]) ++ ([31,49361249250,127,7,1,8226874875,0,1,63,35057588124125,135,4,1,5032907499500,0,1,7,32907499500,143,5,1,5024680624625,0,2,135,41134374375,15,41134374375,151,5,1,5024680624625,0,2,135,41134374375,23,41134374375,159,6,1,5016453749750,0,3,151,49361249250,143,49361249250] ++ [31,49361249250,175,6,1,5016453749750,0,2,143,49361249250,47,49361249250,191,7,1,5008226874875,0,3,175,57588124125,159,57588124125,63,57588124125,255,8,1,0,0,2,191,40065814999000,127,65814999000]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,135,143,151,159,175,191,255],19,255,-32837175904206,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5065814999000,0,35296167495500,[],[0,1,2,3,5,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] [⟨1,5057588124125,0,35287940620625,[(0, 8226874875)],[1,3,5,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,5057588124125,0,35287940620625,[(0, 8226874875)],[2,3,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] [⟨3,5049361249250,0,35271486870875,[(2, 16453749750),(1, 16453749750)],[3,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5049361249250,0,35271486870875,[(1, 16453749750)],[5,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5041134374375,0,35246806246250,[(5, 24680624625),(3, 24680624625)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5032907499500,0,35213898746750,[(7, 32907499500)],[15,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5032907499500,0,35213898746750,[(7, 32907499500)],[23,31,63,127,151,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5024680624625,0,35172764372375,[(23, 41134374375),(15, 41134374375)],[31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5024680624625,0,35172764372375,[(15, 41134374375)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5016453749750,0,35123403123125,[(47, 49361249250),(31, 49361249250)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,8226874875,0,65814999000,[(63, 35057588124125)],[127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5032907499500,0,40213898746750,[(7, 32907499500)],[135,143,151,159,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5024680624625,0,40172764372375,[(135, 41134374375),(15, 41134374375)],[143,159,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5024680624625,0,40172764372375,[(135, 41134374375),(23, 41134374375)],[151,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5016453749750,0,40123403123125,[(151, 49361249250),(143, 49361249250),(31, 49361249250)],[159,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5016453749750,0,40123403123125,[(143, 49361249250),(47, 49361249250)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,5008226874875,0,40065814999000,[(175, 57588124125),(159, 57588124125),(63, 57588124125)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(191, 40065814999000),(127, 65814999000)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,135,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(18, 45, 290654621608230),(17, 36, -1173845642677416),(16, 9, -293979703786479),(15, 18, -587959407572958),(14, 6, -196282636686486),(13, 6, -196282636686486),(12, 3, -98264721466368),(11, 9, 21538589330646),(10, 9, -293979703786479),(9, 3, -98141318343243),(8, 6, -196282636686486),(7, 3, -98264721466368),(6, 3, -98264721466368),(5, 3, -98363443964868),(4, 1, -32812495279581),(3, 2, -65624990559162),(2, 1, -32828949029331),(1, 1, -32828949029331),(0, 1, -32837175904206)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07834

namespace NOTTKernel.R07834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07834

namespace NOTTKernel.R07834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07834

namespace NOTTKernel.R07834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07834

namespace NOTTKernel.R07834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07834

namespace NOTTKernel.R07834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07834

namespace NOTTKernel.R07834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07834
