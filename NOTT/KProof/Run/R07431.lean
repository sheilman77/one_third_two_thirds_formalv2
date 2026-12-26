import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,3,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004543951572,[],[[44986131576200000,0,1,2],[213087390811300000,0,3,4],[333731309501800000,0,4,5],[354714212312000000,0,5,6],[3004690783450000,2,1,2],[262305767300000,7,4,5],[6955569240100000,4,5,6],[18946473659300000000,25,6,20,157],[6491359390000000,1,0],[6491359390000000,1,1],[6491359390000000,1,2],[6491359390000000,1,3],[6491359390000000,1,4],[6491359390000000,1,5],[6491359390000000,1,6]]⟩
def wire : List Int := (([7,1,-6081755725449,27,0,0,0,383473424756,0,0,1,1,1,382824288817,0,1,0,649135939,2,1,1,322730473148,0,1,0,60742951608,3,2,1,333664601463,0,2,2,-21868256630,1,98319374708,5,2,1,447332622954,0,1,1,320844647488,7,3,1,398172935600] ++ ([0,2,5,147479062062,3,-193525002411,13,3,1,446683487015,0,1,5,1947407817,15,4,1,397523799661,0,2,13,196638749416,7,2596543756,19,3,1,300265278948,0,1,3,2231071875658,23,4,1,364773613085,0,2,19,-258033336548,7,2264471198173,31,5,1,364124477146,0,2] ++ [23,3245679695,15,166996612575,35,3,1,284626695447,0,1,3,3484426813066,39,4,1,349135029584,0,2,35,-258033336548,7,3533464719082,47,5,1,348485893645,0,2,39,3245679695,15,3582502625098,51,4,1,251227372932,0,2,35,2264471198173,19,196151624064,55,5,1,315735707069,0,3])) ++ ([51,-322541670685,39,2297870520688,23,245189530080,63,6,1,315086571130,0,3,55,3894815634,47,200395935090,31,294227436096,69,3,1,132246051824,0,1,5,4492401836510,71,4,1,83086364470,0,2,69,196638749416,7,4807488407640,77,4,1,131596915885,0,2,69,2596543756,13,4807488407640,79,5] ++ ([1,82437228531,0,3,77,245798436770,71,3245679695,15,5122574978770,87,5,1,49687041955,0,2,71,2297870520688,23,5122574978770,95,6,1,49037906016,0,3,87,3894815634,79,200395935090,31,5437661549900,103,5,1,34048458454,0,2,71,3582502625098,39,1575432855650,111,6,1,33399322515,0,3] ++ [103,3894815634,79,3631540531114,47,1890519426780,119,6,1,649135939,0,3,103,2331269843203,87,294227436096,55,1890519426780,127,7,1,0,0,4,119,4543951573,111,233795257605,95,343265342112,63,2205605997910])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,69,71,77,79,87,95,103,111,119,127],27,127,-6081755725449,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,383473424756,0,2514776282904,[],[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,69,71,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨1,382824288817,0,2574220962634,[(0, 649135939)],[1,3,5,7,13,15,19,23,31,35,39,47,51,55,63,69,71,77,79,87,95,103,111,119,127]⟩] [⟨2,322730473148,0,2454033331296,[(0, 60742951608)],[2,3,7,15,19,23,31,35,39,47,51,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,333664601463,0,2475901587926,[(2, -21868256630),(1, 98319374708)],[3,7,15,19,23,31,35,39,47,51,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,447332622954,0,2816905652399,[(1, 320844647488)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,398172935600,0,2669426590337,[(5, 147479062062),(3, -193525002411)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨6,446683487015,0,2863468795997,[(5, 1947407817)],[13,15,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,397523799661,0,2666830046581,[(13, 196638749416),(7, 2596543756)],[15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,300265278948,0,1768673331732,[(3, 2231071875658)],[19,23,31,51,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨9,364773613085,0,2140252908433,[(19, -258033336548),(7, 2264471198173)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,364124477146,0,2499833434006,[(23, 3245679695),(15, 166996612575)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,284626695447,0,1555089592341,[(3, 3484426813066)],[35,39,47,51,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,349135029584,0,1813122928889,[(35, -258033336548),(7, 3533464719082)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,348485893645,0,2124314684385,[(39, 3245679695),(15, 3582502625098)],[47,63,111,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,251227372932,0,1572521707668,[(35, 2264471198173),(19, 196151624064)],[51,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,315735707069,0,1895063378353,[(51, -322541670685),(39, 2297870520688),(23, 245189530080)],[55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,315086571130,0,2205605997910,[(55, 3894815634),(47, 200395935090),(31, 294227436096)],[63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,132246051824,0,743545706313,[(5, 4492401836510)],[69,71,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,83086364470,0,546906956897,[(69, 196638749416),(7, 4807488407640)],[71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨19,131596915885,0,789459713972,[(69, 2596543756),(13, 4807488407640)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,82437228531,0,543661277202,[(77, 245798436770),(71, 3245679695),(15, 5122574978770)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,49687041955,0,298771387669,[(71, 2297870520688),(23, 5122574978770)],[87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,49037906016,0,343265342112,[(87, 3894815634),(79, 200395935090),(31, 5437661549900)],[95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,34048458454,0,237690073239,[(71, 3582502625098),(39, 1575432855650)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,33399322515,0,233795257605,[(103, 3894815634),(79, 3631540531114),(47, 1890519426780)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,649135939,0,4543951573,[(103, 2331269843203),(87, 294227436096),(55, 1890519426780)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 4543951573),(111, 233795257605),(95, 343265342112),(63, 2205605997910)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,69,71,77,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(26, 120, 71542242319495),(25, 32, 36866470884599),(24, 28, 26194071365748),(23, 9, 4534929250365),(22, 28, 10114681786370),(21, 9, 10818421010782),(20, 10, -9474854727728),(19, 2, -2216089688321),(18, 4, -4674257263231),(17, 1, -1267860105512),(16, 32, -88515476892754),(15, 14, -28583626865159),(14, 4, -7699093468624),(13, 9, -22231136649755),(12, 5, -12997988265046),(11, 2, -5056814619141),(10, 9, -42206851137390),(9, 5, -19311678702589),(8, 2, -7563524493957),(7, 4, -23579387283576),(6, 1, -5758314534205),(5, 3, -18025501130055),(4, 1, -5760261942022),(3, 2, -12025668245273),(2, 1, -6021012773841),(1, 1, -6081106589510),(0, 1, -6081755725449)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,96,[]⟩]
def batchB001 : List Choice := [⟨2,73,[]⟩]
def batchB002 : List Choice := [⟨3,40,[]⟩,⟨5,31,[]⟩,⟨7,20,[]⟩]
def batchB005 : List Choice := [⟨13,20,[12,14,17]⟩,⟨15,13,[6,8,11]⟩,⟨19,25,[1,9,12,17,21,24]⟩,⟨23,5,[4]⟩,⟨31,5,[4]⟩,⟨35,8,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨51,3,[]⟩,⟨55,2,[]⟩]
def batchB015 : List Choice := [⟨63,1,[]⟩,⟨69,13,[9,12]⟩,⟨71,5,[4]⟩,⟨77,5,[1,4]⟩,⟨79,2,[1]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB015)))⟩
end NOTTKernel.R07431

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07431

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07431

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07431

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07431

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07431

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07431

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07431

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07431

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB015)))
end NOTTKernel.R07431

namespace NOTTKernel.R07431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,3,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07431
