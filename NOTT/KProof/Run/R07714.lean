import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062123873436,[],[[50000000000000000,7,5,6],[149227356501000000000,5,6,8],[242538632174950000000,26,8,20,177],[69026526040000000,1,0],[69026526040000000,1,1],[69026526040000000,1,2],[69026526040000000,1,3],[69026526040000000,1,4],[69026526040000000,1,5],[69026526040000000,1,6],[69026526040000000,1,7],[69026526040000000,1,8]]⟩
def wire : List Int := (([9,1,-41658695740082,24,0,0,0,4912896516935,0,0,1,1,1,4905993864331,0,1,0,6902652604,2,1,1,4905993864331,0,1,0,6902652604,3,2,1,4899091211727,0,2,2,13805305208,1,13805305208,5,2,1,4899091211727,0,1,1,13805305208,7,3,1,4892188559123] ++ [0,2,5,20707957812,3,20707957812,15,4,1,6277263263020,0,1,7,-5540298815588,23,4,1,4885285906519,0,1,7,27610610416,31,5,1,6270360610416,0,2,23,-6925373519485,15,34513263020,47,5,1,27610610416,0,1,15,31248263263020,63,6,1,20707957812,0,2,47,41415915624]) ++ ([31,37497915915624,79,5,1,10971905897414,0,1,15,-23473213171970,95,6,1,10965003244810,0,2,79,41415915624,31,-28167855806364,111,6,1,4722253244810,0,2,79,37497915915624,47,-28167855806364,127,7,1,4715350592206,0,3,111,48318568228,95,43747568568228,63,-32862498440758,151,5,1,4878383253915,0,1] ++ ([23,34513263020,159,6,1,6263457957812,0,2,151,-8310448223382,31,41415915624,191,7,1,13805305208,0,2,159,43747568568228,63,48318568228,223,7,1,10958100592206,0,2,159,-32862498440758,95,48318568228,255,8,1,4708447939602,0,3,223,49997221220832,191,-37557141075152,127,55221220832,351,7,1,6256555305208] ++ [0,1,95,32959135577214,383,8,1,6902652604,0,2,351,49997221220832,127,37667583516816,479,8,1,6249652652604,0,2,351,55221220832,223,37667583516816,511,9,1,0,0,3,479,56246873873436,383,62123873436,255,42376031456418])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511],24,511,-41658695740082,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4912896516935,0,30658005228174,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] [⟨1,4905993864331,0,30651102575570,[(0, 6902652604)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,4905993864331,0,30651102575570,[(0, 6902652604)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨3,4899091211727,0,30637297270362,[(2, 13805305208),(1, 13805305208)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4899091211727,0,30637297270362,[(1, 13805305208)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4892188559123,0,30616589312550,[(5, 20707957812),(3, 20707957812)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6277263263020,0,36156888128138,[(7, -5540298815588)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4885285906519,0,35439751345633,[(7, 27610610416)],[23,31,63,95,127,151,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,6270360610416,0,42365124865118,[(23, -6925373519485),(15, 34513263020)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,27610610416,0,4908624865118,[(15, 31248263263020)],[47,63,111,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,20707957812,0,4867208949494,[(47, 41415915624),(31, 37497915915624)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,10971905897414,0,75275941874104,[(15, -23473213171970)],[79,95,111,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,10965003244810,0,81477275958480,[(79, 41415915624),(31, -28167855806364)],[95,127,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4722253244810,0,37778025958480,[(79, 37497915915624),(47, -28167855806364)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,4715350592206,0,37729707390252,[(111, 48318568228),(95, 43747568568228),(63, -32862498440758)],[127,255,383,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4878383253915,0,40256010726112,[(23, 34513263020)],[151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6263457957812,0,48566458949494,[(151, -8310448223382),(31, 41415915624)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,13805305208,0,4818890381266,[(159, 43747568568228),(63, 48318568228)],[191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10958100592206,0,92373252677250,[(159, -32862498440758),(95, 48318568228)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,4708447939602,0,42376031456418,[(223, 49997221220832),(191, -37557141075152),(127, 55221220832)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨20,6256555305208,0,50059345094268,[(95, 32959135577214)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,6902652604,0,62123873436,[(351, 49997221220832),(127, 37667583516816)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,6249652652604,0,56246873873436,[(351, 55221220832),(223, 37667583516816)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 56246873873436),(383, 62123873436),(255, 42376031456418)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(23, 120, 807540774037758),(22, 27, -1091823719446833),(21, 33, 72344915963091),(20, 9, -371057366664093),(19, 60, -2236257992269740),(18, 18, -1399279847072916),(17, 18, -151630184355144),(16, 9, -436262641361127),(15, 3, -124665467853066),(14, 24, -910594712763888),(13, 6, -231630141239346),(12, 9, -667689586859019),(11, 3, -211892375436048),(10, 9, -109530527222121),(9, 3, -47727946131078),(8, 6, -286914324331659),(7, 3, -124769007642126),(6, 3, -141472735920138),(5, 3, -124851839473374),(4, 1, -41637987782270),(3, 2, -83275975564540),(2, 1, -41651793087478),(1, 1, -41651793087478),(0, 1, -41658695740082)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,59,[]⟩]
def batchB001 : List Choice := [⟨2,44,[]⟩,⟨3,26,[]⟩,⟨5,21,[]⟩]
def batchB004 : List Choice := [⟨7,16,[]⟩,⟨15,16,[]⟩,⟨23,5,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R07714

namespace NOTTKernel.R07714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07714

namespace NOTTKernel.R07714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07714

namespace NOTTKernel.R07714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07714

namespace NOTTKernel.R07714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07714

namespace NOTTKernel.R07714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07714

namespace NOTTKernel.R07714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07714

namespace NOTTKernel.R07714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R07714

namespace NOTTKernel.R07714
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07714
