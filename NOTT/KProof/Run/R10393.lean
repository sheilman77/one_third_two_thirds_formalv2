import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010376749180,[],[[29393539598700000,7,3,4],[116368197186150000,2,6,7],[23516713016000000,7,7,8],[238161079480800000,6,8],[11529721310000000,1,0],[11529721310000000,1,1],[11529721310000000,1,2],[11529721310000000,1,3],[11529721310000000,1,4],[11529721310000000,1,5],[11529721310000000,1,6],[11529721310000000,1,7],[11529721310000000,1,8]]⟩
def wire : List Int := (([9,7,-21290228529397,26,0,0,0,2391987543985,0,0,1,1,0,2390834571854,0,1,0,1152972131,2,1,0,2390834571854,0,1,0,1152972131,3,2,1,2389681599723,0,2,2,2305944262,1,2305944262,5,2,1,3195679305653,0,1,1,-1609689467598,7,3,1,3925102760248] ++ ([0,2,5,-2188270363785,3,-4606263481575,15,4,1,254019401522,0,1,7,14684333434904,23,4,1,6863303747987,0,1,7,-11752803950956,31,5,1,3192220389261,0,2,23,18355416793630,15,-14691004938695,47,5,1,252866429391,0,1,15,5764860655,63,6,1,3191067417130,0,2,47,-17629205926434] ++ [31,6917832786,95,6,1,863703473407,0,1,31,13971101495124,127,7,1,862550501276,0,2,95,8070804917,63,16299618410978,191,7,1,2581099185110,0,1,63,4269777624140,255,8,1,252582269256,0,2,191,18628135326832,127,4879745856160,261,3,1,2943097036397,0,1,5,757746807768,263,4])) ++ ([1,3672520490992,0,2,261,-2917693818380,7,1010329077024,271,5,1,1437132266,0,2,263,18355416793630,15,1262911346280,279,5,1,6610721478731,0,2,263,-14691004938695,23,1262911346280,287,6,1,2939638120005,0,3,279,22026500152356,271,-17629205926434,31,1515493615536,303,6,1,284160135,0,2,271,6917832786] ++ ([47,1515493615536,319,7,1,2938485147874,0,3,303,-20567406914173,287,8070804917,63,1768075884792,351,7,1,611121204151,0,2,287,16299618410978,95,1768075884792,383,8,1,609968232020,0,3,351,9223777048,319,18628135326832,127,2020658154048,447,8,1,2328516915854,0,2,319,4879745856160,191,2020658154048,511,9] ++ [1,0,0,3,447,20956652242686,383,5489714088180,255,2273240423304])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447,511],26,511,-21290228529397,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2391987543985,0,14901800549627,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,2390834571854,0,14900647577496,[(0, 1152972131)],[1,3,5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447,511]⟩] [⟨2,2390834571854,0,14900647577496,[(0, 1152972131)],[2,3,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,2389681599723,0,14898341633234,[(2, 2305944262),(1, 2305944262)],[3,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3195679305653,0,17316334751024,[(1, -1609689467598)],[5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3925102760248,0,19504605114809,[(5, -2188270363785),(3, -4606263481575)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,254019401522,0,4820271679905,[(7, 14684333434904)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6863303747987,0,39487575373135,[(7, -11752803950956)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3192220389261,0,21132158579505,[(23, 18355416793630),(15, -14691004938695)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,252866429391,0,5065936116375,[(15, 5764860655)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3191067417130,0,23452604690442,[(47, -17629205926434),(31, 6917832786)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,863703473407,0,7161057084381,[(31, 13971101495124)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,862550501276,0,7152986279464,[(95, 8070804917),(63, 16299618410978)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,2581099185110,0,20901375750136,[(63, 4269777624140)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,252582269256,0,2273240423304,[(191, 18628135326832),(127, 4879745856160)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,2943097036397,0,18995083308875,[(5, 757746807768)],[261,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,3672520490992,0,21912777127255,[(261, -2917693818380),(7, 1010329077024)],[263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1437132266,0,3557360333625,[(263, 18355416793630),(15, 1262911346280)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,6610721478731,0,43825056428562,[(263, -14691004938695),(23, 1262911346280)],[279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2939638120005,0,21798556276206,[(279, 22026500152356),(271, -17629205926434),(31, 1515493615536)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,284160135,0,3550442500839,[(271, 6917832786),(47, 1515493615536)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,2938485147874,0,24117849415012,[(303, -20567406914173),(287, 8070804917),(63, 1768075884792)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,611121204151,0,5498937865228,[(287, 16299618410978),(95, 1768075884792)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,609968232020,0,5489714088180,[(351, 9223777048),(319, 18628135326832),(127, 2020658154048)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,2328516915854,0,20956652242686,[(319, 4879745856160),(191, 2020658154048)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 20956652242686),(383, 5489714088180),(255, 2273240423304)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 152, 156509977742634),(24, 48, -879211490203725),(23, 80, -400608768452134),(22, 26, -128133456474976),(21, 39, -906528203984976),(20, 10, -82718427456966),(19, 20, -414602509835067),(18, 7, -266007625528826),(17, 7, -54510526441946),(16, 4, -98900826382211),(15, 1, -22141018217096),(14, 24, -63323968464131),(13, 9, -181179297995421),(12, 15, -122994076252598),(11, 6, -50131770168221),(10, 9, -219607296612681),(9, 3, -32802806691130),(8, 6, -133958379138965),(7, 3, -112131513430675),(6, 3, -32820101273095),(5, 3, -76873101577807),(4, 1, -22898765024864),(3, 2, -42573539226008),(2, 1, -21289075557266),(1, 1, -21289075557266),(0, 1, -21290228529397)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,43,[]⟩,⟨5,45,[]⟩]
def batchB002 : List Choice := [⟨7,33,[]⟩,⟨15,22,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,2,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨261,13,[]⟩]
def batchB013 : List Choice := [⟨263,8,[]⟩,⟨271,4,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,1,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB013))⟩
end NOTTKernel.R10393

namespace NOTTKernel.R10393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10393

namespace NOTTKernel.R10393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10393

namespace NOTTKernel.R10393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10393

namespace NOTTKernel.R10393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10393

namespace NOTTKernel.R10393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10393

namespace NOTTKernel.R10393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10393

namespace NOTTKernel.R10393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB013))
end NOTTKernel.R10393

namespace NOTTKernel.R10393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10393
