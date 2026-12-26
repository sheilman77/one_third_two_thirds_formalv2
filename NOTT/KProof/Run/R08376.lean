import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,11,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046998341424,[],[[50000000000000000,7,6,7],[26181655151720000000,1,8],[2387056522764000000000,5,7,8],[52220379360000000,1,0],[52220379360000000,1,1],[52220379360000000,1,2],[52220379360000000,1,3],[52220379360000000,1,4],[52220379360000000,1,5],[52220379360000000,1,6],[52220379360000000,1,7]]⟩
def wire : List Int := (([9,7,-25703253885669,27,0,0,0,2659941818660,0,0,1,1,0,2654719780724,0,1,0,5222037936,2,1,0,2654719780724,0,1,0,5222037936,3,2,1,2649497742788,0,2,2,10444075872,1,10444075872,5,2,1,2649497742788,0,1,1,10444075872,7,3,1,2644275704852] ++ ([0,2,5,15666113808,3,15666113808,11,3,1,6274082227616,0,1,3,-10873753454484,15,4,1,6268860189680,0,2,11,20888151744,7,-14498337939312,21,3,1,2644275704852,0,1,5,15666113808,23,4,1,2639053666916,0,2,21,20888151744,7,20888151744,31,5,1,6263638151744,0,2] ++ [23,-18122922424140,15,26110189680,37,3,1,2644275704852,0,1,5,15666113808,39,4,1,2639053666916,0,2,37,20888151744,7,20888151744,47,5,1,6263638151744,0,2,39,-18122922424140,15,26110189680,53,4,1,2639053666916,0,2,37,20888151744,21,20888151744,55,5,1,2633831628980,0,3])) ++ ([53,26110189680,39,26110189680,23,26110189680,63,6,1,6258416113808,0,3,55,-21747506908968,47,31332227616,31,31332227616,95,6,1,15666113808,0,1,31,37487832227616,127,7,1,10444075872,0,2,95,36554265552,63,43735804265552,139,4,1,6494747144152,0,1,11,-882659666144,143,5,1,6489525106216] ++ ([0,2,139,26110189680,15,-1103324582680,159,6,1,6484303068280,0,2,143,31332227616,31,-1323989499216,175,6,1,6484303068280,0,2,143,31332227616,47,-1323989499216,191,7,1,6479081030344,0,3,175,36554265552,159,36554265552,63,-1544654415752,223,7,1,236331030344,0,2,159,43735804265552,95,-1544654415752] ++ [255,8,1,231108992408,0,3,223,41776303488,191,49983776303488,127,-1765319332288,511,9,1,0,0,1,255,2079980931672])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,511],27,511,-25703253885669,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2659941818660,0,19768346047772,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨1,2654719780724,0,19763124009836,[(0, 5222037936)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,511]⟩] [⟨2,2654719780724,0,19763124009836,[(0, 5222037936)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,2649497742788,0,19752679933964,[(2, 10444075872),(1, 10444075872)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2649497742788,0,19752679933964,[(1, 10444075872)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2644275704852,0,19737013820156,[(5, 15666113808),(3, 15666113808)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,6274082227616,0,37886046433976,[(3, -10873753454484)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6268860189680,0,37865158282232,[(11, 20888151744),(7, -14498337939312)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2644275704852,0,19737013820156,[(5, 15666113808)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2639053666916,0,19716125668412,[(21, 20888151744),(7, 20888151744)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6263638151744,0,37839048092552,[(23, -18122922424140),(15, 26110189680)],[31,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,2644275704852,0,22349957297392,[(5, 15666113808)],[37,39,47,53,55,63,127,175,191,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2639053666916,0,22329069145648,[(37, 20888151744),(7, 20888151744)],[39,47,55,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,6263638151744,0,44081798092552,[(39, -18122922424140),(15, 26110189680)],[47,63,127,175,191,255,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2639053666916,0,22329069145648,[(37, 20888151744),(21, 20888151744)],[53,55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2633831628980,0,22302958955968,[(53, 26110189680),(39, 26110189680),(23, 26110189680)],[55,63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6258416113808,0,44050465864936,[(55, -21747506908968),(47, 31332227616),(31, 31332227616)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,15666113808,0,351215864936,[(31, 37487832227616)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,10444075872,0,314661599384,[(95, 36554265552),(63, 43735804265552)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨19,6494747144152,0,45915003918008,[(11, -882659666144)],[139,143,159,175,191,223,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6489525106216,0,45888893728328,[(139, 26110189680),(15, -1103324582680)],[143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6484303068280,0,45857561500712,[(143, 31332227616),(31, -1323989499216)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6484303068280,0,52100311500712,[(143, 31332227616),(47, -1323989499216)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6479081030344,0,52063757235160,[(175, 36554265552),(159, 36554265552),(63, -1544654415752)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,236331030344,0,2121757235160,[(159, 43735804265552),(95, -1544654415752)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,231108992408,0,2079980931672,[(223, 41776303488),(191, 49983776303488),(127, -1765319332288)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨26,0,0,0,[(255, 2079980931672)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(26, 122, 611759452222150),(25, 122, 358001778558166),(24, 25, 506883966275),(23, 60, -2560750078480940),(22, 16, -654197626874640),(21, 16, -654197626874640),(20, 7, -273944089260315),(19, 2, -74888001784978),(18, 37, -16509197428993),(17, 9, -31166467666149),(16, 28, -1210274237588268),(15, 10, -256249233166290),(14, 2, -51302067012618),(13, 9, -368556957714693),(12, 4, -102604134025236),(11, 1, -25671921658053),(10, 9, -368556957714693),(9, 4, -102604134025236),(8, 1, -25671921658053),(7, 5, -193591684941297),(6, 2, -73122682452690),(5, 3, -77015764974159),(4, 1, -25687587771861),(3, 2, -51375175543722),(2, 1, -25698031847733),(1, 1, -25698031847733),(0, 1, -25703253885669)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,13,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,22,[1,2,3,4,5,6]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08376

namespace NOTTKernel.R08376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08376

namespace NOTTKernel.R08376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08376

namespace NOTTKernel.R08376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08376

namespace NOTTKernel.R08376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08376

namespace NOTTKernel.R08376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08376

namespace NOTTKernel.R08376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,11,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08376
