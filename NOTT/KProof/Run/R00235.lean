import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215785721599685069296174,[],[[26990045703231740508537700000,4,1,2],[7284708283201137396021500000,4,3,4],[2583297503208042665337920000,7,4,5],[2907516127579902120114310000,7,5,6],[265810272380400000,24,6,1214711769170000,8602688867880647],[1534217756866486390130000000,1,0],[1534217756866486390130000000,1,1],[1534217756866486390130000000,1,2],[1534217756866486390130000000,1,3],[1534217756866486390130000000,1,4],[1534217756866486390130000000,1,5],[1534217756866486390130000000,1,6]]⟩
def wire : List Int := (([7,0,-16269032154041,26,0,0,1,2828700442762,0,0,1,1,1,3032852569677,0,1,0,-204152126915,2,1,1,443750865153,0,1,0,2384949577609,3,2,1,647902992068,0,2,2,-408304253830,1,4769899155218,5,2,1,5686688677284,0,1,1,-5307672215214,7,3,1,3873982893114] ++ ([0,2,5,5438117352510,3,-9678239703138,9,2,1,2388224154730,0,1,1,1289256829894,11,3,1,3274577121,0,2,9,7154848732827,3,1933885244841,13,3,1,5042060262337,0,2,9,-7961508322821,5,1933885244841,15,4,1,3229354478167,0,3,13,7250823136680,11,-12904319604184,7,2578513659788,23,4] ++ [1,1773507514406,0,1,7,8401901514832,31,5,1,1128879099459,0,2,23,3223142074735,15,10502376893540,39,4,1,3010884335705,0,1,7,3452394229636,47,5,1,2366255920758,0,2,39,3223142074735,15,4315492787045,55,5,1,910408956997,0,2,39,10502376893540,23,4315492787045,63,6,1,265780542050])) ++ ([0,3,55,3867770489682,47,12602852272248,31,5178591344454,69,3,1,5420908135234,0,1,5,797341626150,71,4,1,3608202351064,0,2,69,7250823136680,7,1063122168200,77,4,1,4776279720287,0,2,69,2578513659788,13,1063122168200,79,5,1,2963573936117,0,3,77,9063528920850,71,3223142074735,15,1328902710250] ++ ([87,5,1,1507726972356,0,2,71,10502376893540,23,1328902710250,95,6,1,863098557409,0,3,87,3867770489682,79,12602852272248,31,1594683252300,103,5,1,2745103793655,0,2,71,4315492787045,39,1328902710250,111,6,1,2100475378708,0,3,103,3867770489682,79,5178591344454,47,1594683252300,119,6,1,644628414947] ++ [0,3,103,12602852272248,87,5178591344454,55,1594683252300,127,7,1,0,0,4,119,4512398904629,111,14703327650956,95,6041689901863,63,1860463794350])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127],26,127,-16269032154041,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2828700442762,0,8547642996780,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨1,3032852569677,0,11340896828219,[(0, -204152126915)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] [⟨2,443750865153,0,6162693419171,[(0, 2384949577609)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,647902992068,0,6570997673001,[(2, -408304253830),(1, 4769899155218)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5686688677284,0,23883745938419,[(1, -5307672215214)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3873982893114,0,18445628585909,[(5, 5438117352510),(3, -9678239703138)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2388224154730,0,11791961160987,[(1, 1289256829894)],[9,11,13,15,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3274577121,0,4637112428160,[(9, 7154848732827),(3, 1933885244841)],[11,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5042060262337,0,24792255169024,[(9, -7961508322821),(5, 1933885244841)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3229354478167,0,17541432032344,[(13, 7250823136680),(11, -12904319604184),(7, 2578513659788)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1773507514406,0,10043727071077,[(7, 8401901514832)],[23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1128879099459,0,7039055138804,[(23, 3223142074735),(15, 10502376893540)],[31,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,3010884335705,0,16230611177572,[(7, 3452394229636)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2366255920758,0,14463316066598,[(39, 3223142074735),(15, 4315492787045)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,910408956997,0,5728234284032,[(39, 10502376893540),(23, 4315492787045)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,265780542050,0,1860463794350,[(55, 3867770489682),(47, 12602852272248),(31, 5178591344454)],[63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,5420908135234,0,27444190279303,[(5, 797341626150)],[69,71,77,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3608202351064,0,20193367142623,[(69, 7250823136680),(7, 1063122168200)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,4776279720287,0,27708071094961,[(69, 2578513659788),(13, 1063122168200)],[77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2963573936117,0,18644542174111,[(77, 9063528920850),(71, 3223142074735),(15, 1328902710250)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,1507726972356,0,9690990249083,[(71, 10502376893540),(23, 1328902710250)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,863098557409,0,6041689901863,[(87, 3867770489682),(79, 12602852272248),(31, 1594683252300)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2745103793655,0,17115251176877,[(71, 4315492787045),(39, 1328902710250)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2100475378708,0,14703327650956,[(103, 3867770489682),(79, 5178591344454),(47, 1594683252300)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,644628414947,0,4512398904629,[(103, 12602852272248),(87, 5178591344454),(55, 1594683252300)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 4512398904629),(111, 14703327650956),(95, 6041689901863),(63, 1860463794350)],[127]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(25, 114, 149456824580837),(24, 20, -74393510169979),(23, 33, -370611905640641),(22, 7, -102327244272774),(21, 33, -155308338734615),(20, 7, -62731185991206),(19, 15, -232115052165759),(18, 3, -59271163899044),(17, 4, -72238215734676),(16, 1, -20983514870020),(15, 28, -77155964451335),(14, 6, -43373284736713),(13, 11, -158464388571992),(12, 3, -51337707817028),(11, 11, -94120793864444),(10, 3, -36489185961440),(9, 8, -151320049275529),(8, 2, -42992407025212),(7, 3, -30156980184553),(6, 1, -15183927451062),(5, 3, -61694890505936),(4, 1, -21780856496170),(3, 2, -25995671956000),(2, 1, -13884082576432),(1, 1, -16473184280956),(0, 1, -16269032154041)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,31,[]⟩,⟨1,10,[]⟩,⟨2,19,[]⟩,⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[4]⟩,⟨31,4,[2,3]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def batchB014 : List Choice := [⟨55,4,[2,3]⟩,⟨63,3,[1,2]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R00235

namespace NOTTKernel.R00235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00235

namespace NOTTKernel.R00235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00235

namespace NOTTKernel.R00235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00235

namespace NOTTKernel.R00235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00235

namespace NOTTKernel.R00235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00235

namespace NOTTKernel.R00235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R00235

namespace NOTTKernel.R00235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00235
