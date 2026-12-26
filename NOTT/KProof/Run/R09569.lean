import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,47,511],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015995749219,[],[[228868021608900000,4,6,7],[38556598919550000,7,7,8],[22902797910110000000,1,9],[1566979675866000000000,5,8,9],[15995749220000000,1,0],[15995749220000000,1,1],[15995749220000000,1,2],[15995749220000000,1,3],[15995749220000000,1,4],[15995749220000000,1,5],[15995749220000000,1,6],[15995749220000000,1,7],[15995749220000000,1,8]]⟩
def wire : List Int := (([10,7,-23934557275395,23,0,0,0,2304675965306,0,0,1,1,0,2303076390384,0,1,0,1599574922,2,1,0,2303076390384,0,1,0,1599574922,3,2,1,2301476815462,0,2,2,3199149844,1,3199149844,5,2,1,2301476815462,0,1,1,3199149844,7,3,1,2299877240540] ++ [0,2,5,4798724766,3,4798724766,11,3,1,2299877240540,0,1,3,4798724766,15,4,1,2298277665618,0,2,11,6398299688,7,6398299688,21,3,1,2299877240540,0,1,5,4798724766,23,4,1,2298277665618,0,2,21,6398299688,7,6398299688,31,5,1,2463294010428,0,2]) ++ ([23,-825081724050,15,-825081724050,47,5,1,4821982032708,0,1,15,-12618521835450,63,6,1,5153614297250,0,2,47,-1989793587252,31,-16141921720932,95,6,1,6398299686,0,1,31,14741374264452,127,7,1,2696718586508,0,2,95,-18832242007754,63,17198269975194,191,7,1,2460094860586,0,1,63,18854636056648] ++ ([255,8,1,3199149844,0,2,191,19655165685936,127,21548155493312,303,6,1,5542082998009,0,1,47,-4320605791806,319,7,1,5873715262551,0,2,303,-2321425851794,63,-5040706757107,383,8,1,3416819551809,0,2,319,19655165685936,127,-5760807722408,447,8,1,3180195825887,0,2,319,21548155493312,191,-5760807722408] ++ [511,9,1,723300115145,0,3,447,22112061396678,383,24241674929976,255,-6480908687709,1023,10,1,0,0,1,511,7233001151450])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,1023],23,1023,-23934557275395,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2304675965306,0,17400294238921,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,1023]⟩] [⟨1,2303076390384,0,17398694663999,[(0, 1599574922)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,1023]⟩]) (HAppend.hAppend [⟨2,2303076390384,0,17398694663999,[(0, 1599574922)],[2,3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511,1023]⟩] (HAppend.hAppend [⟨3,2301476815462,0,17395495514155,[(2, 3199149844),(1, 3199149844)],[3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2301476815462,0,17395495514155,[(1, 3199149844)],[5,7,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2299877240540,0,17390696789389,[(5, 4798724766),(3, 4798724766)],[7,15,23,31,47,63,95,127,191,255,303,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2299877240540,0,17390696789389,[(3, 4798724766)],[11,15,31,47,63,95,127,191,255,303,319,383,447,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2298277665618,0,17384298489701,[(11, 6398299688),(7, 6398299688)],[15,31,47,63,95,127,191,255,303,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2299877240540,0,17390696789389,[(5, 4798724766)],[21,23,31,63,95,127,191,255,319,383,447,511,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2298277665618,0,17384298489701,[(21, 6398299688),(7, 6398299688)],[23,31,63,95,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2463294010428,0,18209380213751,[(23, -825081724050),(15, -825081724050)],[31,63,95,127,191,255,319,383,447,511,1023]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4821982032708,0,37272100619073,[(15, -12618521835450)],[47,63,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5153614297250,0,39261894206325,[(47, -1989793587252),(31, -16141921720932)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,6398299686,0,3468005949299,[(31, 14741374264452)],[95,127,255,383,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2696718586508,0,22300247957053,[(95, -18832242007754),(63, 17198269975194)],[127,255,383,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,2460094860586,0,20407258149677,[(63, 18854636056648)],[191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,3199149844,0,752092463741,[(191, 19655165685936),(127, 21548155493312)],[255,511,1023]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5542082998009,0,48571792189646,[(47, -4320605791806)],[303,319,383,447,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5873715262551,0,50893218041440,[(303, -2321425851794),(63, -5040706757107)],[319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,3416819551809,0,31474676081426,[(319, 19655165685936),(127, -5760807722408)],[383,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,3180195825887,0,29345062548128,[(319, 21548155493312),(191, -5760807722408)],[447,511,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,723300115145,0,7233001151450,[(447, 22112061396678),(383, 24241674929976),(255, -6480908687709)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨22,0,0,0,[(511, 7233001151450)],[1023]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩
def initial : Sparse.Cells := [(22, 112, 212546408140485),(21, 112, -597549720821915),(20, 33, -814945857542931),(19, 42, -1185459657466846),(18, 19, -847069939110421),(17, 5, -204288445767155),(16, 37, -105198957516271),(15, 14, -296639564691726),(14, 23, -579339288773825),(13, 9, -90020420871957),(12, 14, -560604469484798),(11, 5, -182685416808125),(10, 9, -222692789252025),(9, 4, -95674246104700),(8, 1, -23924959825863),(7, 5, -119592807630875),(6, 2, -47849919651726),(5, 3, -71774879477589),(4, 1, -23929758550629),(3, 2, -47859517101258),(2, 1, -23932957700473),(1, 1, -23932957700473),(0, 1, -23934557275395)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,34,[]⟩,⟨5,34,[]⟩,⟨7,21,[]⟩]
def batchB003 : List Choice := [⟨11,13,[]⟩,⟨15,8,[]⟩,⟨21,17,[]⟩,⟨23,12,[]⟩,⟨31,8,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,6,[]⟩,⟨127,2,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R09569

namespace NOTTKernel.R09569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09569

namespace NOTTKernel.R09569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09569

namespace NOTTKernel.R09569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09569

namespace NOTTKernel.R09569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09569

namespace NOTTKernel.R09569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09569

namespace NOTTKernel.R09569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R09569

namespace NOTTKernel.R09569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,47,511],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09569
