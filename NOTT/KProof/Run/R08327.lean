import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,85],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017207981152,[],[[381972019811500000,4,3,4],[132065451916600000,4,5,6],[1039905084604000000000,5,4,6],[38218711957590000000,1,7],[21509976440000000,1,0],[21509976440000000,1,1],[21509976440000000,1,2],[21509976440000000,1,3],[21509976440000000,1,4],[21509976440000000,1,5],[21509976440000000,1,6]]⟩
def wire : List Int := (([8,7,-33854328106374,29,0,0,0,3836928179263,0,0,1,1,0,3834777181619,0,1,0,2150997644,2,1,0,3834777181619,0,1,0,2150997644,3,2,1,4110701814398,0,2,2,-551849265558,1,-551849265558,5,2,1,5246750547998,0,1,1,-2823946732758,7,3,1,5522675180777] ++ ([0,2,5,-827773898337,3,-4235920099137,11,3,1,10754988217,0,1,3,12299840478543,15,4,1,1422728354596,0,2,11,-5647893465516,7,16399787304724,21,3,1,6802577597835,0,1,5,-4667481149511,23,4,1,7078502230614,0,2,21,-1103698531116,7,-6223308199348,31,5,1,2978555404433,0,2] ++ [23,20499734130905,15,-7779135249185,37,3,1,3827801382193,0,1,5,4256847497415,39,4,1,4103726014972,0,2,37,-1103698531116,7,5675796663220,47,5,1,3779188791,0,2,39,20499734130905,15,7094745829025,53,4,1,5383628432030,0,2,37,-6223308199348,21,5675796663220,55,5,1,5659553064809,0,3])) ++ ([53,-1379623163895,39,-7779135249185,23,7094745829025,63,6,1,1559606238628,0,3,55,24599680957086,47,-9334962299022,31,8513694994830,85,4,1,9064842554966,0,1,21,-9049059828524,87,5,1,9340767187745,0,2,85,-1379623163895,23,-11311324785655,95,6,1,5240820361564,0,2,87,24599680957086,31,-13573589742786,117,5] ++ ([1,7645893389161,0,2,85,7094745829025,53,-11311324785655,119,6,1,7921818021940,0,3,117,-1655547796674,87,8513694994830,55,-13573589742786,127,7,1,3821871195759,0,3,119,28699627783267,95,9932644160635,63,-15835854699917,213,5,1,5242971359207,0,1,85,19109355978795,215,6,1,5518895991986,0,2,213,-1655547796674] ++ [87,22931227174554,223,7,1,1418949165805,0,2,215,28699627783267,95,26753098370313,245,6,1,3824022193402,0,2,213,8513694994830,117,22931227174554,247,7,1,4099946826181,0,3,245,-1931472429453,215,9932644160635,119,26753098370313,255,8,1,0,0,3,247,32799574609448,223,11351593326440,127,30574969566072])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,213,215,223,245,247,255],29,255,-33854328106374,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3836928179263,0,18601147141271,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,213,215,223,245,247,255]⟩] (HAppend.hAppend [⟨1,3834777181619,0,18598996143627,[(0, 2150997644)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,213,215,223,245,247,255]⟩] [⟨2,3834777181619,0,18598996143627,[(0, 2150997644)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,4110701814398,0,19150845409185,[(2, -551849265558),(1, -551849265558)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5246750547998,0,28070911802545,[(1, -2823946732758)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,213,215,223,245,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5522675180777,0,28898685700882,[(5, -827773898337),(3, -4235920099137)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,10754988217,0,6851004930642,[(3, 12299840478543)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1422728354596,0,12498898396158,[(11, -5647893465516),(7, 16399787304724)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6802577597835,0,42648845460774,[(5, -4667481149511)],[21,23,31,53,55,63,85,87,95,117,119,127,213,215,223,245,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,7078502230614,0,43752543991890,[(21, -1103698531116),(7, -6223308199348)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2978555404433,0,23252809860985,[(23, 20499734130905),(15, -7779135249185)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,3827801382193,0,24800188166922,[(5, 4256847497415)],[37,39,47,53,55,63,117,119,127,245,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,4103726014972,0,25903886698038,[(37, -1103698531116),(7, 5675796663220)],[39,47,55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3779188791,0,5404152567133,[(39, 20499734130905),(15, 7094745829025)],[47,63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,5383628432030,0,37959172659346,[(37, -6223308199348),(21, 5675796663220)],[53,55,63,117,119,127,245,247,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5659553064809,0,39338795823241,[(53, -1379623163895),(39, -7779135249185),(23, 7094745829025)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1559606238628,0,14739114866155,[(55, 24599680957086),(47, -9334962299022),(31, 8513694994830)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨17,9064842554966,0,57505029291828,[(21, -9049059828524)],[85,87,95,117,119,127,213,215,223,245,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,9340767187745,0,62704372653839,[(85, -1379623163895),(23, -11311324785655)],[87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5240820361564,0,38104691696753,[(87, 24599680957086),(31, -13573589742786)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨20,7645893389161,0,53799329354549,[(85, 7094745829025),(53, -11311324785655)],[117,119,127,245,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,7921818021940,0,59274597349339,[(117, -1655547796674),(87, 8513694994830),(55, -13573589742786)],[119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3821871195759,0,30574969566072,[(119, 28699627783267),(95, 9932644160635),(63, -15835854699917)],[127,255]⟩] (List.replicate 85 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5242971359207,0,38395673313033,[(85, 19109355978795)],[213,215,223,245,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨24,5518895991986,0,40051221109707,[(213, -1655547796674),(87, 22931227174554)],[215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1418949165805,0,11351593326440,[(215, 28699627783267),(95, 26753098370313)],[223,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨26,3824022193402,0,30868102179995,[(213, 8513694994830),(117, 22931227174554)],[245,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,4099946826181,0,32799574609448,[(245, -1931472429453),(215, 9932644160635),(119, 26753098370313)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 32799574609448),(223, 11351593326440),(127, 30574969566072)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,213,215,223,245,247]⟩
def initial : Sparse.Cells := [(28, 108, 410077869454944),(27, 28, -650253699009396),(26, 4, -94206893755244),(25, 20, -170429037670200),(24, 6, -191201326697504),(23, 1, -31283308840728),(22, 60, -1749157523423124),(21, 18, -898271224468280),(20, 3, -140230961433008),(19, 14, -525968854856680),(18, 5, -272918605932872),(17, 1, -50392664819523),(16, 28, -537163830848184),(15, 10, -386987591258668),(14, 2, -74310392871200),(13, 9, -134895297398484),(12, 4, -131279375572204),(11, 1, -32419276344073),(10, 9, -253886346024164),(9, 4, -175901018806834),(8, 1, -41343604990999),(7, 5, -121088587495025),(6, 2, -44208371791490),(5, 3, -114783790686675),(4, 1, -36676123841488),(3, 2, -68808052748576),(2, 1, -33852177108730),(1, 1, -33852177108730),(0, 1, -33854328106374)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,47,[]⟩,⟨5,18,[]⟩,⟨7,18,[]⟩]
def batchB003 : List Choice := [⟨11,29,[]⟩,⟨15,10,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨37,8,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨53,3,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨245,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08327

namespace NOTTKernel.R08327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08327

namespace NOTTKernel.R08327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08327

namespace NOTTKernel.R08327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08327

namespace NOTTKernel.R08327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08327

namespace NOTTKernel.R08327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08327

namespace NOTTKernel.R08327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08327

namespace NOTTKernel.R08327
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,85],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08327
