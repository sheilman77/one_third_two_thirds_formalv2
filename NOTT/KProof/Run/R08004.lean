import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012574704360,[],[[50000000000000000,7,5,6],[1830410714286000000000,5,6,7],[158479464285700000000,25,7,20,173],[15718380450000000,1,0],[15718380450000000,1,1],[15718380450000000,1,2],[15718380450000000,1,3],[15718380450000000,1,4],[15718380450000000,1,5],[15718380450000000,1,6],[15718380450000000,1,7]]⟩
def wire : List Int := ([8,1,-25824885098989,12,0,0,0,3182163990074,0,0,1,1,1,3180592152029,0,1,0,1571838045,2,1,1,3180592152029,0,1,0,1571838045,3,2,1,3179020313984,0,2,2,3143676090,1,3143676090,5,2,1,3179020313984,0,1,1,3143676090,7,3,1,3177448475939] ++ ([0,2,5,4715514135,3,4715514135,15,4,1,3175876637894,0,1,7,6287352180,31,5,1,6247465514135,0,1,15,-15357944381205,63,6,1,3143676090,0,1,31,37465931028270,95,6,1,7585072247518,0,1,31,-8025640400298,127,7,1,1340750409473,0,2,95,43710252866315,63,-9363247133681] ++ [255,8,1,0,0,1,127,10726003275784]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,255],12,255,-25824885098989,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3182163990074,0,23486461169618,[],[0,1,2,3,5,7,15,31,63,95,127,255]⟩] [⟨1,3180592152029,0,23484889331573,[(0, 1571838045)],[1,3,5,7,15,31,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,3180592152029,0,23484889331573,[(0, 1571838045)],[2,3,7,15,31,63,95,127,255]⟩] (HAppend.hAppend [⟨3,3179020313984,0,23481745655483,[(2, 3143676090),(1, 3143676090)],[3,7,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3179020313984,0,23481745655483,[(1, 3143676090)],[5,7,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3177448475939,0,23477030141348,[(5, 4715514135),(3, 4715514135)],[7,15,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3175876637894,0,23470742789168,[(7, 6287352180)],[15,31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6247465514135,0,38828687170373,[(15, -15357944381205)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,3143676090,0,1362756142103,[(31, 37465931028270)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,7585072247518,0,54436256142099,[(31, -8025640400298)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,1340750409473,0,10726003275784,[(95, 43710252866315),(63, -9363247133681)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨11,0,0,0,[(127, 10726003275784)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,95,127]⟩
def initial : Sparse.Cells := [(11, 6, 8715242138058),(10, 6, -55640777516646),(9, 3, -147578254500126),(8, 3, -11103540214422),(7, 3, -123501333299232),(6, 3, -77427500155617),(5, 3, -77446362212157),(4, 1, -25820169584854),(3, 2, -51640339169708),(2, 1, -25823313260944),(1, 1, -25823313260944),(0, 1, -25824885098989)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08004

namespace NOTTKernel.R08004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08004

namespace NOTTKernel.R08004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08004

namespace NOTTKernel.R08004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08004

namespace NOTTKernel.R08004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08004

namespace NOTTKernel.R08004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08004

namespace NOTTKernel.R08004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08004
