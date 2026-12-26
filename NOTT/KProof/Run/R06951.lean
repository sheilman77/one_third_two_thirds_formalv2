import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020000480385,[],[[345629136782500000,4,3,4],[62941906427800000,3,5,6,5],[377801052700000000000,5,4,6],[27682442575990000,7,6,7],[138412212879950000000,25,7,20,173],[25000600480000000,1,0],[25000600480000000,1,1],[25000600480000000,1,2],[25000600480000000,1,3],[25000600480000000,1,4],[25000600480000000,1,5],[25000600480000000,1,6],[25000600480000000,1,7]]⟩
def wire : List Int := (([8,1,-20941546628293,30,0,0,0,2788244737979,0,0,1,1,1,2785744677931,0,1,0,2500060048,2,1,1,3473791788158,0,1,0,-685547050179,3,2,1,3722909739688,0,2,2,-498235903060,1,-1874330123514,5,2,1,3412663682161,0,1,1,-1253838008460,7,3,1,4408364716896] ++ ([0,2,5,-2987103104205,3,-2056364931624,11,3,1,12500300238,0,1,3,11131228318350,15,4,1,697955277446,0,2,11,-2741819908832,7,14841637757800,21,3,1,5859234872961,0,1,5,-7339713572400,23,4,1,6854935907696,0,2,21,-3982804138940,7,-9786284763200,31,5,1,3144526468246,0,2] ++ [23,18552047197250,15,-12232855954000,39,4,1,3717909619593,0,1,7,2761820389212,47,5,1,7500180143,0,2,39,18552047197250,15,3452275486515,55,5,1,6164480810393,0,2,39,-12232855954000,23,3452275486515,63,6,1,2454071370943,0,3,55,22262456636700,47,-14679427144800,31,4142730583818,95,6,1,692955157351])) ++ (([0,1,31,14709427865370,127,7,1,2500060048,0,2,95,4833185681121,63,17160999176265,130,2,1,3471291728110,0,1,2,5000120096,131,3,1,3720409679640,0,2,130,-747353854590,3,7500180144,135,4,1,4405864656848,0,2,131,-2741819908832,7,10000240192,139,4,1,10000240190,0,2] ++ [131,14841637757800,11,10000240192,143,5,1,695455217398,0,3,139,-3427274886040,135,18552047197250,15,12500300240,151,5,1,6852435847648,0,2,135,-12232855954000,23,12500300240,159,6,1,3142026408198,0,3,151,22262456636700,143,-14679427144800,31,15000360288,167,5,1,3715409559545,0,2,135,3452275486515,39,12500300240]) ++ ([175,6,1,5000120095,0,3,167,22262456636700,143,4142730583818,47,15000360288,183,6,1,6161980750345,0,3,167,-14679427144800,151,4142730583818,55,15000360288,191,7,1,2451571310895,0,4,183,25972866076150,175,-17125998335600,159,4833185681121,63,17500420336,223,7,1,690455097303,0,2,159,17160999176265,95,17500420336] ++ [255,8,1,0,0,3,223,5523640778424,191,19612570487160,127,20000480384])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223,255],30,255,-20941546628293,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2788244737979,0,12471426344414,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,2785744677931,0,12468926284366,[(0, 2500060048)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] [⟨2,3473791788158,0,13845020504820,[(0, -685547050179)],[2,3,7,11,15,23,31,39,47,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,3722909739688,0,14343256407880,[(2, -498235903060),(1, -1874330123514)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3412663682161,0,17808382651958,[(1, -1253838008460)],[5,7,15,21,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4408364716896,0,20795485756163,[(5, -2987103104205),(3, -2056364931624)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,12500300238,0,3212028089530,[(3, 11131228318350)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,697955277446,0,5953847998363,[(11, -2741819908832),(7, 14841637757800)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5859234872961,0,34131857085185,[(5, -7339713572400)],[21,23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6854935907696,0,38114661224125,[(21, -3982804138940),(7, -9786284763200)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3144526468246,0,19562614026875,[(23, 18552047197250),(15, -12232855954000)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3717909619593,0,21053619709098,[(7, 2761820389212)],[39,47,55,63,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,7500180143,0,2501572511848,[(39, 18552047197250),(15, 3452275486515)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6164480810393,0,39443456293349,[(39, -12232855954000),(23, 3452275486515)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2454071370943,0,17180999656649,[(55, 22262456636700),(47, -14679427144800),(31, 4142730583818)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,692955157351,0,4853186161505,[(31, 14709427865370)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2500060048,0,20000480384,[(95, 4833185681121),(63, 17160999176265)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨17,3471291728110,0,17296311752548,[(2, 5000120096)],[130,131,135,139,143,151,159,167,175,183,191,223,255]⟩]) (HAppend.hAppend [⟨18,3720409679640,0,18043665607138,[(130, -747353854590),(3, 7500180144)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4405864656848,0,25181349932628,[(131, -2741819908832),(7, 10000240192)],[135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,10000240190,0,3202027849338,[(131, 14841637757800),(11, 10000240192)],[139,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,695455217398,0,6629302735378,[(139, -3427274886040),(135, 18552047197250),(15, 12500300240)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6852435847648,0,44947096591389,[(135, -12232855954000),(23, 12500300240)],[151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3142026408198,0,22684639954689,[(151, 22262456636700),(143, -14679427144800),(31, 15000360288)],[159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3715409559545,0,24749028788260,[(135, 3452275486515),(39, 12500300240)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,5000120095,0,2486572151560,[(167, 22262456636700),(143, 4142730583818),(47, 15000360288)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,6161980750345,0,45585436563310,[(167, -14679427144800),(151, 4142730583818),(55, 15000360288)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2451571310895,0,19612570487160,[(183, 25972866076150),(175, -17125998335600),(159, 4833185681121),(63, 17500420336)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,690455097303,0,5523640778424,[(159, 17160999176265),(95, 17500420336)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 5523640778424),(191, 19612570487160),(127, 20000480384)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(29, 195, 593217208544854),(28, 44, -161735647884765),(27, 118, -1825772232526795),(26, 26, -871611340950664),(25, 33, -137816401751359),(24, 9, -194914844979341),(23, 35, -712984802250996),(22, 10, -360172851067472),(21, 16, -158772515101918),(20, 5, -45424489208776),(19, 6, -149720036149338),(18, 3, -67293153325969),(17, 1, -21622093558376),(16, 33, 22741561368206),(15, 9, -49543320586068),(14, 24, -383077769406175),(13, 7, -225941108960847),(12, 8, -50894843623792),(11, 3, -65945962649813),(10, 9, -181928171374398),(9, 4, -137105680395094),(8, 1, -29532598149105),(7, 5, -57866399998304),(6, 2, -22676249636591),(5, 3, -74231423817449),(4, 1, -22192884576705),(3, 2, -44938706273291),(2, 1, -21627093678472),(1, 1, -20939046568245),(0, 1, -20941546628293)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,85,[]⟩]
def batchB001 : List Choice := [⟨2,81,[]⟩]
def batchB002 : List Choice := [⟨3,76,[]⟩,⟨5,15,[]⟩]
def batchB004 : List Choice := [⟨7,14,[]⟩]
def batchB005 : List Choice := [⟨11,83,[]⟩]
def batchB006 : List Choice := [⟨15,18,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨130,15,[]⟩,⟨131,14,[]⟩,⟨135,2,[]⟩,⟨139,13,[]⟩,⟨143,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def batchB027 : List Choice := [⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB005) (HAppend.hAppend batchB006 batchB027)))⟩
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB027 : batchB027.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB006 passB027)))
end NOTTKernel.R06951

namespace NOTTKernel.R06951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06951
