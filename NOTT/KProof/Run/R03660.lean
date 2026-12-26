import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090934321768,[],[[49544419926120000,7,4,5],[29508296279050000000,1,7],[2060537162316000000000,5,5,7],[45558007388000,13,3,5,6],[113667902210000000,1,0],[113667902210000000,1,1],[113667902210000000,1,2],[113667902210000000,1,3],[113667902210000000,1,4],[113667902210000000,1,5],[113667902210000000,1,6]]⟩
def wire : List Int := (([8,2,-26333506489654,31,0,0,0,3030397159451,0,0,1,1,0,3019030369230,0,1,0,11366790221,2,1,1,6310994088810,0,1,0,-3280596929359,3,2,1,6299627298589,0,2,2,22733580442,1,-6561193858718,5,2,1,3007663579009,0,1,1,22733580442,7,3,1,6288260508368] ++ ([0,2,5,-9841790788077,3,34100370663,9,2,1,2962105571621,0,1,1,113849595218,11,3,1,6242702500980,0,2,9,-9841790788077,3,170774392827,13,3,1,2950738781400,0,2,9,34100370663,5,170774392827,15,4,1,6231335710759,0,3,13,-13122387717436,11,45467160884,7,227699190436,23,4] ++ [1,91025168272,0,1,7,24788941360384,31,5,1,34100370663,0,2,23,284623988045,15,30986176700480,34,2,1,7178552973957,0,1,2,-1735117770294,35,3,1,7167186183736,0,2,34,34100370663,3,-2602676655441,39,4,1,7155819393515,0,2,35,45467160884,7,-3470235540588,43,4,1,7110261386127])) ++ (([0,2,35,227699190436,11,-3470235540588,47,5,1,7098894595906,0,3,43,56833951105,39,284623988045,15,-4337794425735,55,5,1,958584053419,0,2,39,30986176700480,23,-4337794425735,63,6,1,901659255810,0,3,55,341548785654,47,37183412040576,31,-5205353310882,71,4,1,6276893718147,0,1,7,45467160884] ++ [79,5,1,6219968920538,0,2,71,284623988045,15,56833951105,87,5,1,79658378051,0,2,71,30986176700480,23,56833951105,95,6,1,22733580442,0,3,87,341548785654,79,37183412040576,31,68200741326,103,5,1,7144452603294,0,2,71,-4337794425735,39,56833951105,111,6,1,7087527805685,0,3]) ++ ([103,341548785654,79,-5205353310882,47,68200741326,119,6,1,947217263198,0,3,103,37183412040576,87,-5205353310882,55,68200741326,127,7,1,890292465589,0,4,119,398473583263,111,43380647380672,95,-6072912196029,63,79567531547,231,6,1,6254160137705,0,1,103,5341754793534,239,7,1,6197235340096,0,2,231,398473583263] ++ [111,6232047259123,247,7,1,56924797609,0,2,231,43380647380672,119,6232047259123,255,8,1,0,0,3,247,455398380872,239,49577882720768,127,7122339724712])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255],31,255,-26333506489654,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3030397159451,0,16383503201024,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,3019030369230,0,16372136410803,[(0, 11366790221)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,6310994088810,0,26248027569543,[(0, -3280596929359)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6299627298589,0,26225293989101,[(2, 22733580442),(1, -6561193858718)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3007663579009,0,16349402830361,[(1, 22733580442)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6288260508368,0,26191193618438,[(5, -9841790788077),(3, 34100370663)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2962105571621,0,19015517623716,[(1, 113849595218)],[9,11,13,15,31,43,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6242702500980,0,32149272131373,[(9, -9841790788077),(3, 170774392827)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2950738781400,0,18981417253053,[(9, 34100370663),(5, 170774392827)],[13,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6231335710759,0,32103804970489,[(13, -13122387717436),(11, 45467160884),(7, 227699190436)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,91025168272,0,1402252258054,[(7, 24788941360384)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,34100370663,0,1117628270009,[(23, 284623988045),(15, 30986176700480)],[31,63,95,127,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,7178552973957,0,37821390613348,[(2, -1735117770294)],[34,35,39,43,47,55,63,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨13,7167186183736,0,37787290242685,[(34, 34100370663),(3, -2602676655441)],[35,39,43,47,55,63,103,111,119,127,231,239,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,7155819393515,0,37741823081801,[(35, 45467160884),(7, -3470235540588)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,7110261386127,0,44442153247940,[(35, 227699190436),(11, -3470235540588)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7098894595906,0,44385319296835,[(43, 56833951105),(39, 284623988045),(15, -4337794425735)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,958584053419,0,6755646381321,[(39, 30986176700480),(23, -4337794425735)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,901659255810,0,7201907256259,[(55, 341548785654),(47, 37183412040576),(31, -5205353310882)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6276893718147,0,32377153014817,[(7, 45467160884)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,6219968920538,0,38232839569259,[(71, 284623988045),(15, 56833951105)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,79658378051,0,1390976314337,[(71, 30986176700480),(23, 56833951105)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,22733580442,0,1049427528683,[(87, 341548785654),(79, 37183412040576),(31, 68200741326)],[95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,7144452603294,0,43870857680571,[(71, -4337794425735),(39, 56833951105)],[103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,7087527805685,0,50502987105384,[(103, 341548785654),(79, -5205353310882),(47, 68200741326)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,947217263198,0,6687445639995,[(103, 37183412040576),(87, -5205353310882),(55, 68200741326)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,890292465589,0,7122339724712,[(119, 398473583263),(111, 43380647380672),(95, -6072912196029),(63, 79567531547)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 103 (default : Site)) [⟨27,6254160137705,0,43836045761544,[(103, 5341754793534)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,6197235340096,0,49577882720768,[(231, 398473583263),(111, 6232047259123)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,56924797609,0,455398380872,[(231, 43380647380672),(119, 6232047259123)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 455398380872),(239, 49577882720768),(127, 7122339724712)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(30, 214, 1896097746892000),(29, 33, 165743906812380),(28, 49, -1483076338921234),(27, 9, -270825066736405),(26, 132, -171063064547538),(25, 24, -103425987096215),(24, 40, -1465119424799116),(23, 9, -318900859878211),(22, 28, -39104518524601),(21, 6, -29463141606369),(20, 11, -371561787413289),(19, 3, -98411298079812),(18, 40, -141343555125866),(17, 9, -59094380783461),(16, 20, -721835844985320),(15, 6, -206906022080064),(14, 6, -207817182227824),(13, 3, -98995177526248),(12, 1, -31349221189307),(11, 11, -49896622819789),(10, 3, -24180875481312),(9, 8, -274459032906452),(8, 2, -52302821459716),(7, 3, -98183235503360),(6, 1, -26208290104215),(5, 3, -98547699562464),(4, 1, -26299406118991),(3, 2, -62474703396722),(2, 1, -29614103419013),(1, 1, -26322139699433),(0, 1, -26333506489654)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,24,[]⟩,⟨7,22,[]⟩,⟨9,5,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩]
def batchB007 : List Choice := [⟨15,4,[]⟩,⟨23,35,[1]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,4,[]⟩,⟨79,0,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R03660

namespace NOTTKernel.R03660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03660

namespace NOTTKernel.R03660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03660

namespace NOTTKernel.R03660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03660

namespace NOTTKernel.R03660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03660

namespace NOTTKernel.R03660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03660

namespace NOTTKernel.R03660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R03660

namespace NOTTKernel.R03660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03660
