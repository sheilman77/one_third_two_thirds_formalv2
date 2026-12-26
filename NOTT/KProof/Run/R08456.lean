import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08456
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,119],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048355932825,[],[[206346822040400000,4,4,5],[33754684741790000,7,5,6],[16937787286930000000,1,7],[1687734237090000000000,5,6,7],[1185594831238000,13,3,5,6],[60444916030000000,1,0],[60444916030000000,1,1],[60444916030000000,1,2],[60444916030000000,1,3],[60444916030000000,1,4],[60444916030000000,1,5],[60444916030000000,1,6]]⟩
def wire : List Int := (([8,7,-12535675415765,27,0,0,0,1736090169911,0,0,1,1,0,1730045678308,0,1,0,6044491603,2,1,0,1730045678308,0,1,0,6044491603,3,2,1,1724001186705,0,2,2,12088983206,1,12088983206,5,2,1,4400928599499,0,1,1,-5341765842382,7,3,1,4545104594342] ++ ([0,2,5,-432527984529,3,-8463310222911,11,3,1,532361863864,0,1,3,3574917968523,15,4,1,3353465271501,0,2,11,-11284413630548,7,4766557291364,21,3,1,2181195401047,0,1,5,6659199595356,23,4,1,2325371395890,0,2,21,-576703979372,7,8878932793808,31,5,1,1133732073049,0,2] ++ [23,5958196614205,15,11098665992260,39,4,1,3423461504500,0,1,7,4486572359368,47,5,1,2231822181659,0,2,39,5958196614205,15,5608215449210,55,5,1,1203728306048,0,2,39,11098665992260,23,5608215449210,63,6,1,12088983207,0,3,55,7149835937046,47,13318399190712,31,6729858539052,69,3,1,4394884107895])) ++ ([0,1,5,18133474812,71,4,1,4539060102738,0,2,69,-576703979372,7,24177966416,79,5,1,3347420779897,0,2,71,5958196614205,15,30222458020,85,4,1,2175150909443,0,2,69,8878932793808,21,24177966416,87,5,1,2319326904286,0,3,85,-720879974215,71,11098665992260,23,30222458020,95,6] ++ ([1,1127687581445,0,3,87,7149835937046,79,13318399190712,31,36266949624,103,5,1,3417417012896,0,2,71,5608215449210,39,30222458020,111,6,1,2225777690055,0,3,103,7149835937046,79,6729858539052,47,36266949624,119,6,1,1197683814444,0,3,103,13318399190712,87,6729858539052,55,36266949624,127,7,1,6044491603] ++ [0,4,119,8341475259887,111,15538132389164,95,7851501628894,63,42311441228,247,7,1,1191639322841,0,1,119,42311441221,255,8,1,0,0,2,247,9533114582728,127,48355932824])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,247,255],27,255,-12535675415765,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1736090169911,0,10227829718148,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,1730045678308,0,10221785226545,[(0, 6044491603)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,247,255]⟩] [⟨2,1730045678308,0,10221785226545,[(0, 6044491603)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,1724001186705,0,10209696243339,[(2, 12088983206),(1, 12088983206)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4400928599499,0,18861218143293,[(1, -5341765842382)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4545104594342,0,21657655321117,[(5, -432527984529),(3, -8463310222911)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,532361863864,0,6634778274816,[(3, 3574917968523)],[11,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3353465271501,0,17919191905364,[(11, -11284413630548),(7, 4766557291364)],[15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2181195401047,0,12202018547937,[(5, 6659199595356)],[21,23,31,55,63,85,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2325371395890,0,12778722527309,[(21, -576703979372),(7, 8878932793808)],[23,31,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1133732073049,0,6820525913104,[(23, 5958196614205),(15, 11098665992260)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,3423461504500,0,18339169303358,[(7, 4486572359368)],[39,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2231822181659,0,13409066564764,[(39, 5958196614205),(15, 5608215449210)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1203728306048,0,7240503311098,[(39, 11098665992260),(23, 5608215449210)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,12088983207,0,90667374052,[(55, 7149835937046),(47, 13318399190712),(31, 6729858539052)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,4394884107895,0,23207746318357,[(5, 18133474812)],[69,71,79,85,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,4539060102738,0,26148359491024,[(69, -576703979372),(7, 24177966416)],[71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3347420779897,0,21218256752430,[(71, 5958196614205),(15, 30222458020)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,2175150909443,0,14328813524549,[(69, 8878932793808),(21, 24177966416)],[85,87,95,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,2319326904286,0,15049693498764,[(85, -720879974215),(71, 11098665992260),(23, 30222458020)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1127687581445,0,7899857561718,[(87, 7149835937046),(79, 13318399190712),(31, 36266949624)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3417417012896,0,21708230383423,[(71, 5608215449210),(39, 30222458020)],[103,111,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2225777690055,0,15586488321988,[(103, 7149835937046),(79, 6729858539052),(47, 36266949624)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1197683814444,0,8389831192711,[(103, 13318399190712),(87, 6729858539052),(55, 36266949624)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,6044491603,0,48355932824,[(119, 8341475259887),(111, 15538132389164),(95, 7851501628894),(63, 42311441228)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨25,1191639322841,0,9533114582728,[(119, 42311441221)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(247, 9533114582728),(127, 48355932824)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(26, 124, 586588277888818),(25, 24, -78732856541928),(24, 100, 431690791162874),(23, 24, -79748331131232),(22, 24, -220367204709819),(21, 7, -102905445280466),(20, 28, -103009839470048),(19, 10, -101129350148612),(18, 2, -20162349702696),(17, 9, -141059196114420),(16, 4, -78623062450663),(15, 1, -17853263291732),(14, 24, 40848062698245),(13, 7, -36494784075026),(12, 8, -87310277322715),(11, 3, -46805912000703),(10, 9, -52511647840500),(9, 4, -45417731847943),(8, 1, -11212197171188),(7, 5, -86420032410677),(6, 2, -17885247944866),(5, 3, -60265629078807),(4, 1, -17871396766544),(3, 2, -25035083881912),(2, 1, -12529630924162),(1, 1, -12529630924162),(0, 1, -12535675415765)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08456

namespace NOTTKernel.R08456
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08456

namespace NOTTKernel.R08456
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08456

namespace NOTTKernel.R08456
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08456

namespace NOTTKernel.R08456
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08456

namespace NOTTKernel.R08456
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08456

namespace NOTTKernel.R08456
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,119],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08456
