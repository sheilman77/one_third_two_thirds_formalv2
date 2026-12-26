import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028251984780,[],[[23620225111800000,7,5,6],[28943321912770000,7,6,7],[24153319916200000,7,7,8],[232831330592300000,6,8],[31391094200000000,1,0],[31391094200000000,1,1],[31391094200000000,1,2],[31391094200000000,1,3],[31391094200000000,1,4],[31391094200000000,1,5],[31391094200000000,1,6],[31391094200000000,1,7],[31391094200000000,1,8]]⟩
def wire : List Int := (([9,7,-22039088902779,26,0,0,0,2356565290700,0,0,1,1,0,2353426181280,0,1,0,3139109420,2,1,0,2353426181280,0,1,0,3139109420,3,2,1,2350287071860,0,2,2,6278218840,1,6278218840,5,2,1,3167150975828,0,1,1,-1627449589096,7,3,1,3164011866408] ++ ([0,2,5,9417328260,3,-2441174383644,15,4,1,3160872756988,0,1,7,12556437680,31,5,1,4464200608864,0,1,15,-6516639259380,63,6,1,1511958293111,0,1,31,17713453894518,95,6,1,3209365553206,0,1,31,7529010333948,127,7,1,257123237453,0,2,95,20665696210271,63,8783845389606] ++ [159,6,1,4339730932584,0,1,31,746818057680,191,7,1,1387488616831,0,2,159,20665696210271,63,871287733960,223,7,1,3084895876926,0,2,159,8783845389606,95,871287733960,255,8,1,132653561173,0,3,223,23617938526024,191,10038680445264,127,995757410240,261,3,1,3034497414655,0,1,5,397960683519])) ++ ([263,4,1,3031358305235,0,2,261,12556437680,7,530614244692,271,5,1,3028219195815,0,2,263,15695547100,15,663267805865,287,6,1,4331547047691,0,2,271,-7819967111256,31,795921367038,319,7,1,1379304731938,0,2,287,20665696210271,63,928574928211,351,7,1,3076711992033,0,2,287,8783845389606] ++ ([95,928574928211,383,8,1,124469676280,0,3,351,23617938526024,319,10038680445264,127,1061228489384,415,7,1,4207077371411,0,2,287,871287733960,159,928574928211,447,8,1,1254835055658,0,3,415,23617938526024,319,995757410240,191,1061228489384,479,8,1,2952242315753,0,3,415,10038680445264,351,995757410240,223,1061228489384] ++ [511,9,1,0,0,4,479,26570180841777,447,11293515500922,383,1120227086520,255,1193882050557])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,261,263,271,287,319,351,383,415,447,479,511],26,511,-22039088902779,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2356565290700,0,19742914982944,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,261,263,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2353426181280,0,19739775873524,[(0, 3139109420)],[1,3,5,7,15,31,63,95,127,159,191,223,255,261,263,271,287,319,351,383,415,447,479,511]⟩] [⟨2,2353426181280,0,19739775873524,[(0, 3139109420)],[2,3,7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2350287071860,0,19733497654684,[(2, 6278218840),(1, 6278218840)],[3,7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3167150975828,0,22184089366588,[(1, -1627449589096)],[5,7,15,31,63,95,127,159,191,223,255,261,263,271,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3164011866408,0,22174672038328,[(5, 9417328260),(3, -2441174383644)],[7,15,31,63,95,127,159,191,223,255,263,271,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3160872756988,0,22162115600648,[(7, 12556437680)],[15,31,63,95,127,159,191,223,255,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4464200608864,0,28678754860028,[(15, -6516639259380)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,1511958293111,0,10965300965510,[(31, 17713453894518)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨9,3209365553206,0,22847151786175,[(31, 7529010333948)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,257123237453,0,2181455575904,[(95, 20665696210271),(63, 8783845389606)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,4339730932584,0,31898258706092,[(31, 746818057680)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,1387488616831,0,11232562495821,[(159, 20665696210271),(63, 871287733960)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,3084895876926,0,24811820576581,[(159, 8783845389606),(95, 871287733960)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,132653561173,0,1193882050557,[(223, 23617938526024),(191, 10038680445264),(127, 995757410240)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,3034497414655,0,24032888615579,[(5, 397960683519)],[261,263,271,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,3031358305235,0,24020332177899,[(261, 12556437680),(7, 530614244692)],[263,271,287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3028219195815,0,24004636630799,[(263, 15695547100),(15, 663267805865)],[271,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,4331547047691,0,31824603742055,[(271, -7819967111256),(31, 795921367038)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1379304731938,0,11158907531784,[(287, 20665696210271),(63, 928574928211)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,3076711992033,0,24738165612544,[(287, 8783845389606),(95, 928574928211)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,124469676280,0,1120227086520,[(351, 23617938526024),(319, 10038680445264),(127, 1061228489384)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4207077371411,0,34911454026946,[(287, 871287733960),(159, 928574928211)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1254835055658,0,11293515500922,[(415, 23617938526024),(319, 995757410240),(191, 1061228489384)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,2952242315753,0,26570180841777,[(415, 10038680445264),(351, 995757410240),(223, 1061228489384)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 26570180841777),(447, 11293515500922),(383, 1120227086520),(255, 1193882050557)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255,261,263,271,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(25, 114, 338466584387958),(24, 32, -656317597484208),(23, 32, -264216520402263),(22, 13, -387590926800834),(21, 32, -3102117765945),(20, 13, -288118773415570),(19, 13, -138746934527210),(18, 10, -309222060662486),(17, 7, -164762132549187),(16, 4, -94256713497701),(15, 1, -23265438698936),(14, 18, -6872606604660),(13, 6, -130422960325660),(12, 6, -64224077181955),(11, 3, -89867468262581),(10, 6, -20139827386213),(9, 3, -69520891433777),(8, 3, -38967560752067),(7, 3, -92107922435621),(6, 3, -72558004657481),(5, 3, -72595673970521),(4, 1, -23663399382455),(3, 2, -44059343149038),(2, 1, -22035949793359),(1, 1, -22035949793359),(0, 1, -22039088902779)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,3,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10728

namespace NOTTKernel.R10728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10728

namespace NOTTKernel.R10728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10728

namespace NOTTKernel.R10728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10728

namespace NOTTKernel.R10728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10728

namespace NOTTKernel.R10728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10728

namespace NOTTKernel.R10728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10728
