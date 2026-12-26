import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008901036959,[],[[321680020950300000,0,3,4],[165149310385100000,4,3,4],[24853719168540000,7,4,5],[1620754825570000000,1,6],[14916428805340000000,1,7],[994841665940000000000,5,5,7],[11126296200000000,1,0],[11126296200000000,1,1],[11126296200000000,1,2],[11126296200000000,1,3],[11126296200000000,1,4],[11126296200000000,1,5]]⟩
def wire : List Int := (([8,7,-14952351593427,29,0,0,0,1660394140808,0,0,1,1,0,1659281511188,0,1,0,1112629620,2,1,0,1659281511188,0,1,0,1112629620,3,2,1,1778397579529,0,2,2,-238232136682,1,-238232136682,5,2,1,3390978435404,0,1,1,-3463393848432,7,3,1,3510094503745] ++ ([0,2,5,-357348205023,3,-5195090772648,11,3,1,5563148098,0,1,3,5318503294293,15,4,1,1737260072314,0,2,11,-6926787696864,7,7091337725724,21,3,1,1818019104887,0,1,5,7935678201054,23,4,1,1937135173228,0,2,21,-476464273364,7,9508637531571,31,5,1,164300741797,0,2] ++ [23,8864172157155,15,7864796652585,37,3,1,3885554390758,0,1,5,-1483727866062,39,4,1,4004670459099,0,2,37,-476464273364,7,-1978303821416,47,5,1,2231836027668,0,2,39,8864172157155,15,-2472879776770,53,4,1,2312595060241,0,2,37,9508637531571,21,-1978303821416,55,5,1,2431711128582,0,3])) ++ (([53,-595580341705,39,11081596862088,23,-2472879776770,63,6,1,658876697151,0,3,55,10637006588586,47,9437755983102,31,-2967455732124,71,4,1,3348019021188,0,1,7,648301930228,79,5,1,1575184589757,0,2,71,8864172157155,15,810377412785,87,5,1,1775059690671,0,2,71,11081596862088,23,810377412785,95,6] ++ [1,2225259240,0,3,87,10637006588586,79,9437755983102,31,972452895342,103,5,1,3842594976542,0,2,71,-2472879776770,39,810377412785,111,6,1,2069760545111,0,3,103,10637006588586,79,-2967455732124,47,972452895342,119,6,1,2269635646025,0,3,103,12654556192605,87,-2967455732124,55,972452895342,127,7,1,496801214594]) ++ ([0,4,119,12409841020017,111,11010715313619,95,-3462031687478,63,1134528377899,175,6,1,1735034813074,0,1,47,2980807287564,191,7,1,162075482557,0,2,175,11010715313619,63,3477608502158,239,7,1,1572959330517,0,2,175,1134528377899,111,3477608502158,255,8,1,0,0,3,239,12583674644136,191,1296603860456] ++ [127,3974409716752])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,175,191,239,255],29,255,-14952351593427,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1660394140808,0,7504223667568,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,1659281511188,0,7503111037948,[(0, 1112629620)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] [⟨2,1659281511188,0,7503111037948,[(0, 1112629620)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,1778397579529,0,7741343174630,[(2, -238232136682),(1, -238232136682)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3390978435404,0,16083617097902,[(1, -3463393848432)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3510094503745,0,16440965302925,[(5, -357348205023),(3, -5195090772648)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5563148098,0,2422839880337,[(3, 5318503294293)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1737260072314,0,9349627577201,[(11, -6926787696864),(7, 7091337725724)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1818019104887,0,9872538808407,[(5, 7935678201054)],[21,23,31,53,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1937135173228,0,10349003081771,[(21, -476464273364),(7, 9508637531571)],[23,31,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,164300741797,0,1484830924616,[(23, 8864172157155),(15, 7864796652585)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,3885554390758,0,22599676229507,[(5, -1483727866062)],[37,39,47,53,55,63,103,111,119,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,4004670459099,0,23076140502871,[(37, -476464273364),(7, -1978303821416)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2231836027668,0,14211968345716,[(39, 8864172157155),(15, -2472879776770)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,2312595060241,0,14815638609495,[(37, 9508637531571),(21, -1978303821416)],[53,55,63,119,127,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2431711128582,0,15411218951200,[(53, -595580341705),(39, 11081596862088),(23, -2472879776770)],[55,63,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,658876697151,0,4774212362614,[(55, 10637006588586),(47, 9437755983102),(31, -2967455732124)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3348019021188,0,18814306169531,[(7, 648301930228)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1575184589757,0,9950134012376,[(71, 8864172157155),(15, 810377412785)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1775059690671,0,11149384617860,[(71, 11081596862088),(23, 810377412785)],[87,95,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,2225259240,0,512378029274,[(87, 10637006588586),(79, 9437755983102),(31, 972452895342)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3842594976542,0,25622131618957,[(71, -2472879776770),(39, 810377412785)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2069760545111,0,14985125030371,[(103, 10637006588586),(79, -2967455732124),(47, 972452895342)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2269635646025,0,16384250736769,[(103, 12654556192605),(87, -2967455732124),(55, 972452895342)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,496801214594,0,3974409716752,[(119, 12409841020017),(111, 11010715313619),(95, -3462031687478),(63, 1134528377899)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1735034813074,0,12307319174075,[(47, 2980807287564)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,162075482557,0,1296603860456,[(175, 11010715313619),(63, 3477608502158)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,1572959330517,0,12583674644136,[(175, 1134528377899),(111, 3477608502158)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 12583674644136),(191, 1296603860456),(127, 3974409716752)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,175,191,239]⟩
def initial : Sparse.Cells := [(28, 170, 257005770470365),(27, 33, -335708774553596),(26, 37, -37820066347194),(25, 9, -107793888439087),(24, 100, -230141966397405),(23, 24, -250595173597794),(22, 24, -321588245567392),(21, 7, -147624169831471),(20, 24, -42234279530081),(19, 7, -63080509788820),(18, 8, -98814398029946),(17, 3, -57596198972852),(16, 28, -126495653791102),(15, 10, -117424726154290),(14, 2, -22846981579331),(13, 9, -134621154027163),(12, 4, -85850841179449),(11, 1, -19898360678301),(10, 9, -39052541754311),(9, 4, -41970611053372),(8, 1, -10478954611185),(7, 5, -71862602592484),(6, 2, -19741935612392),(5, 3, -59541104763536),(4, 1, -18414632812239),(3, 2, -30378942200978),(2, 1, -14951238963807),(1, 1, -14951238963807),(0, 1, -14952351593427)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,40,[27]⟩]
def batchB004 : List Choice := [⟨15,14,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08068

namespace NOTTKernel.R08068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08068

namespace NOTTKernel.R08068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08068

namespace NOTTKernel.R08068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08068

namespace NOTTKernel.R08068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08068

namespace NOTTKernel.R08068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08068

namespace NOTTKernel.R08068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08068

namespace NOTTKernel.R08068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08068
