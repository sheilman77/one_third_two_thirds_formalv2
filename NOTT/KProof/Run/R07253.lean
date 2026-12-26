import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035753371937,[],[[236487781782500000,4,6,7],[38175610910870000,7,7,8],[190878054554350000000,26,8,20,177],[39725968820000000,1,0],[39725968820000000,1,1],[39725968820000000,1,2],[39725968820000000,1,3],[39725968820000000,1,4],[39725968820000000,1,5],[39725968820000000,1,6],[39725968820000000,1,7],[39725968820000000,1,8]]⟩
def wire : List Int := (([9,1,-31026087675561,27,0,0,0,3853314463023,0,0,1,1,1,3849341866141,0,1,0,3972596882,2,1,1,3849341866141,0,1,0,3972596882,3,2,1,3845369269259,0,2,2,7945193764,1,7945193764,5,2,1,3845369269259,0,1,1,7945193764,7,3,1,3841396672377] ++ ([0,2,5,11917790646,3,11917790646,11,3,1,3841396672377,0,1,3,11917790646,15,4,1,4786278884685,0,2,11,-3779528849232,7,-3779528849232,21,3,1,3841396672377,0,1,5,11917790646,23,4,1,3837424075495,0,2,21,15890387528,7,15890387528,31,5,1,4954469392941,0,2] ++ [23,-5585226587230,15,-840952541280,47,5,1,4954469392941,0,1,15,-840952541280,63,6,1,5122659901197,0,2,47,-1009143049536,31,-1009143049536,95,6,1,2413455873097,0,1,31,15246081119064,127,7,1,2581646381353,0,2,95,-1177333557792,63,17787094638908,175,6,1,2376795608470,0,1,47,15466042706826])) ++ ([191,7,1,2544986116726,0,2,175,-1177333557792,63,18043716491297,255,8,1,3972596882,0,2,191,20328108158752,127,20621390275768,271,5,1,4782306287803,0,1,15,19862984410,287,6,1,4950496796059,0,2,271,-1009143049536,31,23835581292,303,6,1,4950496796059,0,2,271,-1009143049536,47,23835581292] ++ ([319,7,1,5118687304315,0,3,303,-1177333557792,287,-1177333557792,63,27808178174,351,7,1,2409483276215,0,2,287,17787094638908,95,27808178174,383,8,1,2577673784471,0,3,351,-1345524066048,319,20328108158752,127,31780775056,431,7,1,2372823011588,0,2,303,18043716491297,175,27808178174,447,8,1,2541013519844] ++ [0,3,431,-1345524066048,319,20621390275768,191,31780775056,511,9,1,0,0,3,447,22869121678596,383,23199064060239,255,35753371938])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511],27,511,-31026087675561,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3853314463023,0,29180390590568,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,3849341866141,0,29176417993686,[(0, 3972596882)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] [⟨2,3849341866141,0,29176417993686,[(0, 3972596882)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,3845369269259,0,29168472799922,[(2, 7945193764),(1, 7945193764)],[3,7,11,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3845369269259,0,29168472799922,[(1, 7945193764)],[5,7,15,21,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3841396672377,0,29156555009276,[(5, 11917790646),(3, 11917790646)],[7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3841396672377,0,30032089289212,[(3, 11917790646)],[11,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4786278884685,0,33811618138444,[(11, -3779528849232),(7, -3779528849232)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3841396672377,0,29156555009276,[(5, 11917790646)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3837424075495,0,29140664621748,[(21, 15890387528),(7, 15890387528)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4954469392941,0,34725891208978,[(23, -5585226587230),(15, -840952541280)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4954469392941,0,34652570679724,[(15, -840952541280)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5122659901197,0,38407578021987,[(47, -1009143049536),(31, -1009143049536)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,2413455873097,0,19479810089914,[(31, 15246081119064)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2581646381353,0,20657143647706,[(95, -1177333557792),(63, 17787094638908)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,2376795608470,0,19186527972898,[(47, 15466042706826)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,2544986116726,0,20363861530690,[(175, -1177333557792),(63, 18043716491297)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3972596882,0,35753371938,[(191, 20328108158752),(127, 20621390275768)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4782306287803,0,38558171054309,[(15, 19862984410)],[271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,4950496796059,0,39640634633099,[(271, -1009143049536),(31, 23835581292)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4950496796059,0,39567314103845,[(271, -1009143049536),(47, 23835581292)],[303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5118687304315,0,43490511954364,[(303, -1177333557792),(287, -1177333557792),(63, 27808178174)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,2409483276215,0,21853539994191,[(287, 17787094638908),(95, 27808178174)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2577673784471,0,23199064060239,[(351, -1345524066048),(319, 20328108158752),(127, 31780775056)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨24,2372823011588,0,21523597612548,[(303, 18043716491297),(175, 27808178174)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2541013519844,0,22869121678596,[(431, -1345524066048),(319, 20621390275768),(191, 31780775056)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 22869121678596),(383, 23199064060239),(255, 35753371938)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(26, 198, 764593250575382),(25, 72, -1288122001531408),(24, 15, -277057042646515),(23, 84, -1568507122953944),(22, 23, -440956497391231),(21, 38, -1404398981581646),(20, 10, -356849794560580),(19, 14, -503040805411296),(18, 5, -173809589795455),(17, 42, 24422591520350),(16, 19, -370699781517775),(15, 5, -100783453889775),(14, 23, -465403658320827),(13, 9, -187185290528213),(12, 14, -516641690717198),(11, 5, -178113667423905),(10, 9, -324400020599789),(9, 4, -123945446826964),(8, 1, -31002252094269),(7, 5, -173908904717505),(6, 2, -62004504188538),(5, 3, -93006756282807),(4, 1, -31014169884915),(3, 2, -62028339769830),(2, 1, -31022115078679),(1, 1, -31022115078679),(0, 1, -31026087675561)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07253

namespace NOTTKernel.R07253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07253

namespace NOTTKernel.R07253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07253

namespace NOTTKernel.R07253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07253

namespace NOTTKernel.R07253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07253

namespace NOTTKernel.R07253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07253

namespace NOTTKernel.R07253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07253
