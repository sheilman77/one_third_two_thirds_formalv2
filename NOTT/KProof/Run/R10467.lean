import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071238105153,[],[[50000000000000000,7,6,7],[25000000000000000000,32,8,200,1849,9245,3],[79153450170000000,1,0],[79153450170000000,1,1],[79153450170000000,1,2],[79153450170000000,1,3],[79153450170000000,1,4],[79153450170000000,1,5],[79153450170000000,1,6],[79153450170000000,1,7],[79153450170000000,1,8]]⟩
def wire : List Int := (([9,7,-45012324358845,17,0,0,0,5071238105153,0,0,1,1,0,5063322760136,0,1,0,7915345017,2,1,0,5063322760136,0,1,0,7915345017,3,2,1,5055407415119,0,2,2,15830690034,1,15830690034,5,2,1,5055407415119,0,1,1,15830690034,7,3,1,5047492070102] ++ [0,2,5,23746035051,3,23746035051,15,4,1,5039576725085,0,1,7,31661380068,23,4,1,5039576725085,0,1,7,31661380068,31,5,1,6274411380068,0,2,23,-6174173274915,15,-6174173274915,47,5,1,5031661380068,0,1,15,39576725085,63,6,1,6266496035051,0,2,47,-7409007929898]) ++ ([31,47492070102,127,7,1,15830690034,0,1,63,43754657415119,159,6,1,11266496035051,0,1,31,-29952507929898,191,7,1,11258580690034,0,2,159,55407415119,63,-34944592584881,255,8,1,5007915345017,0,2,191,50005322760136,127,-39936677239864,447,8,1,6250665345017,0,1,191,40063322760136,511,9] ++ [1,0,0,2,447,56255988105153,255,45071238105153]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,447,511],17,511,-45012324358845,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5071238105153,0,41598940525765,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,447,511]⟩] (HAppend.hAppend [⟨1,5063322760136,0,41591025180748,[(0, 7915345017)],[1,3,5,7,15,23,31,47,63,127,159,191,255,447,511]⟩] [⟨2,5063322760136,0,41591025180748,[(0, 7915345017)],[2,3,7,15,23,31,47,63,127,159,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5055407415119,0,41575194490714,[(2, 15830690034),(1, 15830690034)],[3,7,15,23,31,47,63,127,159,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5055407415119,0,41575194490714,[(1, 15830690034)],[5,7,15,23,31,47,63,127,159,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5047492070102,0,41551448455663,[(5, 23746035051),(3, 23746035051)],[7,15,23,31,47,63,127,159,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5039576725085,0,41519787075595,[(7, 31661380068)],[15,31,47,63,127,159,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5039576725085,0,42762537075595,[(7, 31661380068)],[23,31,63,127,159,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,6274411380068,0,48936710350510,[(23, -6174173274915),(15, -6174173274915)],[31,63,127,159,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5031661380068,0,41480210350510,[(15, 39576725085)],[47,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6266496035051,0,48889218280408,[(47, -7409007929898),(31, 47492070102)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,15830690034,0,5134560865289,[(63, 43754657415119)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,11266496035051,0,95131968280408,[(31, -29952507929898)],[159,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,11258580690034,0,95076560865289,[(159, 55407415119),(63, -34944592584881)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,5007915345017,0,45071238105153,[(191, 50005322760136),(127, -39936677239864)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨15,6250665345017,0,56255988105153,[(191, 40063322760136)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(447, 56255988105153),(255, 45071238105153)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255,447]⟩
def initial : Sparse.Cells := [(16, 39, 320084280509880),(15, 15, -662845079073495),(14, 24, -942620176517592),(13, 15, -1263794920475535),(12, 6, -486359112680928),(11, 9, -69475002285321),(10, 9, -463266919021392),(9, 3, -134680782550770),(8, 6, -306644065101540),(7, 3, -134799512726025),(6, 3, -134799512726025),(5, 3, -134894496866229),(4, 1, -44988578323794),(3, 2, -89977156647588),(2, 1, -45004409013828),(1, 1, -45004409013828),(0, 1, -45012324358845)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10467

namespace NOTTKernel.R10467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10467

namespace NOTTKernel.R10467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10467

namespace NOTTKernel.R10467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10467

namespace NOTTKernel.R10467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10467

namespace NOTTKernel.R10467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10467

namespace NOTTKernel.R10467
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10467
