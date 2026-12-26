import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,127,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059836362723,[],[[50000000000000000,8,7,8],[250000000000000000000,26,8,20,177],[66484847470000000,1,0],[66484847470000000,1,1],[66484847470000000,1,2],[66484847470000000,1,3],[66484847470000000,1,4],[66484847470000000,1,5],[66484847470000000,1,6],[66484847470000000,1,7],[66484847470000000,1,8]]⟩
def wire : List Int := ([9,1,-36323809276979,15,0,0,0,5059836362723,0,0,1,1,1,5053187877976,0,1,0,6648484747,2,1,1,5053187877976,0,1,0,6648484747,3,2,1,5046539393229,0,2,2,13296969494,1,13296969494,5,2,1,5046539393229,0,1,1,13296969494,7,3,1,5039890908482] ++ ([0,2,5,19945454241,3,19945454241,15,4,1,5033242423735,0,1,7,26593938988,31,5,1,5026593938988,0,1,15,33242423735,63,6,1,5019945454241,0,1,31,39890908482,127,7,1,5013296969494,0,1,63,46539393229,255,8,1,6648484747,0,1,127,40053187877976,287,6] ++ [1,5019945454241,0,1,31,39890908482,319,7,1,5013296969494,0,2,287,46539393229,63,46539393229,383,8,1,5006648484747,0,2,319,53187877976,127,53187877976,511,9,1,0,0,2,383,45059836362723,255,59836362723]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,255,287,319,383,511],15,511,-36323809276979,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5059836362723,0,40299181813615,[],[0,1,2,3,5,7,15,31,63,127,255,287,319,383,511]⟩] (HAppend.hAppend [⟨1,5053187877976,0,40292533328868,[(0, 6648484747)],[1,3,5,7,15,31,63,127,255,287,319,383,511]⟩] [⟨2,5053187877976,0,40292533328868,[(0, 6648484747)],[2,3,7,15,31,63,127,255,287,319,383,511]⟩])) (HAppend.hAppend [⟨3,5046539393229,0,40279236359374,[(2, 13296969494),(1, 13296969494)],[3,7,15,31,63,127,255,287,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5046539393229,0,40279236359374,[(1, 13296969494)],[5,7,15,31,63,127,255,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5039890908482,0,40259290905133,[(5, 19945454241),(3, 19945454241)],[7,15,31,63,127,255,287,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5033242423735,0,40232696966145,[(7, 26593938988)],[15,31,63,127,255,287,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5026593938988,0,40199454542410,[(15, 33242423735)],[31,63,127,255,287,319,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5019945454241,0,40159563633928,[(31, 39890908482)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,5013296969494,0,40113024240699,[(63, 46539393229)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 127 (default : Site)) (HAppend.hAppend [⟨10,6648484747,0,59836362723,[(127, 40053187877976)],[255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5019945454241,0,45159563633928,[(31, 39890908482)],[287,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,5013296969494,0,45113024240699,[(287, 46539393229),(63, 46539393229)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,5006648484747,0,45059836362723,[(319, 53187877976),(127, 53187877976)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(383, 45059836362723),(255, 59836362723)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,255,287,319,383]⟩
def initial : Sparse.Cells := [(14, 12, 92704470439632),(13, 9, -324760174434783),(12, 6, -216825910224378),(11, 3, -108552573291876),(10, 3, 11746608521739),(9, 3, -108412955112189),(8, 3, -108552573291876),(7, 3, -108672246017322),(6, 3, -108771973288527),(5, 3, -108851755105491),(4, 1, -36303863822738),(3, 2, -72607727645476),(2, 1, -36317160792232),(1, 1, -36317160792232),(0, 1, -36323809276979)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08029

namespace NOTTKernel.R08029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08029

namespace NOTTKernel.R08029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08029

namespace NOTTKernel.R08029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08029

namespace NOTTKernel.R08029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08029

namespace NOTTKernel.R08029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08029

namespace NOTTKernel.R08029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08029
