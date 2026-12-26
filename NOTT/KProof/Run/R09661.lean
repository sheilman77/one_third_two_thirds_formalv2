import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,47,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070401887199,[],[[50000000000000000,7,6,7],[2500000000000000000000,5,7,8],[25000000000000000000,32,8,100,953,9530,5],[78224319110000000,1,0],[78224319110000000,1,1],[78224319110000000,1,2],[78224319110000000,1,3],[78224319110000000,1,4],[78224319110000000,1,5],[78224319110000000,1,6],[78224319110000000,1,7],[78224319110000000,1,8]]⟩
def wire : List Int := (([9,7,-22607006012657,19,0,0,0,2570401887199,0,0,1,1,0,2562579455288,0,1,0,7822431911,2,1,0,2562579455288,0,1,0,7822431911,3,2,1,2554757023377,0,2,2,15644863822,1,15644863822,5,2,1,2554757023377,0,1,1,15644863822,7,3,1,2546934591466] ++ [0,2,5,23467295733,3,23467295733,11,3,1,2546934591466,0,1,3,23467295733,15,4,1,2539112159555,0,2,11,31289727644,7,31289727644,21,3,1,2546934591466,0,1,5,23467295733,23,4,1,2539112159555,0,2,21,31289727644,7,31289727644,31,5,1,2531289727644,0,2]) ++ ([23,39112159555,15,39112159555,47,5,1,6274039727644,0,1,15,-18674637840445,63,6,1,6266217295733,0,2,47,46934591466,31,-22409565408534,127,7,1,15644863822,0,1,63,43754007023377,175,6,1,6266217295733,0,1,47,46934591466,191,7,1,6258394863822,0,2,175,54757023377,63,54757023377] ++ [255,8,1,7822431911,0,2,191,50004579455288,127,62579455288,447,8,1,6250572431911,0,1,191,62579455288,511,9,1,0,0,2,447,56255151887199,255,70401887199]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,447,511],19,511,-22607006012657,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2570401887199,0,21594759435995,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,447,511]⟩] [⟨1,2562579455288,0,21586937004084,[(0, 7822431911)],[1,3,5,7,11,15,21,23,31,47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,2562579455288,0,21586937004084,[(0, 7822431911)],[2,3,7,11,15,23,31,47,63,127,175,191,255,447,511]⟩] [⟨3,2554757023377,0,21571292140262,[(2, 15644863822),(1, 15644863822)],[3,7,11,15,23,31,47,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2554757023377,0,21571292140262,[(1, 15644863822)],[5,7,15,21,23,31,47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2546934591466,0,21547824844529,[(5, 23467295733),(3, 23467295733)],[7,15,23,31,47,63,127,175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2546934591466,0,21547824844529,[(3, 23467295733)],[11,15,31,47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2539112159555,0,21516535116885,[(11, 31289727644),(7, 31289727644)],[15,31,47,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2546934591466,0,21547824844529,[(5, 23467295733)],[21,23,31,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2539112159555,0,21516535116885,[(21, 31289727644),(7, 31289727644)],[23,31,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2531289727644,0,21477422957330,[(23, 39112159555),(15, 39112159555)],[31,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,6274039727644,0,43933922957330,[(15, -18674637840445)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6266217295733,0,43886988365864,[(47, 46934591466),(31, -22409565408534)],[63,127,191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,15644863822,0,132981342487,[(63, 43754007023377)],[127,255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6266217295733,0,50129738365864,[(47, 46934591466)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6258394863822,0,50074981342487,[(175, 54757023377),(63, 54757023377)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,7822431911,0,70401887199,[(191, 50004579455288),(127, 62579455288)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,6250572431911,0,56255151887199,[(191, 62579455288)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 56255151887199),(255, 70401887199)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(18, 52, 396768678013576),(17, 19, -813428570813359),(16, 33, 139026100692587),(15, 19, -814617580463831),(14, 5, -205782424712630),(13, 14, 2680559131914),(12, 14, -609875539195364),(11, 5, -206017097669960),(10, 9, -202407025805928),(9, 4, -90115126774188),(8, 1, -22560071421191),(7, 5, -112643908467735),(6, 2, -45120142842382),(5, 3, -67680214263573),(4, 1, -22583538716924),(3, 2, -45167077433848),(2, 1, -22599183580746),(1, 1, -22599183580746),(0, 1, -22607006012657)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09661

namespace NOTTKernel.R09661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09661

namespace NOTTKernel.R09661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09661

namespace NOTTKernel.R09661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09661

namespace NOTTKernel.R09661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09661

namespace NOTTKernel.R09661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09661

namespace NOTTKernel.R09661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,47,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09661
