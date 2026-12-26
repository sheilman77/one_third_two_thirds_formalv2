import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037473257663,[],[[30909630238790000,7,4,5],[25865506960840000,7,5,6],[21829885488770000,7,6,7],[213949773115900000,6,7],[46841572080000000,1,0],[46841572080000000,1,1],[46841572080000000,1,2],[46841572080000000,1,3],[46841572080000000,1,4],[46841572080000000,1,5],[46841572080000000,1,6],[46841572080000000,1,7]]⟩
def wire : List Int := (([8,3,-17911828236350,26,0,0,0,2176970988819,0,0,1,1,1,2913841924433,0,1,0,-736870935614,2,1,1,2172286831611,0,1,0,4684157208,3,2,1,2909157767225,0,2,2,-1473741871228,1,9368314416,5,2,1,2909157767225,0,1,1,9368314416,7,3,1,2904473610017] ++ ([0,2,5,14052471624,3,14052471624,15,4,1,4310935487907,0,1,7,-5625847511560,31,5,1,447029447235,0,1,15,19319530203360,47,5,1,4167776482983,0,1,15,715795024620,63,6,1,303870442311,0,2,47,23183436244032,31,858954029544,79,5,1,4167231674083,0,1,15,718519069120] ++ [95,6,1,303325633411,0,2,79,23183436244032,31,862222882944,111,6,1,4024072669159,0,2,79,858954029544,47,862222882944,127,7,1,160166628487,0,3,111,27047342284704,95,1002113034468,63,1005926696768,129,2,1,2753675295946,0,1,1,320333256974,131,3,1,2748991138738,0,2,129,14052471624])) ++ ([3,480499885461,133,3,1,2748991138738,0,2,129,14052471624,5,480499885461,135,4,1,2744306981530,0,3,133,18736628832,131,18736628832,7,640666513948,143,5,1,4150768859420,0,2,135,-7032309389450,15,800833142435,159,6,1,286862818748,0,2,143,23183436244032,31,960999770922,175,6,1,4007609854496] ++ ([0,2,143,858954029544,47,960999770922,191,7,1,143703813824,0,3,175,27047342284704,159,1002113034468,63,1121166399409,207,6,1,4007065045596,0,2,143,862222882944,79,960999770922,223,7,1,143159004924,0,3,207,27047342284704,159,1005926696768,95,1121166399409,239,7,1,3863906040672,0,3,207,1002113034468] ++ [175,1005926696768,111,1121166399409,255,8,1,0,0,4,239,30911248325376,223,1145272039392,191,1149630510592,127,1281333027896])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,129,131,133,135,143,159,175,191,207,223,239,255],26,255,-17911828236350,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2176970988819,0,15350875956486,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,129,131,133,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2913841924433,0,16829301984922,[(0, -736870935614)],[1,3,5,7,15,31,47,63,79,95,111,127,129,131,133,135,143,159,175,191,207,223,239,255]⟩] [⟨2,2172286831611,0,15346191799278,[(0, 4684157208)],[2,3,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,2909157767225,0,16819933670506,[(2, -1473741871228),(1, 9368314416)],[3,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2909157767225,0,16819933670506,[(1, 9368314416)],[5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2904473610017,0,16805881198882,[(5, 14052471624),(3, 14052471624)],[7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4310935487907,0,22431728710442,[(7, -5625847511560)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,447029447235,0,3112198507082,[(15, 19319530203360)],[31,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,4167776482983,0,25454233154033,[(15, 715795024620)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,303870442311,0,2270796910001,[(47, 23183436244032),(31, 858954029544)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4167231674083,0,25449874682833,[(15, 718519069120)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,303325633411,0,2266438438801,[(79, 23183436244032),(31, 862222882944)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,4024072669159,0,28328675312600,[(79, 858954029544),(47, 862222882944)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,160166628487,0,1281333027896,[(111, 27047342284704),(95, 1002113034468),(63, 1005926696768)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,2753675295946,0,18335114691198,[(1, 320333256974)],[129,131,133,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,2748991138738,0,18321062219574,[(129, 14052471624),(3, 480499885461)],[131,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,2748991138738,0,18321062219574,[(129, 14052471624),(5, 480499885461)],[133,135,143,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,2744306981530,0,18302325590742,[(133, 18736628832),(131, 18736628832),(7, 640666513948)],[135,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,4150768859420,0,25334634980192,[(135, -7032309389450),(15, 800833142435)],[143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,286862818748,0,2151198736160,[(143, 23183436244032),(31, 960999770922)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4007609854496,0,28196972795296,[(143, 858954029544),(47, 960999770922)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,143703813824,0,1149630510592,[(175, 27047342284704),(159, 1002113034468),(63, 1121166399409)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4007065045596,0,28192614324096,[(143, 862222882944),(79, 960999770922)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,143159004924,0,1145272039392,[(207, 27047342284704),(159, 1005926696768),(95, 1121166399409)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,3863906040672,0,30911248325376,[(207, 1002113034468),(175, 1005926696768),(111, 1121166399409)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 30911248325376),(223, 1145272039392),(191, 1149630510592),(127, 1281333027896)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,129,131,133,135,143,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(25, 120, 432056612802990),(24, 34, -768270398412482),(23, 34, 20527973166094),(22, 14, -332771215486738),(21, 34, 20412473679294),(20, 14, -332815345007638),(19, 14, -31434835112050),(18, 11, -273799290933974),(17, 8, -146448382460405),(16, 2, -36473144415453),(15, 3, -55373530480362),(14, 1, -18328365914990),(13, 18, 7313440105716),(12, 6, -137523392551864),(11, 6, -14738740372180),(10, 3, -71339375577914),(9, 6, -14756719065880),(8, 3, -71347547711414),(7, 3, -15536342175194),(6, 3, -73494932785274),(5, 3, -56617390250594),(4, 1, -18639330857548),(3, 2, -38020216807918),(2, 1, -17907144079142),(1, 1, -18648699171964),(0, 1, -17911828236350)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,8,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07905

namespace NOTTKernel.R07905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07905

namespace NOTTKernel.R07905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07905

namespace NOTTKernel.R07905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07905

namespace NOTTKernel.R07905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07905

namespace NOTTKernel.R07905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07905

namespace NOTTKernel.R07905
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07905
