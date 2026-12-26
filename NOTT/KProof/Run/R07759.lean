import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065614660623,[],[[20909690343200000,3,6,7,6],[47629253933090000,7,7,8],[50279777032590000000,25,8,100,943],[72905178470000000,1,0],[72905178470000000,1,1],[72905178470000000,1,2],[72905178470000000,1,3],[72905178470000000,1,4],[72905178470000000,1,5],[72905178470000000,1,6],[72905178470000000,1,7],[72905178470000000,1,8]]⟩
def wire : List Int := (([9,1,-43175681127746,31,0,0,0,5093592363880,0,0,1,1,1,5086301846033,0,1,0,7290517847,2,1,1,6270126952540,0,1,0,-1176534588660,3,2,1,6262836434693,0,2,2,14581035694,1,-2353069177320,5,2,1,5079011328186,0,1,1,14581035694,7,3,1,6255545916846] ++ ([0,2,5,-3529603765980,3,21871553541,15,4,1,6267701411019,0,1,7,-48621976692,23,4,1,6248255398999,0,1,7,29162071388,31,5,1,6260410893172,0,2,23,-60777470865,15,36452589235,47,5,1,6260410893172,0,1,15,36452589235,63,6,1,6253120375325,0,2,47,43743107082] ++ [31,43743107082,79,5,1,6031867977721,0,1,15,1179167166490,95,6,1,6024577459874,0,2,79,43743107082,31,1415000599788,111,6,1,6024577459874,0,2,79,43743107082,47,1415000599788,127,7,1,6017286942027,0,3,111,51033624929,95,51033624929,63,1650834033086,191,7,1,508176261095,0,1])) ++ (([63,40214608799610,255,8,1,272342827797,0,2,191,1886667466384,127,45959552913840,258,2,1,5997784124743,0,1,2,544685655594,259,3,1,5990493606896,0,2,258,21871553541,3,817028483391,263,4,1,5983203089049,0,2,259,29162071388,7,1089371311188,271,5,1,5995358583222,0,2,263,-60777470865] ++ [15,1361714138985,279,5,1,5975912571202,0,2,263,36452589235,23,1361714138985,287,6,1,5988068065375,0,3,279,-72932965038,271,43743107082,31,1634056966782,303,6,1,5988068065375,0,2,271,43743107082,47,1634056966782,319,7,1,5980777547528,0,3,303,51033624929,287,51033624929,63,1906399794579,335,6]) ++ ([1,5759525149924,0,2,271,1415000599788,79,1634056966782,351,7,1,5752234632077,0,3,335,51033624929,287,1650834033086,95,1906399794579,367,7,1,5752234632077,0,3,335,51033624929,303,1650834033086,111,1906399794579,383,8,1,5744944114230,0,4,367,58324142776,351,58324142776,319,1886667466384,127,2178742622376,447,8] ++ [1,235833433298,0,2,319,45959552913840,191,2178742622376,511,9,1,0,0,3,447,2122500899682,383,51704497028070,255,2451085450173])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,258,259,263,271,279,287,303,319,335,351,367,383,447,511],31,511,-43175681127746,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5093592363880,0,41020247816834,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,258,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,5086301846033,0,41012957298987,[(0, 7290517847)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,6270126952540,0,44564432618508,[(0, -1176534588660)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,258,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6262836434693,0,44549851582814,[(2, 14581035694),(1, -2353069177320)],[3,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5079011328186,0,40998376263293,[(1, 14581035694)],[5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6255545916846,0,44527980029273,[(5, -3529603765980),(3, 21871553541)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6267701411019,0,44596048017985,[(7, -48621976692)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6248255398999,0,44498817957885,[(7, 29162071388)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6260410893172,0,44559595428750,[(23, -60777470865),(15, 36452589235)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6260410893172,0,44559595428750,[(15, 36452589235)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6253120375325,0,44515852321668,[(47, 43743107082),(31, 43743107082)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,6031867977721,0,48505415096024,[(15, 1179167166490)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6024577459874,0,48461671988942,[(79, 43743107082),(31, 1415000599788)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6024577459874,0,48461671988942,[(79, 43743107082),(47, 1415000599788)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,6017286942027,0,48410638364013,[(111, 51033624929),(95, 51033624929),(63, 1650834033086)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,508176261095,0,4301243522058,[(63, 40214608799610)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,272342827797,0,2451085450173,[(191, 1886667466384),(127, 45959552913840)],[255,511]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5997784124743,0,48147640687577,[(2, 544685655594)],[258,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨18,5990493606896,0,48125769134036,[(258, 21871553541),(3, 817028483391)],[259,263,271,279,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,5983203089049,0,48096607062648,[(259, 29162071388),(7, 1089371311188)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,5995358583222,0,48176830545533,[(263, -60777470865),(15, 1361714138985)],[271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5975912571202,0,48060154473413,[(263, 36452589235),(23, 1361714138985)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,5988068065375,0,48133087438451,[(279, -72932965038),(271, 43743107082),(31, 1634056966782)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5988068065375,0,48133087438451,[(271, 43743107082),(47, 1634056966782)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,5980777547528,0,48082053813522,[(303, 51033624929),(287, 51033624929),(63, 1906399794579)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5759525149924,0,51813854795775,[(271, 1415000599788),(79, 1634056966782)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5752234632077,0,51762821170846,[(335, 51033624929),(287, 1650834033086),(95, 1906399794579)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5752234632077,0,51762821170846,[(335, 51033624929),(303, 1650834033086),(111, 1906399794579)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5744944114230,0,51704497028070,[(367, 58324142776),(351, 58324142776),(319, 1886667466384),(127, 2178742622376)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,235833433298,0,2122500899682,[(319, 45959552913840),(191, 2178742622376)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 2122500899682),(383, 51704497028070),(255, 2451085450173)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,258,259,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(30, 231, 1636566361773597),(29, 54, 61929942262779),(28, 144, -6082453899793569),(27, 30, -1276270754245446),(26, 45, -1912699273345470),(25, 12, -513547966434273),(24, 45, -1978519632995358),(23, 12, -529317427600392),(22, 24, -1058926545381084),(21, 9, -397261281096231),(20, 9, -398078013601071),(19, 6, -265153860561726),(18, 3, -132010696008420),(17, 1, -43807530060812),(16, 33, 16141878823770),(15, 9, -47338989466047),(14, 24, -1056528408839799),(13, 6, -265266170874435),(12, 9, -397614779974536),(11, 3, -133107129131640),(10, 9, -409270468662537),(9, 3, -136535272863405),(8, 6, -273128883762870),(7, 3, -136411278486870),(6, 3, -136644630631110),(5, 3, -136498764701034),(4, 1, -43153809574205),(3, 2, -89859094467931),(2, 1, -44352215716406),(1, 1, -43168390609899),(0, 1, -43175681127746)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07759

namespace NOTTKernel.R07759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07759

namespace NOTTKernel.R07759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07759

namespace NOTTKernel.R07759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07759

namespace NOTTKernel.R07759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07759

namespace NOTTKernel.R07759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07759

namespace NOTTKernel.R07759
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07759
