import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009071536860,[],[[257516656594400000,3,5,6,5],[35568160292040000,7,7,8],[3868017404852000000,27,9418],[10079485400000000,1,0],[10079485400000000,1,1],[10079485400000000,1,2],[10079485400000000,1,3],[10079485400000000,1,4],[10079485400000000,1,5],[10079485400000000,1,6],[10079485400000000,1,7],[10079485400000000,1,8]]⟩
def wire : List Int := (([9,6,-33423651308802,26,0,0,0,3877088941710,-23208104429112,0,1,1,0,3876080993170,-23208104429112,1,0,1007948540,2,1,1,3876080993170,0,1,0,1007948540,3,2,1,3875073044630,0,2,2,2015897080,1,2015897080,5,2,1,3875073044630,-23208104429112,1,1,2015897080,7,3,1,4113555586723] ++ ([0,2,5,-715447626279,3,-715447626279,9,2,1,3875073044630,-23208104429112,1,1,2015897080,11,3,1,3874065096090,0,2,9,3023845620,3,3023845620,13,3,1,3874065096090,-23208104429112,2,9,3023845620,5,3023845620,15,4,1,4112547638183,0,3,13,-953930168372,11,-953930168372,7,4031794160,23,4] ++ [1,4112547638183,0,1,7,4031794160,31,5,1,4995586313702,0,2,23,-4415193377595,15,-4415193377595,39,4,1,1297890581607,0,1,7,11262660020464,47,5,1,1296882633067,0,2,39,5039742700,15,14078325025580,55,5,1,1296882633067,0,2,39,5039742700,23,14078325025580,63,6,1,2179921308586])) ++ ([0,3,55,-5298232053114,47,-5298232053114,31,16893990030696,95,6,1,7569744931106,0,1,31,-15444951704424,127,7,1,4754079925990,0,2,95,19709655035812,63,-18019110321828,223,7,1,3127874329304,0,1,95,31093094212614,255,8,1,312209324188,0,2,223,22525320040928,127,35534964814416,287,6,1,4683376989514] ++ ([0,1,31,1873255945128,319,7,1,1867711984398,0,2,287,19709655035812,63,2185465269316,351,7,1,7257535606918,0,2,287,-18019110321828,95,2185465269316,383,8,1,4441870601802,0,3,351,22525320040928,319,-20593268939232,127,2497674593504,479,8,1,2815665005116,0,2,351,35534964814416,223,2497674593504,511,9] ++ [1,0,0,3,479,25340985046044,383,39976835416218,255,2809883917692])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,287,319,351,383,479,511],26,511,-33423651308802,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3877088941710,-23208104429112,25582782339671,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,287,319,351,383,479,511]⟩] (HAppend.hAppend [⟨1,3876080993170,-23208104429112,25581774391131,[(0, 1007948540)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,287,319,351,383,479,511]⟩] [⟨2,3876080993170,0,25581774391131,[(0, 1007948540)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,287,319,351,383,479,511]⟩])) (HAppend.hAppend [⟨3,3875073044630,0,25579758494051,[(2, 2015897080),(1, 2015897080)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,287,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3875073044630,-23208104429112,25579758494051,[(1, 2015897080)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,287,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4113555586723,0,26295206120330,[(5, -715447626279),(3, -715447626279)],[7,15,23,31,39,47,55,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3875073044630,-23208104429112,28154925059994,[(1, 2015897080)],[9,11,13,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3874065096090,0,28151901214374,[(9, 3023845620),(3, 3023845620)],[11,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3874065096090,-23208104429112,28151901214374,[(9, 3023845620),(5, 3023845620)],[13,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4112547638183,0,29105831382746,[(13, -953930168372),(11, -953930168372),(7, 4031794160)],[15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4112547638183,0,29105831382746,[(7, 4031794160)],[23,31,55,63,95,127,223,255,287,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4995586313702,0,37219728440976,[(23, -4415193377595),(15, -4415193377595)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,1297890581607,0,15032546099866,[(7, 11262660020464)],[39,47,55,63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1296882633067,0,15027506357166,[(39, 5039742700),(15, 14078325025580)],[47,63,127,255,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1296882633067,0,15027506357166,[(39, 5039742700),(23, 14078325025580)],[55,63,127,255,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,2179921308586,0,20325738410280,[(55, -5298232053114),(47, -5298232053114),(31, 16893990030696)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,7569744931106,0,56428298171234,[(31, -15444951704424)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,4754079925990,0,38344848732108,[(95, 19709655035812),(63, -18019110321828)],[127,255,383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨18,3127874329304,0,25335203958620,[(95, 31093094212614)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,312209324188,0,2809883917692,[(223, 22525320040928),(127, 35534964814416)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,4683376989514,0,39093221512798,[(31, 1873255945128)],[287,319,351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,1867711984398,0,19383566476986,[(287, 19709655035812),(63, 2185465269316)],[319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,7257535606918,0,60875949860460,[(287, -18019110321828),(95, 2185465269316)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4441870601802,0,39976835416218,[(351, 22525320040928),(319, -20593268939232),(127, 2497674593504)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,2815665005116,0,25340985046044,[(351, 35534964814416),(223, 2497674593504)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 25340985046044),(383, 39976835416218),(255, 2809883917692)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,287,319,351,383,479]⟩
def initial : Sparse.Cells := [(25, 183, 395536230931032),(24, 33, -617736702459165),(23, 100, -3770419846564038),(22, 22, -1173892860639930),(21, 39, -815063723322014),(20, 11, -404611240458613),(19, 50, -190737464071617),(18, 11, -253087488264931),(17, 39, -1571292124019118),(16, 11, -595111524603685),(15, 28, -688451715798181),(14, 6, -128766280788054),(13, 11, -230232324589824),(12, 3, -68620245206991),(11, 11, -425217055855021),(10, 3, -102396129885903),(9, 8, -274253798815573),(8, 2, -113251416093348),(7, 3, -100252810852686),(6, 1, -56628731892294),(5, 3, -102408225268383),(4, 1, -56628731892294),(3, 2, -66841254926364),(2, 1, -33422643360262),(1, 1, -56630747789374),(0, 1, -56631755737914)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,45,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,22,[]⟩,⟨11,5,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨39,13,[10,11]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,3,[1,2]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06255

namespace NOTTKernel.R06255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06255

namespace NOTTKernel.R06255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06255

namespace NOTTKernel.R06255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06255

namespace NOTTKernel.R06255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06255

namespace NOTTKernel.R06255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06255

namespace NOTTKernel.R06255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06255

namespace NOTTKernel.R06255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06255
