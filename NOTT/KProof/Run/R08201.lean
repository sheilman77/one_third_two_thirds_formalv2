import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,11,207],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039923858160,[],[[18685021761750000,7,4,5],[174057026192400000,4,5,6],[31954637809500000,7,6,7],[17450062461640000000,1,8],[1454893519027000000000,5,7,8],[44359842400000000,1,0],[44359842400000000,1,1],[44359842400000000,1,2],[44359842400000000,1,3],[44359842400000000,1,4],[44359842400000000,1,5],[44359842400000000,1,6],[44359842400000000,1,7]]⟩
def wire : List Int := ((([9,7,-15922255627992,34,0,0,0,1780494120081,0,0,1,1,0,1776058135841,0,1,0,4435984240,2,1,0,1776058135841,0,1,0,4435984240,3,2,1,1771622151601,0,2,2,8871968480,1,8871968480,5,2,1,2362751882558,0,1,1,-1173387493434,7,3,1,2358315898318] ++ [0,2,5,13307952720,3,-1760081240151,11,3,1,4016312209144,0,1,3,-6734070172629,15,4,1,4729719470930,0,2,11,-2853629047144,7,-9485614290448,21,3,1,25397506255,0,1,5,7012063128909,23,4,1,20961522015,0,2,21,17743936960,7,9349417505212,31,5,1,2392365094627,0,2]) ++ ([23,-11857017863060,15,11686771881515,37,3,1,2359534297501,0,1,5,9652755171,39,4,1,2355098313261,0,2,37,17743936960,7,12870340228,47,5,1,4726501885873,0,2,39,-11857017863060,15,16087925285,53,4,1,22179921198,0,2,37,9349417505212,21,12870340228,55,5,1,17743936958,0,3] ++ [53,22179921200,39,11686771881515,23,16087925285,63,6,1,2389147509570,0,3,55,-14228421435672,47,14024126257818,31,19305510342,79,5,1,2349443929841,0,1,15,11901377705445,95,6,1,12089553538,0,2,79,14024126257818,31,14281653246534,111,6,1,2346226344784,0,2,79,19305510342,47,14281653246534,127,7])) ++ (([1,8871968481,0,3,111,16361480634121,95,22523095399,63,16661928787623,139,4,1,4297552967800,0,1,11,-1124963034624,143,5,1,5010960229586,0,2,139,-3567036308930,15,-1406203793280,159,6,1,2673605853283,0,2,143,14024126257818,31,-1687444551936,175,6,1,5007742644529,0,2,143,19305510342,47,-1687444551936] ++ [191,7,1,2670388268226,0,3,175,16361480634121,159,22523095399,63,-1968685310592,207,6,1,2630684688497,0,2,143,14281653246534,79,-1687444551936,223,7,1,293330312194,0,3,207,16361480634121,159,16661928787623,95,-1968685310592,239,7,1,2627467103440,0,3,207,22523095399,175,16661928787623,111,-1968685310592,255,8]) ++ ([1,290112727137,0,4,239,18698835010424,223,25740680456,191,19042204328712,127,-2249926069248,463,7,1,2340571961360,0,1,207,2030789089959,479,8,1,3217585057,0,2,463,18698835010424,223,2320901817096,495,8,1,2337354376303,0,2,463,25740680456,239,2320901817096,511,9,1,0,0,3,495,21036189386727] ++ [479,28958265513,255,2611014544233])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,463,479,495,511],34,511,-15922255627992,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1780494120081,0,8666665712166,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,463,479,495,511]⟩] [⟨1,1776058135841,0,8662229727926,[(0, 4435984240)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend [⟨2,1776058135841,0,10404018389032,[(0, 4435984240)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,463,479,495,511]⟩] [⟨3,1771622151601,0,10395146420552,[(2, 8871968480),(1, 8871968480)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2362751882558,0,9835617221360,[(1, -1173387493434)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2358315898318,0,12155227660703,[(5, 13307952720),(3, -1760081240151)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4016312209144,0,23453049688136,[(3, -6734070172629)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4729719470930,0,26306678735280,[(11, -2853629047144),(7, -9485614290448)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,25397506255,0,2823554092451,[(5, 7012063128909)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,20961522015,0,2805810155491,[(21, 17743936960),(7, 9349417505212)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2392365094627,0,14662828018551,[(23, -11857017863060),(15, 11686771881515)],[31,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2359534297501,0,12166193253348,[(5, 9652755171)],[37,39,47,53,55,63,111,127,175,191,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2355098313261,0,14481367708451,[(37, 17743936960),(7, 12870340228)],[39,47,55,63,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4726501885873,0,31004222355640,[(39, -11857017863060),(15, 16087925285)],[47,63,111,127,175,191,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,22179921198,0,2816775748136,[(37, 9349417505212),(21, 12870340228)],[53,55,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,17743936958,0,2794595826936,[(53, 22179921200),(39, 11686771881515),(23, 16087925285)],[55,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2389147509570,0,17023017262608,[(55, -14228421435672),(47, 14024126257818),(31, 19305510342)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2349443929841,0,14405301029835,[(15, 11901377705445)],[79,95,111,127,207,223,239,255,463,479,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,12089553538,0,381174772017,[(79, 14024126257818),(31, 14281653246534)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2346226344784,0,16722569109106,[(79, 19305510342),(47, 14281653246534)],[111,127,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,8871968481,0,361088474985,[(111, 16361480634121),(95, 22523095399),(63, 16661928787623)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,4297552967800,0,29425957654334,[(11, -1124963034624)],[139,143,159,175,191,207,223,239,255,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5010960229586,0,32992993963264,[(139, -3567036308930),(15, -1406203793280)],[143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,2673605853283,0,19011788870232,[(143, 14024126257818),(31, -1687444551936)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,5007742644529,0,37971778342280,[(143, 19305510342),(47, -1687444551936)],[175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2670388268226,0,21653218872945,[(175, 16361480634121),(159, 22523095399),(63, -1968685310592)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2630684688497,0,18711340716730,[(143, 14281653246534),(79, -1687444551936)],[207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,293330312194,0,2349860082609,[(207, 16361480634121),(159, 16661928787623),(95, -1968685310592)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2627467103440,0,21309849554657,[(207, 22523095399),(175, 16661928787623),(111, -1968685310592)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,290112727137,0,2611014544233,[(239, 18698835010424),(223, 25740680456),(191, 19042204328712),(127, -2249926069248)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 207 (default : Site)) [⟨30,2340571961360,0,18727793275937,[(207, 2030789089959)],[463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,3217585057,0,28958265513,[(463, 18698835010424),(223, 2320901817096)],[479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,2337354376303,0,21036189386727,[(463, 25740680456),(239, 2320901817096)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(495, 21036189386727),(479, 28958265513),(255, 2611014544233)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,463,479,495]⟩
def initial : Sparse.Cells := [(33, 308, 1314117090896536),(32, 54, -636984799142137),(31, 54, 137948615551535),(30, 12, -150022533130011),(29, 200, 153432392419578),(28, 42, -584749030495630),(27, 42, -33892747761574),(26, 12, -174392002209519),(25, 60, -1010778188032600),(24, 16, -457273891363330),(23, 16, -265874674481158),(22, 7, -193567147026056),(21, 2, -47535961765050),(20, 56, -20116220152410),(19, 14, -192382680321249),(18, 14, -28993104934029),(17, 5, -72359205149521),(16, 28, -494650493163856),(15, 10, -74812872485928),(14, 2, -17798410544852),(13, 9, -248654881942244),(12, 4, -69441156439683),(11, 1, -17081554382015),(10, 9, -155289410292404),(9, 4, -34429104570993),(8, 1, -10079144008277),(7, 5, -131866093676746),(6, 2, -45286035695802),(5, 3, -52415957015312),(4, 1, -17091207137186),(3, 2, -31817895350544),(2, 1, -15917819643752),(1, 1, -15917819643752),(0, 1, -15922255627992)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,20,[]⟩,⟨5,64,[]⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,73,[1,36,37,63,64]⟩]
def batchB006 : List Choice := [⟨23,21,[13,14]⟩,⟨31,4,[]⟩,⟨37,10,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,6,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,7,[1]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨463,0,[]⟩,⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R08201

namespace NOTTKernel.R08201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08201

namespace NOTTKernel.R08201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08201

namespace NOTTKernel.R08201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08201

namespace NOTTKernel.R08201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08201

namespace NOTTKernel.R08201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08201

namespace NOTTKernel.R08201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08201

namespace NOTTKernel.R08201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R08201

namespace NOTTKernel.R08201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,11,207],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08201
