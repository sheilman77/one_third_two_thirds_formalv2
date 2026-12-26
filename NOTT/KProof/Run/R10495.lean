import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050772953637,[],[[50000000000000000,7,7,8],[25000000000000000000,32,8,200,1849,9245,3],[56414392930000000,1,0],[56414392930000000,1,1],[56414392930000000,1,2],[56414392930000000,1,3],[56414392930000000,1,4],[56414392930000000,1,5],[56414392930000000,1,6],[56414392930000000,1,7],[56414392930000000,1,8]]⟩
def wire : List Int := (([9,7,-42799165995183,19,0,0,0,5050772953637,0,0,1,1,0,5045131514344,0,1,0,5641439293,2,1,0,5045131514344,0,1,0,5641439293,3,2,1,5039490075051,0,2,2,11282878586,1,11282878586,5,2,1,5039490075051,0,1,1,11282878586,7,3,1,5033848635758] ++ [0,2,5,16924317879,3,16924317879,15,4,1,6270957196465,0,1,7,-4948434242828,23,4,1,5028207196465,0,1,7,22565757172,31,5,1,6265315757172,0,2,23,-6185542803535,15,28207196465,47,5,1,6265315757172,0,1,15,28207196465,63,6,1,6259674317879,0,2,47,33848635758]) ++ ([31,33848635758,127,7,1,6254032878586,0,1,63,39490075051,255,8,1,5641439293,0,1,127,49987131514344,271,5,1,6265315757172,0,1,15,28207196465,287,6,1,6259674317879,0,2,271,33848635758,31,33848635758,303,6,1,6259674317879,0,2,271,33848635758,47,33848635758,319,7] ++ [1,6254032878586,0,3,303,39490075051,287,39490075051,63,39490075051,383,8,1,6248391439293,0,2,319,45131514344,127,45131514344,511,9,1,0,0,2,383,56235522953637,255,50772953637]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,271,287,303,319,383,511],19,511,-42799165995183,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5050772953637,0,43982114768185,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩] [⟨1,5045131514344,0,43976473328892,[(0, 5641439293)],[1,3,5,7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,5045131514344,0,43976473328892,[(0, 5641439293)],[2,3,7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩] [⟨3,5039490075051,0,43965190450306,[(2, 11282878586),(1, 11282878586)],[3,7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5039490075051,0,43965190450306,[(1, 11282878586)],[5,7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5033848635758,0,43948266132427,[(5, 16924317879),(3, 16924317879)],[7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6270957196465,0,50139450375255,[(7, -4948434242828)],[15,31,47,63,127,255,271,287,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5028207196465,0,43925700375255,[(7, 22565757172)],[23,31,63,127,255,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6265315757172,0,50111243178790,[(23, -6185542803535),(15, 28207196465)],[31,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6265315757172,0,50111243178790,[(15, 28207196465)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6259674317879,0,50077394543032,[(47, 33848635758),(31, 33848635758)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,6254032878586,0,50037904467981,[(63, 39490075051)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5641439293,0,50772953637,[(127, 49987131514344)],[255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6265315757172,0,56353993178790,[(15, 28207196465)],[271,287,303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6259674317879,0,56320144543032,[(271, 33848635758),(31, 33848635758)],[287,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6259674317879,0,56320144543032,[(271, 33848635758),(47, 33848635758)],[303,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,6254032878586,0,56280654467981,[(303, 39490075051),(287, 39490075051),(63, 39490075051)],[319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,6248391439293,0,56235522953637,[(319, 45131514344),(127, 45131514344)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 56235522953637),(255, 50772953637)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,255,271,287,303,319,383]⟩
def initial : Sparse.Cells := [(18, 42, 292977098466084),(17, 33, -1580898197960955),(16, 24, -1150149436679496),(15, 6, -285910174620180),(14, 9, -432593511930270),(13, 3, -143056633217364),(12, 9, 17646082374285),(11, 9, -432238101254811),(10, 9, -432593511930270),(9, 3, -143056633217364),(8, 6, -289841516434728),(7, 3, -128228254806759),(6, 3, -143141254806759),(5, 3, -128295952078275),(4, 1, -42782241677304),(3, 2, -85564483354608),(2, 1, -42793524555890),(1, 1, -42793524555890),(0, 1, -42799165995183)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10495

namespace NOTTKernel.R10495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10495

namespace NOTTKernel.R10495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10495

namespace NOTTKernel.R10495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10495

namespace NOTTKernel.R10495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10495

namespace NOTTKernel.R10495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10495

namespace NOTTKernel.R10495
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10495
