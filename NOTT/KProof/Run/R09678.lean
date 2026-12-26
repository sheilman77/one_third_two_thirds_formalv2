import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,127,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021661663779,[],[[46697115064310000,7,7,8],[53302884935690000000,32,8,100,997,9970,5],[24068515310000000,1,0],[24068515310000000,1,1],[24068515310000000,1,2],[24068515310000000,1,3],[24068515310000000,1,4],[24068515310000000,1,5],[24068515310000000,1,6],[24068515310000000,1,7],[24068515310000000,1,8]]⟩
def wire : List Int := (([9,7,-49779628270593,23,0,0,0,5351950157347,0,0,1,1,0,5349543305816,0,1,0,2406851531,2,1,0,5349543305816,0,1,0,2406851531,3,2,1,5347136454285,0,2,2,4813703062,1,4813703062,5,2,1,5347136454285,0,1,1,4813703062,7,3,1,6505386397678] ++ [0,2,5,-3474749830179,3,-3474749830179,11,3,1,5344729602754,0,1,3,7220554593,15,4,1,6502979546147,0,2,11,-4632999773572,7,9627406124,21,3,1,5344729602754,0,1,5,7220554593,23,4,1,6502979546147,0,2,21,-4632999773572,7,9627406124,31,5,1,6500572694616,0,2]) ++ ([23,12034257655,15,12034257655,47,5,1,6500572694616,0,1,15,12034257655,63,6,1,6498165843085,0,2,47,14441109186,31,14441109186,127,7,1,6495758991554,0,1,63,16847960717,255,8,1,662983838669,0,1,127,46662201223080,263,4,1,5842402559009,0,1,7,2651935354676,271,5] ++ ([1,5839995707478,0,2,263,12034257655,15,3314919193345,279,5,1,5839995707478,0,2,263,12034257655,23,3314919193345,287,6,1,5837588855947,0,3,279,14441109186,271,14441109186,31,3977903032014,303,6,1,5837588855947,0,2,271,14441109186,47,3977903032014,319,7,1,5835182004416,0,3,303,16847960717] ++ [287,16847960717,63,4640886870683,383,8,1,5832775152885,0,2,319,19254812248,127,5303870709352,511,9,1,0,0,2,383,52494976375965,255,5966854548021])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,263,271,279,287,303,319,383,511],23,511,-49779628270593,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5351950157347,0,48053820434273,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] [⟨1,5349543305816,0,48051413582742,[(0, 2406851531)],[1,3,5,7,11,15,21,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,5349543305816,0,48051413582742,[(0, 2406851531)],[2,3,7,11,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (HAppend.hAppend [⟨3,5347136454285,0,48046599879680,[(2, 4813703062),(1, 4813703062)],[3,7,11,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5347136454285,0,48046599879680,[(1, 4813703062)],[5,7,15,21,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6505386397678,0,52682006504783,[(5, -3474749830179),(3, -3474749830179)],[7,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5344729602754,0,48039379325087,[(3, 7220554593)],[11,15,31,47,63,127,255,271,287,303,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6502979546147,0,52672379098659,[(11, -4632999773572),(7, 9627406124)],[15,31,47,63,127,255,271,287,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5344729602754,0,48039379325087,[(5, 7220554593)],[21,23,31,63,127,255,279,287,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6502979546147,0,52672379098659,[(21, -4632999773572),(7, 9627406124)],[23,31,63,127,255,279,287,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6500572694616,0,52660344841004,[(23, 12034257655),(15, 12034257655)],[31,63,127,255,287,319,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6500572694616,0,52660344841004,[(15, 12034257655)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6498165843085,0,52645903731818,[(47, 14441109186),(31, 14441109186)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,6495758991554,0,52629055771101,[(63, 16847960717)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,662983838669,0,5966854548021,[(127, 46662201223080)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5842402559009,0,52557554515771,[(7, 2651935354676)],[263,271,279,287,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5839995707478,0,52545520258116,[(263, 12034257655),(15, 3314919193345)],[271,287,303,319,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5839995707478,0,52545520258116,[(263, 12034257655),(23, 3314919193345)],[279,287,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5837588855947,0,52531079148930,[(279, 14441109186),(271, 14441109186),(31, 3977903032014)],[287,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,5837588855947,0,52531079148930,[(271, 14441109186),(47, 3977903032014)],[303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5835182004416,0,52514231188213,[(303, 16847960717),(287, 16847960717),(63, 4640886870683)],[319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,5832775152885,0,52494976375965,[(319, 19254812248),(127, 5303870709352)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 52494976375965),(255, 5966854548021)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,255,263,271,279,287,303,319,383]⟩
def initial : Sparse.Cells := [(22, 79, 183103844824096),(21, 65, -3215354221059465),(20, 51, -2540068227065463),(19, 13, -652127681093232),(18, 24, -1202778285908706),(17, 7, -352600664383308),(16, 8, -403683932124942),(15, 3, -151785666574509),(14, 14, -97251362226458),(13, 14, -750522179349578),(12, 14, -750758050799616),(11, 5, -268448793001848),(10, 9, -482511433326372),(9, 4, -214110777355144),(8, 1, -49765187161407),(7, 5, -268508964290123),(6, 2, -99530374322814),(5, 3, -159741472638537),(4, 1, -49772407716000),(3, 2, -99544815432000),(2, 1, -49777221419062),(1, 1, -49777221419062),(0, 1, -49779628270593)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,1,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09678

namespace NOTTKernel.R09678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09678

namespace NOTTKernel.R09678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09678

namespace NOTTKernel.R09678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09678

namespace NOTTKernel.R09678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09678

namespace NOTTKernel.R09678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09678

namespace NOTTKernel.R09678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09678
