import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,15,191],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10074533723524,[],[[50000000000000000,7,6,7],[26747790198190000000,1,8],[2333502505017000000000,5,7,8],[82815248360000000,1,0],[82815248360000000,1,1],[82815248360000000,1,2],[82815248360000000,1,3],[82815248360000000,1,4],[82815248360000000,1,5],[82815248360000000,1,6],[82815248360000000,1,7]]⟩
def wire : List Int := (([9,2,-26433198539712,28,0,0,0,2741031218507,0,0,1,1,0,2732749693671,0,1,0,8281524836,2,1,1,2732749693671,0,1,0,8281524836,3,2,1,2724468168835,0,2,2,16563049672,1,16563049672,5,2,1,2724468168835,0,1,1,16563049672,7,3,1,2716186643999] ++ ([0,2,5,24844574508,3,24844574508,9,2,1,2724468168835,0,1,1,16563049672,11,3,1,2716186643999,0,2,9,24844574508,3,24844574508,13,3,1,2716186643999,0,2,9,24844574508,5,24844574508,15,4,1,6284157624180,0,3,13,-14271883920724,11,-14271883920724,7,-14271883920724,23,4] ++ [1,2707905119163,0,1,7,33126099344,31,5,1,6275876099344,0,2,23,-17839854900905,15,41407624180,35,3,1,2716186643999,0,1,3,24844574508,39,4,1,2707905119163,0,2,35,33126099344,7,33126099344,43,4,1,2707905119163,0,2,35,33126099344,11,33126099344,47,5,1,6275876099344])) ++ ([0,3,43,-17839854900905,39,-17839854900905,15,41407624180,55,5,1,2699623594327,0,2,39,41407624180,23,41407624180,63,6,1,6267594574508,0,3,55,-21407825881086,47,49689149016,31,49689149016,95,6,1,24844574508,0,1,31,37506189149016,127,7,1,16563049672,0,2,95,57970673852,63,43757220673852] ++ ([143,5,1,6608871089310,0,1,15,-1623567325650,159,6,1,6600589564474,0,2,143,49689149016,31,-1948280790780,175,6,1,6600589564474,0,2,143,49689149016,47,-1948280790780,191,7,1,6592308039638,0,3,175,57970673852,159,57970673852,63,-2272994255910,223,7,1,349558039638,0,2,159,43757220673852] ++ [95,-2272994255910,255,8,1,341276514802,0,3,223,66252198688,191,50008252198688,127,-2597707721040,447,8,1,6251031524836,0,1,191,2730212118416,511,9,1,0,0,2,447,56259283723524,255,3071488633218])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511],28,511,-26433198539712,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2741031218507,0,20280901082501,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,2732749693671,0,20272619557665,[(0, 8281524836)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] [⟨2,2732749693671,0,20272619557665,[(0, 8281524836)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,2724468168835,0,20256056507993,[(2, 16563049672),(1, 16563049672)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2724468168835,0,20256056507993,[(1, 16563049672)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2716186643999,0,20231211933485,[(5, 24844574508),(3, 24844574508)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2724468168835,0,23832309013010,[(1, 16563049672)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2716186643999,0,23807464438502,[(9, 24844574508),(3, 24844574508)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2716186643999,0,23807464438502,[(9, 24844574508),(5, 24844574508)],[13,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6284157624180,0,38079348359226,[(13, -14271883920724),(11, -14271883920724),(7, -14271883920724)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2707905119163,0,20198085834141,[(7, 33126099344)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6275876099344,0,38037940735046,[(23, -17839854900905),(15, 41407624180)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2716186643999,0,22897709428468,[(3, 24844574508)],[35,39,43,47,55,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2707905119163,0,22864583329124,[(35, 33126099344),(7, 33126099344)],[39,47,55,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2707905119163,0,26440835834141,[(35, 33126099344),(11, 33126099344)],[43,47,63,127,175,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,6275876099344,0,44280690735046,[(43, -17839854900905),(39, -17839854900905),(15, 41407624180)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,2699623594327,0,22823175704944,[(39, 41407624180),(23, 41407624180)],[55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6267594574508,0,44231001586030,[(55, -21407825881086),(47, 49689149016),(31, 49689149016)],[63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,24844574508,0,531751586030,[(31, 37506189149016)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,16563049672,0,473780912178,[(95, 57970673852),(63, 43757220673852)],[127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,6608871089310,0,46944650654774,[(15, -1623567325650)],[143,159,175,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6600589564474,0,46894961505758,[(143, 49689149016),(31, -1948280790780)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6600589564474,0,53137711505758,[(143, 49689149016),(47, -1948280790780)],[175,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6592308039638,0,53079740831906,[(175, 57970673852),(159, 57970673852),(63, -2272994255910)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,349558039638,0,3137740831906,[(159, 43757220673852),(95, -2272994255910)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,341276514802,0,3071488633218,[(223, 66252198688),(191, 50008252198688),(127, -2597707721040)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨26,6251031524836,0,56259283723524,[(191, 2730212118416)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 56259283723524),(255, 3071488633218)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(27, 242, 1936327508338104),(26, 82, -3418670362231664),(25, 160, 250298423925920),(24, 30, -55278124125040),(23, 82, -3642547755941776),(22, 26, -1139717493558962),(21, 19, -816747860677703),(20, 8, -338231685096560),(19, 48, -29849971650400),(18, 11, -44914519435515),(17, 37, -1604590294559781),(16, 8, -210471805337376),(15, 18, -766814267420490),(14, 5, -131751916456760),(13, 5, -131751916456760),(12, 2, -52767018781392),(11, 11, -457482600074691),(10, 3, -79051149874056),(9, 8, -325243146491360),(8, 2, -52767018781392),(7, 3, -79150528172088),(6, 1, -26408353965204),(5, 3, -79150528172088),(4, 1, -26408353965204),(3, 2, -52816707930408),(2, 1, -26424917014876),(1, 1, -26424917014876),(0, 1, -26433198539712)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,10,[]⟩,⟨5,9,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,12,[1,2]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04984

namespace NOTTKernel.R04984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04984

namespace NOTTKernel.R04984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04984

namespace NOTTKernel.R04984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04984

namespace NOTTKernel.R04984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04984

namespace NOTTKernel.R04984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04984

namespace NOTTKernel.R04984
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,15,191],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04984
