import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07860
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053014544541,[],[[50000000000000000,7,7,8],[250000000000000000000,26,8,20,177],[58905049490000000,1,0],[58905049490000000,1,1],[58905049490000000,1,2],[58905049490000000,1,3],[58905049490000000,1,4],[58905049490000000,1,5],[58905049490000000,1,6],[58905049490000000,1,7],[58905049490000000,1,8]]⟩
def wire : List Int := (([9,1,-41879922513334,17,0,0,0,5053014544541,0,0,1,1,1,5047124039592,0,1,0,5890504949,2,1,1,5047124039592,0,1,0,5890504949,3,2,1,5041233534643,0,2,2,11781009898,1,11781009898,5,2,1,5041233534643,0,1,1,11781009898,7,3,1,5035343029694] ++ [0,2,5,17671514847,3,17671514847,15,4,1,5029452524745,0,1,7,23562019796,23,4,1,5029452524745,0,1,7,23562019796,31,5,1,5023562019796,0,2,23,29452524745,15,29452524745,47,5,1,6266312019796,0,1,15,-6184297475255,63,6,1,6260421514847,0,2,47,35343029694]) ++ ([31,-7421156970306,127,7,1,6254531009898,0,1,63,41233534643,255,8,1,5890504949,0,1,127,49989124039592,303,6,1,6260421514847,0,1,47,35343029694,319,7,1,6254531009898,0,2,303,41233534643,63,41233534643,383,8,1,6248640504949,0,2,319,47124039592,127,47124039592,511,9] ++ [1,0,0,2,383,56237764544541,255,53014544541]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,303,319,383,511],17,511,-41879922513334,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5053014544541,0,42750572722705,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,303,319,383,511]⟩] (HAppend.hAppend [⟨1,5047124039592,0,42744682217756,[(0, 5890504949)],[1,3,5,7,15,23,31,47,63,127,255,303,319,383,511]⟩] [⟨2,5047124039592,0,42744682217756,[(0, 5890504949)],[2,3,7,15,23,31,47,63,127,255,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5041233534643,0,42732901207858,[(2, 11781009898),(1, 11781009898)],[3,7,15,23,31,47,63,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5041233534643,0,42732901207858,[(1, 11781009898)],[5,7,15,23,31,47,63,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5035343029694,0,42715229693011,[(5, 17671514847),(3, 17671514847)],[7,15,23,31,47,63,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5029452524745,0,42691667673215,[(7, 23562019796)],[15,31,47,63,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5029452524745,0,42691667673215,[(7, 23562019796)],[23,31,63,127,255,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5023562019796,0,42662215148470,[(23, 29452524745),(15, 29452524745)],[31,63,127,255,319,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6266312019796,0,50118715148470,[(15, -6184297475255)],[47,63,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6260421514847,0,50083372118776,[(47, 35343029694),(31, -7421156970306)],[63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,6254531009898,0,50042138584133,[(63, 41233534643)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,5890504949,0,53014544541,[(127, 49989124039592)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,6260421514847,0,56326122118776,[(47, 35343029694)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,6254531009898,0,56284888584133,[(303, 41233534643),(63, 41233534643)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,6248640504949,0,56237764544541,[(319, 47124039592),(127, 47124039592)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 56237764544541),(255, 53014544541)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,255,303,319,383]⟩
def initial : Sparse.Cells := [(16, 30, 172130256281130),(15, 21, -1020426901038570),(14, 12, -582601360497144),(13, 3, -143909915728215),(12, 9, 11086970983470),(11, 9, -438815145372858),(10, 9, -439186247184645),(9, 3, -144015944817297),(8, 6, -250749389634594),(7, 3, -125463052391532),(6, 3, -125463052391532),(5, 3, -125533738450920),(4, 1, -41862250998487),(3, 2, -83724501996974),(2, 1, -41874032008385),(1, 1, -41874032008385),(0, 1, -41879922513334)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07860

namespace NOTTKernel.R07860
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07860

namespace NOTTKernel.R07860
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07860

namespace NOTTKernel.R07860
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07860

namespace NOTTKernel.R07860
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07860

namespace NOTTKernel.R07860
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07860

namespace NOTTKernel.R07860
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07860
