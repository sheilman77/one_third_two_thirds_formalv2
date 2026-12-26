import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,255],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021330403128,[],[[50000000000000000,7,5,6],[250000000000000000000,26,8,20,177],[23700447920000000,1,0],[23700447920000000,1,1],[23700447920000000,1,2],[23700447920000000,1,3],[23700447920000000,1,4],[23700447920000000,1,5],[23700447920000000,1,6],[23700447920000000,1,7],[23700447920000000,1,8]]⟩
def wire : List Int := (([9,4,-42719911373916,19,0,0,0,5021330403128,0,0,1,1,1,5018960358336,0,1,0,2370044792,2,1,1,5018960358336,0,1,0,2370044792,3,2,1,5016590313544,0,2,2,4740089584,1,4740089584,5,2,1,5016590313544,0,1,1,4740089584,7,3,1,5014220268752] ++ [0,2,5,7110134376,3,7110134376,9,2,1,5016590313544,0,1,1,4740089584,11,3,1,5014220268752,0,2,9,7110134376,3,7110134376,13,3,1,5014220268752,0,2,9,7110134376,5,7110134376,15,4,1,5011850223960,0,3,13,9480179168,11,9480179168,7,9480179168,23,4]) ++ ([1,6254600223960,0,1,7,-4961519820832,31,5,1,6252230179168,0,2,23,11850223960,15,-6201899776040,63,6,1,7110134376,0,1,31,37470720268752,87,5,1,11252230179168,0,1,23,-24988149776040,95,6,1,11249860134376,0,2,87,14220268752,31,-29985779731248,127,7,1,5004740089584,0,2] ++ [95,43715840313544,63,-34983409686456,191,7,1,4740089584,0,1,63,16590313544,255,8,1,5002370044792,0,2,191,-39981039641664,127,18960358336,511,9,1,0,0,1,255,45021330403128]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,511],19,511,-42719911373916,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5021330403128,0,36349402015640,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,511]⟩] [⟨1,5018960358336,0,36347031970848,[(0, 2370044792)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,5018960358336,0,36347031970848,[(0, 2370044792)],[2,3,7,11,15,23,31,63,87,95,127,191,255,511]⟩] [⟨3,5016590313544,0,36342291881264,[(2, 4740089584),(1, 4740089584)],[3,7,11,15,23,31,63,87,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5016590313544,0,36342291881264,[(1, 4740089584)],[5,7,13,15,23,31,63,87,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5014220268752,0,36335181746888,[(5, 7110134376),(3, 7110134376)],[7,15,23,31,63,87,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5016590313544,0,36342291881264,[(1, 4740089584)],[9,11,13,15,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5014220268752,0,36335181746888,[(9, 7110134376),(3, 7110134376)],[11,15,31,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5014220268752,0,36335181746888,[(9, 7110134376),(5, 7110134376)],[13,15,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5011850223960,0,36325701567720,[(13, 9480179168),(11, 9480179168),(7, 9480179168)],[15,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6254600223960,0,42539451567720,[(7, -4961519820832)],[23,31,63,87,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6252230179168,0,42527601343760,[(23, 11850223960),(15, -6201899776040)],[31,63,95,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,7110134376,0,5056881075008,[(31, 37470720268752)],[63,127,191,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,11252230179168,0,88770351343760,[(23, -24988149776040)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,11249860134376,0,88756131075008,[(87, 14220268752),(31, -29985779731248)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,5004740089584,0,45040290761464,[(95, 43715840313544),(63, -34983409686456)],[127,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4740089584,0,5040290761464,[(63, 16590313544)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,5002370044792,0,45021330403128,[(191, -39981039641664),(127, 18960358336)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,0,0,[(255, 45021330403128)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255]⟩
def initial : Sparse.Cells := [(18, 36, 82973163102064),(17, 36, -1537794731410544),(16, 11, -121790551317140),(15, 25, -976686752993500),(14, 14, -1081917966065976),(13, 3, -217966082106108),(12, 11, -121973044766124),(11, 11, -534150967722396),(10, 3, -143001632777988),(9, 8, -341569687407968),(8, 2, -85411382210328),(7, 3, -128117073315492),(6, 1, -42712801239540),(5, 3, -128117073315492),(4, 1, -42712801239540),(3, 2, -85425602479080),(2, 1, -42717541329124),(1, 1, -42717541329124),(0, 1, -42719911373916)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB009 : List Choice := [⟨23,6,[]⟩,⟨31,5,[]⟩,⟨63,4,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R01347

namespace NOTTKernel.R01347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01347

namespace NOTTKernel.R01347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01347

namespace NOTTKernel.R01347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01347

namespace NOTTKernel.R01347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01347

namespace NOTTKernel.R01347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01347

namespace NOTTKernel.R01347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R01347

namespace NOTTKernel.R01347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,255],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01347
