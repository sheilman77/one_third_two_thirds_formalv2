import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044473588495,[],[[17615128804500000,4,3,4],[49119243559770000,7,4,5],[29730453470030000000,1,7],[1944438207536000000000,5,5,7],[55591985620000000,1,0],[55591985620000000,1,1],[55591985620000000,1,2],[55591985620000000,1,3],[55591985620000000,1,4],[55591985620000000,1,5],[55591985620000000,1,6]]⟩
def wire : List Int := (([8,2,-26331372752925,26,0,0,0,3011959736934,0,0,1,1,0,3019224352142,0,1,0,-7264615208,2,1,1,6171697544587,0,1,0,-3159737807653,3,2,1,6178962159795,0,2,2,-14529230416,1,-6319475615306,5,2,1,3013665153580,0,1,1,11118397124,7,3,1,6186226775003] ++ ([0,2,5,-9517684864269,3,-21793845624,9,2,1,2824690051766,0,1,1,389068600752,11,3,1,5984427859419,0,2,9,-9479213422959,3,583602901128,13,3,1,2819130853204,0,2,9,16677595686,5,583602901128,15,4,1,5991692474627,0,3,13,-12690246485692,11,-29058460832,7,778137201504,23,4] ++ [1,211211896062,0,1,7,23900059515764,31,5,1,16677595686,0,2,23,972671501880,15,29875074394705,34,2,1,7189186286930,0,1,2,-2034977484686,35,3,1,7196450902138,0,2,34,-21793845624,3,-3052466227029,39,4,1,7203715517346,0,2,35,-29058460832,7,-4069954969372,43,4,1,7001916601762])) ++ ([0,2,35,778137201504,11,-4069954969372,47,5,1,7009181216970,0,3,43,-36323076040,39,972671501880,15,-5087443711715,55,5,1,1228700638405,0,2,39,29875074394705,23,-5087443711715,63,6,1,1034166338029,0,3,55,1167205802256,47,35850089273646,31,-6104932454058,95,6,1,11118397124,0,1,31,33355191372] ++ ([127,7,1,1028607139467,0,2,95,-7122421196401,63,38914389934,167,5,1,6175108377879,0,1,39,5143035697335,175,6,1,5980574077503,0,2,167,1167205802256,47,6171642836802,183,6,1,200093498938,0,2,167,35850089273646,55,6171642836802,191,7,1,5559198562,0,3,183,1361740102632,175,41825104152587] ++ [63,7200249976269,255,8,1,0,0,2,191,44473588496,127,8228857115736])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,167,175,183,191,255],26,255,-26331372752925,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3011959736934,0,16498691045998,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,3019224352142,0,16505955661206,[(0, -7264615208)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,6171697544587,0,25976199052311,[(0, -3159737807653)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,6178962159795,0,25990728282727,[(2, -14529230416),(1, -6319475615306)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3013665153580,0,16494837264082,[(1, 11118397124)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6186226775003,0,26012522128351,[(5, -9517684864269),(3, -21793845624)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2824690051766,0,18341296615406,[(1, 389068600752)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5984427859419,0,30985807044580,[(9, -9479213422959),(3, 583602901128)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2819130853204,0,18324619019720,[(9, 16677595686),(5, 583602901128)],[13,15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5991692474627,0,31014865505412,[(13, -12690246485692),(11, -29058460832),(7, 778137201504)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,211211896062,0,2112462612587,[(7, 23900059515764)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,16677595686,0,1139791110707,[(23, 972671501880),(15, 29875074394705)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,7189186286930,0,37402078616179,[(2, -2034977484686)],[34,35,39,43,47,55,63,127,167,175,183,191,255]⟩] [⟨13,7196450902138,0,37423872461803,[(34, -21793845624),(3, -3052466227029)],[35,39,43,47,55,63,127,167,175,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,7203715517346,0,37452930922635,[(35, -29058460832),(7, -4069954969372)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,7001916601762,0,43058489762371,[(35, 778137201504),(11, -4069954969372)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,7009181216970,0,43094812838411,[(43, -36323076040),(39, 972671501880),(15, -5087443711715)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1228700638405,0,7577856527930,[(39, 29875074394705),(23, -5087443711715)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,1034166338029,0,7244723564765,[(55, 1167205802256),(47, 35850089273646),(31, -6104932454058)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,11118397124,0,1106435919335,[(31, 33355191372)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,1028607139467,0,8228857115736,[(95, -7122421196401),(63, 38914389934)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend [⟨21,6175108377879,0,37256302964774,[(39, 5143035697335)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5980574077503,0,41869577741083,[(167, 1167205802256),(47, 6171642836802)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,200093498938,0,1406213691128,[(167, 35850089273646),(55, 6171642836802)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,5559198562,0,44473588496,[(183, 1361740102632),(175, 41825104152587),(63, 7200249976269)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 44473588496),(127, 8228857115736)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(25, 132, 565195049738550),(24, 81, 458618433137907),(23, 15, 18806981414622),(22, 26, -769524743866914),(21, 6, -179307937526940),(20, 51, -316697456970069),(19, 11, -53354786439715),(18, 40, -186552612967303),(17, 9, -72530402231532),(16, 20, -720652897889550),(15, 6, -206117349585500),(14, 6, -210166151710950),(13, 3, -99816567119379),(12, 1, -31526088045264),(11, 11, -53721693544807),(10, 3, -26352365753667),(9, 8, -269287937454420),(8, 2, -51676807241576),(7, 3, -96425329162517),(6, 1, -25949568767381),(5, 3, -98052544300959),(4, 1, -26327518971009),(3, 2, -62163752774433),(2, 1, -29491110560578),(1, 1, -26338637368133),(0, 1, -26331372752925)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,14,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩,⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩]
def batchB008 : List Choice := [⟨23,22,[1]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04191

namespace NOTTKernel.R04191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04191

namespace NOTTKernel.R04191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04191

namespace NOTTKernel.R04191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04191

namespace NOTTKernel.R04191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04191

namespace NOTTKernel.R04191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04191

namespace NOTTKernel.R04191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04191

namespace NOTTKernel.R04191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04191
