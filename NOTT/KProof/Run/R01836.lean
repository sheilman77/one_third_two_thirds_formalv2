import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,3],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004309798380,[],[[520308279297800000,0,0,1],[16079766875500000,0,2,3],[19536986663800000,0,3,4],[206822183700300000,0,4,5],[202870256005600000,0,5,6],[2890022982230000000,1,6],[5543866182900000,4,5,6],[6156854830000000,1,0],[6156854830000000,1,1],[6156854830000000,1,2],[6156854830000000,1,3],[6156854830000000,1,4],[6156854830000000,1,5]]⟩
def wire : List Int := ((([7,2,-5634718022124,41,0,0,0,292696411119,0,0,1,1,0,292080725636,0,1,0,615685483,2,1,1,296116660218,0,1,0,5199662543879,3,2,1,299536909317,0,2,2,-6840498198,1,-14912367362,5,2,1,291465040153,0,1,1,1231370966,7,3,1,298921223834] ++ [0,2,5,-22368551043,3,1847056449,9,2,1,291465040153,0,1,1,162029039721,11,3,1,298921223834,0,2,9,-22368551043,3,162644725204,13,3,1,290849354670,0,2,9,1847056449,5,1847056449,15,4,1,298305538351,0,3,13,-29824734724,11,2462741932,7,2462741932,18,2]) ++ ([1,295500974735,0,1,2,196601237604,19,3,1,298921223834,0,2,18,-10260747297,3,197216923087,23,4,1,298305538351,0,2,19,2462741932,7,197832608570,27,4,1,298305538351,0,2,19,163260410687,11,2462741932,31,5,1,297689852868,0,3,27,3078427415,23,3078427415,15,3078427415] ++ ([34,2,1,236026378325,0,1,2,2188402400789,35,3,1,239446627424,0,2,34,-10260747297,3,2248492682682,39,4,1,238830941941,0,2,35,2462741932,7,2308582964575,43,4,1,238830941941,0,2,35,163260410687,11,2308582964575,47,5,1,238215256458,0,3,43,3078427415,39,3078427415] ++ [15,2368673246468,50,3,1,235410692842,0,2,34,197216923087,18,180270845679,51,4,1,238830941941,0,3,50,-13680996396,35,197832608570,19,240361127572,55,5,1,238215256458,0,3,51,3078427415,39,198448294053,23,300451409465,59,5,1,238215256458,0,3,51,163876096170,43,3078427415,27,300451409465]))) ++ (([63,6,1,237599570975,0,4,59,3694112898,55,3694112898,47,3694112898,31,360541691358,67,3,1,61937338342,0,1,3,2741501272981,71,4,1,61321652859,0,2,67,2462741932,7,2979100843956,75,4,1,61321652859,0,2,67,163260410687,11,2979100843956,79,5,1,60705967376,0,3] ++ [75,3078427415,71,3078427415,15,3216700414931,83,4,1,61321652859,0,2,67,197832608570,19,2979100843956,87,5,1,60705967376,0,3,83,3078427415,71,198448294053,23,3216700414931,91,5,1,60705967376,0,3,83,163876096170,75,3078427415,27,3216700414931,95,6,1,60090281893,0,4,91,3694112898]) ++ ([87,3694112898,79,3694112898,31,3454299985906,99,4,1,1847056449,0,2,67,2308582964575,35,950398283900,103,5,1,1231370966,0,3,99,3078427415,71,2368673246468,39,1187997854875,107,5,1,1231370966,0,3,99,163876096170,75,2368673246468,43,1187997854875,111,6,1,615685483,0,4,107,3694112898] ++ ([103,3694112898,79,2428763528361,47,1425597425850,115,5,1,1231370966,0,3,99,198448294053,83,300451409465,51,1187997854875,119,6,1,615685483,0,4,115,3694112898,103,199063979536,87,360541691358,55,1425597425850,123,6,1,615685483,0,4,115,164491781653,107,3694112898,91,360541691358,59,1425597425850,127,7] ++ [1,0,0,5,123,4309798381,119,4309798381,111,4309798381,95,420631973251,63,1663196996825]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,67,71,75,79,83,87,91,95,99,103,107,111,115,119,123,127],41,127,-5634718022124,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,292696411119,0,1619283134934,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,67,71,75,79,83,87,91,95,99,103,107,111,115,119,123,127]⟩] [⟨1,292080725636,0,1618667449451,[(0, 615685483)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,67,71,75,79,83,87,91,95,99,103,107,111,115,119,123,127]⟩]) (HAppend.hAppend [⟨2,296116660218,0,1559192853041,[(0, 5199662543879)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,67,71,75,79,83,87,91,95,99,103,107,111,115,119,123,127]⟩] [⟨3,299536909317,0,1633579816813,[(2, -6840498198),(1, -14912367362)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,67,71,75,79,83,87,91,95,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,291465040153,0,1905822691223,[(1, 1231370966)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,298921223834,0,1928191242266,[(5, -22368551043),(3, 1847056449)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,291465040153,0,1710452824585,[(1, 162029039721)],[9,11,13,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,298921223834,0,1732821375628,[(9, -22368551043),(3, 162644725204)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,290849354670,0,1996992380874,[(9, 1847056449),(5, 1847056449)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,298305538351,0,2026817115598,[(13, -29824734724),(11, 2462741932),(7, 2462741932)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,295500974735,0,1362591615437,[(2, 196601237604)],[18,19,23,27,31,50,51,55,59,63,83,87,91,95,115,119,123,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,298921223834,0,1436362893726,[(18, -10260747297),(3, 197216923087)],[19,23,27,31,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,298305538351,0,1730358633696,[(19, 2462741932),(7, 197832608570)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,298305538351,0,1730358633696,[(19, 163260410687),(11, 2462741932)],[27,31,59,63,91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,297689852868,0,2023738688183,[(27, 3078427415),(23, 3078427415),(15, 3078427415)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨15,236026378325,0,951219875297,[(2, 2188402400789)],[34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,239446627424,0,961480622594,[(34, -10260747297),(3, 2248492682682)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨17,238830941941,0,1196001766154,[(35, 2462741932),(7, 2308582964575)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,238830941941,0,1196001766154,[(35, 163260410687),(11, 2308582964575)],[43,47,59,63,107,111,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,238215256458,0,1429907224231,[(43, 3078427415),(39, 3078427415),(15, 2368673246468)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨20,235410692842,0,1182320769758,[(34, 197216923087),(18, 180270845679)],[50,51,55,59,63,115,119,123,127]⟩] [⟨21,238830941941,0,1196001766154,[(50, -13680996396),(35, 197832608570),(19, 240361127572)],[51,55,59,63,115,119,123,127]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,238215256458,0,1429907224231,[(51, 3078427415),(39, 198448294053),(23, 300451409465)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,238215256458,0,1429907224231,[(51, 163876096170),(43, 3078427415),(27, 300451409465)],[59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,237599570975,0,1663196996825,[(59, 3694112898),(55, 3694112898),(47, 3694112898),(31, 360541691358)],[63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨25,61937338342,0,429867255496,[(3, 2741501272981)],[67,71,75,79,83,87,91,95,99,103,107,111,115,119,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,61321652859,0,427404513564,[(67, 2462741932),(7, 2979100843956)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨27,61321652859,0,367929917154,[(67, 163260410687),(11, 2979100843956)],[75,79,91,95,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,60705967376,0,424326086149,[(75, 3078427415),(71, 3078427415),(15, 3216700414931)],[79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,61321652859,0,308455320744,[(67, 197832608570),(19, 2979100843956)],[83,87,91,95,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨30,60705967376,0,364851489739,[(83, 3078427415),(71, 198448294053),(23, 3216700414931)],[87,95,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,60705967376,0,364851489739,[(83, 163876096170),(75, 3078427415),(27, 3216700414931)],[91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨32,60090281893,0,420631973251,[(91, 3694112898),(87, 3694112898),(79, 3694112898),(31, 3454299985906)],[95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,1847056449,0,11082338694,[(67, 2308582964575),(35, 950398283900)],[99,103,107,111,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨34,1231370966,0,8003911279,[(99, 3078427415),(71, 2368673246468),(39, 1187997854875)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨35,1231370966,0,8003911279,[(99, 163876096170),(75, 2368673246468),(43, 1187997854875)],[107,111,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨36,615685483,0,4309798381,[(107, 3694112898),(103, 3694112898),(79, 2428763528361),(47, 1425597425850)],[111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨37,1231370966,0,8003911279,[(99, 198448294053),(83, 300451409465),(51, 1187997854875)],[115,119,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,615685483,0,4309798381,[(115, 3694112898),(103, 199063979536),(87, 360541691358),(55, 1425597425850)],[119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨39,615685483,0,4309798381,[(115, 164491781653),(107, 3694112898),(91, 360541691358),(59, 1425597425850)],[123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨40,0,0,0,[(123, 4309798381),(119, 4309798381),(111, 4309798381),(95, 420631973251),(63, 1663196996825)],[127]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,67,71,75,79,83,87,91,95,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(40, 360, 220821865730244),(39, 70, 60687840770943),(38, 70, 55879209557147),(37, 18, 19171531359693),(36, 70, 72862411511301),(35, 16, 20500827397678),(34, 16, 17928064697598),(33, 5, 7009613506531),(32, 70, -6812339084827),(31, 16, 3602609598228),(30, 16, 2592805831252),(29, 5, 2779867792314),(28, 18, -14396538798483),(27, 5, -2604147859243),(26, 5, -3408136203018),(25, 2, -607908134484),(24, 80, -125200312557900),(23, 20, -19887701039506),(22, 20, -21345325614864),(21, 8, -2616431295742),(20, 2, 1892380450669),(19, 20, -23517845425726),(18, 6, -3695372092050),(17, 6, -4660158104580),(16, 3, 149160860165),(15, 1, 1753346922544),(14, 20, -67881921078844),(13, 6, -16708085442354),(12, 6, -17086761854970),(11, 3, -5945191822210),(10, 1, -238454240641),(9, 8, -34148642329820),(8, 2, -11101250149697),(7, 3, -11260063078001),(6, 1, -5472073296920),(5, 3, -11742456084266),(4, 1, -5632870965675),(3, 2, -6090910680446),(2, 1, -435055478245),(1, 1, -5634102336641),(0, 1, -5634718022124)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,10,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,65,[64]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,60,[]⟩,⟨11,12,[]⟩,⟨13,18,[17]⟩]
def batchB007 : List Choice := [⟨15,5,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨67,4,[]⟩,⟨71,2,[]⟩,⟨75,2,[]⟩,⟨79,1,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB007))⟩
end NOTTKernel.R01836

namespace NOTTKernel.R01836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01836

namespace NOTTKernel.R01836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01836

namespace NOTTKernel.R01836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01836

namespace NOTTKernel.R01836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01836

namespace NOTTKernel.R01836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01836

namespace NOTTKernel.R01836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01836

namespace NOTTKernel.R01836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01836

namespace NOTTKernel.R01836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB007))
end NOTTKernel.R01836

namespace NOTTKernel.R01836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,3],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01836
