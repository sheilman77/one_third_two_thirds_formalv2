import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024627311496,[],[[50000000000000000,7,5,6],[937625000000000000000,5,6,7],[203118750000000000000,25,7,20,173],[30784139370000000,1,0],[30784139370000000,1,1],[30784139370000000,1,2],[30784139370000000,1,3],[30784139370000000,1,4],[30784139370000000,1,5],[30784139370000000,1,6],[30784139370000000,1,7]]⟩
def wire : List Int := ([8,1,-33618109805392,13,0,0,0,4087002311496,0,0,1,1,1,4083923897559,0,1,0,3078413937,2,1,1,4083923897559,0,1,0,3078413937,3,2,1,4080845483622,0,2,2,6156827874,1,6156827874,5,2,1,4080845483622,0,1,1,6156827874,7,3,1,4077767069685] ++ ([0,2,5,9235241811,3,9235241811,15,4,1,4074688655748,0,1,7,12313655748,31,5,1,6251985241811,0,1,15,-10886482930315,63,6,1,6156827874,0,1,31,37474970483622,95,6,1,9373656827874,0,1,31,-18730029516378,127,7,1,3127828413937,0,2,95,43720798897559,63,-21851701102441] ++ [223,7,1,6245828413937,0,1,95,21894798897559,255,8,1,0,0,2,223,49966627311496,127,25022627311496]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,223,255],13,255,-33618109805392,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4087002311496,0,29790197901732,[],[0,1,2,3,5,7,15,31,63,95,127,223,255]⟩] [⟨1,4083923897559,0,29787119487795,[(0, 3078413937)],[1,3,5,7,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,4083923897559,0,29787119487795,[(0, 3078413937)],[2,3,7,15,31,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,4080845483622,0,29780962659921,[(2, 6156827874),(1, 6156827874)],[3,7,15,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4080845483622,0,29780962659921,[(1, 6156827874)],[5,7,15,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4077767069685,0,29771727418110,[(5, 9235241811),(3, 9235241811)],[7,15,31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4074688655748,0,29759413762362,[(7, 12313655748)],[15,31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6251985241811,0,40645896692677,[(15, -10886482930315)],[31,63,95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,6156827874,0,3170926209055,[(31, 37474970483622)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,9373656827874,0,68743426209055,[(31, -18730029516378)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,3127828413937,0,25022627311496,[(95, 43720798897559),(63, -21851701102441)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨11,6245828413937,0,49966627311496,[(95, 21894798897559)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,0,0,0,[(223, 49966627311496),(127, 25022627311496)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,95,127,223]⟩
def initial : Sparse.Cells := [(12, 9, 31107792867060),(11, 3, -123927117645468),(10, 6, -145000735290936),(9, 3, -189611514338145),(8, 3, -20996514338145),(7, 3, -133421425789011),(6, 3, -100761976998066),(5, 3, -100798917965310),(4, 1, -33608874563581),(3, 2, -67217749127162),(2, 1, -33615031391455),(1, 1, -33615031391455),(0, 1, -33618109805392)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,3,[]⟩,⟨31,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08003

namespace NOTTKernel.R08003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08003

namespace NOTTKernel.R08003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08003

namespace NOTTKernel.R08003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08003

namespace NOTTKernel.R08003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08003

namespace NOTTKernel.R08003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08003

namespace NOTTKernel.R08003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08003
