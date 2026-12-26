import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001708094248,[],[[564753078484700000,0,0,1],[215223491803200000,0,3,4],[199215613987000000,0,4,5],[10403907862550000000,25,6,20,157],[2440134640000000,1,0],[2440134640000000,1,1],[2440134640000000,1,2],[2440134640000000,1,3],[2440134640000000,1,4],[2440134640000000,1,5],[2440134640000000,1,6]]⟩
def wire : List Int := (([7,1,-4910133248517,16,0,0,0,209786251499,0,0,1,1,1,209542238035,0,1,0,244013464,2,1,1,209542238035,0,1,0,5647774798311,3,2,1,209298224571,0,2,2,488026928,1,488026928,5,2,1,209298224571,0,1,1,488026928,7,3,1,209054211107] ++ [0,2,5,732040392,3,732040392,11,3,1,209054211107,0,1,3,732040392,15,4,1,208810197643,0,2,11,976053856,7,976053856,21,3,1,209054211107,0,1,5,2152966958424,23,4,1,208810197643,0,2,21,976053856,7,2153210971888,31,5,1,208566184179,0,2]) ++ ([23,1220067320,15,1220067320,43,4,1,208810197643,0,1,11,1993132193726,47,5,1,208566184179,0,2,43,1220067320,15,1993376207190,63,6,1,208322170715,0,2,47,1464080784,31,1464080784,111,6,1,244013464,0,1,47,1249933024290,127,7,1,0,0,2,111,1708094248] ++ [63,1458255195005]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,111,127],16,127,-4910133248517,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,209786251499,0,1463379477749,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,111,127]⟩] (HAppend.hAppend [⟨1,209542238035,0,1463135464285,[(0, 244013464)],[1,3,5,7,11,15,21,23,31,43,47,63,111,127]⟩] [⟨2,209542238035,0,1463135464285,[(0, 5647774798311)],[2,3,7,11,15,23,31,43,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,209298224571,0,1462647437357,[(2, 488026928),(1, 488026928)],[3,7,11,15,23,31,43,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,209298224571,0,1462647437357,[(1, 488026928)],[5,7,15,21,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,209054211107,0,1461915396965,[(5, 732040392),(3, 732040392)],[7,15,23,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,209054211107,0,1461915396965,[(3, 732040392)],[11,15,31,43,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,208810197643,0,1460939343109,[(11, 976053856),(7, 976053856)],[15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,209054211107,0,1461915396965,[(5, 2152966958424)],[21,23,31,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,208810197643,0,1460939343109,[(21, 976053856),(7, 2153210971888)],[23,31,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,208566184179,0,1459719275789,[(23, 1220067320),(15, 1220067320)],[31,63,127]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,208810197643,0,1252861185858,[(11, 1993132193726)],[43,47,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,208566184179,0,1251641118538,[(43, 1220067320),(15, 1993376207190)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,208322170715,0,1458255195005,[(47, 1464080784),(31, 1464080784)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨14,244013464,0,1708094248,[(47, 1249933024290)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(111, 1708094248),(63, 1458255195005)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,111]⟩
def initial : Sparse.Cells := [(15, 23, 6595018865510),(14, 7, 5291905177762),(13, 16, -22040926092068),(12, 7, -3457625992268),(11, 2, -183543163167),(10, 9, -18606725392344),(9, 4, -5374301998533),(8, 1, -2756434249701),(7, 5, -13243403999691),(6, 2, -4169807550619),(5, 3, -9078476718352),(4, 1, -4909401208125),(3, 2, -4171271631403),(2, 1, 737641549794),(1, 1, -4909889235053),(0, 1, -4910133248517)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,91,[]⟩]
def batchB001 : List Choice := [⟨2,5,[]⟩,⟨3,17,[]⟩,⟨5,23,[]⟩,⟨7,8,[]⟩,⟨11,8,[]⟩,⟨15,4,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07078

namespace NOTTKernel.R07078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07078

namespace NOTTKernel.R07078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07078

namespace NOTTKernel.R07078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07078

namespace NOTTKernel.R07078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07078

namespace NOTTKernel.R07078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07078

namespace NOTTKernel.R07078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07078

namespace NOTTKernel.R07078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07078
