import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036511414595,[],[[31923283878730000,7,4,5],[65363610334200000,4,6,7],[30770177543920000,7,7,8],[15385088771960000000,32,8,200,1849,9245,3],[40568238440000000,1,0],[40568238440000000,1,1],[40568238440000000,1,2],[40568238440000000,1,3],[40568238440000000,1,4],[40568238440000000,1,5],[40568238440000000,1,6],[40568238440000000,1,7],[40568238440000000,1,8]]⟩
def wire : List Int := (([9,7,-25695467200096,24,0,0,0,3113529168984,0,0,1,1,0,3109472345140,0,1,0,4056823844,2,1,0,3109472345140,0,1,0,4056823844,3,2,1,3105415521296,0,2,2,8113647688,1,8113647688,5,2,1,3105415521296,0,1,1,8113647688,7,3,1,3101358697452] ++ [0,2,5,12170471532,3,12170471532,15,4,1,4655547857269,0,1,7,-6216756639268,31,5,1,713294133071,0,1,15,19711268620990,47,5,1,7891404129622,0,1,15,-16179281361765,63,6,1,3949150405424,0,2,47,23653522345188,31,-19415137634118,95,6,1,8016497562,0,1,31,4231665813054]) ++ ([127,7,1,3243872769915,0,2,95,-22650993906471,63,4936943448563,175,6,1,4651588183551,0,1,47,19438895676426,191,7,1,709334459353,0,2,175,27595776069386,63,22678711622497,255,8,1,4056823844,0,2,191,5642221084072,127,25918527568568,271,5,1,4651491033425,0,1,15,20284119220,287,6] ++ ([1,709237309227,0,2,271,23653522345188,31,24340943064,303,6,1,7887347305778,0,2,271,-19415137634118,47,24340943064,319,7,1,3945093581580,0,3,303,27595776069386,287,-22650993906471,63,28397766908,351,7,1,3959673718,0,2,287,4936943448563,95,28397766908,383,8,1,3239815946071,0,3,351,-25886850178824] ++ [319,5642221084072,127,32454590752,431,7,1,4647531359707,0,2,303,22678711622497,175,28397766908,447,8,1,705277635509,0,3,431,31538029793584,319,25918527568568,191,32454590752,511,9,1,0,0,3,447,6347498719581,383,29158343514639,255,36511414596])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511],24,511,-25695467200096,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3113529168984,0,21050409840563,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] [⟨1,3109472345140,0,21046353016719,[(0, 4056823844)],[1,3,5,7,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,3109472345140,0,21046353016719,[(0, 4056823844)],[2,3,7,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨3,3105415521296,0,21038239369031,[(2, 8113647688),(1, 8113647688)],[3,7,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3105415521296,0,21038239369031,[(1, 8113647688)],[5,7,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3101358697452,0,21026068897499,[(5, 12170471532),(3, 12170471532)],[7,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4655547857269,0,27242825536767,[(7, -6216756639268)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,713294133071,0,7531556915777,[(15, 19711268620990)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,7891404129622,0,52010966466353,[(15, -16179281361765)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3949150405424,0,28357444121165,[(47, 23653522345188),(31, -19415137634118)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,8016497562,0,3299891102723,[(31, 4231665813054)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,3243872769915,0,25955038983164,[(95, -22650993906471),(63, 4936943448563)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨12,4651588183551,0,33274508568054,[(47, 19438895676426)],[175,191,255,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,709334459353,0,5678732498668,[(175, 27595776069386),(63, 22678711622497)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,4056823844,0,36511414596,[(191, 5642221084072),(127, 25918527568568)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4651491033425,0,31861959129566,[(15, 20284119220)],[271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,709237309227,0,8208436784378,[(271, 23653522345188),(31, 24340943064)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,7887347305778,0,59861802357535,[(271, -19415137634118),(47, 24340943064)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3945093581580,0,32266026288149,[(303, 27595776069386),(287, -22650993906471),(63, 28397766908)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,3959673718,0,3271493335815,[(287, 4936943448563),(95, 28397766908)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3239815946071,0,29158343514639,[(351, -25886850178824),(319, 5642221084072),(127, 32454590752)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨21,4647531359707,0,37885528513165,[(303, 22678711622497),(175, 28397766908)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,705277635509,0,6347498719581,[(431, 31538029793584),(319, 25918527568568),(191, 32454590752)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 6347498719581),(383, 29158343514639),(255, 36511414596)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(23, 90, 354568341088620),(22, 36, -29330385822240),(21, 9, -247704021887808),(20, 36, -913791799707138),(19, 9, -55227040687080),(18, 18, -497252830358988),(17, 6, -297976679178597),(16, 6, -61099049292414),(15, 3, -95602796331240),(14, 18, 18823000723350),(13, 9, -35041389268692),(12, 3, -85884805744917),(11, 9, -230182347881718),(10, 3, -23834845386768),(9, 6, -168016181466915),(8, 3, -144201492774195),(7, 3, -36529842825930),(6, 3, -95663648688900),(5, 3, -77013378771096),(4, 1, -25683296728564),(3, 2, -51366593457128),(2, 1, -25691410376252),(1, 1, -25691410376252),(0, 1, -25695467200096)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,15,[]⟩,⟨15,14,[]⟩,⟨31,18,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def batchB012 : List Choice := [⟨271,3,[]⟩,⟨287,4,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,1,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R10637

namespace NOTTKernel.R10637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10637

namespace NOTTKernel.R10637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10637

namespace NOTTKernel.R10637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10637

namespace NOTTKernel.R10637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10637

namespace NOTTKernel.R10637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10637

namespace NOTTKernel.R10637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R10637

namespace NOTTKernel.R10637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10637
