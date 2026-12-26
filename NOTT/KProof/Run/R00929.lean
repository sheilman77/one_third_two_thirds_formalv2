import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023421949312,[],[[157635769027600000,3,3,4,3],[42118211548620000,7,4,5],[1986777303672000000000,5,5,7],[111252192559500000000,25,7,20,173],[29277436640000000,1,0],[29277436640000000,1,1],[29277436640000000,1,2],[29277436640000000,1,3],[29277436640000000,1,4],[29277436640000000,1,5],[29277436640000000,1,6],[29277436640000000,1,7]]⟩
def wire : List Int := (([8,4,-17284594172018,23,0,0,0,2248465800500,0,0,1,1,1,2392139322032,0,1,0,-143673521532,2,1,1,2245538056836,0,1,0,2927743664,3,2,1,5422837030081,0,2,2,-6354597946490,1,-6061395416098,5,2,1,2389211578368,0,1,1,5855487328,7,3,1,5419909286417] ++ [0,2,5,-9092093124147,3,8783230992,9,2,1,666252622897,0,1,1,3451773398270,11,3,1,3696950330946,0,2,9,-9092093124147,3,5177660097405,13,3,1,663324879233,0,2,9,8783230992,5,5177660097405,15,4,1,3694022587282,0,3,13,-12122790832196,11,11710974656,7,6903546796540,23,4]) ++ ([1,1734669930127,0,1,7,14740957425160,31,5,1,8783230992,0,2,23,8629433495675,15,18426196781450,35,3,1,5658175833935,0,1,3,-706016411562,39,4,1,5655248090271,0,2,35,11710974656,7,-941355215416,43,4,1,3932289134800,0,2,35,6903546796540,11,-941355215416,47,5,1,3929361391136] ++ ([0,3,43,14638718320,39,8629433495675,15,-1176694019270,55,5,1,1970008733981,0,2,39,18426196781450,23,-1176694019270,63,6,1,244122034846,0,3,55,10355320194810,47,22111436137740,31,-1412032823124,87,5,1,1731742186463,0,1,23,14638718320,95,6,1,5855487328,0,2,87,10355320194810,31,17566461984] ++ [119,6,1,1967080990317,0,2,87,-1412032823124,55,17566461984,127,7,1,241194291182,0,3,119,12081206893945,95,-1647371626978,63,20494205648,255,8,1,0,0,1,127,1929554329456])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,255],23,255,-17284594172018,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2248465800500,0,9920038221446,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,255]⟩] [⟨1,2392139322032,0,10063711742978,[(0, -143673521532)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend [⟨2,2245538056836,0,17324325369799,[(0, 2927743664)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend [⟨3,5422837030081,0,23678923316289,[(2, -6354597946490),(1, -6061395416098)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2389211578368,0,11780815211121,[(1, 5855487328)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5419909286417,0,23670140085297,[(5, -9092093124147),(3, 8783230992)],[7,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,666252622897,0,6611938344708,[(1, 3451773398270)],[9,11,13,15,31,43,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3696950330946,0,18737656920568,[(9, -9092093124147),(3, 5177660097405)],[11,15,31,43,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,663324879233,0,6603155113716,[(9, 8783230992),(5, 5177660097405)],[13,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3694022587282,0,18725945945912,[(13, -12122790832196),(11, 11710974656),(7, 6903546796540)],[15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1734669930127,0,8929182660137,[(7, 14740957425160)],[23,31,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,8783230992,0,299749164462,[(23, 8629433495675),(15, 18426196781450)],[31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5658175833935,0,30743276486020,[(3, -706016411562)],[35,39,43,47,55,63,119,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,5655248090271,0,30731565511364,[(35, 11710974656),(7, -941355215416)],[39,47,55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3932289134800,0,24076123391164,[(35, 6903546796540),(11, -941355215416)],[43,47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3929361391136,0,24061484672844,[(43, 14638718320),(39, 8629433495675),(15, -1176694019270)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1970008733981,0,12305368729914,[(39, 18426196781450),(23, -1176694019270)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,244122034846,0,1950048535104,[(55, 10355320194810),(47, 22111436137740),(31, -1412032823124)],[63,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,1731742186463,0,10637502897288,[(23, 14638718320)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5855487328,0,282182702478,[(87, 10355320194810),(31, 17566461984)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,1967080990317,0,14010761223401,[(87, -1412032823124),(55, 17566461984)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,241194291182,0,1929554329456,[(119, 12081206893945),(95, -1647371626978),(63, 20494205648)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(127, 1929554329456)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩
def initial : Sparse.Cells := [(22, 62, 142191097004759),(21, 62, 22558728578487),(20, 11, -99212207281323),(19, 14, -17373338180850),(18, 3, -29356077922437),(17, 37, 28555915375981),(16, 8, -65760562585386),(15, 18, -351723121097402),(14, 5, -97394127069893),(13, 5, -124961470357429),(12, 2, -48537960307616),(11, 11, -19276451924667),(10, 3, -29399994077397),(9, 8, -163174332585895),(8, 2, -26212463173105),(7, 3, -59839194709109),(6, 1, -13976494295280),(5, 3, -73622866352877),(4, 1, -17422412206222),(3, 2, -47125927484492),(2, 1, -17281666428354),(1, 1, -17428267693550),(0, 1, -17284594172018)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,3,[]⟩,⟨23,6,[]⟩,⟨31,5,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00929

namespace NOTTKernel.R00929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00929

namespace NOTTKernel.R00929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00929

namespace NOTTKernel.R00929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00929

namespace NOTTKernel.R00929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00929

namespace NOTTKernel.R00929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00929

namespace NOTTKernel.R00929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00929
