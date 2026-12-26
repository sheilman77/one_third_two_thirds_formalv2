import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028360924759,[],[[44664397919250000,7,5,6],[80938297800000000000,5,6,8],[53356020807550000,32,7,20000,171607,9245,3],[21927507470625000000,32,8,200,1849,9245,3],[31512138620000000,1,0],[31512138620000000,1,1],[31512138620000000,1,2],[31512138620000000,1,3],[31512138620000000,1,4],[31512138620000000,1,5],[31512138620000000,1,6],[31512138620000000,1,7],[31512138620000000,1,8]]⟩
def wire : List Int := (([9,7,-48392609050717,25,0,0,0,5480982835033,0,0,1,1,0,5477831621171,0,1,0,3151213862,2,1,0,5477831621171,0,1,0,3151213862,3,2,1,5474680407309,0,2,2,6302427724,1,6302427724,5,2,1,5474680407309,0,1,1,6302427724,7,3,1,5471529193447] ++ [0,2,5,9453641586,3,9453641586,15,4,1,6659449887668,0,1,7,-4751682776884,23,4,1,5468377979585,0,1,7,12604855448,31,5,1,6656298673806,0,2,23,-5939603471105,15,15756069310,47,5,1,1079725271599,0,1,15,27898623080345,63,6,1,1076574057737,0,2,47,18907283172]) ++ ([31,33478347696414,79,5,1,10960861870131,0,1,15,-21507059912315,95,6,1,10957710656269,0,2,79,18907283172,31,-25808471894778,111,6,1,5381137254062,0,2,79,33478347696414,47,-25808471894778,127,7,1,5377986040200,0,3,111,22058497034,95,39058072312483,63,-30109883877241,159,6,1,5586027043793,0,1] ++ ([31,6421629780078,191,7,1,6302427724,0,2,159,39058072312483,63,7491901410091,223,7,1,9887439026256,0,2,159,-30109883877241,95,7491901410091,255,8,1,4307714410187,0,3,223,44637796928552,191,-34411295859704,127,8562173040104,335,6,1,6653147459944,0,1,79,25846286461122,351,7,1,6649996246082,0,2] ++ [335,22058497034,95,30154000871309,367,7,1,1073422843875,0,2,335,39058072312483,111,30154000871309,383,8,1,1070271630013,0,3,367,25209710896,351,44637796928552,127,34461715281496,479,8,1,5579724616069,0,2,351,8562173040104,223,34461715281496,511,9,1,0,0,3,479,50217521544621,383,9632444670117,255,38769429691683])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511],25,511,-48392609050717,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5480982835033,0,35034790111875,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] [⟨1,5477831621171,0,35031638898013,[(0, 3151213862)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend [⟨2,5477831621171,0,35031638898013,[(0, 3151213862)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend [⟨3,5474680407309,0,35025336470289,[(2, 6302427724),(1, 6302427724)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5474680407309,0,35025336470289,[(1, 6302427724)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5471529193447,0,35015882828703,[(5, 9453641586),(3, 9453641586)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6659449887668,0,39767565605587,[(7, -4751682776884)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5468377979585,0,39388779467379,[(7, 12604855448)],[23,31,63,95,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6656298673806,0,45328382938484,[(23, -5939603471105),(15, 15756069310)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1079725271599,0,11868942525242,[(15, 27898623080345)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1076574057737,0,11850035242070,[(47, 18907283172),(31, 33478347696414)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,10960861870131,0,73290002948736,[(15, -21507059912315)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,10957710656269,0,83152232264096,[(79, 18907283172),(31, -25808471894778)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5381137254062,0,39811655252322,[(79, 33478347696414),(47, -25808471894778)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,5377986040200,0,44094159951613,[(111, 22058497034),(95, 39058072312483),(63, -30109883877241)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5586027043793,0,43416206144462,[(31, 6421629780078)],[159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,6302427724,0,4358133831979,[(159, 39058072312483),(63, 7491901410091)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,9887439026256,0,83407226620235,[(159, -30109883877241),(95, 7491901410091)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,4307714410187,0,38769429691683,[(223, 44637796928552),(191, -34411295859704),(127, 8562173040104)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨19,6653147459944,0,48715726693496,[(79, 25846286461122)],[335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,6649996246082,0,54270241598669,[(335, 22058497034),(95, 30154000871309)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1073422843875,0,9657654381013,[(335, 39058072312483),(111, 30154000871309)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1070271630013,0,9632444670117,[(367, 25209710896),(351, 44637796928552),(127, 34461715281496)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,5579724616069,0,50217521544621,[(351, 8562173040104),(223, 34461715281496)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 50217521544621),(383, 9632444670117),(255, 38769429691683)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479]⟩
def initial : Sparse.Cells := [(24, 126, 385680252936168),(23, 27, -1054012742346111),(22, 45, -431504180862633),(21, 9, -124828242179139),(20, 12, -575828720118330),(19, 3, -146358473986866),(18, 54, -2011685119066002),(17, 15, -1097855827931469),(16, 15, -178910124267993),(15, 6, -283701207894495),(14, 24, -1093808835861756),(13, 6, -276567990357576),(12, 9, -700922429464347),(11, 3, -223897333370232),(10, 9, -196984462939215),(9, 3, -75680284392252),(8, 6, -322230986574963),(7, 3, -145083290736291),(6, 3, -159376153633287),(5, 3, -145121105302635),(4, 1, -48383155409131),(3, 2, -96766310818262),(2, 1, -48389457836855),(1, 1, -48389457836855),(0, 1, -48392609050717)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,28,[]⟩,⟨5,28,[]⟩,⟨7,23,[]⟩]
def batchB003 : List Choice := [⟨15,18,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,17,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨335,2,[]⟩,⟨351,0,[]⟩,⟨367,1,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10292

namespace NOTTKernel.R10292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10292

namespace NOTTKernel.R10292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10292

namespace NOTTKernel.R10292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10292

namespace NOTTKernel.R10292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10292

namespace NOTTKernel.R10292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10292

namespace NOTTKernel.R10292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10292

namespace NOTTKernel.R10292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10292
