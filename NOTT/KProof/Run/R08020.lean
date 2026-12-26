import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨18000000000,180003292113816,[1,1,1,2,1,3,3,3,3,3,3,6,3,9],[[9751960254888000000,0,1,2],[383546692249200000,0,7,8],[1815346594410750000000,11,1],[1058625312098400000,26,6,5000,37427],[36897009587100000000,26,8,20,177],[3657904200000000,1,0],[3657904200000000,1,1],[3657904200000000,1,2],[3657904200000000,1,3],[3657904200000000,1,4],[3657904200000000,1,5],[3657904200000000,1,6],[3657904200000000,1,7],[3657904200000000,1,8],[1,33,1,1,1815346594410750000000],[1,34,1,1,70798517182019250000000],[1,33,3,1,1815346594410750000000],[1,34,3,0,907673297205375000000],[1,33,5,1,1815346594410750000000],[1,34,5,0,1815346594410750000000],[1,33,7,1,3630693188821500000000],[1,34,7,0,1210231062940500000000],[1,33,15,1,3630693188821500000000],[1,34,15,0,1210231062940500000000],[1,33,31,1,3630693188821500000000],[1,34,31,0,1210231062940500000000],[1,33,63,1,3630693188821500000000],[1,34,63,0,1210231062940500000000],[1,33,127,1,3630693188821500000000],[1,34,127,0,1210231062940500000000],[1,33,191,1,3630693188821500000000],[1,34,191,0,1210231062940500000000],[1,33,255,1,7261386377643000000000],[1,34,255,0,1210231062940500000000],[1,33,383,1,3630693188821500000000],[1,34,383,0,1210231062940500000000],[1,33,511,1,10892079566464500000000],[1,34,511,0,1210231062940500000000]]⟩
def wire : List Int := ([9,1,-4444170275504,14,0,0,0,335242159223,0,0,1,1,1,335221837533,-3933250954557,1,0,20321690,2,1,1,335221837533,0,1,0,20321690,3,2,1,335201515843,50426294289,2,2,40643380,1,40643380,5,2,1,335201515843,100852588578,1,1,5417796340540,7,3,1,335181194153] ++ ([67235059052,2,5,60965070,3,60965070,15,4,1,335160872463,67235059052,1,7,81286760,31,5,1,335140550773,67235059052,1,15,101608450,63,6,1,335120229083,67235059052,1,31,121930140,127,7,1,41037320699,67235059052,1,63,2058580358688,191,7,1,335099907393,67235059052,1,63,142251830,255,8] ++ [1,41016999009,67235059052,2,191,2352663267072,127,162573520,383,8,1,20321690,67235059052,1,127,541217487766,511,9,1,0,67235059052,2,383,182895210,255,369152991081]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,383,511],14,511,-4444170275504,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,335242159223,0,2428322678779,[],[0,1,2,3,5,7,15,31,63,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,335221837533,-3933250954557,2428302357089,[(0, 20321690)],[1,3,5,7,15,31,63,127,191,255,383,511]⟩] [⟨2,335221837533,0,2428302357089,[(0, 20321690)],[2,3,7,15,31,63,127,191,255,383,511]⟩])) (HAppend.hAppend [⟨3,335201515843,50426294289,2428261713709,[(2, 40643380),(1, 40643380)],[3,7,15,31,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,335201515843,100852588578,2428261713709,[(1, 5417796340540)],[5,7,15,31,63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,335181194153,67235059052,2428200748639,[(5, 60965070),(3, 60965070)],[7,15,31,63,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,335160872463,67235059052,2428119461879,[(7, 81286760)],[15,31,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,335140550773,67235059052,2428017853429,[(15, 101608450)],[31,63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,335120229083,67235059052,2427895923289,[(31, 121930140)],[63,127,191,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨9,41037320699,67235059052,369315564601,[(63, 2058580358688)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,335099907393,67235059052,2721816258153,[(63, 142251830)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,41016999009,67235059052,369152991081,[(191, 2352663267072),(127, 162573520)],[255,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend [⟨12,20321690,67235059052,182895210,[(127, 541217487766)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,0,67235059052,0,[(383, 182895210),(255, 369152991081)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,191,255,383]⟩
def initial : Sparse.Cells := [(13, 9, 114196467630),(12, 3, 87623853636),(11, 6, -2188894018122),(10, 3, -7711342930236),(9, 3, -1536028609662),(8, 3, -7711769685726),(7, 3, -7712135476146),(6, 3, -7712440301496),(5, 3, -7712684161776),(4, 1, 1074498975304),(3, 2, -8787366032290),(2, 1, -4444149953814),(1, 1, -8377400908371),(0, 1, -4444170275504)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,35,[]⟩,⟨2,22,[]⟩,⟨3,9,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08020

namespace NOTTKernel.R08020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08020

namespace NOTTKernel.R08020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08020

namespace NOTTKernel.R08020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08020

namespace NOTTKernel.R08020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08020

namespace NOTTKernel.R08020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08020

namespace NOTTKernel.R08020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08020
