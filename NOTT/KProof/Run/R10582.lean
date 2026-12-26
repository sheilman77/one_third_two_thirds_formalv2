import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020882336103,[],[[3273471553110000,7,5,6],[45496958884400000,4,6,7],[2409803144977000000000,5,7,8],[4398076965891000,28,4,7,3],[12049015724885000000,32,8,200,1849,9245,3],[23202595670000000,1,0],[23202595670000000,1,1],[23202595670000000,1,2],[23202595670000000,1,3],[23202595670000000,1,4],[23202595670000000,1,5],[23202595670000000,1,6],[23202595670000000,1,7],[23202595670000000,1,8]]⟩
def wire : List Int := (([9,7,-12206465383882,20,0,0,0,2430685481077,0,0,1,1,0,2428365221510,0,1,0,2320259567,2,1,0,2428365221510,0,1,0,2320259567,3,2,1,2426044961943,0,2,2,4640519134,1,4640519134,5,2,1,2426044961943,0,1,1,4640519134,7,3,1,2423724702376] ++ [0,2,5,6960778701,3,6960778701,15,4,1,2535888364330,0,1,7,-448654647816,31,5,1,578416069917,0,1,15,9787361472065,47,5,1,2124858814000,0,1,15,2055147751650,63,6,1,167386519587,0,2,47,11744833766478,31,2466177301980,79,5,1,2372823885163,0,1,15,815322395835]) ++ ([95,6,1,415351590750,0,2,79,11744833766478,31,978386875002,111,6,1,1961794334833,0,2,79,2466177301980,47,978386875002,127,7,1,4322040420,0,3,111,13702306060891,95,2877206852310,63,1141451354169,159,6,1,576414289064,0,1,31,12010685118,191,7,1,165384738734,0,2,159,2877206852310] ++ [63,14012465971,223,7,1,413349809897,0,2,159,1141451354169,95,14012465971,255,8,1,2320259567,0,3,223,3288236402640,191,1304515833336,127,16014246824,447,8,1,163064479167,0,1,191,18562076536,511,9,1,0,0,2,447,1467580312503,255,20882336103]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,447,511],20,511,-12206465383882,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2430685481077,0,12997153620727,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] [⟨1,2428365221510,0,12994833361160,[(0, 2320259567)],[1,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2428365221510,0,12994833361160,[(0, 2320259567)],[2,3,7,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] [⟨3,2426044961943,0,12990192842026,[(2, 4640519134),(1, 4640519134)],[3,7,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2426044961943,0,12990192842026,[(1, 4640519134)],[5,7,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2423724702376,0,12983232063325,[(5, 6960778701),(3, 6960778701)],[7,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2535888364330,0,13431886711141,[(7, -448654647816)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,578416069917,0,3644525239076,[(15, 9787361472065)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2124858814000,0,12923181703574,[(15, 2055147751650)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,167386519587,0,1178347937096,[(47, 11744833766478),(31, 2466177301980)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,2372823885163,0,14658937201715,[(15, 815322395835)],[79,95,111,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,415351590750,0,2914103435237,[(79, 11744833766478),(31, 978386875002)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1961794334833,0,13739202643818,[(79, 2466177301980),(47, 978386875002)],[111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4322040420,0,36896582927,[(111, 13702306060891),(95, 2877206852310),(63, 1141451354169)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,576414289064,0,4202605021749,[(31, 12010685118)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,165384738734,0,1325398169439,[(159, 2877206852310),(63, 14012465971)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,413349809897,0,3309118738743,[(159, 1141451354169),(95, 14012465971)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2320259567,0,20882336103,[(223, 3288236402640),(191, 1304515833336),(127, 16014246824)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨18,163064479167,0,1467580312503,[(191, 18562076536)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 1467580312503),(255, 20882336103)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(19, 45, 95738308066305),(18, 9, 2670645120984),(17, 36, 79107676033086),(16, 9, -10886527410642),(15, 9, 2503586432160),(14, 3, -8525478951339),(13, 18, 45867590444952),(12, 6, -56902087872375),(11, 6, -5869477317636),(10, 3, -35477628235383),(9, 6, 2313370030743),(8, 3, -31758152167938),(7, 3, -8561511006693),(6, 3, -37923595422888),(5, 3, -36577631479440),(4, 1, -12199504605181),(3, 2, -24399009210362),(2, 1, -12204145124315),(1, 1, -12204145124315),(0, 1, -12206465383882)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10582

namespace NOTTKernel.R10582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10582

namespace NOTTKernel.R10582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10582

namespace NOTTKernel.R10582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10582

namespace NOTTKernel.R10582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10582

namespace NOTTKernel.R10582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10582

namespace NOTTKernel.R10582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10582
