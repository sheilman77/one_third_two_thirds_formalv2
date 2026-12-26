import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,13,143],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052818039540,[],[[367162246750900000,4,6,7],[1242171055096000000000,5,3,7],[2214477858830000000000,5,7,8],[221138603076000,12,5,7],[2650590015489000000,27,9418],[58686710600000000,1,0],[58686710600000000,1,1],[58686710600000000,1,2],[58686710600000000,1,3],[58686710600000000,1,4],[58686710600000000,1,5],[58686710600000000,1,6],[58686710600000000,1,7],[58686710600000000,1,8]]⟩
def wire : List Int := (([9,6,-23569519792031,33,0,0,0,2703408055027,-15903540092934,0,1,1,0,3939710439063,-15903540092934,1,0,-1236302384036,2,1,1,2697539383967,0,1,0,5868671060,3,2,1,3933841768003,0,2,2,-2472604768072,1,11737342120,5,2,1,3933841768003,-15903540092934,1,1,11737342120,7,3,1,3927973096943] ++ ([0,2,5,17606013180,3,17606013180,9,2,1,1449499657811,-15903540092934,1,1,4980421562504,11,3,1,1443630986751,0,2,9,17606013180,3,7470632343756,13,3,1,3925402961216,-15903540092934,2,9,-7427709910215,5,25316420361,15,4,1,3919534290156,0,3,13,23474684240,11,-9903613213620,7,33755227148,23,4] ++ [1,4189398541518,0,1,7,-1045701778300,31,5,1,4180959734731,0,2,23,42194033935,15,-1307127222875,39,4,1,3700965822807,0,1,7,908029096544,47,5,1,3692527016020,0,2,39,42194033935,15,1135036370680,55,5,1,3962391267382,0,2,39,-1307127222875,23,1135036370680,63,6,1,3953952460595])) ++ (([0,3,55,50632840722,47,-1568552667450,31,1362043644816,87,5,1,244613287315,0,1,23,19723926271015,95,6,1,236174480528,0,2,87,50632840722,31,23668711525218,119,6,1,17606013179,0,2,87,1362043644816,55,23668711525218,127,7,1,9167206392,0,3,119,59071647509,95,1589050918952,63,27613496779421] ++ [141,4,1,4358216582543,-15903540092934,1,13,-1731254485308,143,5,1,4352347911483,0,2,141,29343355300,15,-2164068106635,159,6,1,4613773356058,0,2,143,-1568552667450,31,-2596881727962,175,6,1,4125340637347,0,2,143,1362043644816,47,-2596881727962,191,7,1,4386766081922,0,3,175,-1829978112025,159,1589050918952]) ++ ([63,-3029695349289,223,7,1,668988101855,0,2,159,27613496779421,95,-3029695349289,255,8,1,441980827719,0,3,223,1816058193088,191,31558282033624,127,-3462508970616,399,6,1,3910367083764,0,1,143,2651884966314,415,7,1,4171792528339,0,2,399,-1829978112025,159,3093865794033,431,7,1,3683359809628,0,2] ++ [399,1589050918952,175,3093865794033,447,8,1,3944785254203,0,3,431,-2091403556600,415,1816058193088,191,3535846621752,479,8,1,227007274136,0,2,415,31558282033624,223,3535846621752,511,9,1,0,0,3,479,2043065467224,447,35503067287827,255,3977827449471])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,141,143,159,175,191,223,255,399,415,431,447,479,511],33,511,-23569519792031,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2703408055027,-15903540092934,18165528180063,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,3939710439063,-15903540092934,19560368062214,[(0, -1236302384036)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,2697539383967,0,18159659509003,[(0, 5868671060)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3933841768003,0,20632264277075,[(2, -2472604768072),(1, 11737342120)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3933841768003,-15903540092934,20632264277075,[(1, 11737342120)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3927973096943,0,20614658263895,[(5, 17606013180),(3, 17606013180)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1449499657811,-15903540092934,14579946499710,[(1, 4980421562504)],[9,11,13,15,31,47,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1443630986751,0,14562340486530,[(9, 17606013180),(3, 7470632343756)],[11,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3925402961216,-15903540092934,24489428384390,[(9, -7427709910215),(5, 25316420361)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3919534290156,0,24465953700150,[(13, 23474684240),(11, -9903613213620),(7, 33755227148)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4189398541518,0,21660360042195,[(7, -1045701778300)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,4180959734731,0,25773080923025,[(23, 42194033935),(15, -1307127222875)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,3700965822807,0,22935974428707,[(7, 908029096544)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3692527016020,0,26560262590826,[(39, 42194033935),(15, 1135036370680)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3962391267382,0,24243101651582,[(39, -1307127222875),(23, 1135036370680)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,3953952460595,0,28128815258276,[(55, 50632840722),(47, -1568552667450),(31, 1362043644816)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,244613287315,0,1936433771180,[(23, 19723926271015)],[87,95,119,127,223,255,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,236174480528,0,2104369397807,[(87, 50632840722),(31, 23668711525218)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,17606013179,0,574390126364,[(87, 1362043644816),(55, 23668711525218)],[119,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,9167206392,0,515318478855,[(119, 59071647509),(95, 1589050918952),(63, 27613496779421)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨20,4358216582543,-15903540092934,31653199556247,[(13, -1731254485308)],[141,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4352347911483,0,31623856200947,[(141, 29343355300),(15, -2164068106635)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4613773356058,0,33192408868397,[(143, -1568552667450),(31, -2596881727962)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,4125340637347,0,33706131371070,[(143, 1362043644816),(47, -2596881727962)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4386766081922,0,35536109483095,[(175, -1829978112025),(159, 1589050918952),(63, -3029695349289)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,668988101855,0,5578912088976,[(159, 27613496779421),(95, -3029695349289)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,441980827719,0,3977827449471,[(223, 1816058193088),(191, 31558282033624),(127, -3462508970616)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨27,3910367083764,0,31771369388823,[(143, 2651884966314)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4171792528339,0,33601347500848,[(399, -1829978112025),(159, 3093865794033)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3683359809628,0,33411663731227,[(399, 1589050918952),(175, 3093865794033)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,3944785254203,0,35503067287827,[(431, -2091403556600),(415, 1816058193088),(191, 3535846621752)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,227007274136,0,2043065467224,[(415, 31558282033624),(223, 3535846621752)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 2043065467224),(447, 35503067287827),(255, 3977827449471)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,141,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(32, 354, 2039923060859640),(31, 66, 102737588553986),(30, 132, -3391484520723710),(29, 31, -755240806338183),(28, 31, -844135561143585),(27, 10, -259072378068878),(26, 156, -113118291918060),(25, 35, -155188225106093),(24, 70, -2031081710495710),(23, 21, -577030119133518),(22, 21, -631734583629150),(21, 10, -285591227732018),(20, 2, -87291468093848),(19, 51, -22902177926601),(18, 9, -25511039590143),(17, 14, -60921338954738),(16, 3, -19536934039252),(15, 28, -732426066898417),(14, 6, -152072505636647),(13, 11, -276493628842078),(12, 3, -72847520227765),(11, 11, -301892130215050),(10, 3, -78708712852297),(9, 8, -212852981681558),(8, 2, -83828959123232),(7, 3, -55696870635861),(6, 1, -35728940706497),(5, 3, -75571607517397),(4, 1, -40697624926881),(3, 2, -50830340722990),(2, 1, -23563651120971),(1, 1, -40709362269001),(0, 1, -39473059884965)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,32,[]⟩,⟨7,11,[]⟩,⟨9,14,[]⟩,⟨11,1,[]⟩]
def batchB006 : List Choice := [⟨13,7,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,39,[1,2]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,0,[]⟩,⟨141,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩]
def batchB021 : List Choice := [⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB006 batchB021))⟩
end NOTTKernel.R05902

namespace NOTTKernel.R05902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05902

namespace NOTTKernel.R05902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05902

namespace NOTTKernel.R05902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05902

namespace NOTTKernel.R05902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05902

namespace NOTTKernel.R05902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05902

namespace NOTTKernel.R05902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05902

namespace NOTTKernel.R05902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB006 passB021))
end NOTTKernel.R05902

namespace NOTTKernel.R05902
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,13,143],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05902
