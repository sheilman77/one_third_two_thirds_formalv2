import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,63,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057921736968,[],[[50000000000000000,7,5,6],[1250100000000000000000,5,6,8],[18749500000000000000,32,8,200,1849,9245,3],[64357485520000000,1,0],[64357485520000000,1,1],[64357485520000000,1,2],[64357485520000000,1,3],[64357485520000000,1,4],[64357485520000000,1,5],[64357485520000000,1,6],[64357485520000000,1,7],[64357485520000000,1,8]]⟩
def wire : List Int := (([9,7,-32328957757175,18,0,0,0,3807821736968,0,0,1,1,0,3801385988416,0,1,0,6435748552,2,1,0,3801385988416,0,1,0,6435748552,3,2,1,3794950239864,0,2,2,12871497104,1,12871497104,5,2,1,3794950239864,0,1,1,12871497104,7,3,1,3788514491312] ++ [0,2,5,19307245656,3,19307245656,15,4,1,6274928742760,0,1,7,-9945657005792,31,5,1,6268492994208,0,1,15,32178742760,63,6,1,19307245656,0,1,31,37495114491312,79,5,1,8768292994208,0,1,15,-12466821257240,95,6,1,8761857245656,0,2,79,38614491312,31,-14960185508688]) ++ ([127,7,1,2512671497104,0,2,95,43744300239864,63,-17453549760136,191,7,1,12871497104,0,1,63,45050239864,255,8,1,2506235748552,0,2,191,-19946914011584,127,51485988416,335,6,1,6262057245656,0,1,79,15037414491312,351,7,1,6255621497104,0,2,335,45050239864,95,17543650239864,383,8] ++ [1,6435748552,0,2,351,49993485988416,127,20049885988416,511,9,1,0,0,2,383,57921736968,255,22556121736968]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,191,255,335,351,383,511],18,511,-32328957757175,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3807821736968,0,30274508684840,[],[0,1,2,3,5,7,15,31,63,79,95,127,191,255,335,351,383,511]⟩] [⟨1,3801385988416,0,30268072936288,[(0, 6435748552)],[1,3,5,7,15,31,63,79,95,127,191,255,335,351,383,511]⟩]) (HAppend.hAppend [⟨2,3801385988416,0,30268072936288,[(0, 6435748552)],[2,3,7,15,31,63,79,95,127,191,255,335,351,383,511]⟩] [⟨3,3794950239864,0,30255201439184,[(2, 12871497104),(1, 12871497104)],[3,7,15,31,63,79,95,127,191,255,335,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3794950239864,0,30255201439184,[(1, 12871497104)],[5,7,15,31,63,79,95,127,191,255,335,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3788514491312,0,30235894193528,[(5, 19307245656),(3, 19307245656)],[7,15,31,63,79,95,127,191,255,335,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6274928742760,0,40181551199320,[(7, -9945657005792)],[15,31,63,79,95,127,191,255,335,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6268492994208,0,40149372456560,[(15, 32178742760)],[31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,19307245656,0,2654257965248,[(31, 37495114491312)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,8768292994208,0,63890722456560,[(15, -12466821257240)],[79,95,127,255,335,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,8761857245656,0,63852107965248,[(79, 38614491312),(31, -14960185508688)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,2512671497104,0,20107807725384,[(95, 43744300239864),(63, -17453549760136)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,12871497104,0,2609207725384,[(63, 45050239864)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,2506235748552,0,22556121736968,[(191, -19946914011584),(127, 51485988416)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨14,6262057245656,0,50096457965248,[(79, 15037414491312)],[335,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6255621497104,0,50051407725384,[(335, 45050239864),(95, 17543650239864)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6435748552,0,57921736968,[(351, 49993485988416),(127, 20049885988416)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 57921736968),(255, 22556121736968)],[511]⟩])))))).toArray,[3,5,7,15,31,63,79,95,127,191,255,335,351,383]⟩
def initial : Sparse.Cells := [(17, 30, 200643027829950),(16, 18, 141800925432546),(15, 9, -349083811179471),(14, 3, -118996221112749),(13, 12, -212873949711636),(12, 3, -13990970393157),(11, 9, -139505611179471),(10, 6, -335484642225498),(9, 3, -164108464586685),(8, 3, -14126121112749),(7, 3, -126611464586685),(6, 3, -126708000814965),(5, 3, -96871029797589),(4, 1, -32309650511519),(3, 2, -64619301023038),(2, 1, -32322522008623),(1, 1, -32322522008623),(0, 1, -32328957757175)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10703

namespace NOTTKernel.R10703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10703

namespace NOTTKernel.R10703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10703

namespace NOTTKernel.R10703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10703

namespace NOTTKernel.R10703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10703

namespace NOTTKernel.R10703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10703

namespace NOTTKernel.R10703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,63,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10703
