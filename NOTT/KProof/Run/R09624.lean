import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023003002134,[],[[132343271201800000,2,4,5],[381703414450000000,4,6,7],[889235007428000000000,5,7,8],[26468654240360000000,32,8,100,953,9530,5],[25558891260000000,1,0],[25558891260000000,1,1],[25558891260000000,1,2],[25558891260000000,1,3],[25558891260000000,1,4],[25558891260000000,1,5],[25558891260000000,1,6],[25558891260000000,1,7],[25558891260000000,1,8]]⟩
def wire : List Int := (([9,7,-22127242911777,19,0,0,0,2669868426168,0,0,1,1,0,2667312537042,0,1,0,2555889126,2,1,0,2667312537042,0,1,0,2555889126,3,2,1,2664756647916,0,2,2,5111778252,1,5111778252,5,2,1,2664756647916,0,1,1,5111778252,7,3,1,2662200758790] ++ [0,2,5,7667667378,3,7667667378,11,3,1,2662200758790,0,1,3,7667667378,15,4,1,2659644869664,0,2,11,10223556504,7,10223556504,21,3,1,15335334754,0,1,5,7948263939486,23,4,1,12779445628,0,2,21,10223556504,7,10597685252648,31,5,1,10223556502,0,2]) ++ ([23,12779445630,15,13247106565810,47,5,1,5581834490294,0,1,15,-14610948103150,63,6,1,4099528270280,0,2,47,8893837320084,31,-24535828282668,111,6,1,1484364370949,0,1,47,24584820716070,127,7,1,2058150935,0,2,111,10376143540098,63,28682290835415,191,7,1,5857656425079,0,1,63,-12306897083593] ++ [255,8,1,1760186305734,0,2,191,32779760954760,127,-14065025238392,447,8,1,4097470119345,0,1,191,14081490445872,511,9,1,0,0,2,447,36877231074105,255,15841676751606]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,447,511],19,511,-22127242911777,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2669868426168,0,13902048674959,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,447,511]⟩] [⟨1,2667312537042,0,13899492785833,[(0, 2555889126)],[1,3,5,7,11,15,21,23,31,47,63,111,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,2667312537042,0,16546358209869,[(0, 2555889126)],[2,3,7,11,15,23,31,47,63,111,127,191,255,447,511]⟩] [⟨3,2664756647916,0,16541246431617,[(2, 5111778252),(1, 5111778252)],[3,7,11,15,23,31,47,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2664756647916,0,13894381007581,[(1, 5111778252)],[5,7,15,21,23,31,47,63,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2662200758790,0,16533578764239,[(5, 7667667378),(3, 7667667378)],[7,15,23,31,47,63,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2662200758790,0,19180444188275,[(3, 7667667378)],[11,15,31,47,63,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2659644869664,0,19170220631771,[(11, 10223556504),(7, 10223556504)],[15,31,47,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,15335334754,0,5946117068095,[(5, 7948263939486)],[21,23,31,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,12779445628,0,5935893511591,[(21, 10223556504),(7, 10597685252648)],[23,31,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,10223556502,0,5923114065961,[(23, 12779445630),(15, 13247106565810)],[31,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5581834490294,0,36737615769382,[(15, -14610948103150)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4099528270280,0,30458942348629,[(47, 8893837320084),(31, -24535828282668)],[63,127,191,255,447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,1484364370949,0,12152795053312,[(47, 24584820716070)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2058150935,0,1776651513214,[(111, 10376143540098),(63, 28682290835415)],[127,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,5857656425079,0,48621437706366,[(63, -12306897083593)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1760186305734,0,15841676751606,[(191, 32779760954760),(127, -14065025238392)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,4097470119345,0,36877231074105,[(191, 14081490445872)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 36877231074105),(255, 15841676751606)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,191,255,447]⟩
def initial : Sparse.Cells := [(18, 47, 117553363614169),(17, 14, -427997645702564),(16, 33, -493505558523735),(15, 14, -625138511944772),(14, 19, -60048220416155),(13, 5, -60639057037985),(12, 14, -452841952774470),(11, 5, -183563160618335),(10, 9, -92925524212543),(9, 4, -48703754721528),(8, 1, -14171311304913),(7, 5, -110508420102585),(6, 2, -44223815154042),(5, 3, -66335722731063),(4, 1, -22119575244399),(3, 2, -44239150488798),(2, 1, -22124687022651),(1, 1, -22124687022651),(0, 1, -22127242911777)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,17,[]⟩,⟨5,38,[]⟩,⟨7,12,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩]
def batchB005 : List Choice := [⟨21,19,[]⟩,⟨23,8,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09624

namespace NOTTKernel.R09624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09624

namespace NOTTKernel.R09624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09624

namespace NOTTKernel.R09624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09624

namespace NOTTKernel.R09624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09624

namespace NOTTKernel.R09624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09624

namespace NOTTKernel.R09624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09624

namespace NOTTKernel.R09624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09624
