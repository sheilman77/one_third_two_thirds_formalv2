import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10089422073528,[],[[48741942466660000,7,4,5],[2627892658600000000,1,6],[27643413679860000000,1,7],[2121030637870000000000,5,5,7],[111777591910000000,1,0],[111777591910000000,1,1],[111777591910000000,1,2],[111777591910000000,1,3],[111777591910000000,1,4],[111777591910000000,1,5]]⟩
def wire : List Int := (([8,2,-26773259121761,30,0,0,0,3094197188991,0,0,1,1,0,3083019429800,0,1,0,11177759191,2,1,1,6415531047679,0,1,0,-3321333858688,3,2,1,6404353288488,0,2,2,22355518382,1,-6642667717376,5,2,1,3071841670609,0,1,1,22355518382,7,3,1,6393175529297] ++ ([0,2,5,-9964001576064,3,33533277573,9,2,1,3071841670609,0,1,1,22355518382,11,3,1,6393175529297,0,2,9,-9964001576064,3,33533277573,13,3,1,3060663911418,0,2,9,33533277573,5,33533277573,15,4,1,6381997770106,0,3,13,-13285335434752,11,44711036764,7,44711036764,23,4] ++ [1,296322543432,0,1,7,24387411943460,31,5,1,285144784241,0,2,23,55888795955,15,30484264929325,34,2,1,7036486259414,0,1,2,-1241910423470,35,3,1,7025308500223,0,2,34,33533277573,3,-1862865635205,39,4,1,7014130741032,0,2,35,44711036764,7,-2483820846940,43,4,1,7014130741032])) ++ (([0,2,35,44711036764,11,-2483820846940,47,5,1,7002952981841,0,3,43,55888795955,39,55888795955,15,-3104776058675,55,5,1,917277755167,0,2,39,30484264929325,23,-3104776058675,63,6,1,906099995976,0,3,55,67066555146,47,36581117915190,31,-3725731270410,77,4,1,2797874645558,0,1,13,1051157063440] ++ [79,5,1,6119208504246,0,2,77,-16606669293440,15,1313946329300,95,6,1,22355518381,0,2,79,36581117915190,31,1576735595160,111,6,1,6740163715981,0,2,79,-3725731270410,47,1576735595160,127,7,1,643310730116,0,3,111,42677970901055,95,-4346686482145,63,1839524861020,167,5,1,6370820010916,0,1]) ++ ([39,3216553650580,175,6,1,6359642251725,0,2,167,67066555146,47,3859864380696,183,6,1,273967025051,0,2,167,36581117915190,55,3859864380696,191,7,1,262789265860,0,3,183,78244314337,175,42677970901055,63,4503175110812,239,7,1,6096852985865,0,2,175,1839524861020,111,4503175110812,255,8,1,0] ++ [0,3,239,48774823886920,191,2102314126880,127,5146485840928])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,167,175,183,191,239,255],30,255,-26773259121761,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3094197188991,0,16889367394867,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,3083019429800,0,16878189635676,[(0, 11177759191)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,6415531047679,0,26875724489313,[(0, -3321333858688)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,6404353288488,0,26853368970931,[(2, 22355518382),(1, -6642667717376)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3071841670609,0,16855834117294,[(1, 22355518382)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6393175529297,0,26819835693358,[(5, -9964001576064),(3, 33533277573)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3071841670609,0,19608997726089,[(1, 22355518382)],[9,11,13,15,31,43,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6393175529297,0,32905510920032,[(9, -9964001576064),(3, 33533277573)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3060663911418,0,19575464448516,[(9, 33533277573),(5, 33533277573)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6381997770106,0,32860799883268,[(13, -13285335434752),(11, 44711036764),(7, 44711036764)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,296322543432,0,2432423749898,[(7, 24387411943460)],[23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,285144784241,0,2376534953943,[(23, 55888795955),(15, 30484264929325)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,7036486259414,0,36602932065575,[(2, -1241910423470)],[34,35,39,43,47,55,63,111,127,167,175,183,191,239,255]⟩] [⟨13,7025308500223,0,36569398788002,[(34, 33533277573),(3, -1862865635205)],[35,39,43,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7014130741032,0,36524687751238,[(35, 44711036764),(7, -2483820846940)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7014130741032,0,43242495948837,[(35, 44711036764),(11, -2483820846940)],[43,47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,7002952981841,0,43186607152882,[(43, 55888795955),(39, 55888795955),(15, -3104776058675)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,917277755167,0,6040422821913,[(39, 30484264929325),(23, -3104776058675)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,906099995976,0,6605489237692,[(55, 67066555146),(47, 36581117915190),(31, -3725731270410)],[63,127,191,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2797874645558,0,20774247980533,[(13, 1051157063440)],[77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,6119208504246,0,37380917273973,[(77, -16606669293440),(15, 1313946329300)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,22355518381,0,799799358783,[(79, 36581117915190),(31, 1576735595160)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6740163715981,0,47824456741983,[(79, -3725731270410),(47, 1576735595160)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,643310730116,0,5146485840928,[(111, 42677970901055),(95, -4346686482145),(63, 1839524861020)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6370820010916,0,38761676356407,[(39, 3216553650580)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,6359642251725,0,44780285027935,[(167, 67066555146),(47, 3859864380696)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,273967025051,0,2180558441217,[(167, 36581117915190),(55, 3859864380696)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,262789265860,0,2102314126880,[(183, 78244314337),(175, 42677970901055),(63, 4503175110812)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,6096852985865,0,48774823886920,[(175, 1839524861020),(111, 4503175110812)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 48774823886920),(191, 2102314126880),(127, 5146485840928)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(29, 228, 1986001950058464),(28, 56, -1717757194707698),(27, 81, 327310059625455),(26, 15, 8291329091238),(25, 26, -825020612995300),(24, 6, -186637342872936),(23, 91, 6441291671459),(22, 30, -1075659481423278),(21, 21, -33650363207220),(20, 10, -353953923555218),(19, 2, -51310071006350),(18, 40, -146888569045448),(17, 9, -59296814953230),(16, 20, -715982957067160),(15, 6, -205936664776416),(14, 6, -205936664776416),(13, 3, -98505687938769),(12, 1, -31336503403919),(11, 11, -62851710350662),(10, 3, -26951411576739),(9, 8, -279942084596388),(8, 2, -53412385133230),(7, 3, -100113647407119),(6, 1, -26739725844188),(5, 3, -100113647407119),(4, 1, -26739725844188),(3, 2, -63476986542013),(2, 1, -30094592980449),(1, 1, -26762081362570),(0, 1, -26773259121761)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,5,[]⟩,⟨5,17,[]⟩,⟨7,12,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,6,[]⟩,⟨15,0,[]⟩,⟨23,17,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def batchB026 : List Choice := [⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB026)⟩
end NOTTKernel.R03725

namespace NOTTKernel.R03725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03725

namespace NOTTKernel.R03725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03725

namespace NOTTKernel.R03725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03725

namespace NOTTKernel.R03725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03725

namespace NOTTKernel.R03725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB026 : batchB026.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03725

namespace NOTTKernel.R03725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB026)
end NOTTKernel.R03725

namespace NOTTKernel.R03725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03725
