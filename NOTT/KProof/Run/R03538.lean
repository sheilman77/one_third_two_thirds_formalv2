import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,31,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008962550240,[],[[619550112269900000,0,1,2],[123469501556900000,4,1,2],[16030647272800000,3,5,6,5],[11748023734350000,7,6,7],[1234695015569000000,27,8688],[11203187800000000,1,0],[11203187800000000,1,1],[11203187800000000,1,2],[11203187800000000,1,3],[11203187800000000,1,4],[11203187800000000,1,5],[11203187800000000,1,6],[11203187800000000,1,7]]⟩
def wire : List Int := (([8,6,-11904639933703,30,0,0,0,1333543362939,-7408170093414,0,1,1,0,1422308841293,-7408170093414,1,0,-88765478354,2,1,1,7842231457,0,1,0,1325701131482,3,2,1,96607709811,0,2,2,-177530956708,1,2651402262964,5,2,1,2565997740949,-7408170093414,1,1,3908123323387,7,3,1,1547202241349] ++ ([0,2,5,3056386498800,3,-4351783594614,9,2,1,1421188522513,-7408170093414,1,1,2240637560,11,3,1,95487391031,0,2,9,3977103394446,3,3360956340,13,3,1,2564877422169,-7408170093414,2,9,2764434423731,5,3360956340,15,4,1,1546081922569,0,3,13,4075181998400,11,-5802378126152,7,4481275120,21,3] ++ [1,2564877422169,-7408170093414,1,5,3360956340,23,4,1,1546081922569,0,2,21,4075181998400,7,4481275120,29,4,1,2563757103389,-7408170093414,2,21,4481275120,13,4481275120,31,5,1,1544961603789,0,3,29,5093977498000,23,5601593900,15,5601593900,39,4,1,1370866947878,0,1,7,705341173884,47,5])) ++ (([1,1369746629098,0,2,39,5601593900,15,881676467355,55,5,1,1369746629098,0,2,39,5601593900,23,881676467355,63,6,1,1368626310318,0,3,55,6721912680,47,6721912680,31,1058011760826,95,6,1,237348254385,0,1,31,7845680096424,127,7,1,61012960914,0,2,95,1234347054297,63,9153293445828] ++ [135,4,1,1486189280435,0,1,7,244051843656,143,5,1,1485068961655,0,2,135,5601593900,15,305064804570,151,5,1,1485068961655,0,2,135,5601593900,23,305064804570,159,6,1,1483948642875,0,3,151,6721912680,143,6721912680,31,366077765484,167,5,1,1309853986964,0,2,135,881676467355]) ++ ([39,305064804570,175,6,1,1308733668184,0,3,167,6721912680,143,1058011760826,47,366077765484,183,6,1,1308733668184,0,3,167,6721912680,151,1058011760826,55,366077765484,191,7,1,1307613349404,0,4,183,7842231460,175,7842231460,159,1234347054297,63,427090726398,223,7,1,176335293471,0,2,159,9153293445828] ++ [95,427090726398,255,8,1,0,0,3,223,1410682347768,191,10460906795232,127,488103687312])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255],30,255,-11904639933703,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1333543362939,-7408170093414,4922885436895,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,1422308841293,-7408170093414,6426117525085,[(0, -88765478354)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] [⟨2,7842231457,0,3597184305413,[(0, 1325701131482)],[2,3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,96607709811,0,3774715262121,[(2, -177530956708),(1, 2651402262964)],[3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2565997740949,-7408170093414,12634600205853,[(1, 3908123323387)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1547202241349,0,9578213707053,[(5, 3056386498800),(3, -4351783594614)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1421188522513,-7408170093414,7748457700227,[(1, 2240637560)],[9,11,13,15,29,31,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,95487391031,0,3771354305781,[(9, 3977103394446),(3, 3360956340)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2564877422169,-7408170093414,13648914430333,[(9, 2764434423731),(5, 3360956340)],[13,15,29,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1546081922569,0,9573732431933,[(13, 4075181998400),(11, -5802378126152),(7, 4481275120)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2564877422169,-7408170093414,13648914430333,[(5, 3360956340)],[21,23,29,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,1546081922569,0,9573732431933,[(21, 4075181998400),(7, 4481275120)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2563757103389,-7408170093414,14662108336033,[(21, 4481275120),(13, 4481275120)],[29,31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1544961603789,0,9568130838033,[(29, 5093977498000),(23, 5601593900),(15, 5601593900)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1370866947878,0,9653720639720,[(7, 705341173884)],[39,47,55,63,127,167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1369746629098,0,9648119045820,[(39, 5601593900),(15, 881676467355)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1369746629098,0,9648119045820,[(39, 5601593900),(23, 881676467355)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1368626310318,0,9641397133140,[(55, 6721912680),(47, 6721912680),(31, 1058011760826)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,237348254385,0,1722450741609,[(31, 7845680096424)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,61012960914,0,488103687312,[(95, 1234347054297),(63, 9153293445828)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1486189280435,0,10576299300176,[(7, 244051843656)],[135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1485068961655,0,10570697706276,[(135, 5601593900),(15, 305064804570)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1485068961655,0,10570697706276,[(135, 5601593900),(23, 305064804570)],[151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1483948642875,0,10563975793596,[(151, 6721912680),(143, 6721912680),(31, 366077765484)],[159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1309853986964,0,10475470939372,[(135, 881676467355),(39, 305064804570)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,1308733668184,0,10468749026692,[(167, 6721912680),(143, 1058011760826),(47, 366077765484)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1308733668184,0,10468749026692,[(167, 6721912680),(151, 1058011760826),(55, 366077765484)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1307613349404,0,10460906795232,[(183, 7842231460),(175, 7842231460),(159, 1234347054297),(63, 427090726398)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,176335293471,0,1410682347768,[(159, 9153293445828),(95, 427090726398)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 1410682347768),(191, 10460906795232),(127, 488103687312)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(29, 210, 227831157210650),(28, 48, -29735591760227),(27, 114, -1028557694392587),(26, 20, -186926090007495),(25, 28, -277811757026985),(24, 6, -61253468505845),(23, 33, -319544903548020),(22, 7, -69685947151862),(21, 11, -119130183039797),(20, 3, -33098780156152),(19, 48, 2439339023176),(18, 15, -18655732820501),(17, 33, -299478817683102),(16, 7, -65995632510038),(15, 11, -113133421746833),(14, 3, -31714912165468),(13, 15, -136340934266861),(12, 3, -47601639070308),(11, 4, -37824230995690),(10, 1, -15490091225744),(9, 8, -88488726101905),(8, 2, -32124991669924),(7, 3, -28105812375393),(6, 1, -19399334867911),(5, 3, -33830935687120),(4, 1, -15493452182084),(3, 2, -20098472908022),(2, 1, -10578938802221),(1, 1, -19401575505471),(0, 1, -19312810027117)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,59,[1]⟩,⟨3,17,[]⟩,⟨5,2,[]⟩,⟨7,1,[]⟩,⟨9,11,[]⟩]
def batchB005 : List Choice := [⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R03538

namespace NOTTKernel.R03538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03538

namespace NOTTKernel.R03538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03538

namespace NOTTKernel.R03538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03538

namespace NOTTKernel.R03538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03538

namespace NOTTKernel.R03538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03538

namespace NOTTKernel.R03538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R03538

namespace NOTTKernel.R03538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,31,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03538
