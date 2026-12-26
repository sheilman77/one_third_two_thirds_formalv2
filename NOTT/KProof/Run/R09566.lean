import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,47,319],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032452584580,[],[[35220231599020000,7,7,8],[33607332065340000000,1,9],[1642512051924000000000,5,8,9],[1477976840098000,28,6,8,5],[32452584580000000,1,0],[32452584580000000,1,1],[32452584580000000,1,2],[32452584580000000,1,3],[32452584580000000,1,4],[32452584580000000,1,5],[32452584580000000,1,6],[32452584580000000,1,7],[32452584580000000,1,8]]⟩
def wire : List Int := (([10,7,-35173478618676,26,0,0,0,3389940532655,0,0,1,1,0,3386695274197,0,1,0,3245258458,2,1,0,3386695274197,0,1,0,3245258458,3,2,1,3383450015739,0,2,2,6490516916,1,6490516916,5,2,1,3383450015739,0,1,1,6490516916,7,3,1,3380204757281] ++ ([0,2,5,9735775374,3,9735775374,11,3,1,3380204757281,0,1,3,9735775374,15,4,1,3376959498823,0,2,11,12981033832,7,12981033832,21,3,1,3380204757281,0,1,5,9735775374,23,4,1,3376959498823,0,2,21,12981033832,7,12981033832,31,5,1,3373714240365,0,2] ++ [23,16226292290,15,16226292290,47,5,1,5891625148683,0,1,15,-12573328249300,63,6,1,5888379890225,0,2,47,19471550748,31,-15087993899160,95,6,1,1892492141809,0,1,31,8887332591336,127,7,1,4407157791669,0,2,95,-17602659549020,63,10368554689892,191,7,1,1487712615472,0,1,63,30804670923271])) ++ ([255,8,1,6490516916,0,2,191,11849776788448,127,35205338198024,303,6,1,7603355786377,0,1,47,-10270383826164,319,7,1,7600110527919,0,2,303,22716809206,63,-11982114463858,383,8,1,6118888429363,0,2,319,11849776788448,127,-13693845101552,447,8,1,3199443253166,0,2,319,35205338198024,191,-13693845101552] ++ ([511,9,1,1718221154610,0,3,447,13330998887004,383,39606005472777,255,-15405575739246,831,8,1,5881889373309,0,1,319,13745769236880,895,9,1,4400667274753,0,2,831,13330998887004,383,15463990391490,959,9,1,1481222098556,0,2,831,39606005472777,447,15463990391490,1023,10,1,0,0,3,959,14812220985560] ++ [895,44006672747530,511,17182211546100])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,831,895,959,1023],26,1023,-35173478618676,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3389940532655,0,28315325924064,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend [⟨1,3386695274197,0,28312080665606,[(0, 3245258458)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] [⟨2,3386695274197,0,28312080665606,[(0, 3245258458)],[2,3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511,831,895,959,1023]⟩])) (HAppend.hAppend [⟨3,3383450015739,0,28305590148690,[(2, 6490516916),(1, 6490516916)],[3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3383450015739,0,28305590148690,[(1, 6490516916)],[5,7,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3380204757281,0,28295854373316,[(5, 9735775374),(3, 9735775374)],[7,15,23,31,47,63,95,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3380204757281,0,28295854373316,[(3, 9735775374)],[11,15,31,47,63,95,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3376959498823,0,28282873339484,[(11, 12981033832),(7, 12981033832)],[15,31,47,63,95,127,191,255,303,319,383,447,511,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3380204757281,0,28295854373316,[(5, 9735775374)],[21,23,31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3376959498823,0,28282873339484,[(21, 12981033832),(7, 12981033832)],[23,31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3373714240365,0,28266647047194,[(23, 16226292290),(15, 16226292290)],[31,63,95,127,191,255,319,383,447,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,5891625148683,0,44450555069321,[(15, -12573328249300)],[47,63,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,5888379890225,0,44431083518573,[(47, 19471550748),(31, -15087993899160)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1892492141809,0,19379314455858,[(31, 8887332591336)],[95,127,255,383,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,4407157791669,0,36981974004878,[(95, -17602659549020),(63, 10368554689892)],[127,255,383,511,895,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨15,1487712615472,0,13626412595302,[(63, 30804670923271)],[191,255,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,6490516916,0,1776635806854,[(191, 11849776788448),(127, 35205338198024)],[255,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,7603355786377,0,65504266384280,[(47, -10270383826164)],[303,319,383,447,511,831,895,959,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,7600110527919,0,65481549575074,[(303, 22716809206),(63, -11982114463858)],[319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,6118888429363,0,56788217018877,[(319, 11849776788448),(127, -13693845101552)],[383,511,895,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,3199443253166,0,30276211377050,[(319, 35205338198024),(191, -13693845101552)],[447,511,959,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,1718221154610,0,17182211546100,[(447, 13330998887004),(383, 39606005472777),(255, -15405575739246)],[511,1023]⟩] (HAppend.hAppend (List.replicate 319 (default : Site)) [⟨22,5881889373309,0,54418226458337,[(319, 13745769236880)],[831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨23,4400667274753,0,44006672747530,[(831, 13330998887004),(383, 15463990391490)],[895,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,1481222098556,0,14812220985560,[(831, 39606005472777),(447, 15463990391490)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(959, 14812220985560),(895, 44006672747530),(511, 17182211546100)],[1023]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,831,895,959]⟩
def initial : Sparse.Cells := [(25, 225, 866289315258971),(24, 52, -553839697618191),(23, 61, -2161555949483096),(22, 19, -886779649926996),(21, 112, -1797365259651392),(20, 33, -929885834593128),(19, 42, -2177552874851756),(18, 19, -1147949265427716),(17, 5, -289923690547800),(16, 37, -223295440982172),(15, 14, -259124163506140),(14, 23, -939790931068856),(13, 9, -236137204354230),(12, 14, -690389556431934),(11, 5, -238571771416980),(10, 9, -316123197676254),(9, 4, -140564104136384),(8, 1, -35154007067928),(7, 5, -175705130170480),(6, 2, -70308014135856),(5, 3, -105462021203784),(4, 1, -35163742843302),(3, 2, -70327485686604),(2, 1, -35170233360218),(1, 1, -35170233360218),(0, 1, -35173478618676)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,12,[]⟩,⟨7,10,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩,⟨21,10,[]⟩,⟨23,9,[]⟩,⟨31,6,[]⟩,⟨47,5,[]⟩,⟨63,4,[]⟩]
def batchB010 : List Choice := [⟨95,3,[]⟩,⟨127,2,[]⟩,⟨191,4,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩,⟨511,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R09566

namespace NOTTKernel.R09566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09566

namespace NOTTKernel.R09566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09566

namespace NOTTKernel.R09566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09566

namespace NOTTKernel.R09566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09566

namespace NOTTKernel.R09566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09566

namespace NOTTKernel.R09566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R09566

namespace NOTTKernel.R09566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,47,319],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09566
