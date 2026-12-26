import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,85],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[50000000000000000,7,5,6],[33448334617410000000,1,8],[1665267548360000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,7,-33460260027263,31,0,0,0,3425641542549,0,0,1,1,0,3415540532448,0,1,0,10101010101,2,1,0,3415540532448,0,1,0,10101010101,3,2,1,3405439522347,0,2,2,20202020202,1,20202020202,5,2,1,6313457070707,0,1,1,-5795833076518,7,3,1,6303356060606] ++ ([0,2,5,30303030303,3,-8693749614777,11,3,1,3395338512246,0,1,3,30303030303,15,4,1,6293255050505,0,2,11,-11591666153036,7,40404040404,21,3,1,6303356060606,0,1,5,30303030303,23,4,1,6293255050505,0,2,21,40404040404,7,40404040404,31,5,1,6283154040404,0,2] ++ [23,50505050505,15,50505050505,47,5,1,40404040404,0,1,15,31264255050505,63,6,1,30303030303,0,2,47,60606060606,31,37517106060606,69,3,1,7972820963886,0,1,5,-4978091679537,71,4,1,7962719953785,0,2,69,40404040404,7,-6637455572716,79,5,1,7952618943684,0,2,71,50505050505])) ++ (([15,-8296819465895,85,4,1,7962719953785,0,2,69,40404040404,21,-6637455572716,87,5,1,7952618943684,0,3,85,50505050505,71,50505050505,23,-8296819465895,95,6,1,7942517933583,0,3,87,60606060606,79,60606060606,31,-9956183359074,111,6,1,1699767933583,0,2,79,37517106060606,47,-9956183359074,127,7] ++ [1,1689666923482,0,3,111,70707070707,95,43769957070707,63,-11615547252253,159,6,1,6273053030303,0,1,31,60606060606,191,7,1,20202020202,0,2,159,43769957070707,63,70707070707,223,7,1,7932416923482,0,2,159,-11615547252253,95,70707070707,255,8,1,1679565913381,0,3,223,50022808080808,191,-13274911145432]) ++ ([127,80808080808,341,5,1,6283154040404,0,1,85,8397829566905,343,6,1,6273053030303,0,2,341,60606060606,87,10077395480286,351,7,1,6262952020202,0,2,343,70707070707,95,11756961393667,383,8,1,10101010101,0,2,351,50022808080808,127,13436527307048,479,8,1,6252851010101,0,2,351,80808080808] ++ [223,13436527307048,511,9,1,0,0,3,479,56275659090909,383,90909090909,255,15116093220429])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,341,343,351,383,479,511],31,511,-33460260027263,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3425641542549,0,21705690164385,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,341,343,351,383,479,511]⟩] (HAppend.hAppend [⟨1,3415540532448,0,21695589154284,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,341,343,351,383,479,511]⟩] [⟨2,3415540532448,0,21695589154284,[(0, 10101010101)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,343,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3405439522347,0,21675387134082,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,343,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6313457070707,0,33307457327522,[(1, -5795833076518)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,341,343,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6303356060606,0,33277154297219,[(5, 30303030303),(3, -8693749614777)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,343,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3395338512246,0,21645084103779,[(3, 30303030303)],[11,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6293255050505,0,33236750256815,[(11, -11591666153036),(7, 40404040404)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6303356060606,0,39519904297219,[(5, 30303030303)],[21,23,31,63,85,87,95,127,159,191,223,255,341,343,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6293255050505,0,39479500256815,[(21, 40404040404),(7, 40404040404)],[23,31,63,87,95,127,159,191,223,255,343,351,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6283154040404,0,39428995206310,[(23, 50505050505),(15, 50505050505)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,40404040404,0,1972495206310,[(15, 31264255050505)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,30303030303,0,1911889145704,[(47, 60606060606),(31, 37517106060606)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,7972820963886,0,51206158620179,[(5, -4978091679537)],[69,71,79,85,87,95,111,127,223,255,341,343,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,7962719953785,0,51165754579775,[(69, 40404040404),(7, -6637455572716)],[71,79,87,95,111,127,223,255,343,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,7952618943684,0,51115249529270,[(71, 50505050505),(15, -8296819465895)],[79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7962719953785,0,57408504579775,[(69, 40404040404),(21, -6637455572716)],[85,87,95,127,223,255,341,343,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,7952618943684,0,57357999529270,[(85, 50505050505),(71, 50505050505),(23, -8296819465895)],[87,95,127,223,255,343,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7942517933583,0,57297393468664,[(87, 60606060606),(79, 60606060606),(31, -9956183359074)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1699767933583,0,13598143468664,[(79, 37517106060606),(47, -9956183359074)],[111,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1689666923482,0,13527436397957,[(111, 70707070707),(95, 43769957070707),(63, -11615547252253)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6273053030303,0,45611139145704,[(31, 60606060606)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,20202020202,0,1841182074997,[(159, 43769957070707),(63, 70707070707)],[191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,7932416923482,0,65138901301237,[(159, -11615547252253),(95, 70707070707)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,1679565913381,0,15116093220429,[(223, 50022808080808),(191, -13274911145432),(127, 80808080808)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 85 (default : Site)) [⟨25,6283154040404,0,50245030303030,[(85, 8397829566905)],[341,343,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,6273053030303,0,50184424242424,[(341, 60606060606),(87, 10077395480286)],[343,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6262952020202,0,50113717171717,[(343, 70707070707),(95, 11756961393667)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,10101010101,0,90909090909,[(351, 50022808080808),(127, 13436527307048)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨29,6252851010101,0,56275659090909,[(351, 80808080808),(223, 13436527307048)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 56275659090909),(383, 90909090909),(255, 15116093220429)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,341,343,351,383,479]⟩
def initial : Sparse.Cells := [(30, 289, 2881825026289298),(29, 77, -2850326884277599),(28, 96, 638250598762768),(27, 40, -1494304437641160),(26, 12, -445343394166904),(25, 2, -73241165235096),(24, 116, -1001518524492892),(23, 37, -1856406280229535),(22, 23, -74355623410485),(21, 9, -374841705593638),(20, 56, -620802816023080),(19, 14, -211295973672708),(18, 28, -1379004447345416),(17, 10, -472997395855880),(16, 2, -90036824368906),(15, 9, -442165756270292),(14, 4, -187559148737812),(13, 1, -44224083773217),(12, 14, -94433430443108),(11, 5, -57003255152500),(10, 9, -375387160139092),(9, 4, -162517175188612),(8, 1, -39215689063377),(7, 5, -213324530405025),(6, 2, -66799307933314),(5, 3, -123463102286851),(4, 1, -39245992093680),(3, 2, -66859913993920),(2, 1, -33450159017162),(1, 1, -33450159017162),(0, 1, -33460260027263)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩,⟨21,6,[]⟩]
def batchB006 : List Choice := [⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,22,[1]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨341,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R09053

namespace NOTTKernel.R09053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09053

namespace NOTTKernel.R09053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09053

namespace NOTTKernel.R09053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09053

namespace NOTTKernel.R09053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09053

namespace NOTTKernel.R09053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09053

namespace NOTTKernel.R09053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R09053

namespace NOTTKernel.R09053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,85],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09053
