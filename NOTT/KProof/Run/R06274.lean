import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021802775706,[],[[36154615606210000,7,4,5],[27690768787580000,7,7,8],[3615461560621000000,27,9418],[24225306340000000,1,0],[24225306340000000,1,1],[24225306340000000,1,2],[24225306340000000,1,3],[24225306340000000,1,4],[24225306340000000,1,5],[24225306340000000,1,6],[24225306340000000,1,7],[24225306340000000,1,8]]⟩
def wire : List Int := (([9,6,-32062073660362,25,0,0,0,3637264336325,-21692769363726,0,1,1,0,3634841805691,-21692769363726,1,0,2422530634,2,1,1,3634841805691,0,1,0,2422530634,3,2,1,3632419275057,0,2,2,4845061268,1,4845061268,5,2,1,3632419275057,-21692769363726,1,1,4845061268,7,3,1,4528619715316] ++ [0,2,5,-2688601320777,3,-2688601320777,9,2,1,3632419275057,-21692769363726,1,1,4845061268,11,3,1,3629996744423,0,2,9,7267591902,3,7267591902,13,3,1,3629996744423,-21692769363726,2,9,7267591902,5,7267591902,15,4,1,4526197184682,0,3,13,-3584801761036,11,-3584801761036,7,9690122536,23,4]) ++ ([1,12112653169,0,1,7,18066028248588,31,5,1,9690122535,0,2,23,12112653170,15,22582535310735,39,4,1,8829912803519,0,1,7,-17205172352812,47,5,1,8827490272885,0,2,39,12112653170,15,-21506465441015,55,5,1,4313405741372,0,2,39,22582535310735,23,-21506465441015,63,6,1,4310983210738] ++ ([0,3,55,14535183804,47,27099042372882,31,-25807758529218,95,6,1,7267591901,0,1,31,14535183804,127,7,1,4308560680104,0,2,95,-30109051617421,63,16957714438,255,8,1,848807212497,0,1,127,27678027740856,295,5,1,7981105591022,0,1,39,4244036062485,303,6,1,7978683060388,0,2] ++ [295,14535183804,47,5092843274982,311,6,1,3464598528875,0,2,295,27099042372882,55,5092843274982,319,7,1,3462175998241,0,3,311,16957714438,303,31615549435029,63,5941650487479,383,8,1,3459753467607,0,2,319,19380245072,127,6790457699976,511,9,1,0,0,2,383,31137781208463,255,7639264912473])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,295,303,311,319,383,511],25,511,-32062073660362,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3637264336325,-21692769363726,20619583392595,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,295,303,311,319,383,511]⟩] [⟨1,3634841805691,-21692769363726,20617160861961,[(0, 2422530634)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,295,303,311,319,383,511]⟩]) (HAppend.hAppend [⟨2,3634841805691,0,20617160861961,[(0, 2422530634)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,295,303,311,319,383,511]⟩] (HAppend.hAppend [⟨3,3632419275057,0,20612315800693,[(2, 4845061268),(1, 4845061268)],[3,7,11,15,23,31,39,47,55,63,95,127,255,295,303,311,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3632419275057,-21692769363726,20612315800693,[(1, 4845061268)],[5,7,13,15,23,31,39,47,55,63,95,127,255,295,303,311,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4528619715316,0,23300917121470,[(5, -2688601320777),(3, -2688601320777)],[7,15,23,31,39,47,55,63,95,127,255,295,303,311,319,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3632419275057,-21692769363726,24227777361313,[(1, 4845061268)],[9,11,13,15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3629996744423,0,24220509769411,[(9, 7267591902),(3, 7267591902)],[11,15,31,47,63,95,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3629996744423,-21692769363726,24220509769411,[(9, 7267591902),(5, 7267591902)],[13,15,31,47,63,95,127,255,303,319,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4526197184682,0,27805311530447,[(13, -3584801761036),(11, -3584801761036),(7, 9690122536)],[15,31,47,63,95,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,12112653169,0,5234888872882,[(7, 18066028248588)],[23,31,55,63,95,127,255,311,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,9690122535,0,5222776219712,[(23, 12112653170),(15, 22582535310735)],[31,63,95,127,255,319,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,8829912803519,0,57931320862306,[(7, -17205172352812)],[39,47,55,63,127,255,295,303,311,319,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,8827490272885,0,62433292740649,[(39, 12112653170),(15, -21506465441015)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,4313405741372,0,35348785551571,[(39, 22582535310735),(23, -21506465441015)],[55,63,127,255,311,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4310983210738,0,35334250367767,[(55, 14535183804),(47, 27099042372882),(31, -25807758529218)],[63,127,255,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,7267591901,0,5208241035908,[(31, 14535183804)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,4308560680104,0,35317292653329,[(95, -30109051617421),(63, 16957714438)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,848807212497,0,7639264912473,[(127, 27678027740856)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨19,7981105591022,0,58273161540855,[(39, 4244036062485)],[295,303,311,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,7978683060388,0,62772710888564,[(295, 14535183804),(47, 5092843274982)],[303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3464598528875,0,31174119167973,[(295, 27099042372882),(55, 5092843274982)],[311,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3462175998241,0,31157161453535,[(311, 16957714438),(303, 31615549435029),(63, 5941650487479)],[319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,3459753467607,0,31137781208463,[(319, 19380245072),(127, 6790457699976)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(383, 31137781208463),(255, 7639264912473)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,295,303,311,319,383]⟩
def initial : Sparse.Cells := [(24, 129, 308177137984497),(23, 90, -2439053668123585),(22, 51, -1272325994787902),(21, 9, -233909111309088),(20, 14, -697272727245308),(19, 3, -143113631038692),(18, 39, -353100834240035),(17, 39, -1432543916133419),(16, 11, -151538482942786),(15, 28, -950280681403266),(14, 6, -202649667038934),(13, 11, -610223977782830),(12, 3, -155845739226147),(11, 11, -151698369964630),(10, 3, -50032137421947),(9, 8, -282362852988073),(8, 2, -107480615680568),(7, 3, -96142615429674),(6, 1, -53747575432186),(5, 3, -104230222167711),(4, 1, -53747575432186),(3, 2, -64109612136920),(2, 1, -32059651129728),(1, 1, -53752420493454),(0, 1, -53754843024088)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,75,[]⟩]
def batchB001 : List Choice := [⟨3,56,[]⟩]
def batchB002 : List Choice := [⟨5,133,[]⟩]
def batchB003 : List Choice := [⟨7,33,[]⟩]
def batchB004 : List Choice := [⟨9,75,[]⟩,⟨11,13,[]⟩]
def batchB006 : List Choice := [⟨13,24,[]⟩,⟨15,8,[]⟩,⟨23,17,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨255,1,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 19, 325318943767576174188019173261864276165651009907146465032643078890383981522951578022441462800442787080486629556534626620787374933552195425723809635241144369647241437378962056173458383598886517964979257977998612944482874743742656276596883358520285194017296932699414915368672121188100474513177268317600035122472492131313621391128921965509197750023691930933210933871019030167081127122776167057405228997267941425907783467709985633081705904535057783828530295262965054273256030618583695880460738002747989011120759011572996050977939728005711109022370178416484878891112499443197531147468597765097960712185800050290629298341875306521097949708684470422166642461991788673695984245417594621623545696280)] 7 7010880045466400077829)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 17, 142921319174341696754941994602666698751217260355264753129192315552553215459132722388841008600540551950737714995487473378590032353777126330120331881662567799426916774588608786256079466434776747836114546513108790298562465394529002179511827788187001402025364828388153958294553799570949367752914481053030174935236671469828188537409663928552177674929500214024769107288642513370548087856819445161388887200861762574249784717017181672302815801053012028835015144874218208301167201235914404934063201196655045041434160501283100588380791852997563518775449105661370653837101613310293208152992754392129898599707360141010041511369676059009048)] 2 194591),(Sparse.frame 127 [(36028797018963968, 19, 325318943767576174188019173261864276165651009907146465032643078890383981522951578022441462800442787080486629556534626620787374933552195425723809635241144369647241437378962056173458383598886517964979257977998612944482874743742656276596883358520285194017296932699414915368672121188100474513177268317600035122472492131313621391128921965509197750023691930933210933871019030167081127122776167057405228997267941425907783467709985633081705904535057783828530295262965054273256030618583695880460738002747989011120759011572996050977939728005711109022370178416484878891112499443197531147468597765097960712185800050290629298341875306521097949708684470422166642461991788673695984245417594621623545696280)] 5 1671524058691597)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 133 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 37 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB006)))
end NOTTKernel.R06274

namespace NOTTKernel.R06274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06274
