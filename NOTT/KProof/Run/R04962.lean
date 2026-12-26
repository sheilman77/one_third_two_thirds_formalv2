import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,13,255],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051798442941,[],[[50000000000000000,7,6,7],[26294609265520000000,1,8],[2376294455997000000000,5,7,8],[57553825490000000,1,0],[57553825490000000,1,1],[57553825490000000,1,2],[57553825490000000,1,3],[57553825490000000,1,4],[57553825490000000,1,5],[57553825490000000,1,6],[57553825490000000,1,7]]⟩
def wire : List Int := (([9,2,-25845277543028,28,0,0,0,2675503986944,0,0,1,1,0,2669748604395,0,1,0,5755382549,2,1,1,2669748604395,0,1,0,5755382549,3,2,1,2663993221846,0,2,2,11510765098,1,11510765098,5,2,1,2663993221846,0,1,1,11510765098,7,3,1,2658237839297] ++ ([0,2,5,17266147647,3,17266147647,9,2,1,2663993221846,0,1,1,11510765098,11,3,1,2658237839297,0,2,9,17266147647,3,17266147647,13,3,1,6277282295294,0,2,9,-10839867220344,5,-10839867220344,15,4,1,6271526912745,0,3,13,23021530196,11,-14453156293792,7,-14453156293792,23,4] ++ [1,2652482456748,0,1,7,23021530196,31,5,1,6265771530196,0,2,23,-18066445367240,15,28776912745,35,3,1,2658237839297,0,1,3,17266147647,39,4,1,2652482456748,0,2,35,23021530196,7,23021530196,43,4,1,2652482456748,0,2,35,23021530196,11,23021530196,47,5,1,6265771530196])) ++ ([0,3,43,-18066445367240,39,-18066445367240,15,28776912745,55,5,1,2646727074199,0,2,39,28776912745,23,28776912745,63,6,1,6260016147647,0,3,55,-21679734440688,47,34532295294,31,34532295294,95,6,1,17266147647,0,1,31,37491032295294,127,7,1,11510765098,0,2,95,40287677843,63,43739537677843] ++ ([141,4,1,6518938000751,0,1,13,-966622821828,143,5,1,6513182618202,0,2,141,28776912745,15,-1208278527285,159,6,1,6507427235653,0,2,143,34532295294,31,-1449934232742,175,6,1,6507427235653,0,2,143,34532295294,47,-1449934232742,191,7,1,6501671853104,0,3,175,40287677843,159,40287677843] ++ [63,-1691589938199,223,7,1,258921853104,0,2,159,43739537677843,95,-1691589938199,255,8,1,253166470555,0,3,223,46043060392,191,49988043060392,127,-1933245643656,511,9,1,0,0,1,255,2278498234995])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,511],28,511,-25845277543028,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2675503986944,0,19867681022726,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨1,2669748604395,0,19861925640177,[(0, 5755382549)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,511]⟩] [⟨2,2669748604395,0,19861925640177,[(0, 5755382549)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,2663993221846,0,19850414875079,[(2, 11510765098),(1, 11510765098)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2663993221846,0,19850414875079,[(1, 11510765098)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2658237839297,0,19833148727432,[(5, 17266147647),(3, 17266147647)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2663993221846,0,23469459331076,[(1, 11510765098)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2658237839297,0,23452193183429,[(9, 17266147647),(3, 17266147647)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6277282295294,0,37928371007417,[(9, -10839867220344),(5, -10839867220344)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6271526912745,0,37905349477221,[(13, 23021530196),(11, -14453156293792),(7, -14453156293792)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2652482456748,0,19810127197236,[(7, 23021530196)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6265771530196,0,37876572564476,[(23, -18066445367240),(15, 28776912745)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2658237839297,0,22456854271435,[(3, 17266147647)],[35,39,43,47,55,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2652482456748,0,22433832741239,[(35, 23021530196),(7, 23021530196)],[39,47,55,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2652482456748,0,26052877197236,[(35, 23021530196),(11, 23021530196)],[43,47,63,127,175,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,6265771530196,0,44119322564476,[(43, -18066445367240),(39, -18066445367240),(15, 28776912745)],[47,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,2646727074199,0,22405055828494,[(39, 28776912745),(23, 28776912745)],[55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6260016147647,0,44084790269182,[(55, -21679734440688),(47, 34532295294),(31, 34532295294)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,17266147647,0,385540269182,[(31, 37491032295294)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,11510765098,0,345252591339,[(95, 40287677843),(63, 43739537677843)],[127,255,511]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨20,6518938000751,0,46127388181269,[(13, -966622821828)],[141,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6513182618202,0,46098611268524,[(141, 28776912745),(15, -1208278527285)],[143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6507427235653,0,46064078973230,[(143, 34532295294),(31, -1449934232742)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6507427235653,0,52306828973230,[(143, 34532295294),(47, -1449934232742)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6501671853104,0,52266541295387,[(175, 40287677843),(159, 40287677843),(63, -1691589938199)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,258921853104,0,2324541295387,[(159, 43739537677843),(95, -1691589938199)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,253166470555,0,2278498234995,[(223, 46043060392),(191, 49988043060392),(127, -1933245643656)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨27,0,0,0,[(255, 2278498234995)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(27, 166, 918780718238864),(26, 166, 540550011229694),(25, 32, 4558572122240),(24, 86, -3678761821796480),(23, 28, -1178688892890560),(22, 21, -861560169667920),(21, 10, -399750800688110),(20, 2, -75269002875106),(19, 48, 7103970673166),(18, 11, -33804060124354),(17, 37, -1577898027738944),(16, 8, -206071574438344),(15, 18, -753184598966034),(14, 5, -128938618587690),(13, 5, -128938618587690),(12, 2, -51621490495468),(11, 11, -446205415372588),(10, 3, -77363171152614),(9, 8, -314873123420214),(8, 2, -73335757231450),(7, 3, -77432235743202),(6, 1, -25828011395381),(5, 3, -77432235743202),(4, 1, -25828011395381),(3, 2, -51656022790762),(2, 1, -25839522160479),(1, 1, -25839522160479),(0, 1, -25845277543028)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,11,[1]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04962

namespace NOTTKernel.R04962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04962

namespace NOTTKernel.R04962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04962

namespace NOTTKernel.R04962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04962

namespace NOTTKernel.R04962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04962

namespace NOTTKernel.R04962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04962

namespace NOTTKernel.R04962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,13,255],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04962
