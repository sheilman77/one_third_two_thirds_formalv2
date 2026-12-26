import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,15,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002529249768,[],[[253209195266600000,0,0,1],[486514002419800000,0,1,2],[230486617286900000,0,4,5],[2983233918950000000,1,5],[4215416280000000,1,0],[4215416280000000,1,1],[4215416280000000,1,2],[4215416280000000,1,3],[4215416280000000,1,4]]⟩
def wire : List Int := ([6,1,-5442439934407,12,0,0,0,300431100035,0,0,1,1,1,300009558407,0,1,0,421541628,2,1,1,300009558407,0,1,0,2532513494294,3,2,1,299588016779,0,2,2,843083256,1,843083256,5,2,1,299588016779,0,1,1,4865983107454,7,3,1,299166475151] ++ ([0,2,5,1264624884,3,1264624884,13,3,1,299166475151,0,1,5,1264624884,15,4,1,298744933523,0,2,13,1686166512,7,1686166512,31,5,1,298323391895,0,1,15,2107708140,39,4,1,843083256,0,1,7,3498159740449,47,5,1,421541628,0,2,39,2107708140] ++ [15,3796483132344,63,6,1,0,0,2,47,2529249768,31,1789940351370]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,31,39,47,63],12,63,-5442439934407,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,300431100035,0,1796263475790,[],[0,1,2,3,5,7,13,15,31,39,47,63]⟩] [⟨1,300009558407,0,1795841934162,[(0, 421541628)],[1,3,5,7,13,15,31,39,47,63]⟩]) (HAppend.hAppend [⟨2,300009558407,0,1795841934162,[(0, 2532513494294)],[2,3,7,15,31,39,47,63]⟩] (HAppend.hAppend [⟨3,299588016779,0,1794998850906,[(2, 843083256),(1, 843083256)],[3,7,15,31,39,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,299588016779,0,1794998850906,[(1, 4865983107454)],[5,7,13,15,31,39,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,299166475151,0,1793734226022,[(5, 1264624884),(3, 1264624884)],[7,15,31,39,47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,299166475151,0,1793734226022,[(5, 1264624884)],[13,15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,298744933523,0,1792048059510,[(13, 1686166512),(7, 1686166512)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,298323391895,0,1789940351370,[(15, 2107708140)],[31,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,843083256,0,4636957908,[(7, 3498159740449)],[39,47,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,421541628,0,2529249768,[(39, 2107708140),(15, 3796483132344)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,0,0,0,[(47, 2529249768),(31, 1789940351370)],[63]⟩])))))).toArray,[1,2,3,5,7,13,15,31,39,47]⟩
def initial : Sparse.Cells := [(11, 11, 4969079641614),(10, 7, 7273708726644),(9, 3, 1571979144294),(8, 4, -9482095238886),(7, 4, -9490526071446),(6, 1, -574770660441),(5, 3, -8922500077053),(4, 1, -576035285325),(3, 2, -8350258666380),(2, 1, -2909926440113),(1, 1, -5442018392779),(0, 1, -5442439934407)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,59,[1,2,7,9,13,22,23,25,26,34,43,44,46,52,57,58]⟩]
def batchB002 : List Choice := [⟨3,39,[1,2,13,15,18,23,24,26,32,37,38]⟩,⟨5,5,[]⟩,⟨7,7,[6]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07533

namespace NOTTKernel.R07533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07533

namespace NOTTKernel.R07533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07533

namespace NOTTKernel.R07533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07533

namespace NOTTKernel.R07533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07533

namespace NOTTKernel.R07533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07533

namespace NOTTKernel.R07533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07533

namespace NOTTKernel.R07533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,15,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07533
