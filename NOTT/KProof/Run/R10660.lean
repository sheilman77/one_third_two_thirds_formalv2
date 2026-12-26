import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,95,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054890298962,[],[[249286982189500000,3,5,6,5],[37535650890520000,7,7,8],[18767825445260000000,32,8,200,1849,9245,3],[60989221070000000,1,0],[60989221070000000,1,1],[60989221070000000,1,2],[60989221070000000,1,3],[60989221070000000,1,4],[60989221070000000,1,5],[60989221070000000,1,6],[60989221070000000,1,7],[60989221070000000,1,8]]⟩
def wire : List Int := (([9,7,-31135724820880,22,0,0,0,3808455388013,0,0,1,1,0,3802356465906,0,1,0,6098922107,2,1,0,3802356465906,0,1,0,6098922107,3,2,1,3796257543799,0,2,2,12197844214,1,12197844214,5,2,1,3796257543799,0,1,1,12197844214,7,3,1,3790158621692] ++ [0,2,5,18296766321,3,18296766321,15,4,1,4948845195906,0,1,7,-4634746296856,31,5,1,4942746273799,0,1,15,30494610535,47,5,1,2218039558468,0,1,15,13654028187190,63,6,1,2211940636361,0,2,47,36593532642,31,16384833824628,95,6,1,7429517173587,0,1,31,-14920625398728]) ++ ([127,7,1,4698711536149,0,2,95,19115639462066,63,-17407396298516,223,7,1,2736904559545,0,1,95,32848288298294,255,8,1,6098922107,0,2,223,21846445099504,127,37540900912336,271,5,1,4942746273799,0,1,15,30494610535,287,6,1,4936647351692,0,2,271,36593532642,31,36593532642,303,6] ++ ([1,2211940636361,0,2,271,16384833824628,47,36593532642,319,7,1,2205841714254,0,3,303,42692454749,287,19115639462066,63,42692454749,351,7,1,7423418251480,0,2,287,-17407396298516,95,42692454749,383,8,1,4692612614042,0,3,351,21846445099504,319,-19894167198304,127,48791376856,479,8,1,2730805637438,0,2] ++ [351,37540900912336,223,48791376856,511,9,1,0,0,3,479,24577250736942,383,42233513526378,255,54890298963])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511],22,511,-31135724820880,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3808455388013,0,29280863868401,[],[0,1,2,3,5,7,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] [⟨1,3802356465906,0,29274764946294,[(0, 6098922107)],[1,3,5,7,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,3802356465906,0,29274764946294,[(0, 6098922107)],[2,3,7,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend [⟨3,3796257543799,0,29262567102080,[(2, 12197844214),(1, 12197844214)],[3,7,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3796257543799,0,29262567102080,[(1, 12197844214)],[5,7,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3790158621692,0,29244270335759,[(5, 18296766321),(3, 18296766321)],[7,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4948845195906,0,33879016632615,[(7, -4634746296856)],[15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4942746273799,0,36573228737411,[(15, 30494610535)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,2218039558468,0,20224988445425,[(15, 13654028187190)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2211940636361,0,20188394912783,[(47, 36593532642),(31, 16384833824628)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,7429517173587,0,54749623696761,[(31, -14920625398728)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,4698711536149,0,37595791211299,[(95, 19115639462066),(63, -17407396298516)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨12,2736904559545,0,21901335398467,[(95, 32848288298294)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨13,6098922107,0,54890298963,[(223, 21846445099504),(127, 37540900912336)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4942746273799,0,38766872607451,[(15, 30494610535)],[271,287,303,319,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,4936647351692,0,41454985790140,[(271, 36593532642),(31, 36593532642)],[287,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2211940636361,0,22382038782823,[(271, 16384833824628),(47, 36593532642)],[303,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2205841714254,0,22339346328074,[(303, 42692454749),(287, 19115639462066),(63, 42692454749)],[319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,7423418251480,0,62118151649278,[(287, -17407396298516),(95, 42692454749)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4692612614042,0,42233513526378,[(351, 21846445099504),(319, -19894167198304),(127, 48791376856)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,2730805637438,0,24577250736942,[(351, 37540900912336),(223, 48791376856)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(479, 24577250736942),(383, 42233513526378),(255, 54890298963)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479]⟩
def initial : Sparse.Cells := [(21, 60, 356268559449030),(20, 12, -185501740081599),(19, 36, -1301247263564058),(18, 9, -470189062198212),(17, 18, -346965420513276),(16, 6, -124085415045579),(15, 6, -214000736651502),(14, 3, -107110148923677),(13, 12, 27025383714219),(12, 3, -53327160224979),(11, 9, -323054899570338),(10, 3, -151872025119861),(9, 6, -124085415045579),(8, 3, -66239548193712),(7, 3, -107110148923677),(6, 3, -107201632755282),(5, 3, -93297393864714),(4, 1, -31117428054559),(3, 2, -62234856109118),(2, 1, -31129625898773),(1, 1, -31129625898773),(0, 1, -31135724820880)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10660

namespace NOTTKernel.R10660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10660

namespace NOTTKernel.R10660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10660

namespace NOTTKernel.R10660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10660

namespace NOTTKernel.R10660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10660

namespace NOTTKernel.R10660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10660

namespace NOTTKernel.R10660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,95,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10660
