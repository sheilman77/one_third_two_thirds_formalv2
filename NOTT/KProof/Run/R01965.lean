import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004678465680,[],[[214539036444800000,0,2,3],[386016061202100000,0,3,4],[372533478436100000,0,4,5],[1730770894400000,4,4,5],[2524748824660000000,1,6],[6683522400000000,1,0],[6683522400000000,1,1],[6683522400000000,1,2],[6683522400000000,1,3],[6683522400000000,1,4],[6683522400000000,1,5]]⟩
def wire : List Int := (([7,2,-5370644789120,25,0,0,0,256484995904,0,0,1,1,0,255816643664,0,1,0,668352240,2,1,1,257076644876,0,1,0,-591648972,3,2,1,256408292636,0,2,2,1336704480,1,-1183297944,5,2,1,256408292636,0,1,1,-1183297944,7,3,1,256999941608] ++ ([0,2,5,-1774946916,3,-1774946916,9,2,1,255148291424,0,1,1,2146727068928,11,3,1,255739940396,0,2,9,-1774946916,3,2147395421168,13,3,1,255739940396,0,2,9,-1774946916,5,2005056720,15,4,1,256331589368,0,3,13,-2366595888,11,-2366595888,7,2673408960,18,2] ++ [1,237840582481,0,1,2,3898632736811,19,3,1,237172230241,0,2,18,2005056720,3,3917868799206,23,4,1,237763879213,0,2,19,-2366595888,7,3937104861601,27,4,1,236503878001,0,2,19,2148063773408,11,76944249580,31,5,1,237095526973,0,3,27,-2958244860,23,3341761200,15,96180311975])) ++ ([37,3,1,271787648129,0,1,5,3679196717882,39,4,1,272379297101,0,2,37,-2366595888,7,3663817362389,45,4,1,271119295889,0,2,37,2673408960,13,3663817362389,47,5,1,271710944861,0,3,45,-2958244860,39,3341761200,15,3648438006896,55,5,1,253143234706,0,2,39,3956340923996] ++ ([23,-76896777465,63,6,1,252474882466,0,3,55,4010113440,47,115416374370,31,-92276132958,103,5,1,19904414635,0,1,39,1262374412330,111,6,1,19236062395,0,2,103,4010113440,47,1514849294796,119,6,1,668352240,0,2,103,3975576986391,55,1514849294796,127,7,1,0,0,3] ++ [119,4678465680,111,134652436765,63,1767324177262])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,103,111,119,127],25,127,-5370644789120,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,256484995904,0,1770351871407,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,103,111,119,127]⟩] [⟨1,255816643664,0,1769683519167,[(0, 668352240)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,257076644876,0,1773463522803,[(0, -591648972)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend [⟨3,256408292636,0,1772126818323,[(2, 1336704480),(1, -1183297944)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,256408292636,0,1770866817111,[(1, -1183297944)],[5,7,13,15,23,31,37,39,45,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,256999941608,0,1773901765239,[(5, -1774946916),(3, -1774946916)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,255148291424,0,1747259102108,[(1, 2146727068928)],[9,11,13,15,27,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,255739940396,0,1749034049024,[(9, -1774946916),(3, 2147395421168)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,255739940396,0,1768861760391,[(9, -1774946916),(5, 2005056720)],[13,15,31,45,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,256331589368,0,1771228356279,[(13, -2366595888),(11, -2366595888),(7, 2673408960)],[15,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,237840582481,0,1442269443843,[(2, 3898632736811)],[18,19,23,27,31,55,63,119,127]⟩] [⟨11,237172230241,0,1440264387123,[(18, 2005056720),(3, 3917868799206)],[19,23,27,31,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,237763879213,0,1442630983011,[(19, -2366595888),(7, 3937104861601)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,236503878001,0,1672089799444,[(19, 2148063773408),(11, 76944249580)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,237095526973,0,1675048044304,[(27, -2958244860),(23, 3341761200),(15, 96180311975)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,271787648129,0,1398670366647,[(5, 3679196717882)],[37,39,45,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,272379297101,0,1401036962535,[(37, -2366595888),(7, 3663817362389)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨17,271119295889,0,1646543486701,[(37, 2673408960),(13, 3663817362389)],[45,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,271710944861,0,1649501731561,[(45, -2958244860),(39, 3341761200),(15, 3648438006896)],[47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,253143234706,0,1519527760476,[(39, 3956340923996),(23, -76896777465)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,252474882466,0,1767324177262,[(55, 4010113440),(47, 115416374370),(31, -92276132958)],[63,127]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨21,19904414635,0,138662550205,[(39, 1262374412330)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,19236062395,0,134652436765,[(103, 4010113440),(47, 1514849294796)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,668352240,0,4678465680,[(103, 3975576986391),(55, 1514849294796)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 4678465680),(111, 134652436765),(63, 1767324177262)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(24, 78, 52416963307650),(23, 14, 29134188673242),(22, 19, 5996768144382),(21, 4, -1770923920351),(20, 45, -64867476304819),(19, 10, -145688299931),(18, 15, -14971087810967),(17, 3, -2955833876176),(16, 4, -6820421569671),(15, 1, -1691963016942),(14, 20, -49676524284711),(13, 6, -7372189386589),(12, 6, -8689249761454),(11, 3, -4375920514585),(10, 1, -1472603701281),(9, 8, -34386828730508),(8, 2, -8594178992972),(7, 3, -9671292940968),(6, 1, -3223249367952),(5, 3, -16117544044008),(4, 1, -5371159734824),(3, 2, -10741059468436),(2, 1, -5371236438092),(1, 1, -5369976436880),(0, 1, -5370644789120)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,48,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,39,[]⟩,⟨7,12,[]⟩,⟨9,21,[]⟩,⟨11,10,[]⟩]
def batchB006 : List Choice := [⟨13,10,[]⟩,⟨15,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,5,[]⟩,⟨39,3,[2]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,5,[1,2,3,4]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R01965

namespace NOTTKernel.R01965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01965

namespace NOTTKernel.R01965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01965

namespace NOTTKernel.R01965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01965

namespace NOTTKernel.R01965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01965

namespace NOTTKernel.R01965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01965

namespace NOTTKernel.R01965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01965

namespace NOTTKernel.R01965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R01965

namespace NOTTKernel.R01965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01965
