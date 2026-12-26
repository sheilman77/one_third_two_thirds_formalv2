import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,1,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001752115784,[],[[137608848856700000,0,3,4],[438114963258700000,0,4,5],[391852421995100000,0,5,6],[2995627675360000000,1,6],[2492519361300000,4,5,6],[2503022550000000,1,0],[2503022550000000,1,1],[2503022550000000,1,2],[2503022550000000,1,3],[2503022550000000,1,4],[2503022550000000,1,5]]⟩
def wire : List Int := (([7,3,-5730752045790,20,0,0,0,301064581064,0,0,1,1,1,302628832905,0,1,0,-1564251841,2,1,1,300814278809,0,1,0,250302255,3,2,1,302378530650,0,2,2,-3128503682,1,500604510,5,2,1,302378530650,0,1,1,500604510,7,3,1,302128228395] ++ [0,2,5,750906765,3,750906765,15,4,1,303692480236,0,1,7,-6257007364,23,4,1,301877926140,0,1,7,1377089697587,31,5,1,303442177981,0,2,23,-7821259205,15,1251511275,33,2,1,275638782942,0,1,1,4435129732513,35,3,1,275388480687,0,2,33,750906765]) ++ ([3,4462119782476,37,3,1,275388480687,0,2,33,750906765,5,4462119782476,39,4,1,275138178432,0,3,37,1001209020,35,1001209020,7,4489109832439,47,5,1,276702430273,0,2,39,-7821259205,15,4516099882402,55,5,1,274887876177,0,2,39,1377339999842,23,134950249815,63,6,1,276452128018] ++ [0,3,55,-9385511046,47,1501813530,31,161940299778,79,5,1,27240352218,0,1,15,5300784860041,95,6,1,26990049963,0,2,79,1501813530,31,5577236988059,111,6,1,250302255,0,2,79,4543089932365,47,1658712768108,127,7,1,0,0,3,111,1752115785,95,188930349741,63,1935164896126]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,79,95,111,127],20,127,-5730752045790,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,301064581064,0,2089972405153,[],[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,79,95,111,127]⟩] [⟨1,302628832905,0,2093351211090,[(0, -1564251841)],[1,3,5,7,15,23,31,33,35,37,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,300814278809,0,2089722102898,[(0, 250302255)],[2,3,7,15,23,31,35,39,47,55,63,79,95,111,127]⟩] [⟨3,302378530650,0,2092850606580,[(2, -3128503682),(1, 500604510)],[3,7,15,23,31,35,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,302378530650,0,2092850606580,[(1, 500604510)],[5,7,15,23,31,37,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,302128228395,0,2092099699815,[(5, 750906765),(3, 750906765)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,303692480236,0,2098356707179,[(7, -6257007364)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,301877926140,0,2060729634895,[(7, 1377089697587)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,303442177981,0,2097105195904,[(23, -7821259205),(15, 1251511275)],[31,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,275638782942,0,1654395740473,[(1, 4435129732513)],[33,35,37,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,275388480687,0,1653644833708,[(33, 750906765),(3, 4462119782476)],[35,39,47,55,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,275388480687,0,1653644833708,[(33, 750906765),(5, 4462119782476)],[37,39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,275138178432,0,1652643624688,[(37, 1001209020),(35, 1001209020),(7, 4489109832439)],[39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,276702430273,0,1660464883893,[(39, -7821259205),(15, 4516099882402)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,274887876177,0,1925779385080,[(39, 1377339999842),(23, 134950249815)],[55,63,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,276452128018,0,1935164896126,[(55, -9385511046),(47, 1501813530),(31, 161940299778)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,27240352218,0,190432163271,[(15, 5300784860041)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,26990049963,0,188930349741,[(79, 1501813530),(31, 5577236988059)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,250302255,0,1752115785,[(79, 4543089932365),(47, 1658712768108)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 1752115785),(95, 188930349741),(63, 1935164896126)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,79,95,111]⟩
def initial : Sparse.Cells := [(19, 51, 19444559176188),(18, 14, 16709187555976),(17, 9, 1859273014362),(16, 3, -1311425355133),(15, 28, -55033421254337),(14, 11, -11766616045706),(13, 11, -13854497335174),(12, 8, -10126446973484),(11, 2, -2566131568998),(10, 3, -3837642033739),(9, 1, -1297186565118),(8, 6, -30297228999449),(7, 3, -13063739820403),(6, 3, -17213779935256),(5, 3, -17195008913164),(4, 1, -5731815693121),(3, 2, -11465445940338),(2, 1, -5730501743535),(1, 1, -5732316297631),(0, 1, -5730752045790)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,90,[86]⟩]
def batchB001 : List Choice := [⟨2,64,[60]⟩]
def batchB002 : List Choice := [⟨3,40,[36]⟩,⟨5,40,[36]⟩]
def batchB004 : List Choice := [⟨7,25,[20]⟩,⟨15,11,[4,5]⟩,⟨23,10,[6]⟩,⟨31,7,[1,5]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,3,[1,2]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R07628

namespace NOTTKernel.R07628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07628

namespace NOTTKernel.R07628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07628

namespace NOTTKernel.R07628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07628

namespace NOTTKernel.R07628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07628

namespace NOTTKernel.R07628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07628

namespace NOTTKernel.R07628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07628

namespace NOTTKernel.R07628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07628

namespace NOTTKernel.R07628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R07628

namespace NOTTKernel.R07628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,1,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07628
