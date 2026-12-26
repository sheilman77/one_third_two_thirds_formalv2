import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058281528015,[],[[50000000000000000,7,7,8],[250000000000000000000,26,8,20,177],[64757253350000000,1,0],[64757253350000000,1,1],[64757253350000000,1,2],[64757253350000000,1,3],[64757253350000000,1,4],[64757253350000000,1,5],[64757253350000000,1,6],[64757253350000000,1,7],[64757253350000000,1,8]]⟩
def wire : List Int := (([9,1,-41913420528234,18,0,0,0,5058281528015,0,0,1,1,1,5051805802680,0,1,0,6475725335,2,1,1,5051805802680,0,1,0,6475725335,3,2,1,5045330077345,0,2,2,12951450670,1,12951450670,5,2,1,5045330077345,0,1,1,12951450670,7,3,1,5038854352010] ++ [0,2,5,19427176005,3,19427176005,15,4,1,5032378626675,0,1,7,25902901340,31,5,1,6268652901340,0,1,15,-6181371373325,47,5,1,5025902901340,0,1,15,32378626675,63,6,1,6262177176005,0,2,47,-7417645647990,31,38854352010,95,6,1,6262177176005,0,1,31,38854352010]) ++ ([127,7,1,6255701450670,0,2,95,45330077345,63,45330077345,255,8,1,6475725335,0,1,127,49993805802680,287,6,1,6262177176005,0,1,31,38854352010,319,7,1,6255701450670,0,2,287,45330077345,63,45330077345,351,7,1,6255701450670,0,2,287,45330077345,95,45330077345,383,8] ++ [1,6249225725335,0,3,351,51805802680,319,51805802680,127,51805802680,511,9,1,0,0,2,383,56243031528015,255,58281528015]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,287,319,351,383,511],18,511,-41913420528234,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5058281528015,0,42776907640075,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,287,319,351,383,511]⟩] [⟨1,5051805802680,0,42770431914740,[(0, 6475725335)],[1,3,5,7,15,31,47,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,5051805802680,0,42770431914740,[(0, 6475725335)],[2,3,7,15,31,47,63,95,127,255,287,319,351,383,511]⟩] [⟨3,5045330077345,0,42757480464070,[(2, 12951450670),(1, 12951450670)],[3,7,15,31,47,63,95,127,255,287,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5045330077345,0,42757480464070,[(1, 12951450670)],[5,7,15,31,47,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5038854352010,0,42738053288065,[(5, 19427176005),(3, 19427176005)],[7,15,31,47,63,95,127,255,287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5032378626675,0,42712150386725,[(7, 25902901340)],[15,31,47,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6268652901340,0,50136271760050,[(15, -6181371373325)],[31,63,95,127,255,287,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,5025902901340,0,42679771760050,[(15, 32378626675)],[47,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6262177176005,0,50097417408040,[(47, -7417645647990),(31, 38854352010)],[63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,6262177176005,0,50097417408040,[(31, 38854352010)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6255701450670,0,50052087330695,[(95, 45330077345),(63, 45330077345)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,6475725335,0,58281528015,[(127, 49993805802680)],[255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6262177176005,0,56340167408040,[(31, 38854352010)],[287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,6255701450670,0,56294837330695,[(287, 45330077345),(63, 45330077345)],[319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6255701450670,0,56294837330695,[(287, 45330077345),(95, 45330077345)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6249225725335,0,56243031528015,[(351, 51805802680),(319, 51805802680),(127, 51805802680)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 56243031528015),(255, 58281528015)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,255,287,319,351,383]⟩
def initial : Sparse.Cells := [(17, 33, 208147074690753),(16, 24, -1156913565988176),(15, 6, -287675101313124),(14, 9, -435240901969686),(13, 3, -143973540888597),(12, 9, 14703350254434),(11, 9, -435240901969686),(10, 3, -143973540888597),(9, 6, -291675331777194),(8, 3, -125448853944627),(7, 3, -144090103944627),(6, 3, -125545989824652),(5, 3, -125623698528672),(4, 1, -41893993352229),(3, 2, -83787986704458),(2, 1, -41906944802899),(1, 1, -41906944802899),(0, 1, -41913420528234)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07960

namespace NOTTKernel.R07960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07960

namespace NOTTKernel.R07960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07960

namespace NOTTKernel.R07960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07960

namespace NOTTKernel.R07960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07960

namespace NOTTKernel.R07960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07960

namespace NOTTKernel.R07960
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07960
