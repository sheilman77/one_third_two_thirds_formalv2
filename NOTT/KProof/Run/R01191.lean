import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,159],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10086902034616,[],[[47168655215650000,7,6,7],[2256164957731000000000,5,7,8],[283134478435000,12,5,7],[137191752113450000000,26,8,20,177],[96557816240000000,1,0],[96557816240000000,1,1],[96557816240000000,1,2],[96557816240000000,1,3],[96557816240000000,1,4],[96557816240000000,1,5],[96557816240000000,1,6],[96557816240000000,1,7],[96557816240000000,1,8]]⟩
def wire : List Int := (([9,4,-22877848016544,28,0,0,0,2830737076884,0,0,1,1,1,2821081295260,0,1,0,9655781624,2,1,1,2821081295260,0,1,0,9655781624,3,2,1,2811425513636,0,2,2,19311563248,1,19311563248,5,2,1,2811425513636,0,1,1,19311563248,7,3,1,2801769732012] ++ ([0,2,5,28967344872,3,28967344872,9,2,1,2811425513636,0,1,1,19311563248,11,3,1,2801769732012,0,2,9,28967344872,3,28967344872,13,3,1,2801769732012,0,2,9,28967344872,5,28967344872,15,4,1,2792113950388,0,3,13,38623126496,11,38623126496,7,38623126496,23,4] ++ [1,6220655833504,0,1,7,-13675544405968,31,5,1,6211000051880,0,2,23,48278908120,15,-17094430507460,39,4,1,2508979471953,0,1,7,1171161040236,47,5,1,2499323690329,0,2,39,48278908120,15,1463951300295,55,5,1,5927865573445,0,2,39,-17094430507460,23,1463951300295,63,6,1,5918209791821])) ++ ([0,3,55,57934689744,47,-20513316608952,31,1756741560354,95,6,1,312101823307,0,1,31,35393389371438,127,7,1,19311563248,0,2,95,2049531820413,63,41292287600011,151,5,1,6698670136418,0,1,23,-2390071514570,159,6,1,6689014354794,0,2,151,57934689744,31,-2868085817484,183,6,1,6405879876359] ++ ([0,2,151,1756741560354,55,-2868085817484,191,7,1,6396224094735,0,3,183,67590471368,159,2049531820413,63,-3346100120398,223,7,1,790116126221,0,2,159,41292287600011,95,-3346100120398,255,8,1,497325866162,0,3,223,2342322080472,191,47191185828584,127,-3824114423312,415,7,1,6191688488632,0,1,159,3481281063134] ++ [447,8,1,5898898228573,0,2,415,2342322080472,191,3978606929296,479,8,1,292790260059,0,2,415,47191185828584,223,3978606929296,511,9,1,0,0,3,479,2635112340531,447,53090084057157,255,4475932795458])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511],28,511,-22877848016544,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2830737076884,0,21096866872777,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2821081295260,0,21087211091153,[(0, 9655781624)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] [⟨2,2821081295260,0,21087211091153,[(0, 9655781624)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2811425513636,0,21067899527905,[(2, 19311563248),(1, 19311563248)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2811425513636,0,21067899527905,[(1, 19311563248)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2801769732012,0,21038932183033,[(5, 28967344872),(3, 28967344872)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2811425513636,0,21067899527905,[(1, 19311563248)],[9,11,13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2801769732012,0,21038932183033,[(9, 28967344872),(3, 28967344872)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2801769732012,0,21038932183033,[(9, 28967344872),(5, 28967344872)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2792113950388,0,21000309056537,[(13, 38623126496),(11, 38623126496),(7, 38623126496)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6220655833504,0,38143018472117,[(7, -13675544405968)],[23,31,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6211000051880,0,38094739563997,[(23, 48278908120),(15, -17094430507460)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2508979471953,0,21479068271325,[(7, 1171161040236)],[39,47,55,63,127,183,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2499323690329,0,21430789363205,[(39, 48278908120),(15, 1463951300295)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5927865573445,0,42002040661901,[(39, -17094430507460),(23, 1463951300295)],[55,63,127,183,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,5918209791821,0,41944105972157,[(55, 57934689744),(47, -20513316608952),(31, 1756741560354)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,312101823307,0,2701350192559,[(31, 35393389371438)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,19311563248,0,651818372146,[(95, 2049531820413),(63, 41292287600011)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,6698670136418,0,47963941559582,[(23, -2390071514570)],[151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6689014354794,0,47906006869838,[(151, 57934689744),(31, -2868085817484)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,6405879876359,0,51734709095410,[(151, 1756741560354),(55, -2868085817484)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6396224094735,0,51667118624042,[(183, 67590471368),(159, 2049531820413),(63, -3346100120398)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,790116126221,0,6613719269827,[(159, 41292287600011),(95, -3346100120398)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,497325866162,0,4475932795458,[(223, 2342322080472),(191, 47191185828584),(127, -3824114423312)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6191688488632,0,49826298169115,[(159, 3481281063134)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5898898228573,0,53090084057157,[(415, 2342322080472),(191, 3978606929296)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,292790260059,0,2635112340531,[(415, 47191185828584),(223, 3978606929296)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 2635112340531),(447, 53090084057157),(255, 4475932795458)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(27, 219, 2062234173155760),(26, 39, 158386556139666),(25, 65, -2373612870033206),(24, 14, -527641094917286),(23, 115, 209103370575716),(22, 25, -74114123775624),(21, 51, -2081673237636624),(20, 9, -349918945645347),(19, 14, -576379029801162),(18, 3, -116656587742014),(17, 39, 48722665227548),(16, 11, -39020019050238),(15, 28, -1090986218547065),(14, 6, -221324067679491),(13, 11, -235340131335404),(12, 3, -64946256859692),(11, 11, -428347302136056),(10, 3, -109486373198304),(9, 8, -182250321602432),(8, 2, -45639826653600),(7, 3, -68459739980400),(6, 1, -22848880671672),(5, 3, -68459739980400),(4, 1, -22848880671672),(3, 2, -45697761343344),(2, 1, -22868192234920),(1, 1, -22868192234920),(0, 1, -22877848016544)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01191

namespace NOTTKernel.R01191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01191

namespace NOTTKernel.R01191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01191

namespace NOTTKernel.R01191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01191

namespace NOTTKernel.R01191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01191

namespace NOTTKernel.R01191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01191

namespace NOTTKernel.R01191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,159],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01191
