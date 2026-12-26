import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,31,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031104474238,[],[[35712653005250000,7,6,7],[32143673497380000,7,7,8],[16071836748690000000,32,8,200,1849,9245,3],[34560526930000000,1,0],[34560526930000000,1,1],[34560526930000000,1,2],[34560526930000000,1,3],[34560526930000000,1,4],[34560526930000000,1,5],[34560526930000000,1,6],[34560526930000000,1,7],[34560526930000000,1,8]]⟩
def wire : List Int := (([9,7,-26910122534972,19,0,0,0,3245471823973,0,0,1,1,0,3242015771280,0,1,0,3456052693,2,1,0,3242015771280,0,1,0,3456052693,3,2,1,3238559718587,0,2,2,6912105386,1,6912105386,5,2,1,3238559718587,0,1,1,6912105386,7,3,1,3235103665894] ++ [0,2,5,10368158079,3,10368158079,15,4,1,3231647613201,0,1,7,13824210772,31,5,1,4914760555732,0,1,15,-8415564712655,63,6,1,4911304503039,0,1,31,20736316158,127,7,1,448945159376,0,1,63,31236515405641,159,6,1,4469271449049,0,1,31,2672934640098,191,7]) ++ ([1,4465815396356,0,2,159,24192368851,63,3118423746781,255,8,1,3456052693,0,2,191,35698874749304,127,3563912853464,287,6,1,4911304503039,0,1,31,20736316158,319,7,1,4907848450346,0,2,287,24192368851,63,24192368851,383,8,1,445489106683,0,2,319,35698874749304,127,27648421544,415,7] ++ [1,4465815396356,0,2,287,3118423746781,159,24192368851,447,8,1,4462359343663,0,3,415,27648421544,319,3563912853464,191,27648421544,511,9,1,0,0,3,447,40161234092967,383,4009401960147,255,31104474237]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,159,191,255,287,319,383,415,447,511],19,511,-26910122534972,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3245471823973,0,26471264863775,[],[0,1,2,3,5,7,15,31,63,127,159,191,255,287,319,383,415,447,511]⟩] [⟨1,3242015771280,0,26467808811082,[(0, 3456052693)],[1,3,5,7,15,31,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,3242015771280,0,26467808811082,[(0, 3456052693)],[2,3,7,15,31,63,127,159,191,255,287,319,383,415,447,511]⟩] [⟨3,3238559718587,0,26460896705696,[(2, 6912105386),(1, 6912105386)],[3,7,15,31,63,127,159,191,255,287,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3238559718587,0,26460896705696,[(1, 6912105386)],[5,7,15,31,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3235103665894,0,26450528547617,[(5, 10368158079),(3, 10368158079)],[7,15,31,63,127,159,191,255,287,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3231647613201,0,26436704336845,[(7, 13824210772)],[15,31,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4914760555732,0,34852269049500,[(15, -8415564712655)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,4911304503039,0,34831532733342,[(31, 20736316158)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨9,448945159376,0,3595017327701,[(63, 31236515405641)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4469271449049,0,35754171592392,[(31, 2672934640098)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,4465815396356,0,35729979223541,[(159, 24192368851),(63, 3118423746781)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3456052693,0,31104474237,[(191, 35698874749304),(127, 3563912853464)],[255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,4911304503039,0,39732469078302,[(31, 20736316158)],[287,319,383,415,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4907848450346,0,39708276709451,[(287, 24192368851),(63, 24192368851)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,445489106683,0,4009401960147,[(319, 35698874749304),(127, 27648421544)],[383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4465815396356,0,40188882514511,[(287, 3118423746781),(159, 24192368851)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,4462359343663,0,40161234092967,[(415, 27648421544),(319, 3563912853464),(191, 27648421544)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 40161234092967),(383, 4009401960147),(255, 31104474237)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,127,159,191,255,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(18, 36, 190271886831648),(17, 18, -578237728251852),(16, 6, -194237899108518),(15, 9, -9302619450366),(14, 6, -211477188214128),(13, 3, -105811171213617),(12, 9, 18545462951004),(11, 6, -194237899108518),(10, 3, -97854576241797),(9, 3, -12101624996694),(8, 3, -105811171213617),(7, 3, -105873380162091),(6, 3, -80626686024126),(5, 3, -80668158656442),(4, 1, -26899754376893),(3, 2, -53799508753786),(2, 1, -26906666482279),(1, 1, -26906666482279),(0, 1, -26910122534972)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10759

namespace NOTTKernel.R10759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10759

namespace NOTTKernel.R10759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10759

namespace NOTTKernel.R10759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10759

namespace NOTTKernel.R10759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10759

namespace NOTTKernel.R10759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10759

namespace NOTTKernel.R10759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,31,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10759
