import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082656148076,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[6154035508784000000,32,8,500,4721,9442,3],[91840164530000000,1,0],[91840164530000000,1,1],[91840164530000000,1,2],[91840164530000000,1,3],[91840164530000000,1,4],[91840164530000000,1,5],[91840164530000000,1,6],[91840164530000000,1,7],[91840164530000000,1,8]]⟩
def wire : List Int := (([9,7,-25830446011938,29,0,0,0,3159673902467,0,0,1,1,0,3150489886014,0,1,0,9184016453,2,1,0,3150489886014,0,1,0,9184016453,3,2,1,3141305869561,0,2,2,18368032906,1,18368032906,5,2,1,3141305869561,0,1,1,18368032906,7,3,1,3896914615963] ++ ([0,2,5,-2266826239206,3,-2266826239206,15,4,1,4843645073802,0,1,7,-3786921831356,23,4,1,3887730599510,0,1,7,36736065812,31,5,1,4834461057349,0,2,23,-4733652289195,15,45920082265,47,5,1,4834461057349,0,1,15,45920082265,63,6,1,4825277040896,0,2,47,55104098718] ++ [31,55104098718,127,7,1,14214058937,0,1,63,33677440873713,143,5,1,4838615031318,0,1,15,25150212420,159,6,1,4829431014865,0,2,143,55104098718,31,30180254904,175,6,1,4829431014865,0,2,143,55104098718,47,30180254904,191,7,1,4820246998412,0,3,175,64288115171,159,64288115171])) ++ ([63,35210297388,255,8,1,9184016453,0,2,191,38488503855672,127,40240339872,263,4,1,3887730599510,0,1,7,36736065812,271,5,1,4834461057349,0,2,263,-4733652289195,15,45920082265,279,5,1,3878546583057,0,2,263,45920082265,23,45920082265,287,6,1,4825277040896,0,3,279,-5680382747034] ++ ([271,55104098718,31,55104098718,303,6,1,4825277040896,0,2,271,55104098718,47,55104098718,319,7,1,4816093024443,0,3,303,64288115171,287,64288115171,63,64288115171,383,8,1,5030042484,0,2,319,38488503855672,127,73472131624,399,6,1,4829431014865,0,2,271,30180254904,143,55104098718,415,7] ++ [1,4820246998412,0,3,399,64288115171,287,35210297388,159,64288115171,431,7,1,4820246998412,0,3,399,64288115171,303,35210297388,175,64288115171,447,8,1,4811062981959,0,4,431,73472131624,415,73472131624,319,40240339872,191,73472131624,511,9,1,0,0,3,447,43299566837631,383,45270382356,255,82656148077])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511],29,511,-25830446011938,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3159673902467,0,26915097073181,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend [⟨1,3150489886014,0,26905913056728,[(0, 9184016453)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩] [⟨2,3150489886014,0,26905913056728,[(0, 9184016453)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩])) (HAppend.hAppend [⟨3,3141305869561,0,26887545023822,[(2, 18368032906),(1, 18368032906)],[3,7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3141305869561,0,26887545023822,[(1, 18368032906)],[5,7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3896914615963,0,29154371263028,[(5, -2266826239206),(3, -2266826239206)],[7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4843645073802,0,33897207568676,[(7, -3786921831356)],[15,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3887730599510,0,29117635197216,[(7, 36736065812)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4834461057349,0,33851287486411,[(23, -4733652289195),(15, 45920082265)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4834461057349,0,33851287486411,[(15, 45920082265)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4825277040896,0,33796183387693,[(47, 55104098718),(31, 55104098718)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,14214058937,0,118742513980,[(63, 33677440873713)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,4838615031318,0,38690552217638,[(15, 25150212420)],[143,159,175,191,255,399,415,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4829431014865,0,38635448118920,[(143, 55104098718),(31, 30180254904)],[159,191,255,415,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,4829431014865,0,38635448118920,[(143, 55104098718),(47, 30180254904)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4820246998412,0,38571160003749,[(175, 64288115171),(159, 64288115171),(63, 35210297388)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,9184016453,0,82656148077,[(191, 38488503855672),(127, 40240339872)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3887730599510,0,32963599688430,[(7, 36736065812)],[263,271,279,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4834461057349,0,38653166451917,[(263, -4733652289195),(15, 45920082265)],[271,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3878546583057,0,32917679606165,[(263, 45920082265),(23, 45920082265)],[279,287,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4825277040896,0,38598062353199,[(279, -5680382747034),(271, 55104098718),(31, 55104098718)],[287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4825277040896,0,38598062353199,[(271, 55104098718),(47, 55104098718)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4816093024443,0,38533774238028,[(303, 64288115171),(287, 64288115171),(63, 64288115171)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5030042484,0,45270382356,[(319, 38488503855672),(127, 73472131624)],[383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,4829431014865,0,43437327084426,[(271, 30180254904),(143, 55104098718)],[399,415,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4820246998412,0,43373038969255,[(399, 64288115171),(287, 35210297388),(159, 64288115171)],[415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,4820246998412,0,43373038969255,[(399, 64288115171),(303, 35210297388),(175, 64288115171)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,4811062981959,0,43299566837631,[(431, 73472131624),(415, 73472131624),(319, 40240339872),(191, 73472131624)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 43299566837631),(383, 45270382356),(255, 82656148077)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,263,271,279,287,303,319,383,399,415,431,447]⟩
def initial : Sparse.Cells := [(28, 198, 1754273459096910),(27, 120, -3854862500015970),(26, 24, -766938034706883),(25, 36, -1164776923979472),(24, 9, -288880156764717),(23, 45, 236846233845387),(22, 36, -1163829817914540),(21, 9, -288668304092298),(20, 18, -588807581876100),(19, 6, -167922384322248),(18, 6, -193732075128132),(17, 3, -84098952407919),(16, 33, 171576884659212),(15, 24, -766938034706883),(14, 6, -190670788253925),(13, 9, -288880156764717),(12, 3, -95494475462163),(11, 9, 14428663771119),(10, 9, -288668304092298),(9, 3, -95432165852628),(8, 6, -193732075128132),(7, 3, -84098952407919),(6, 3, -95569926099423),(5, 3, -84209160605355),(4, 1, -25802893962579),(3, 2, -51605787925158),(2, 1, -25821261995485),(1, 1, -25821261995485),(0, 1, -25830446011938)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10444

namespace NOTTKernel.R10444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10444

namespace NOTTKernel.R10444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10444

namespace NOTTKernel.R10444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10444

namespace NOTTKernel.R10444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10444

namespace NOTTKernel.R10444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10444

namespace NOTTKernel.R10444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10444
