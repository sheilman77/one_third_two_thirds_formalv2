import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026893408185,[],[[437500000000000000,26,7,20000,163707],[62500000000000000000,26,8,20,177],[29881564650000000,1,0],[29881564650000000,1,1],[29881564650000000,1,2],[29881564650000000,1,3],[29881564650000000,1,4],[29881564650000000,1,5],[29881564650000000,1,6],[29881564650000000,1,7],[29881564650000000,1,8]]⟩
def wire : List Int := ([9,1,-82855354586084,16,0,0,0,10026893408185,0,0,1,1,1,10023905251720,0,1,0,2988156465,2,1,1,10023905251720,0,1,0,2988156465,3,2,1,10020917095255,0,2,2,5976312930,1,5976312930,5,2,1,10020917095255,0,1,1,5976312930,7,3,1,10017928938790] ++ ([0,2,5,8964469395,3,8964469395,15,4,1,10014940782325,0,1,7,11952625860,31,5,1,10011952625860,0,1,15,14940782325,47,5,1,10011952625860,0,1,15,14940782325,63,6,1,10008964469395,0,2,47,17928938790,31,17928938790,95,6,1,10008964469395,0,1,31,17928938790] ++ [127,7,1,10005976312930,0,2,95,20917095255,63,20917095255,255,8,1,1252988156465,0,1,127,70023905251720,319,7,1,8755976312930,0,1,63,8770917095255,383,8,1,8752988156465,0,2,319,23905251720,127,10023905251720,511,9,1,0,0,2,383,78776893408185,255,11276893408185]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,319,383,511],16,511,-82855354586084,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,10026893408185,0,81384467040925,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,319,383,511]⟩] (HAppend.hAppend [⟨1,10023905251720,0,81381478884460,[(0, 2988156465)],[1,3,5,7,15,31,47,63,95,127,255,319,383,511]⟩] [⟨2,10023905251720,0,81381478884460,[(0, 2988156465)],[2,3,7,15,31,47,63,95,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,10020917095255,0,81375502571530,[(2, 5976312930),(1, 5976312930)],[3,7,15,31,47,63,95,127,255,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,10020917095255,0,81375502571530,[(1, 5976312930)],[5,7,15,31,47,63,95,127,255,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,10017928938790,0,81366538102135,[(5, 8964469395),(3, 8964469395)],[7,15,31,47,63,95,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,10014940782325,0,81354585476275,[(7, 11952625860)],[15,31,47,63,95,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,10011952625860,0,81339644693950,[(15, 14940782325)],[31,63,95,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,10011952625860,0,81339644693950,[(15, 14940782325)],[47,63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,10008964469395,0,81321715755160,[(47, 17928938790),(31, 17928938790)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,10008964469395,0,81321715755160,[(31, 17928938790)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,10005976312930,0,81300798659905,[(95, 20917095255),(63, 20917095255)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1252988156465,0,11276893408185,[(127, 70023905251720)],[255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,8755976312930,0,78800798659905,[(63, 8770917095255)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,8752988156465,0,78776893408185,[(319, 23905251720),(127, 10023905251720)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 78776893408185),(255, 11276893408185)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,319,383]⟩
def initial : Sparse.Cells := [(15, 24, 69698698916184),(14, 15, -1098716714300160),(13, 6, -444130117230384),(12, 9, -114730028580096),(11, 9, -744945175845576),(10, 3, -248377809900957),(9, 6, -496755619801914),(8, 3, -248431596717327),(7, 3, -248431596717327),(6, 3, -248476419064302),(5, 3, -248512276941882),(4, 1, -82846390116689),(3, 2, -165692780233378),(2, 1, -82852366429619),(1, 1, -82852366429619),(0, 1, -82855354586084)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07962

namespace NOTTKernel.R07962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07962

namespace NOTTKernel.R07962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07962

namespace NOTTKernel.R07962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07962

namespace NOTTKernel.R07962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07962

namespace NOTTKernel.R07962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07962

namespace NOTTKernel.R07962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07962
