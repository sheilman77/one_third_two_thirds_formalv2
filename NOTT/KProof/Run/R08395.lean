import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,15,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062828546877,[],[[50000000000000000,7,6,7],[32431720823840000000,1,8],[1763808867269000000000,5,7,8],[69809496530000000,1,0],[69809496530000000,1,1],[69809496530000000,1,2],[69809496530000000,1,3],[69809496530000000,1,4],[69809496530000000,1,5],[69809496530000000,1,6],[69809496530000000,1,7]]⟩
def wire : List Int := (([9,7,-32260779703294,28,0,0,0,3299019679608,0,0,1,1,0,3292038729955,0,1,0,6980949653,2,1,0,3292038729955,0,1,0,6980949653,3,2,1,3285057780302,0,2,2,13961899306,1,13961899306,5,2,1,3285057780302,0,1,1,13961899306,7,3,1,3278076830649] ++ ([0,2,5,20942848959,3,20942848959,11,3,1,3278076830649,0,1,3,20942848959,15,4,1,6277654748265,0,2,11,-11998311670464,7,-11998311670464,21,3,1,3278076830649,0,1,5,20942848959,23,4,1,3271095880996,0,2,21,27923798612,7,27923798612,31,5,1,6270673798612,0,2] ++ [23,-14997889588080,15,34904748265,37,3,1,3278076830649,0,1,5,20942848959,39,4,1,3271095880996,0,2,37,27923798612,7,27923798612,47,5,1,6270673798612,0,2,39,-14997889588080,15,34904748265,53,4,1,3271095880996,0,2,37,27923798612,21,27923798612,55,5,1,3264114931343,0,3])) ++ ([53,34904748265,39,34904748265,23,34904748265,63,6,1,6263692848959,0,3,55,-17997467505696,47,41885697918,31,41885697918,95,6,1,20942848959,0,1,31,37498385697918,127,7,1,13961899306,0,2,95,48866647571,63,43748116647571,143,5,1,7743056064074,0,1,15,-7327006579045,159,6,1,7736075114421] ++ ([0,2,143,41885697918,31,-8792407894854,175,6,1,7736075114421,0,2,143,41885697918,47,-8792407894854,191,7,1,7729094164768,0,3,175,48866647571,159,48866647571,63,-10257809210663,223,7,1,1486344164768,0,2,159,43748116647571,95,-10257809210663,255,8,1,1479363215115,0,3,223,55847597224,191,49997847597224] ++ [127,-11723210526472,431,7,1,6256711899306,0,1,175,10355542505805,447,8,1,6249730949653,0,2,431,55847597224,191,11834905720920,511,9,1,0,0,2,447,56247578546877,255,13314268936035])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,431,447,511],28,511,-32260779703294,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3299019679608,0,24210230663502,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,3292038729955,0,24203249713849,[(0, 6980949653)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] [⟨2,3292038729955,0,24203249713849,[(0, 6980949653)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend [⟨3,3285057780302,0,24189287814543,[(2, 13961899306),(1, 13961899306)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3285057780302,0,24189287814543,[(1, 13961899306)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3278076830649,0,24168344965584,[(5, 20942848959),(3, 20942848959)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3278076830649,0,27174903832853,[(3, 20942848959)],[11,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6277654748265,0,39173215503317,[(11, -11998311670464),(7, -11998311670464)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3278076830649,0,24168344965584,[(5, 20942848959)],[21,23,31,53,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3271095880996,0,24140421166972,[(21, 27923798612),(7, 27923798612)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6270673798612,0,39138310755052,[(23, -14997889588080),(15, 34904748265)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3278076830649,0,27404536098315,[(5, 20942848959)],[37,39,47,53,55,63,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,3271095880996,0,27376612299703,[(37, 27923798612),(7, 27923798612)],[39,47,55,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6270673798612,0,45381060755052,[(39, -14997889588080),(15, 34904748265)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,3271095880996,0,27376612299703,[(37, 27923798612),(21, 27923798612)],[53,55,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,3264114931343,0,27341707551438,[(53, 34904748265),(39, 34904748265),(23, 34904748265)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,6263692848959,0,45339175057134,[(55, -17997467505696),(47, 41885697918),(31, 41885697918)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,20942848959,0,1639925057134,[(31, 37498385697918)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,13961899306,0,1591058409563,[(95, 48866647571),(63, 43748116647571)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,7743056064074,0,57160118878748,[(15, -7327006579045)],[143,159,175,191,223,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,7736075114421,0,57118233180830,[(143, 41885697918),(31, -8792407894854)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,7736075114421,0,63360983180830,[(143, 41885697918),(47, -8792407894854)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,7729094164768,0,63312116533259,[(175, 48866647571),(159, 48866647571),(63, -10257809210663)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1486344164768,0,13370116533259,[(159, 43748116647571),(95, -10257809210663)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1479363215115,0,13314268936035,[(223, 55847597224),(191, 49997847597224),(127, -11723210526472)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨25,6256711899306,0,56303426144101,[(175, 10355542505805)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,6249730949653,0,56247578546877,[(431, 55847597224),(191, 11834905720920)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 56247578546877),(255, 13314268936035)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(27, 186, 1248974424825216),(26, 70, -3036382227633894),(25, 14, -601332652574502),(24, 116, -1196429042402340),(23, 23, -298338370021734),(22, 56, -3098586161792048),(21, 14, -746310247655772),(20, 14, -746310247655772),(19, 5, -257721061274425),(18, 37, -166909681289790),(17, 9, -72181472535989),(16, 28, -1320115274713928),(15, 10, -321560654584990),(14, 2, -64381940413528),(13, 9, -409666943817251),(12, 4, -128763880827056),(11, 1, -32218894005376),(10, 9, -409666943817251),(9, 4, -128763880827056),(8, 1, -32218894005376),(7, 5, -221086028379200),(6, 2, -64437788010752),(5, 3, -96656682016128),(4, 1, -32239836854335),(3, 2, -64479673708670),(2, 1, -32253798753641),(1, 1, -32253798753641),(0, 1, -32260779703294)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,4,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩]
def batchB014 : List Choice := [⟨95,5,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R08395

namespace NOTTKernel.R08395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08395

namespace NOTTKernel.R08395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08395

namespace NOTTKernel.R08395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08395

namespace NOTTKernel.R08395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08395

namespace NOTTKernel.R08395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08395

namespace NOTTKernel.R08395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R08395

namespace NOTTKernel.R08395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,15,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08395
