import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,95],5)
def packet : Insertion.Rows.Replay.Packet := ⟨2984520000000000,29865168866501088120,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,8,19,19,66,19,85],[[557576346940025028000000,0,5,6],[10233015898319953200000,7,4,5],[95323855596581304000000,4,5,6],[9557346642788221200000000,1,7],[2133965782883314380000000,23],[24961083130090800000000,1,0],[24961083130090800000000,1,1],[24961083130090800000000,1,2],[24961083130090800000000,1,3],[24961083130090800000000,1,4],[24961083130090800000000,1,5],[24961083130090800000000,1,6],[1,33,11,0,64018973486499431400000000000],[1,34,11,1,21339657828833143800000000000],[1,33,13,1,85358631315332575200000000000],[1,34,13,0,42679315657666287600000000000],[1,33,15,1,21339657828833143800000000000],[1,34,15,0,2667457228604142975000000000],[1,33,31,1,21339657828833143800000000000],[1,34,31,0,1939968893530285800000000000],[1,33,47,1,21339657828833143800000000000],[1,34,47,0,1939968893530285800000000000],[1,33,63,1,42679315657666287600000000000],[1,34,63,0,1524261273488081700000000000],[1,33,79,1,21339657828833143800000000000],[1,34,79,0,2667457228604142975000000000],[1,33,95,1,42679315657666287600000000000],[1,34,95,0,2246279771456120400000000000],[1,33,111,1,42679315657666287600000000000],[1,34,111,0,2246279771456120400000000000],[1,33,127,1,128037946972998862800000000000],[1,34,127,0,1939968893530285800000000000],[1,33,223,1,42679315657666287600000000000],[1,34,223,0,2246279771456120400000000000],[1,33,255,1,170717262630665150400000000000],[1,34,255,0,2008438383890178240000000000]]⟩
def wire : List Int := (([8,5,-3421591735255,22,0,0,0,326085073131,0,0,1,1,0,325248721452,0,1,0,836351679,2,1,0,325248721452,0,1,0,836351679,3,2,0,324412369773,0,2,2,1672703358,1,1672703358,5,2,1,324412369773,0,1,1,1672703358,7,3,1,432048193529] ++ [0,2,5,-322907471268,3,-322907471268,9,2,1,324412369773,0,1,1,1672703358,11,3,1,323576018094,-7150113863815,2,9,2509055037,3,2509055037,13,3,1,323576018094,14300227727630,2,9,2509055037,5,2509055037,15,4,1,454463743957,893764232976,3,13,-523550903452,11,-523550903452,7,-89662201712,23,4]) ++ ([1,3121830732,0,1,7,1715705451188,31,5,1,25537381160,650010351255,2,23,-112077752140,15,2144631813985,39,4,1,431435417833,0,1,7,2451102784,47,5,1,453850968261,650010351255,2,39,-112077752140,15,3063878480,55,5,1,2509055036,0,2,39,2144631813985,23,3063878480,63,6,1,24924605464] ++ ([510722418843,3,55,-134493302568,47,2573558176782,31,3676654176,79,5,1,749769749874,893764232976,1,15,391697849404,95,6,1,320843387077,752643564612,2,79,2573558176782,31,96391843487,111,6,1,749156974178,752643564612,2,79,3676654176,47,-1771836035502,127,7,1,320230611381,650010351255,3,111,3002484539579,95,4289429872,63,-2067142041419] ++ [223,7,1,612775696,752643564612,1,95,2241614279667,255,8,1,0,672951893064,2,223,4902205568,127,2561844891048])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223,255],22,255,-3421591735255,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,326085073131,0,1758580460498,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] [⟨1,325248721452,0,1757744108819,[(0, 836351679)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,325248721452,0,1757744108819,[(0, 836351679)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,324412369773,0,1756071405461,[(2, 1672703358),(1, 1672703358)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,324412369773,0,1756071405461,[(1, 1672703358)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,432048193529,0,2078978876729,[(5, -322907471268),(3, -322907471268)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,324412369773,0,2121969469375,[(1, 1672703358)],[9,11,13,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,323576018094,-7150113863815,2119460414338,[(9, 2509055037),(3, 2509055037)],[11,15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,323576018094,14300227727630,2119460414338,[(9, 2509055037),(5, 2509055037)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,454463743957,893764232976,2643011317790,[(13, -523550903452),(11, -523550903452),(7, -89662201712)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3121830732,0,363273425541,[(7, 1715705451188)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,25537381160,650010351255,498379503805,[(23, -112077752140),(15, 2144631813985)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,431435417833,0,2504841361046,[(7, 2451102784)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,453850968261,650010351255,3068261026411,[(39, -112077752140),(15, 3063878480)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2509055036,0,360209547061,[(39, 2144631813985),(23, 3063878480)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,24924605464,510722418843,494702849629,[(55, -134493302568),(47, 2573558176782),(31, 3676654176)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,749769749874,893764232976,4820074662017,[(15, 391697849404)],[79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,320843387077,752643564612,2246516485235,[(79, 2573558176782),(31, 96391843487)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,749156974178,752643564612,5564329430627,[(79, 3676654176),(47, -1771836035502)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,320230611381,650010351255,2561844891048,[(111, 3002484539579),(95, 4289429872),(63, -2067142041419)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,612775696,752643564612,4902205568,[(95, 2241614279667)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,672951893064,0,[(223, 4902205568),(127, 2561844891048)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(21, 85, 77741556060497),(20, 19, 30024065278194),(19, 66, -121457413932639),(18, 19, -75948471414458),(17, 19, -12566606035479),(16, 8, -20911883043719),(15, 28, -32191064742509),(14, 6, -10854384169605),(13, 11, -35575805213640),(12, 3, -11218617146106),(11, 11, -13303498684388),(10, 3, -6078854100894),(9, 8, -24045465838951),(8, 2, 21767308204898),(7, 3, -31700062466988),(6, 1, -3419082680218),(5, 3, -11225970454458),(4, 1, -3419082680218),(3, 2, -6838165360436),(2, 1, -3420755383576),(1, 1, -3420755383576),(0, 1, -3421591735255)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,64,[]⟩]
def batchB001 : List Choice := [⟨7,54,[]⟩]
def batchB002 : List Choice := [⟨9,46,[]⟩]
def batchB003 : List Choice := [⟨11,59,[]⟩,⟨13,0,[]⟩,⟨15,6,[]⟩,⟨23,23,[17]⟩]
def batchB007 : List Choice := [⟨31,4,[]⟩,⟨39,12,[]⟩,⟨47,2,[]⟩,⟨55,5,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R01468

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01468

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01468

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01468

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01468

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01468

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01468

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01468

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01468

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R01468

namespace NOTTKernel.R01468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,95],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01468
