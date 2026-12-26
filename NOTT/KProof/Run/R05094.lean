import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,31,479],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022705601960,[],[[32480585598600000,4,5,6],[34621069712000000,7,6,7],[322506471467100000,4,7,8],[21727551408700000000,1,9],[817537877469000000000,5,8,9],[22705601960000000,1,0],[22705601960000000,1,1],[22705601960000000,1,2],[22705601960000000,1,3],[22705601960000000,1,4],[22705601960000000,1,5],[22705601960000000,1,6],[22705601960000000,1,7],[22705601960000000,1,8]]⟩
def wire : List Int := ((([10,2,-22278519673542,36,0,0,0,2193190182631,0,0,1,1,0,2190919622435,0,1,0,2270560196,2,1,1,2190919622435,0,1,0,2270560196,3,2,1,2212294928555,0,2,2,-42750612240,1,-42750612240,5,2,1,2188649062239,0,1,1,4541120392,7,3,1,2210024368359] ++ [0,2,5,-64125918360,3,6811680588,9,2,1,2188649062239,0,1,1,4541120392,11,3,1,2210024368359,0,2,9,-64125918360,3,6811680588,13,3,1,2186378502043,0,2,9,6811680588,5,6811680588,15,4,1,2207753808163,0,3,13,-85501224480,11,9082240784,7,9082240784,23,4]) ++ ([1,3303045207083,0,1,7,-4372083354896,31,5,1,4376743101901,0,2,23,-5368489474090,15,-10844946468690,35,3,1,1861572646058,0,1,3,1052166847491,39,4,1,1859302085862,0,2,35,9082240784,7,1402889129988,43,4,1,1859302085862,0,2,35,9082240784,11,1402889129988,47,5,1,1857031525666] ++ [0,3,43,11352800980,39,11352800980,15,1753611412485,55,5,1,2952322924586,0,2,39,-5465104193620,23,1753611412485,63,6,1,4026020819404,0,3,55,-6442187368908,47,-13013935762428,31,2104333694982,95,6,1,353018872484,0,1,31,24142345376502,127,7,1,2296589987,0,2,95,2455055977479,63,28166069605919])) ++ (([151,5,1,3303032192188,0,1,23,65074475,159,6,1,4376730087006,0,2,151,-6442187368908,31,78089370,183,6,1,2952309909691,0,2,151,2104333694982,55,78089370,191,7,1,4026007804509,0,3,183,-7515885263726,159,2455055977479,63,91104265,223,7,1,353005857589,0,2,159,28166069605919] ++ [95,91104265,255,8,1,2283575092,0,3,223,2805778259976,191,32189793835336,127,104119160,287,6,1,5729676790210,0,1,31,-8117602129854,319,7,1,5378954507713,0,2,287,2455055977479,63,-9470535818163,351,7,1,1705952560793,0,2,287,28166069605919,95,-9470535818163,383,8,1,1355230278296,0,3]) ++ ([351,2805778259976,319,32189793835336,127,-10823469506472,415,7,1,5729663775315,0,2,287,91104265,159,-9470535818163,447,8,1,5378941492818,0,3,415,2805778259976,319,104119160,191,-10823469506472,479,8,1,1705939545898,0,3,415,32189793835336,351,104119160,223,-10823469506472,511,9,1,1355217263401,0,4,479,3156500542473] ++ [447,36213518064753,383,117134055,255,-12176403194781,991,9,1,350722282497,0,1,479,12196955370609,1023,10,1,0,0,2,991,3507222824970,511,13552172634010])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023],36,1023,-22278519673542,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2193190182631,0,17056450580376,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] [⟨1,2190919622435,0,17054180020180,[(0, 2270560196)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend [⟨2,2190919622435,0,17101471752812,[(0, 2270560196)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] [⟨3,2212294928555,0,17144222365052,[(2, -42750612240),(1, -42750612240)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2188649062239,0,17049638899788,[(1, 4541120392)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2210024368359,0,17137410684464,[(5, -64125918360),(3, 6811680588)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2188649062239,0,17049638899788,[(1, 4541120392)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2210024368359,0,17137410684464,[(9, -64125918360),(3, 6811680588)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2186378502043,0,17042827219200,[(9, 6811680588),(5, 6811680588)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2207753808163,0,17128328443680,[(13, -85501224480),(11, 9082240784),(7, 9082240784)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3303045207083,0,22604785438280,[(7, -4372083354896)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4376743101901,0,27973274912370,[(23, -5368489474090),(15, -10844946468690)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1861572646058,0,16548442443644,[(3, 1052166847491)],[35,39,43,47,55,63,127,183,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,1859302085862,0,16539360202860,[(35, 9082240784),(7, 1402889129988)],[39,47,55,63,127,183,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1859302085862,0,16539360202860,[(35, 9082240784),(11, 1402889129988)],[43,47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,1857031525666,0,16528007401880,[(43, 11352800980),(39, 11352800980),(15, 1753611412485)],[47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2952322924586,0,23099755795400,[(39, -5465104193620),(23, 1753611412485)],[55,63,127,183,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,4026020819404,0,29541943164308,[(55, -6442187368908),(47, -13013935762428),(31, 2104333694982)],[63,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,353018872484,0,3830929535868,[(31, 24142345376502)],[95,127,223,255,351,383,479,511,991,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,2296589987,0,1375873558389,[(95, 2455055977479),(63, 28166069605919)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,3303032192188,0,25905429936216,[(23, 65074475)],[151,159,183,191,223,255,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4376730087006,0,32347617305124,[(151, -6442187368908),(31, 78089370)],[159,191,223,255,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,2952309909691,0,26049678010839,[(151, 2104333694982),(55, 78089370)],[183,191,255,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,4026007804509,0,33565563274565,[(183, -7515885263726),(159, 2455055977479),(63, 91104265)],[191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,353005857589,0,4181547699205,[(159, 28166069605919),(95, 91104265)],[223,255,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2283575092,0,1375769439229,[(223, 2805778259976),(191, 32189793835336),(127, 104119160)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨26,5729676790210,0,43870351920658,[(31, -8117602129854)],[287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,5378954507713,0,45742083603401,[(287, 2455055977479),(63, -9470535818163)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨28,1705952560793,0,15704282314739,[(287, 28166069605919),(95, -9470535818163)],[351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,1355230278296,0,13552289768065,[(351, 2805778259976),(319, 32189793835336),(127, -10823469506472)],[383,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,5729663775315,0,47893972030915,[(287, 91104265),(159, -9470535818163)],[415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,5378941492818,0,49765690698763,[(415, 2805778259976),(319, 104119160),(191, -10823469506472)],[447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,1705939545898,0,15704178195579,[(415, 32189793835336),(351, 104119160),(223, -10823469506472)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,1355217263401,0,13552172634010,[(479, 3156500542473),(447, 36213518064753),(383, 117134055),(255, -12176403194781)],[511,1023]⟩] (List.replicate 479 (default : Site))) (HAppend.hAppend [⟨34,350722282497,0,3507222824970,[(479, 12196955370609)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,0,0,0,[(991, 3507222824970),(511, 13552172634010)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,991]⟩
def initial : Sparse.Cells := [(35, 532, 1392026787220152),(34, 72, -135577381207876),(33, 460, -4958915286614412),(32, 72, -1013758167891724),(31, 135, -5622822796711966),(30, 25, -1044298534440780),(29, 118, -1467811942581632),(28, 22, -341093396360348),(27, 48, -1980721529493589),(26, 11, -450801845297790),(25, 135, -326814747751856),(24, 25, -162526635933716),(23, 62, -1996897077595413),(22, 11, -281170829725278),(21, 14, -460910189835623),(20, 3, -80076264842573),(19, 48, -233307706232639),(18, 11, -95942422727874),(17, 37, -1206515474676037),(16, 8, -207408190682611),(15, 18, -374958390093864),(14, 5, -105267043885968),(13, 5, -105267043885968),(12, 2, -42533665756190),(11, 11, -361508221869396),(10, 3, -80076460065998),(9, 8, -178566721631608),(8, 2, -44529792624732),(7, 3, -66960210001310),(6, 1, -22271707992954),(5, 3, -66960210001310),(4, 1, -22271707992954),(3, 2, -44637999451172),(2, 1, -22276249113346),(1, 1, -22276249113346),(0, 1, -22278519673542)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,28,[]⟩,⟨5,26,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩,⟨9,26,[]⟩,⟨11,24,[]⟩]
def batchB006 : List Choice := [⟨13,23,[]⟩,⟨15,22,[]⟩,⟨23,20,[]⟩,⟨31,20,[]⟩]
def batchB010 : List Choice := [⟨35,9,[]⟩,⟨39,7,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,20,[]⟩,⟨127,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB006 batchB010))⟩
end NOTTKernel.R05094

namespace NOTTKernel.R05094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05094

namespace NOTTKernel.R05094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05094

namespace NOTTKernel.R05094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05094

namespace NOTTKernel.R05094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05094

namespace NOTTKernel.R05094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05094

namespace NOTTKernel.R05094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05094

namespace NOTTKernel.R05094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05094

namespace NOTTKernel.R05094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB006 passB010))
end NOTTKernel.R05094

namespace NOTTKernel.R05094
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,31,479],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05094
