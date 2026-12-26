import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028051169544,[],[[50000000000000000,7,4,5],[2291750000000000000000,5,5,7],[13541250000000000000,32,8,200,1849,9245,3],[31167966160000000,1,0],[31167966160000000,1,1],[31167966160000000,1,2],[31167966160000000,1,3],[31167966160000000,1,4],[31167966160000000,1,5],[31167966160000000,1,6],[31167966160000000,1,7],[31167966160000000,1,8]]⟩
def wire : List Int := ([9,7,-23550426698328,16,0,0,0,2736301169544,0,0,1,1,0,2733184372928,0,1,0,3116796616,2,1,0,2733184372928,0,1,0,3116796616,3,2,1,2730067576312,0,2,2,6233593232,1,6233593232,5,2,1,2730067576312,0,1,1,6233593232,7,3,1,2726950779696] ++ ([0,2,5,9350389848,3,9350389848,15,4,1,6258333983080,0,1,7,-14125532813536,31,5,1,12467186464,0,1,15,31229333983080,47,5,1,6671717186464,0,1,15,-2066916016920,63,6,1,425850389848,0,2,47,37475200779696,31,-2480299220304,95,6,1,9350389848,0,1,31,18700779696] ++ [127,7,1,422733593232,0,2,95,-2893682423688,63,21817576312,175,6,1,8960350389848,0,1,47,-13731799220304,191,7,1,2714483593232,0,2,175,43721067576312,63,-16020432423688,255,8,1,2711366796616,0,2,191,24934372928,127,-18309065627072,511,9,1,0,0,1,255,24402301169544]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,511],16,511,-23550426698328,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2736301169544,0,20340755847720,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,511]⟩] (HAppend.hAppend [⟨1,2733184372928,0,20337639051104,[(0, 3116796616)],[1,3,5,7,15,31,47,63,95,127,175,191,255,511]⟩] [⟨2,2733184372928,0,20337639051104,[(0, 3116796616)],[2,3,7,15,31,47,63,95,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2730067576312,0,20331405457872,[(2, 6233593232),(1, 6233593232)],[3,7,15,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2730067576312,0,20331405457872,[(1, 6233593232)],[5,7,15,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2726950779696,0,20322055068024,[(5, 9350389848),(3, 9350389848)],[7,15,31,47,63,95,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6258333983080,0,34447587881560,[(7, -14125532813536)],[15,31,47,63,95,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,12467186464,0,3218253898480,[(15, 31229333983080)],[31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,6671717186464,0,43590253898480,[(15, -2066916016920)],[47,63,127,175,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,425850389848,0,6115053118784,[(47, 37475200779696),(31, -2480299220304)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,9350389848,0,3199553118784,[(31, 18700779696)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,422733593232,0,6093235542472,[(95, -2893682423688),(63, 21817576312)],[127,255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,8960350389848,0,68148303118784,[(47, -13731799220304)],[175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2714483593232,0,24427235542472,[(175, 43721067576312),(63, -16020432423688)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,2711366796616,0,24402301169544,[(191, 24934372928),(127, -18309065627072)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨15,0,0,0,[(255, 24402301169544)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255]⟩
def initial : Sparse.Cells := [(15, 18, 54635924689056),(14, 18, -384605496362736),(13, 9, -158798907537720),(12, 3, -160367921908176),(11, 9, -61249407537720),(10, 3, -19227671908176),(9, 6, -33471593816352),(8, 3, -119172524247264),(7, 3, -19283774247264),(6, 3, -112971776196504),(5, 3, -70595177755896),(4, 1, -23541076308480),(3, 2, -47082152616960),(2, 1, -23547309901712),(1, 1, -23547309901712),(0, 1, -23550426698328)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,16,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10645

namespace NOTTKernel.R10645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10645

namespace NOTTKernel.R10645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10645

namespace NOTTKernel.R10645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10645

namespace NOTTKernel.R10645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10645

namespace NOTTKernel.R10645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10645

namespace NOTTKernel.R10645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10645
