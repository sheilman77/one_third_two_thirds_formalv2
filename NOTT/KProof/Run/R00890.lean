import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050410744831,[],[[49925697573320000,7,4,5],[2387274312364000000000,5,5,7],[743024266750000,25,6,20000,159707],[130264772248400000000,25,7,20,173],[63013431040000000,1,0],[63013431040000000,1,1],[63013431040000000,1,2],[63013431040000000,1,3],[63013431040000000,1,4],[63013431040000000,1,5],[63013431040000000,1,6],[63013431040000000,1,7]]⟩
def wire : List Int := (([8,4,-21286604135654,23,0,0,0,2670566675134,0,0,1,1,1,2664265332030,0,1,0,6301343104,2,1,1,6292442857579,0,1,0,-3621876182445,3,2,1,6286141514475,0,2,2,12602686208,1,-7243752364890,5,2,1,2657963988926,0,1,1,12602686208,7,3,1,6279840171371] ++ [0,2,5,-10865628547335,3,18904029312,9,2,1,2657963988926,0,1,1,12602686208,11,3,1,6279840171371,0,2,9,-10865628547335,3,18904029312,13,3,1,2651662645822,0,2,9,18904029312,5,18904029312,15,4,1,6273538828267,0,3,13,-14487504729780,11,25205372416,7,25205372416,23,4]) ++ ([1,40065857751,0,1,7,24959097254480,31,5,1,33764514647,0,2,23,31506715520,15,31198871568100,34,2,1,6504162647079,0,1,2,-423439579000,35,3,1,6497861303975,0,2,34,18904029312,3,-635159368500,39,4,1,6491559960871,0,2,35,25205372416,7,-846879158000,43,4,1,6491559960871] ++ ([0,2,35,25205372416,11,-846879158000,47,5,1,6485258617767,0,3,43,31506715520,39,31506715520,15,-1058598947500,55,5,1,251785647251,0,2,39,31198871568100,23,-1058598947500,63,6,1,245484304147,0,3,55,37808058624,47,37438645881720,31,-1270318737000,95,6,1,12602686208,0,1,31,126970970634] ++ [127,7,1,224322475708,0,2,95,-1482038526500,63,148132799073,191,7,1,21161828439,0,1,63,1570257329956,255,8,1,0,0,2,191,169294627512,127,1794579805664])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,191,255],23,255,-21286604135654,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2670566675134,0,14583391701775,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,191,255]⟩] [⟨1,2664265332030,0,14577090358671,[(0, 6301343104)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,6292442857579,0,25461622935318,[(0, -3621876182445)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨3,6286141514475,0,25449020249110,[(2, 12602686208),(1, -7243752364890)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2657963988926,0,14564487672463,[(1, 12602686208)],[5,7,13,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6279840171371,0,25430116219798,[(5, -10865628547335),(3, 18904029312)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2657963988926,0,17169783117430,[(1, 12602686208)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6279840171371,0,31663589190314,[(9, -10865628547335),(3, 18904029312)],[11,15,31,43,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2651662645822,0,17150879088118,[(9, 18904029312),(5, 18904029312)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6273538828267,0,31638383817898,[(13, -14487504729780),(11, 25205372416),(7, 25205372416)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,40065857751,0,471018965318,[(7, 24959097254480)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,33764514647,0,439512249798,[(23, 31506715520),(15, 31198871568100)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6504162647079,0,33020340985920,[(2, -423439579000)],[34,35,39,43,47,55,63,127,191,255]⟩]) (HAppend.hAppend [⟨13,6497861303975,0,33001436956608,[(34, 18904029312),(3, -635159368500)],[35,39,43,47,55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6491559960871,0,32976231584192,[(35, 25205372416),(7, -846879158000)],[39,47,55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6491559960871,0,39209704554708,[(35, 25205372416),(11, -846879158000)],[43,47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6485258617767,0,39178197839188,[(43, 31506715520),(39, 31506715520),(15, -1058598947500)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,251785647251,0,1777360016092,[(39, 31198871568100),(23, -1058598947500)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,245484304147,0,1739551957468,[(55, 37808058624),(47, 37438645881720),(31, -1270318737000)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,12602686208,0,312541279164,[(31, 126970970634)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,224322475708,0,1794579805664,[(95, -1482038526500),(63, 148132799073)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,21161828439,0,169294627512,[(63, 1570257329956)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 169294627512),(127, 1794579805664)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(22, 91, 450459864909066),(21, 40, 213630089573522),(20, 51, 138534420146200),(19, 11, -1908264400502),(18, 40, 150819796375282),(17, 9, 5395528809902),(16, 20, -586410471412160),(15, 6, -167983742135254),(14, 6, -167983742135254),(13, 3, -80003267394118),(12, 1, -25331919897099),(11, 11, -3304945077476),(10, 3, -10638161620944),(9, 8, -242352276147892),(8, 2, -42497592154060),(7, 3, -85515453384384),(6, 1, -21267700106342),(5, 3, -85515453384384),(4, 1, -21267700106342),(3, 2, -53419932789331),(2, 1, -24908480318099),(1, 1, -21280302792550),(0, 1, -21286604135654)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,11,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,21,[1]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00890

namespace NOTTKernel.R00890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00890

namespace NOTTKernel.R00890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00890

namespace NOTTKernel.R00890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00890

namespace NOTTKernel.R00890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00890

namespace NOTTKernel.R00890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00890

namespace NOTTKernel.R00890
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00890
