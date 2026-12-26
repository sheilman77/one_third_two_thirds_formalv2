import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,11,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075785642820,[],[[50000000000000000,7,6,7],[27790211275390000000,1,8],[2229399499441000000000,5,7,8],[84206269800000000,1,0],[84206269800000000,1,1],[84206269800000000,1,2],[84206269800000000,1,3],[84206269800000000,1,4],[84206269800000000,1,5],[84206269800000000,1,6],[84206269800000000,1,7]]⟩
def wire : List Int := (([9,7,-27519667884203,30,0,0,0,2846386143379,0,0,1,1,0,2837965516399,0,1,0,8420626980,2,1,0,2837965516399,0,1,0,8420626980,3,2,1,2829544889419,0,2,2,16841253960,1,16841253960,5,2,1,2829544889419,0,1,1,16841253960,7,3,1,2821124262439] ++ ([0,2,5,25261880940,3,25261880940,11,3,1,6293273761880,0,1,3,-10391186617383,15,4,1,6284853134900,0,2,11,33682507920,7,-13854915489844,21,3,1,2821124262439,0,1,5,25261880940,23,4,1,2812703635459,0,2,21,33682507920,7,33682507920,31,5,1,6276432507920,0,2] ++ [23,-17318644362305,15,42103134900,37,3,1,2821124262439,0,1,5,25261880940,39,4,1,2812703635459,0,2,37,33682507920,7,33682507920,47,5,1,6276432507920,0,2,39,-17318644362305,15,42103134900,53,4,1,2812703635459,0,2,37,33682507920,21,33682507920,55,5,1,2804283008479,0,3])) ++ (([53,42103134900,39,42103134900,23,42103134900,63,6,1,6268011880940,0,3,55,-20782373234766,47,50523761880,31,50523761880,95,6,1,25261880940,0,1,31,37507023761880,127,7,1,16841253960,0,2,95,58944388860,63,43758194388860,139,4,1,6826054136018,0,1,11,-2131121496552,143,5,1,6817633509038] ++ [0,2,139,42103134900,15,-2663901870690,159,6,1,6809212882058,0,2,143,50523761880,31,-3196682244828,175,6,1,6809212882058,0,2,143,50523761880,47,-3196682244828,191,7,1,6800792255078,0,3,175,58944388860,159,58944388860,63,-3729462618966,223,7,1,558042255078,0,2,159,43758194388860,95,-3729462618966]) ++ ([255,8,1,549621628098,0,3,223,67365015840,191,50009365015840,127,-4262242993104,415,7,1,6259591253960,0,1,159,3847351396686,447,8,1,6251170626980,0,2,415,67365015840,191,4396973024784,479,8,1,8420626980,0,2,415,50009365015840,223,4396973024784,511,9,1,0,0,3,479,75785642820] ++ [447,56260535642820,255,4946594652882])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,415,447,479,511],30,511,-27519667884203,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2846386143379,0,21015881718013,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2837965516399,0,21007461091033,[(0, 8420626980)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,2837965516399,0,21007461091033,[(0, 8420626980)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2829544889419,0,20990619837073,[(2, 16841253960),(1, 16841253960)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2829544889419,0,20990619837073,[(1, 16841253960)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2821124262439,0,20965357956133,[(5, 25261880940),(3, 25261880940)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6293273761880,0,38326105453338,[(3, -10391186617383)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6284853134900,0,38292422945418,[(11, 33682507920),(7, -13854915489844)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2821124262439,0,20965357956133,[(5, 25261880940)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2812703635459,0,20931675448213,[(21, 33682507920),(7, 33682507920)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6276432507920,0,38250319810518,[(23, -17318644362305),(15, 42103134900)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,2821124262439,0,23735958456692,[(5, 25261880940)],[37,39,47,53,55,63,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2812703635459,0,23702275948772,[(37, 33682507920),(7, 33682507920)],[39,47,55,63,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6276432507920,0,44493069810518,[(39, -17318644362305),(15, 42103134900)],[47,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2812703635459,0,23702275948772,[(37, 33682507920),(21, 33682507920)],[53,55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2804283008479,0,23660172813872,[(53, 42103134900),(39, 42103134900),(23, 42103134900)],[55,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6268011880940,0,44442546048638,[(55, -20782373234766),(47, 50523761880),(31, 50523761880)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,25261880940,0,743296048638,[(31, 37507023761880)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,16841253960,0,684351659778,[(95, 58944388860),(63, 43758194388860)],[127,255,511]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6826054136018,0,48323579953244,[(11, -2131121496552)],[139,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6817633509038,0,48281476818344,[(139, 42103134900),(15, -2663901870690)],[143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6809212882058,0,48230953056464,[(143, 50523761880),(31, -3196682244828)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6809212882058,0,55014904057582,[(143, 50523761880),(47, -3196682244828)],[175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6800792255078,0,54955959668722,[(175, 58944388860),(159, 58944388860),(63, -3729462618966)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,558042255078,0,4472758667604,[(159, 43758194388860),(95, -3729462618966)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,549621628098,0,4946594652882,[(223, 67365015840),(191, 50009365015840),(127, -4262242993104)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,6259591253960,0,50085150658660,[(159, 3847351396686)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,6251170626980,0,56260535642820,[(415, 67365015840),(191, 4396973024784)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,8420626980,0,75785642820,[(415, 50009365015840),(223, 4396973024784)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 75785642820),(447, 56260535642820),(255, 4946594652882)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(29, 239, 1943899420964501),(28, 41, 197592818344565),(27, 76, -3113425927451220),(26, 16, -638285489197600),(25, 122, -22659937790388),(24, 25, -74195858330875),(23, 60, -2740036659994100),(22, 16, -699843111544576),(21, 16, -699843111544576),(20, 7, -292944730379999),(19, 2, -80033428234396),(18, 37, -52970455066965),(17, 9, -40918693437365),(16, 28, -1237811704017420),(15, 10, -273933584795030),(14, 2, -54870923228806),(13, 9, -378481907294285),(12, 4, -109741846457612),(11, 1, -27469144122323),(10, 9, -378481907294285),(9, 4, -109741846457612),(8, 1, -27469144122323),(7, 5, -199675999061953),(6, 2, -75771185241292),(5, 3, -82407432366969),(4, 1, -27494406003263),(3, 2, -54988812006526),(2, 1, -27511247257223),(1, 1, -27511247257223),(0, 1, -27519667884203)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,18,[1,2,3,4,5]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩]
def batchB019 : List Choice := [⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB019)⟩
end NOTTKernel.R08372

namespace NOTTKernel.R08372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08372

namespace NOTTKernel.R08372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08372

namespace NOTTKernel.R08372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08372

namespace NOTTKernel.R08372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08372

namespace NOTTKernel.R08372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08372

namespace NOTTKernel.R08372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB019)
end NOTTKernel.R08372

namespace NOTTKernel.R08372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,11,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08372
