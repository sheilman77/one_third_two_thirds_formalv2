import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071335665664,[],[[50000000000000000,7,6,7],[250000000000000000000,25,7,20,173],[89169582080000000,1,0],[89169582080000000,1,1],[89169582080000000,1,2],[89169582080000000,1,3],[89169582080000000,1,4],[89169582080000000,1,5],[89169582080000000,1,6],[89169582080000000,1,7]]⟩
def wire : List Int := (([8,1,-39919277010863,24,0,0,0,5071335665664,0,0,1,1,1,5062418707456,0,1,0,8916958208,2,1,1,6305168707456,0,1,0,-1233833041792,3,2,1,6296251749248,0,2,2,17833916416,1,-2467666083584,5,2,1,5053501749248,0,1,1,17833916416,7,3,1,6287334791040] ++ [0,2,5,-3701499125376,3,26750874624,11,3,1,6287334791040,0,1,3,26750874624,15,4,1,6278417832832,0,2,11,35667832832,7,35667832832,21,3,1,5044584791040,0,1,5,26750874624,23,4,1,6278417832832,0,2,21,-4935332167168,7,35667832832,31,5,1,6269500874624,0,2]) ++ ([23,44584791040,15,44584791040,47,5,1,6269500874624,0,1,15,44584791040,63,6,1,6260583916416,0,2,47,53501749248,31,53501749248,127,7,1,8916958208,0,1,63,43761668707456,130,2,1,6296251749248,0,1,2,17833916416,131,3,1,6287334791040,0,2,130,26750874624,3,26750874624] ++ ([135,4,1,6278417832832,0,2,131,35667832832,7,35667832832,139,4,1,6278417832832,0,2,131,35667832832,11,35667832832,143,5,1,6269500874624,0,3,139,44584791040,135,44584791040,15,44584791040,151,5,1,6269500874624,0,2,135,44584791040,23,44584791040,159,6,1,6260583916416,0,3] ++ [151,53501749248,143,53501749248,31,53501749248,175,6,1,6260583916416,0,2,143,53501749248,47,53501749248,191,7,1,6251666958208,0,3,175,62418707456,159,62418707456,63,62418707456,255,8,1,0,0,2,191,50013335665664,127,71335665664])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,130,131,135,139,143,151,159,175,191,255],24,255,-39919277010863,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5071335665664,0,39049260495488,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,130,131,135,139,143,151,159,175,191,255]⟩] [⟨1,5062418707456,0,39040343537280,[(0, 8916958208)],[1,3,5,7,11,15,21,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,6305168707456,0,44011343537280,[(0, -1233833041792)],[2,3,7,11,15,23,31,47,63,127,130,131,135,139,143,151,159,175,191,255]⟩] (HAppend.hAppend [⟨3,6296251749248,0,43993509620864,[(2, 17833916416),(1, -2467666083584)],[3,7,11,15,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5053501749248,0,39022509620864,[(1, 17833916416)],[5,7,15,21,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6287334791040,0,43966758746240,[(5, -3701499125376),(3, 26750874624)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6287334791040,0,43966758746240,[(3, 26750874624)],[11,15,31,47,63,127,139,143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6278417832832,0,43931090913408,[(11, 35667832832),(7, 35667832832)],[15,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5044584791040,0,38995758746240,[(5, 26750874624)],[21,23,31,63,127,151,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6278417832832,0,43931090913408,[(21, -4935332167168),(7, 35667832832)],[23,31,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6269500874624,0,43886506122368,[(23, 44584791040),(15, 44584791040)],[31,63,127,159,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6269500874624,0,43886506122368,[(15, 44584791040)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6260583916416,0,43833004373120,[(47, 53501749248),(31, 53501749248)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,8916958208,0,71335665664,[(63, 43761668707456)],[127,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨14,6296251749248,0,50236259620864,[(2, 17833916416)],[130,131,135,139,143,151,159,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨15,6287334791040,0,50209508746240,[(130, 26750874624),(3, 26750874624)],[131,135,139,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6278417832832,0,50173840913408,[(131, 35667832832),(7, 35667832832)],[135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,6278417832832,0,50173840913408,[(131, 35667832832),(11, 35667832832)],[139,143,159,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6269500874624,0,50129256122368,[(139, 44584791040),(135, 44584791040),(15, 44584791040)],[143,159,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6269500874624,0,50129256122368,[(135, 44584791040),(23, 44584791040)],[151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,6260583916416,0,50075754373120,[(151, 53501749248),(143, 53501749248),(31, 53501749248)],[159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,6260583916416,0,50075754373120,[(143, 53501749248),(47, 53501749248)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,6251666958208,0,50013335665664,[(175, 62418707456),(159, 62418707456),(63, 62418707456)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 50013335665664),(127, 71335665664)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,127,130,131,135,139,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(23, 84, 587606112708500),(22, 70, -2935944152672730),(21, 21, -877868688658395),(20, 35, -1471399481097325),(19, 10, -422710226377430),(18, 16, -668879862203888),(17, 5, -207849787143915),(16, 6, -251408144572698),(15, 3, -124568325784845),(14, 1, -41135276136239),(13, 14, 21618069465454),(12, 14, -591045292438930),(11, 5, -210112363188715),(10, 9, -381681953739687),(9, 4, -171747929715132),(8, 1, -39865775261615),(7, 5, -210335287143915),(6, 2, -83459800523230),(5, 3, -127053825784845),(4, 1, -39892526136239),(3, 2, -83513302272478),(2, 1, -41153110052655),(1, 1, -39910360052655),(0, 1, -39919277010863)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07297

namespace NOTTKernel.R07297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07297

namespace NOTTKernel.R07297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07297

namespace NOTTKernel.R07297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07297

namespace NOTTKernel.R07297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07297

namespace NOTTKernel.R07297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07297

namespace NOTTKernel.R07297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07297
