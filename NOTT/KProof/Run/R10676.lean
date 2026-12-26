import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨162000000000,1620120271293342,[1,1,1,2,1,3,3,3,3,6,3,9,9,9,18],[[621493373489400000,2,1,2],[651505488143400000,7,7,8],[16263300997123200000,31],[393612469873920000000,32,8,200,1849,9245,3],[133634770380000000,1,0],[133634770380000000,1,1],[133634770380000000,1,2],[133634770380000000,1,3],[133634770380000000,1,4],[133634770380000000,1,5],[133634770380000000,1,6],[133634770380000000,1,7],[133634770380000000,1,8],[1,34,3,1,731848544870544000000000],[1,34,5,1,1463697089741088000000000]]⟩
def wire : List Int := ([9,7,-4114802802655,15,0,0,0,486683736222,0,0,1,1,0,486601245623,0,1,0,82490599,2,1,0,409873668649,0,1,0,76810067573,3,2,1,409791178050,-4517583610312,2,2,164981198,1,153620135146,5,2,1,563246331998,-9035167220624,1,1,-153290172750,7,3,1,486436264425] ++ ([0,2,5,230430202719,3,-229935259125,15,4,1,486353773826,0,1,7,329962396,31,5,1,486271283227,0,1,15,412452995,47,5,1,486271283227,0,1,15,412452995,63,6,1,486188792628,0,2,47,494943594,31,494943594,95,6,1,486188792628,0,1,31,494943594] ++ [127,7,1,586064134794,0,2,95,-699127395162,63,-699127395162,255,8,1,83859929861,0,1,127,4017633639464,383,8,1,502204204933,0,1,127,670879438888,511,9,1,0,0,2,383,4519837844397,255,754739368749]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,383,511],15,511,-4114802802655,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,486683736222,0,3921522761682,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,383,511]⟩] (HAppend.hAppend [⟨1,486601245623,0,3998167848057,[(0, 82490599)],[1,3,5,7,15,31,47,63,95,127,255,383,511]⟩] [⟨2,409873668649,0,3844712694109,[(0, 76810067573)],[2,3,7,15,31,47,63,95,127,255,383,511]⟩])) (HAppend.hAppend [⟨3,409791178050,-4517583610312,3844547712911,[(2, 164981198),(1, 153620135146)],[3,7,15,31,47,63,95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,563246331998,-9035167220624,4304913174755,[(1, -153290172750)],[5,7,15,31,47,63,95,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,486436264425,0,4074482972036,[(5, 230430202719),(3, -229935259125)],[7,15,31,47,63,95,127,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,486353773826,0,4074153009640,[(7, 329962396)],[15,31,47,63,95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,486271283227,0,4073740556645,[(15, 412452995)],[31,63,95,127,255,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,486271283227,0,4073740556645,[(15, 412452995)],[47,63,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,486188792628,0,4073245613051,[(47, 494943594),(31, 494943594)],[63,127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,486188792628,0,4073245613051,[(31, 494943594)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,586064134794,0,4772373008213,[(95, -699127395162),(63, -699127395162)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,83859929861,0,754739368749,[(127, 4017633639464)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,502204204933,0,4519837844397,[(127, 670879438888)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(383, 4519837844397),(255, 754739368749)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,255,383]⟩
def initial : Sparse.Cells := [(14, 18, 2127519585510),(13, 9, -37732231568994),(12, 9, -7611443763810),(11, 9, -43770146518986),(10, 3, -12492666654176),(9, 6, -24985333308352),(8, 3, -12494151484958),(7, 3, -12494151484958),(6, 3, -12495388843943),(5, 3, -12496378731131),(4, 1, -13303177705430),(3, 2, -17034095151418),(2, 1, -4037992735082),(1, 1, -4114720312056),(0, 1, -4114802802655)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,32,[31]⟩,⟨5,55,[1,39,54]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def batchB009 : List Choice := [⟨255,1,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R10676

namespace NOTTKernel.R10676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10676

namespace NOTTKernel.R10676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10676

namespace NOTTKernel.R10676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10676

namespace NOTTKernel.R10676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10676

namespace NOTTKernel.R10676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10676

namespace NOTTKernel.R10676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R10676

namespace NOTTKernel.R10676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10676
