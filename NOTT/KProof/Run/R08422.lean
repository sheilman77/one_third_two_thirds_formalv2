import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005051843255,[],[[322686930776000000,0,3,4],[631067756153800000,0,4,5],[1055309798300000,4,3,4],[104089256880000000,1,6],[4427540678440000000,1,7],[6314804070000000,1,0],[6314804070000000,1,1],[6314804070000000,1,2],[6314804070000000,1,3],[6314804070000000,1,4],[6314804070000000,1,5]]⟩
def wire : List Int := (([8,7,-7428185962924,24,0,0,0,456951875972,0,0,1,1,0,456320395565,0,1,0,631480407,2,1,0,456320395565,0,1,0,631480407,3,2,1,456457180692,0,2,2,-273570254,1,-273570254,5,2,1,456457180692,0,1,1,-273570254,7,3,1,456593965819] ++ [0,2,5,-410355381,3,-410355381,11,3,1,444504336769,0,1,3,35858531769,15,4,1,444641121896,0,2,11,-547140508,7,47811375692,21,3,1,465610532735,0,1,5,3199409251631,23,4,1,465747317862,0,2,21,-547140508,7,3190255899588,31,5,1,453794473939,0,2]) ++ ([23,59764219615,15,-45766760215,37,3,1,455825700285,0,1,5,6312572002759,39,4,1,455962485412,0,2,37,-547140508,7,6313203483166,47,5,1,444009641489,0,2,39,59764219615,15,6313834963573,53,4,1,464979052328,0,2,37,3190255899588,21,2525921628,55,5,1,465115837455,0,3] ++ ([53,-683925635,39,3181102547545,23,3157402035,63,6,1,453162993532,0,3,55,71717063538,47,-54920112258,31,3788882442,95,6,1,443385548251,0,1,31,62453554128,127,7,1,442754067844,0,2,95,4420362849,63,72862479816,167,5,1,13208417568,0,1,39,2213770339220,175,6,1,1255573645] ++ [0,2,167,71717063538,47,2656524407064,183,6,1,22361769611,0,2,167,3171949195502,55,2656524407064,191,7,1,10408925688,0,3,183,83669907461,175,-64073464301,63,3099278474908,255,8,1,0,0,2,191,83271405504,127,3542032542752])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,167,175,183,191,255],24,255,-7428185962924,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,456951875972,0,3176241304053,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,167,175,183,191,255]⟩] [⟨1,456320395565,0,3175609823646,[(0, 631480407)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,456320395565,0,3175609823646,[(0, 631480407)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,456457180692,0,3175883393900,[(2, -273570254),(1, -273570254)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,456457180692,0,3187973022950,[(1, -273570254)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,456593965819,0,3188383378331,[(5, -410355381),(3, -410355381)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,444504336769,0,3140024862131,[(3, 35858531769)],[11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,444641121896,0,3140572002639,[(11, -547140508),(7, 47811375692)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,465610532735,0,2825307716022,[(5, 3199409251631)],[21,23,31,53,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,465747317862,0,2826623122064,[(21, -547140508),(7, 3190255899588)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,453794473939,0,3186338762854,[(23, 59764219615),(15, -45766760215)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,455825700285,0,2304138203453,[(5, 6312572002759)],[37,39,47,53,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,455962485412,0,2304685343961,[(37, -547140508),(7, 6313203483166)],[39,47,55,63,127,167,175,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,444009641489,0,2675722348267,[(39, 59764219615),(15, 6313834963573)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,464979052328,0,2822781794394,[(37, 3190255899588),(21, 2525921628)],[53,55,63,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,465115837455,0,2823465720029,[(53, -683925635),(39, 3181102547545),(23, 3157402035)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,453162993532,0,3182549880412,[(55, 71717063538),(47, -54920112258),(31, 3788882442)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,443385548251,0,3546452905601,[(31, 62453554128)],[95,127,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,442754067844,0,3542032542752,[(95, 4420362849),(63, 72862479816)],[127,255]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨19,13208417568,0,90915004741,[(39, 2213770339220)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1255573645,0,19197941203,[(167, 71717063538),(47, 2656524407064)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,22361769611,0,166941312965,[(167, 3171949195502),(55, 2656524407064)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,10408925688,0,83271405504,[(183, 83669907461),(175, -64073464301),(63, 3099278474908)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 83271405504),(127, 3542032542752)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(23, 92, 75375207678566),(22, 55, 64957114865312),(21, 14, 32828171728346),(20, 13, 19010770619577),(19, 4, 4394173391402),(18, 37, -125217038571290),(17, 9, -53296922823203),(16, 28, -74000048448576),(15, 10, -10819042515704),(14, 2, -2150893029936),(13, 9, -9578990689553),(12, 4, -4460907965478),(11, 1, -1115256050012),(10, 9, -53859004810355),(9, 4, -16942913467340),(8, 1, -4228418801140),(7, 5, -36926314420400),(6, 2, -14783939042004),(5, 3, -22284715224456),(4, 1, -7427828052771),(3, 2, -14855656105542),(2, 1, -7427554482517),(1, 1, -7427554482517),(0, 1, -7428185962924)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,62,[]⟩,⟨5,31,[]⟩]
def batchB002 : List Choice := [⟨7,18,[]⟩,⟨11,24,[19]⟩,⟨15,10,[5]⟩,⟨21,6,[]⟩,⟨23,8,[]⟩,⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R08422

namespace NOTTKernel.R08422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08422

namespace NOTTKernel.R08422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08422

namespace NOTTKernel.R08422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08422

namespace NOTTKernel.R08422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08422

namespace NOTTKernel.R08422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08422

namespace NOTTKernel.R08422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R08422

namespace NOTTKernel.R08422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08422
