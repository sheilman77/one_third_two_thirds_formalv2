import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014395873041,[],[[25620272282660000,7,5,6],[271976579810200000,3,6,7,6],[23591034868160000,7,7,8],[11795517434080000000,32,8,200,1849,9245,3],[15995414490000000,1,0],[15995414490000000,1,1],[15995414490000000,1,2],[15995414490000000,1,3],[15995414490000000,1,4],[15995414490000000,1,5],[15995414490000000,1,6],[15995414490000000,1,7],[15995414490000000,1,8]]⟩
def wire : List Int := (([9,7,-18035874696047,29,0,0,0,2373499359854,0,0,1,1,0,2371899818405,0,1,0,1599541449,2,1,0,2371899818405,0,1,0,1599541449,3,2,1,2370300276956,0,2,2,3199082898,1,3199082898,5,2,1,2370300276956,0,1,1,3199082898,7,3,1,3258430822317] ++ ([0,2,5,-2664391636083,3,-2664391636083,15,4,1,3843186452517,0,1,7,-2339022520800,23,4,1,3256831280868,0,1,7,6398165796,31,5,1,3841586911068,0,2,23,-2923778151000,15,7997707245,47,5,1,642767815217,0,1,15,16002093186500,63,6,1,641168273768,0,2,47,9597248694] ++ [31,19202511823800,71,4,1,2846154491809,0,1,7,1649105322032,79,5,1,3430910122009,0,2,71,-2923778151000,15,2061381652540,87,5,1,2844554950360,0,2,71,7997707245,23,2061381652540,95,6,1,3429310580560,0,3,87,-3508533781200,79,9597248694,31,2473657983048,111,6,1,230491484709,0,2])) ++ ([79,19202511823800,47,2473657983048,127,7,1,228891943260,0,3,111,11196790143,95,22402930461100,63,2885934313556,191,7,1,413875871957,0,1,63,1591046812677,255,8,1,1599541449,0,2,191,3298210644064,127,1818339214488,271,5,1,3841586911068,0,1,15,7997707245,287,6,1,3839987369619,0,2] ++ ([271,9597248694,31,9597248694,303,6,1,641168273768,0,2,271,19202511823800,47,9597248694,319,7,1,639568732319,0,3,303,11196790143,287,22402930461100,63,11196790143,335,6,1,3429310580560,0,2,271,2473657983048,79,9597248694,351,7,1,3427711039111,0,3,335,11196790143,287,2885934313556,95,11196790143] ++ [367,7,1,228891943260,0,3,335,22402930461100,303,2885934313556,111,11196790143,383,8,1,227292401811,0,4,367,12796331592,351,25603349098400,319,3298210644064,127,12796331592,447,8,1,412276330508,0,2,319,1818339214488,191,12796331592,511,9,1,0,0,3,447,3710486974572,383,2045631616299,255,14395873041])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511],29,511,-18035874696047,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2373499359854,0,15321067514684,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,2371899818405,0,15319467973235,[(0, 1599541449)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] [⟨2,2371899818405,0,15319467973235,[(0, 1599541449)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,2370300276956,0,15316268890337,[(2, 3199082898),(1, 3199082898)],[3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2370300276956,0,15316268890337,[(1, 3199082898)],[5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3258430822317,0,17980660526420,[(5, -2664391636083),(3, -2664391636083)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3843186452517,0,20319683047220,[(7, -2339022520800)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3256831280868,0,20997403073885,[(7, 6398165796)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3841586911068,0,23921181224885,[(23, -2923778151000),(15, 7997707245)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,642767815217,0,4317589860720,[(15, 16002093186500)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,641168273768,0,4718669401085,[(47, 9597248694),(31, 19202511823800)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2846154491809,0,18122665550472,[(7, 1649105322032)],[71,79,87,95,111,127,255,335,351,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,3430910122009,0,21046443701472,[(71, -2923778151000),(15, 2061381652540)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2844554950360,0,20727131767429,[(71, 7997707245),(23, 2061381652540)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3429310580560,0,24235665548629,[(87, -3508533781200),(79, 9597248694),(31, 2473657983048)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,230491484709,0,1843931877672,[(79, 19202511823800),(47, 2473657983048)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,228891943260,0,1832735087529,[(111, 11196790143),(95, 22402930461100),(63, 2885934313556)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,413875871957,0,3312606517105,[(63, 1591046812677)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1599541449,0,14395873041,[(191, 3298210644064),(127, 1818339214488)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3841586911068,0,24146874085247,[(15, 7997707245)],[271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3839987369619,0,27746772721463,[(271, 9597248694),(31, 9597248694)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,641168273768,0,4944362261447,[(271, 19202511823800),(47, 9597248694)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,639568732319,0,5343842260363,[(303, 11196790143),(287, 22402930461100),(63, 11196790143)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3429310580560,0,24461358408991,[(271, 2473657983048),(79, 9597248694)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,3427711039111,0,27648980714699,[(335, 11196790143),(287, 2885934313556),(95, 11196790143)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,228891943260,0,2058427947891,[(335, 22402930461100),(303, 2885934313556),(111, 11196790143)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,227292401811,0,2045631616299,[(367, 12796331592),(351, 25603349098400),(319, 3298210644064),(127, 12796331592)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,412276330508,0,3710486974572,[(319, 1818339214488),(191, 12796331592)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 3710486974572),(383, 2045631616299),(255, 14395873041)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,271,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(28, 198, 419905026953334),(27, 33, -73125107154030),(26, 120, 92401187353770),(25, 24, -31219151364033),(24, 36, -760963665255930),(23, 9, -190430667461088),(22, 24, -85428487519821),(21, 6, -32540341472781),(20, 9, -208911122968743),(19, 3, -69079477564014),(18, 45, 32059268349993),(17, 9, -31451927766249),(16, 36, -31632911401902),(15, 9, -27290893572687),(14, 18, -387897596981964),(13, 6, -112998157703859),(12, 6, -128829747338382),(11, 3, -57139087157253),(10, 9, -45771349080342),(9, 3, -21097191126249),(8, 6, -139918020642975),(7, 3, -62067208625961),(6, 3, -69103470685749),(5, 3, -62086403123349),(4, 1, -18031076071700),(3, 2, -36062152143400),(2, 1, -18034275154598),(1, 1, -18034275154598),(0, 1, -18035874696047)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,10,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10225

namespace NOTTKernel.R10225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10225

namespace NOTTKernel.R10225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10225

namespace NOTTKernel.R10225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10225

namespace NOTTKernel.R10225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10225

namespace NOTTKernel.R10225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10225

namespace NOTTKernel.R10225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10225
