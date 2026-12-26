import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,5,37],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010357023194,[],[[151383181484800000,0,4,5],[19936838998800000,4,2,3],[26770947780730000,7,3,4],[291186349187200000,4,4,5],[26993210999610000000,1,6],[14795747420000000,1,0],[14795747420000000,1,1],[14795747420000000,1,2],[14795747420000000,1,3],[14795747420000000,1,4],[14795747420000000,1,5]]⟩
def wire : List Int := (([7,3,-21012802277606,26,0,0,0,2708198548409,0,0,1,1,1,3598608561758,0,1,0,-890410013349,2,1,1,2706718973667,0,1,0,1479574742,3,2,1,3611643005808,0,2,2,-1809848064282,1,-26068888100,5,2,1,3595230240446,0,1,1,6756642624,7,3,1,3608264684496] ++ ([0,2,5,-39103332150,3,10134963936,11,3,1,452531117100,0,1,3,9477335666124,15,4,1,449152795788,0,2,11,13513285248,7,12636447554832,17,2,1,3150376611009,0,1,1,896463901498,19,3,1,3163411055059,0,2,17,-39103332150,3,1344695852247,21,3,1,3146998289697,0,2] ++ [17,10134963936,5,1344695852247,23,4,1,3160032733747,0,3,21,-52137776200,19,13513285248,7,1792927802996,27,4,1,4299166351,0,2,19,12636447554832,11,1792927802996,31,5,1,920845039,0,3,27,16891606560,23,15795559443540,15,2241159753745,37,3,1,6293630495368,0,1,5,-6581368949918,39,4])) ++ ([1,6306664939418,0,2,37,-52137776200,7,-9279769204840,47,5,1,3147553050710,0,2,39,15795559443540,15,-11978169459762,53,4,1,5845398544619,0,2,37,1792927802996,21,-10793601019688,55,5,1,5858432988669,0,3,53,-65172220250,39,2241159753745,23,-13492001274610,63,6,1,2699321099961,0,3,55,18954671332248] ++ ([47,2689391704494,31,-16190401529532,101,4,1,3594309395407,0,1,37,10797284399844,103,5,1,3607343839457,0,2,101,-65172220250,39,13496605499805,111,6,1,448231950749,0,2,103,18954671332248,47,16195926599766,117,5,1,3146077444658,0,2,101,2241159753745,53,13496605499805,119,6,1,3159111888708,0,3] ++ [117,-78206664300,103,2689391704494,55,16195926599766,127,7,1,0,0,3,119,22113783220956,111,3137623655243,63,18895247699727])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,101,103,111,117,119,127],26,127,-21012802277606,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2708198548409,0,12183632756335,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,101,103,111,117,119,127]⟩] (HAppend.hAppend [⟨1,3598608561758,0,13965932357775,[(0, -890410013349)],[1,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,101,103,111,117,119,127]⟩] [⟨2,2706718973667,0,12182153181593,[(0, 1479574742)],[2,3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,3611643005808,0,13992001245875,[(2, -1809848064282),(1, -26068888100)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3595230240446,0,17543350146622,[(1, 6756642624)],[5,7,15,21,23,31,37,39,47,53,55,63,101,103,111,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3608264684496,0,17582453478772,[(5, -39103332150),(3, 10134963936)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,452531117100,0,4514665579751,[(3, 9477335666124)],[11,15,27,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,449152795788,0,4946005923940,[(11, 13513285248),(7, 12636447554832)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3150376611009,0,15319081999437,[(1, 896463901498)],[17,19,21,23,27,31,53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3163411055059,0,15358185331587,[(17, -39103332150),(3, 1344695852247)],[19,23,27,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,3146998289697,0,18448267837535,[(17, 10134963936),(5, 1344695852247)],[21,23,31,53,55,63,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,3160032733747,0,18500405613735,[(21, -52137776200),(19, 13513285248),(7, 1792927802996)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,4299166351,0,2721737776755,[(19, 12636447554832),(11, 1792927802996)],[27,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,920845039,0,2704846170195,[(27, 16891606560),(23, 15795559443540),(15, 2241159753745)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,6293630495368,0,32824407167085,[(5, -6581368949918)],[37,39,47,53,55,63,101,103,111,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,6306664939418,0,35129109698549,[(37, -52137776200),(7, -9279769204840)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3147553050710,0,19333550255009,[(39, 15795559443540),(15, -11978169459762)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,5845398544619,0,35532182056461,[(37, 1792927802996),(21, -10793601019688)],[53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,5858432988669,0,37849919031975,[(53, -65172220250),(39, 2241159753745),(23, -13492001274610)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2699321099961,0,18895247699727,[(55, 18954671332248),(47, 2689391704494),(31, -16190401529532)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 37 (default : Site)) (HAppend.hAppend [⟨20,3594309395407,0,22027122767241,[(37, 10797284399844)],[101,103,111,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,3607343839457,0,22092294987491,[(101, -65172220250),(39, 13496605499805)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,448231950749,0,3137623655243,[(103, 18954671332248),(47, 16195926599766)],[111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨23,3146077444658,0,22035576556656,[(101, 2241159753745),(53, 13496605499805)],[117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,3159111888708,0,22113783220956,[(117, -78206664300),(103, 2689391704494),(55, 16195926599766)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 22113783220956),(111, 3137623655243),(63, 18895247699727)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,101,103,111,117,119]⟩
def initial : Sparse.Cells := [(25, 80, 208728250459835),(24, 24, -373519655904993),(23, 4, -64770036001479),(22, 14, -20526378238280),(21, 5, -86794301407214),(20, 1, -17680540198405),(19, 42, -765483647261772),(18, 15, -478028349358060),(17, 3, -89820472056234),(16, 9, -174268772890200),(15, 4, -123035010987779),(14, 1, -28477824598249),(13, 18, -130283892806102),(12, 5, -47407494306779),(11, 8, -166005978471397),(10, 2, -41548373221605),(9, 3, -63106911963314),(8, 1, -21006748389457),(7, 5, -54525152377771),(6, 2, -25795780613953),(5, 3, -66665740998810),(4, 1, -21896455648331),(3, 2, -44750451946201),(2, 1, -21011322702864),(1, 1, -21903212290955),(0, 1, -21012802277606)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,42,[]⟩]
def batchB001 : List Choice := [⟨2,58,[]⟩]
def batchB002 : List Choice := [⟨3,38,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,20,[]⟩,⟨15,4,[]⟩,⟨17,8,[]⟩]
def batchB008 : List Choice := [⟨19,6,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨27,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R06708

namespace NOTTKernel.R06708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06708

namespace NOTTKernel.R06708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06708

namespace NOTTKernel.R06708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06708

namespace NOTTKernel.R06708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06708

namespace NOTTKernel.R06708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06708

namespace NOTTKernel.R06708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06708

namespace NOTTKernel.R06708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06708

namespace NOTTKernel.R06708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB008))
end NOTTKernel.R06708

namespace NOTTKernel.R06708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,5,37],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06708
