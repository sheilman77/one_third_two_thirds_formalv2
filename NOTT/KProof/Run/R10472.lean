import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,47,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043566383647,[],[[36701116172600000,7,6,7],[30727058117250000,7,7,8],[16285912855080000000,32,8,200,1849,9245,3],[48407092940000000,1,0],[48407092940000000,1,1],[48407092940000000,1,2],[48407092940000000,1,3],[48407092940000000,1,4],[48407092940000000,1,5],[48407092940000000,1,6],[48407092940000000,1,7],[48407092940000000,1,8]]⟩
def wire : List Int := (([9,7,-27503320832027,23,0,0,0,3300748954660,0,0,1,1,0,3295908245366,0,1,0,4840709294,2,1,0,3295908245366,0,1,0,4840709294,3,2,1,3291067536072,0,2,2,9681418588,1,9681418588,5,2,1,3291067536072,0,1,1,9681418588,7,3,1,3286226826778] ++ [0,2,5,14522127882,3,14522127882,15,4,1,4045107146989,0,1,7,-3035521280844,23,4,1,3281386117484,0,1,7,19362837176,31,5,1,4040266437695,0,2,23,-3794401601055,15,24203546470,47,5,1,4952472680165,0,1,15,-4536827665880,63,6,1,4947631970871,0,2,47,29044255764]) ++ ([31,-5444193199056,127,7,1,360473401848,0,1,63,32110109983161,175,6,1,4781316746902,0,1,47,1026935599578,191,7,1,4776476037608,0,2,175,33884965058,63,1198091532841,255,8,1,189317468585,0,2,191,36697268552184,127,1369247466104,271,5,1,3855789678404,0,1,15,946587342925,287,6] ++ ([1,3850948969110,0,2,271,29044255764,31,1135904811510,303,6,1,4763155211580,0,2,271,-5444193199056,47,1135904811510,319,7,1,4758314502286,0,3,303,33884965058,287,-6351558732232,63,1325222280095,383,8,1,171155933263,0,2,319,36697268552184,127,1514539748680,431,7,1,4591999278317,0,2,303,1198091532841] ++ [175,1325222280095,447,8,1,4587158569023,0,3,431,38725674352,319,1369247466104,191,1514539748680,511,9,1,0,0,3,447,41284427121207,383,1540403399367,255,1703857217265])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511],23,511,-27503320832027,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3300748954660,0,25974865424037,[],[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] [⟨1,3295908245366,0,25970024714743,[(0, 4840709294)],[1,3,5,7,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,3295908245366,0,25970024714743,[(0, 4840709294)],[2,3,7,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨3,3291067536072,0,25960343296155,[(2, 9681418588),(1, 9681418588)],[3,7,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3291067536072,0,25960343296155,[(1, 9681418588)],[5,7,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3286226826778,0,25945821168273,[(5, 14522127882),(3, 14522127882)],[7,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4045107146989,0,29745063478622,[(7, -3035521280844)],[15,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3281386117484,0,25926458331097,[(7, 19362837176)],[23,31,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4040266437695,0,29720859932152,[(23, -3794401601055),(15, 24203546470)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4952472680165,0,35194097386972,[(15, -4536827665880)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4947631970871,0,35165053131208,[(47, 29044255764),(31, -5444193199056)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,360473401848,0,3054943148047,[(63, 32110109983161)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4781316746902,0,38435010734507,[(47, 1026935599578)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4776476037608,0,38401125769449,[(175, 33884965058),(63, 1198091532841)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,189317468585,0,1703857217265,[(191, 36697268552184),(127, 1369247466104)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3855789678404,0,31915157475083,[(15, 946587342925)],[271,287,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,3850948969110,0,31886113219319,[(271, 29044255764),(31, 1135904811510)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4763155211580,0,38271556916609,[(271, -5444193199056),(47, 1135904811510)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4758314502286,0,38237671951551,[(303, 33884965058),(287, -6351558732232),(63, 1325222280095)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,171155933263,0,1540403399367,[(319, 36697268552184),(127, 1514539748680)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,4591999278317,0,41323152795559,[(303, 1198091532841),(175, 1325222280095)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,4587158569023,0,41284427121207,[(431, 38725674352),(319, 1369247466104),(191, 1514539748680)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 41284427121207),(383, 1540403399367),(255, 1703857217265)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,175,191,255,271,287,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(22, 99, 465742232265210),(21, 45, -1502064025154946),(20, 9, -297649227007041),(19, 33, 18731138530740),(18, 24, -841702522359903),(17, 6, -206754373274145),(16, 9, -266991798858531),(15, 3, -88689631542546),(14, 21, 4661584693425),(13, 12, -414097223027826),(12, 3, -102059069770227),(11, 9, -33931642099893),(10, 9, -322922631948342),(9, 3, -105139876568961),(8, 6, -185204728952337),(7, 3, -82364741217261),(6, 3, -91529393571321),(5, 3, -82422829728789),(4, 1, -27488798704145),(3, 2, -54977597408290),(2, 1, -27498480122733),(1, 1, -27498480122733),(0, 1, -27503320832027)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10472

namespace NOTTKernel.R10472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10472

namespace NOTTKernel.R10472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10472

namespace NOTTKernel.R10472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10472

namespace NOTTKernel.R10472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10472

namespace NOTTKernel.R10472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10472

namespace NOTTKernel.R10472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,47,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10472
