import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004349103561,[],[[66340637586950000,2,1,2],[21335514271540000,7,4,5],[223017198979900000,4,5,6],[16561735364550000,7,6,7],[13264775431140000,7,7,8],[132681275173900000,6,8],[4832337290000000,1,0],[4832337290000000,1,1],[4832337290000000,1,2],[4832337290000000,1,3],[4832337290000000,1,4],[4832337290000000,1,5],[4832337290000000,1,6],[4832337290000000,1,7],[4832337290000000,1,8]]⟩
def wire : List Int := (([9,7,-10063660503112,30,0,0,0,1331161855296,0,0,1,1,0,1330678621567,0,1,0,483233729,2,1,0,3865869828,0,1,0,1327295985468,3,2,1,3382636099,0,2,2,966467458,1,2654591970936,5,2,1,3110097718830,0,1,1,-3558838194526,7,3,1,2475452461439] ++ ([0,2,5,1903935772173,3,-7416209476020,15,4,1,2474969227710,0,1,7,1932934916,31,5,1,384638812952,0,1,15,10451652073790,39,4,1,2215992144208,0,1,7,1037841268924,47,5,1,2215508910479,0,2,39,2416168645,15,1297301586155,63,6,1,125178495721,0,2,47,12541982488548] ++ [31,1556761903386,95,6,1,384155579224,0,1,31,2899402368,127,7,1,124695261993,0,2,95,1816222220617,63,3382636096,159,6,1,384155579224,0,1,31,2899402368,191,7,1,124695261993,0,2,159,1816222220617,63,3382636096,223,7,1,383672345496,0,2,159,3382636096,95,3382636096])) ++ (([255,8,1,124212028265,0,3,223,2075682537848,191,3865869824,127,3865869824,261,3,1,2985885690565,0,1,5,372636084795,263,4,1,2351240433174,0,2,261,2538581029564,7,496848113060,271,5,1,2350757199445,0,2,263,2416168645,15,621060141325,287,6,1,260426784687,0,2,271,12541982488548] ++ [31,745272169590,295,5,1,2091780115943,0,2,263,1297301586155,39,621060141325,303,6,1,2091296882214,0,3,295,2899402374,271,1556761903386,47,745272169590,319,7,1,966467456,0,3,303,14632312903306,287,1816222220617,63,869484197855,351,7,1,259943550959,0,2,287,3382636096,95,869484197855,383,8]) ++ ([1,483233728,0,3,351,2075682537848,319,3865869824,127,993696226120,415,7,1,259943550959,0,2,287,3382636096,159,869484197855,447,8,1,483233728,0,3,415,2075682537848,319,3865869824,191,993696226120,479,8,1,259460317231,0,3,415,3865869824,351,3865869824,223,993696226120,511,9,1,0] ++ [0,4,479,2335142855079,447,4349103552,383,4349103552,255,1117908254385])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,261,263,271,287,295,303,319,351,383,415,447,479,511],30,511,-10063660503112,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1331161855296,0,6800099060229,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,261,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,1330678621567,0,8126428578239,[(0, 483233729)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,261,263,271,287,295,303,319,351,383,415,447,479,511]⟩] [⟨2,3865869828,0,5472803074761,[(0, 1327295985468)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3382636099,0,5471836607303,[(2, 966467458),(1, 2654591970936)],[3,7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3110097718830,0,14791981855496,[(1, -3558838194526)],[5,7,15,31,39,47,63,95,127,159,191,223,255,261,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2475452461439,0,12888046083323,[(5, 1903935772173),(3, -7416209476020)],[7,15,31,39,47,63,95,127,159,191,223,255,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2474969227710,0,12886113148407,[(7, 1932934916)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,384638812952,0,2434461074617,[(15, 10451652073790)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2215992144208,0,13422097828424,[(7, 1037841268924)],[39,47,63,127,191,255,295,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,2215508910479,0,13419681659779,[(39, 2416168645),(15, 1297301586155)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,125178495721,0,877699171231,[(47, 12541982488548),(31, 1556761903386)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,384155579224,0,2814267550289,[(31, 2899402368)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,124695261993,0,998045329672,[(95, 1816222220617),(63, 3382636096)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,384155579224,0,2814267550289,[(31, 2899402368)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,124695261993,0,998045329672,[(159, 1816222220617),(63, 3382636096)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,383672345496,0,3193590792233,[(159, 3382636096),(95, 3382636096)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,124212028265,0,1117908254385,[(223, 2075682537848),(191, 3865869824),(127, 3865869824)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2985885690565,0,16907416880750,[(5, 372636084795)],[261,263,271,287,295,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,2351240433174,0,14368835851186,[(261, 2538581029564),(7, 496848113060)],[263,271,287,295,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2350757199445,0,14366419682541,[(263, 2416168645),(15, 621060141325)],[271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,260426784687,0,1824437193993,[(271, 12541982488548),(31, 745272169590)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2091780115943,0,14643427279056,[(263, 1297301586155),(39, 621060141325)],[295,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2091296882214,0,14640527876682,[(295, 2899402374),(271, 1556761903386),(47, 745272169590)],[303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,966467456,0,8214973376,[(303, 14632312903306),(287, 1816222220617),(63, 869484197855)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,259943550959,0,2080031641400,[(287, 3382636096),(95, 869484197855)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,483233728,0,4349103552,[(351, 2075682537848),(319, 3865869824),(127, 993696226120)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,259943550959,0,2080031641400,[(287, 3382636096),(159, 869484197855)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,483233728,0,4349103552,[(415, 2075682537848),(319, 3865869824),(191, 993696226120)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,259460317231,0,2335142855079,[(415, 3865869824),(351, 3865869824),(223, 993696226120)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 2335142855079),(447, 4349103552),(383, 4349103552),(255, 1117908254385)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,261,263,271,287,295,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(29, 190, 116229479269414),(28, 32, -62001785598118),(27, 64, 55375775915081),(26, 13, -22717356934232),(25, 64, 55375775915081),(24, 13, -22717356934232),(23, 39, 54662089026928),(22, 20, -240155107462744),(21, 7, -84443307419821),(20, 10, -14034607129570),(19, 7, -92730574091885),(18, 4, -51914736002779),(17, 1, -13249379379114),(16, 30, -41338791211364),(15, 6, -22629761701798),(14, 12, -15627952806215),(13, 3, -11325028759187),(12, 12, -15627952806215),(11, 3, -11325028759187),(10, 9, -9782034433743),(9, 6, -78370488108898),(8, 3, -39580958185637),(7, 3, -11333726966291),(6, 3, -42688683187661),(5, 3, -42694481992409),(4, 1, -13622015463909),(3, 2, -16143983348633),(2, 1, -8736364517644),(1, 1, -10063177269383),(0, 1, -10063660503112)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,22,[4,5,11,12,16,17,21]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,4,[]⟩,⟨95,8,[2,3,7]⟩,⟨127,3,[1]⟩,⟨159,8,[2,3,7]⟩,⟨191,3,[1]⟩,⟨223,3,[2]⟩,⟨255,2,[1]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10531

namespace NOTTKernel.R10531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10531

namespace NOTTKernel.R10531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10531

namespace NOTTKernel.R10531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10531

namespace NOTTKernel.R10531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10531

namespace NOTTKernel.R10531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10531

namespace NOTTKernel.R10531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10531
