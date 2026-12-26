import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004774839635,[],[[670592968979400000,0,2,3],[178780399231300000,0,4,5],[7531331589460000,7,2,3],[7538152788940000000,1,6],[6821199480000000,1,0],[6821199480000000,1,1],[6821199480000000,1,2],[6821199480000000,1,3],[6821199480000000,1,4],[6821199480000000,1,5]]⟩
def wire : List Int := (([7,2,-8905238977059,19,0,0,0,757907998581,0,0,1,1,0,944417125290,0,1,0,-186509126709,2,1,1,757225878633,0,1,0,682119948,3,2,1,943735005342,0,2,2,-373018253418,1,1364239896,5,2,1,3410599740,0,1,1,1882013051100,7,3,1,2728479792] ++ [0,2,5,2046359844,3,2823019576650,9,2,1,1696868164288,0,1,1,5201027611798,11,3,1,1696186044340,0,2,9,2046359844,3,4448576572800,13,3,1,755861638738,0,2,9,2823019576650,5,-2257353116994,15,4,1,755179518790,0,3,13,2728479792,11,3764026102200,7,-3009804155992,18,2]) ++ ([1,756543758685,0,1,2,1364239896,19,3,1,943052885394,0,2,18,-559527380127,3,2046359844,23,4,1,2046359844,0,2,19,3764026102200,7,2728479792,27,4,1,1695503924392,0,2,19,3696125533802,11,2728479792,31,5,1,754497398842,0,3,27,4705032627750,23,-3762255194990,15,3410599740] ++ [47,5,1,754497398842,0,1,15,1791214592053,63,6,1,753815278894,0,2,47,4092719688,31,4092719688,111,6,1,682119948,0,1,47,4522891673364,127,7,1,0,0,2,111,4774839636,63,5276706952258]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,111,127],19,127,-8905238977059,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,757907998581,0,3218823240983,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,111,127]⟩] [⟨1,944417125290,0,3405332367692,[(0, -186509126709)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,111,127]⟩]) (HAppend.hAppend [⟨2,757225878633,0,3971274279980,[(0, 682119948)],[2,3,7,11,15,18,19,23,27,31,47,63,111,127]⟩] [⟨3,943735005342,0,4344292533398,[(2, -373018253418),(1, 1364239896)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3410599740,0,1523319316592,[(1, 1882013051100)],[5,7,13,15,23,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2728479792,0,1521272956748,[(5, 2046359844),(3, 2823019576650)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1696868164288,0,8109958328128,[(1, 5201027611798)],[9,11,13,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1696186044340,0,9048236373886,[(9, 2046359844),(3, 4448576572800)],[11,15,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,755861638738,0,5286938751478,[(9, 2823019576650),(5, -2257353116994)],[13,15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,755179518790,0,5284210271686,[(13, 2728479792),(11, 3764026102200),(7, -3009804155992)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,756543758685,0,4723043199029,[(2, 1364239896)],[18,19,23,27,31,63,127]⟩]) (HAppend.hAppend [⟨11,943052885394,0,5282570579156,[(18, -559527380127),(3, 2046359844)],[19,23,27,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2046359844,0,1518544476956,[(19, 3764026102200),(7, 2728479792)],[23,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,1695503924392,0,9985832299696,[(19, 3696125533802),(11, 2728479792)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,754497398842,0,5280799671946,[(27, 4705032627750),(23, -3762255194990),(15, 3410599740)],[31,63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,754497398842,0,4527666513000,[(15, 1791214592053)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,753815278894,0,5276706952258,[(47, 4092719688),(31, 4092719688)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨17,682119948,0,4774839636,[(47, 4522891673364)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 4774839636),(63, 5276706952258)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,111]⟩
def initial : Sparse.Cells := [(18, 36, 27214406308734),(17, 8, 8957095361710),(16, 28, -129528682433288),(15, 8, -27226038025202),(14, 20, -102417240559350),(13, 6, -30089504172200),(12, 6, -36455931020004),(11, 3, -27826586252055),(10, 1, -8903192617215),(9, 8, -41555754761626),(8, 2, -10534789084982),(7, 3, -13359479960927),(6, 1, -3890720491970),(5, 3, -19929608513925),(4, 1, -7209735052668),(3, 2, -18367958974401),(2, 1, -8904556857111),(1, 1, -9091748103768),(0, 1, -8905238977059)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,46,[]⟩,⟨3,18,[]⟩,⟨5,28,[]⟩]
def batchB003 : List Choice := [⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,10,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R02180

namespace NOTTKernel.R02180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02180

namespace NOTTKernel.R02180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02180

namespace NOTTKernel.R02180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02180

namespace NOTTKernel.R02180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02180

namespace NOTTKernel.R02180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02180

namespace NOTTKernel.R02180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R02180

namespace NOTTKernel.R02180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02180
