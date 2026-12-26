import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010823795800,[],[[49967152347850000,8,6,7],[500328476521500000,6,7],[13529744750000000,1,0],[13529744750000000,1,1],[13529744750000000,1,2],[13529744750000000,1,3],[13529744750000000,1,4],[13529744750000000,1,5],[13529744750000000,1,6],[13529744750000000,1,7]]⟩
def wire : List Int := ([8,7,-38896601176143,15,0,0,0,5014108561014,0,0,1,1,0,5012755586539,0,1,0,1352974475,2,1,0,5012755586539,0,1,0,1352974475,3,2,1,5011402612064,0,2,2,2705948950,1,2705948950,5,2,1,5011402612064,0,1,1,2705948950,7,3,1,5475355120754] ++ ([0,2,5,-1391857526070,3,-1391857526070,15,4,1,5474002146279,0,1,7,5411897900,31,5,1,5472649171804,0,1,15,6764872375,63,6,1,5471296197329,0,1,31,8117846850,127,7,1,473227988069,0,1,63,34986477464820,135,4,1,5002127132685,0,1,7,1892911952276,143,5] ++ [1,5000774158210,0,2,135,6764872375,15,2366139940345,159,6,1,4999421183735,0,2,143,8117846850,31,2839367928414,191,7,1,4998068209260,0,2,159,9470821325,63,3312595916483,255,8,1,0,0,2,191,39984545674080,127,3785823904552]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,135,143,159,191,255],15,255,-38896601176143,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5014108561014,0,37404797383852,[],[0,1,2,3,5,7,15,31,63,127,135,143,159,191,255]⟩] (HAppend.hAppend [⟨1,5012755586539,0,37403444409377,[(0, 1352974475)],[1,3,5,7,15,31,63,127,135,143,159,191,255]⟩] [⟨2,5012755586539,0,37403444409377,[(0, 1352974475)],[2,3,7,15,31,63,127,135,143,159,191,255]⟩])) (HAppend.hAppend [⟨3,5011402612064,0,37400738460427,[(2, 2705948950),(1, 2705948950)],[3,7,15,31,63,127,135,143,159,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5011402612064,0,37400738460427,[(1, 2705948950)],[5,7,15,31,63,127,135,143,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5475355120754,0,38792595986497,[(5, -1391857526070),(3, -1391857526070)],[7,15,31,63,127,135,143,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5474002146279,0,38787184088597,[(7, 5411897900)],[15,31,63,127,143,159,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5472649171804,0,38780419216222,[(15, 6764872375)],[31,63,127,159,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5471296197329,0,38772301369372,[(31, 8117846850)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,473227988069,0,3785823904552,[(63, 34986477464820)],[127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5002127132685,0,40008899214630,[(7, 1892911952276)],[135,143,159,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5000774158210,0,40002134342255,[(135, 6764872375),(15, 2366139940345)],[143,159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4999421183735,0,39994016495405,[(143, 8117846850),(31, 2839367928414)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,4998068209260,0,39984545674080,[(159, 9470821325),(63, 3312595916483)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(191, 39984545674080),(127, 3785823904552)],[255]⟩])))))).toArray,[3,5,7,15,31,63,127,135,143,159,191]⟩
def initial : Sparse.Cells := [(14, 15, 23427275525235),(13, 12, -451911861186852),(12, 9, -341142570843237),(11, 6, -228892712684040),(10, 3, -115174463479536),(9, 3, -15832883090529),(8, 3, -120792315484989),(7, 3, -120816669025539),(6, 3, -120836963642664),(5, 3, -120853199336364),(4, 1, -38892542252718),(3, 2, -77785084505436),(2, 1, -38895248201668),(1, 1, -38895248201668),(0, 1, -38896601176143)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,3,[1,2]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10753

namespace NOTTKernel.R10753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10753

namespace NOTTKernel.R10753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10753

namespace NOTTKernel.R10753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10753

namespace NOTTKernel.R10753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10753

namespace NOTTKernel.R10753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10753

namespace NOTTKernel.R10753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10753
