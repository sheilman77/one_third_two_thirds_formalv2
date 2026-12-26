import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,23,159],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032986890118,[],[[170422283401500000,3,3,4,3],[83064220045700000,4,5,6],[37325674827640000,7,6,7],[25510764664830000000,1,8],[1185156226295000000000,5,7,8],[36652100130000000,1,0],[36652100130000000,1,1],[36652100130000000,1,2],[36652100130000000,1,3],[36652100130000000,1,4],[36652100130000000,1,5],[36652100130000000,1,6],[36652100130000000,1,7]]⟩
def wire : List Int := (([9,5,-24281850836065,32,0,0,0,2580398146584,0,0,1,1,0,2735225660135,0,1,0,-154827513551,2,1,0,2576732936571,0,1,0,3665210013,3,2,0,2731560450122,0,2,2,-309655027102,1,7330420026,5,2,1,2731560450122,0,1,1,7330420026,7,3,1,2788365992303] ++ ([0,2,5,-170416626543,3,-170416626543,9,2,1,868844892544,0,1,1,3732761535182,11,3,1,865179682531,0,2,9,10995630039,3,5599142302773,13,3,1,865179682531,0,2,9,10995630039,5,5599142302773,15,4,1,921985224712,0,3,13,-227222168724,11,-227222168724,7,7465523070364,23,4] ++ [1,6662280242635,0,1,7,-15495657001328,31,5,1,4795899475044,0,2,23,9331903837955,15,-19369571251660,39,4,1,1893587829640,0,1,7,3579112650652,47,5,1,27207062049,0,2,39,9331903837955,15,4473890813315,55,5,1,5767502079972,0,2,39,-19369571251660,23,4473890813315,63,6,1,3901121312381])) ++ (([0,3,55,11198284605546,47,-23243485501992,31,5368668975978,87,5,1,2768489350281,0,1,23,19468954461770,95,6,1,902108582690,0,2,87,11198284605546,31,23362745354124,119,6,1,1873711187618,0,2,87,5368668975978,55,23362745354124,127,7,1,7330420027,0,3,119,13064665373137,95,6263447138641,63,27256536246478] ++ [151,5,1,8020870062796,0,1,23,-6792949100805,159,6,1,6154489295205,0,2,151,11198284605546,31,-8151538920966,183,6,1,7126091900133,0,2,151,5368668975978,55,-8151538920966,191,7,1,5259711132542,0,3,183,13064665373137,159,6263447138641,63,-9510128741127,215,6,1,4127079170442,0,2,151,23362745354124]) ++ ([87,-8151538920966,223,7,1,2260698402851,0,3,215,13064665373137,159,27256536246478,95,-9510128741127,247,7,1,3232301007779,0,3,215,6263447138641,183,27256536246478,119,-9510128741127,255,8,1,1365920240188,0,4,247,14931046140728,223,7158225301304,191,31150327138832,127,-10868718561288,415,7,1,4788569055017,0,1,159,9561441681316] ++ [447,8,1,3893790892354,0,2,415,7158225301304,191,10927361921504,479,8,1,894778162663,0,2,415,31150327138832,223,10927361921504,511,9,1,0,0,3,479,8053003463967,447,35044118031186,255,12293282161692])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,415,447,479,511],32,511,-24281850836065,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2580398146584,0,13273212641151,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2735225660135,0,13428040154702,[(0, -154827513551)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,415,447,479,511]⟩] [⟨2,2576732936571,0,14973770265152,[(0, 3665210013)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2731560450122,0,15283425292254,[(2, -309655027102),(1, 7330420026)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2731560450122,0,15283425292254,[(1, 7330420026)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2788365992303,0,17377028228569,[(5, -170416626543),(3, -170416626543)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,868844892544,0,9695278619520,[(1, 3732761535182)],[9,11,13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,865179682531,0,9684282989481,[(9, 10995630039),(3, 5599142302773)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,865179682531,0,9684282989481,[(9, 10995630039),(5, 5599142302773)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,921985224712,0,9911505158205,[(13, -227222168724),(11, -227222168724),(7, 7465523070364)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6662280242635,0,38355249806361,[(7, -15495657001328)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4795899475044,0,31050756093169,[(23, 9331903837955),(15, -19369571251660)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1893587829640,0,14769518182845,[(7, 3579112650652)],[39,47,55,63,119,127,183,191,247,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,27207062049,0,5437614344890,[(39, 9331903837955),(15, 4473890813315)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5767502079972,0,37851974327665,[(39, -19369571251660),(23, 4473890813315)],[55,63,119,127,183,191,247,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3901121312381,0,28681099846882,[(55, 11198284605546),(47, -23243485501992),(31, 5368668975978)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,2768489350281,0,18886295344591,[(23, 19468954461770)],[87,95,119,127,215,223,247,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,902108582690,0,7688010739045,[(87, 11198284605546),(31, 23362745354124)],[95,127,223,255,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1873711187618,0,14489228973541,[(87, 5368668975978),(55, 23362745354124)],[119,127,247,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,7330420027,0,1424563600404,[(119, 13064665373137),(95, 6263447138641),(63, 27256536246478)],[127,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,8020870062796,0,55407776112732,[(23, -6792949100805)],[151,159,183,191,215,223,247,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,6154489295205,0,46236901631949,[(151, 11198284605546),(31, -8151538920966)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,7126091900133,0,54480864548898,[(151, 5368668975978),(55, -8151538920966)],[183,191,247,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,5259711132542,0,43443609300524,[(183, 13064665373137),(159, 6263447138641),(63, -9510128741127)],[191,255,447,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4127079170442,0,32045030758608,[(151, 23362745354124),(87, -8151538920966)],[215,223,247,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2260698402851,0,18980365385471,[(215, 13064665373137),(159, 27256536246478),(95, -9510128741127)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,3232301007779,0,27224328302420,[(215, 6263447138641),(183, 27256536246478),(119, -9510128741127)],[247,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1365920240188,0,12293282161692,[(247, 14931046140728),(223, 7158225301304),(191, 31150327138832),(127, -10868718561288)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨28,4788569055017,0,39203330602799,[(159, 9561441681316)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,3893790892354,0,35044118031186,[(415, 7158225301304),(191, 10927361921504)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,894778162663,0,8053003463967,[(415, 31150327138832),(223, 10927361921504)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 8053003463967),(447, 35044118031186),(255, 12293282161692)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,415,447,479]⟩
def initial : Sparse.Cells := [(31, 273, 954612167482374),(30, 48, -248553000283890),(29, 65, -1767778096569637),(28, 14, -461173391366584),(27, 160, -1660393719832325),(26, 24, -496016269585681),(25, 34, -595014494192090),(24, 6, -157227879409525),(23, 51, -1964115317418013),(22, 9, -401979078447213),(21, 14, -595033574905008),(20, 3, -140823604698362),(19, 51, -241334443713093),(18, 9, -134107662108948),(17, 14, -169590737191293),(16, 3, -62037894010637),(15, 28, -906089307613443),(14, 6, -228352247150989),(13, 11, -150165890416918),(12, 3, -63220448440007),(11, 11, -398137895892658),(10, 3, -120444757395947),(9, 8, -150732279997296),(8, 2, -39523126811212),(7, 3, -58511825161593),(6, 1, -20703916814434),(5, 3, -73957786391963),(4, 1, -24429347929590),(3, 2, -49017188582744),(2, 1, -24278185626052),(1, 1, -24436678349616),(0, 1, -24281850836065)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,43,[]⟩,⟨7,22,[]⟩]
def batchB002 : List Choice := [⟨9,72,[]⟩]
def batchB003 : List Choice := [⟨11,30,[]⟩,⟨13,30,[]⟩,⟨15,17,[]⟩,⟨23,4,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨39,8,[]⟩,⟨47,6,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,6,[]⟩,⟨95,4,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R01734

namespace NOTTKernel.R01734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01734

namespace NOTTKernel.R01734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01734

namespace NOTTKernel.R01734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01734

namespace NOTTKernel.R01734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01734

namespace NOTTKernel.R01734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01734

namespace NOTTKernel.R01734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01734

namespace NOTTKernel.R01734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01734

namespace NOTTKernel.R01734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB008))
end NOTTKernel.R01734

namespace NOTTKernel.R01734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,23,159],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01734
