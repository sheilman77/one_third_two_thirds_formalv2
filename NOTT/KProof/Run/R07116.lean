import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090272031848,[],[[42049165535310000,7,5,6],[2068355851680000000000,5,6,7],[795083446469000,12,4,6],[146582207416000000000,25,7,20,173],[112840039810000000,1,0],[112840039810000000,1,1],[112840039810000000,1,2],[112840039810000000,1,3],[112840039810000000,1,4],[112840039810000000,1,5],[112840039810000000,1,6],[112840039810000000,1,7]]⟩
def wire : List Int := (([8,1,-23401877178828,23,0,0,0,3021916180167,0,0,1,1,1,3010632176186,0,1,0,11284003981,2,1,1,3010632176186,0,1,0,11284003981,3,2,1,2999348172205,0,2,2,22568007962,1,22568007962,5,2,1,2999348172205,0,1,1,22568007962,7,3,1,6101552029285] ++ [0,2,5,-9306611571240,3,-9306611571240,11,3,1,2988064168224,0,1,3,33852011943,15,4,1,6090268025304,0,2,11,-12408815428320,7,45136015924,21,3,1,2192980721755,0,1,5,2419102351350,23,4,1,5295184578835,0,2,21,-12408815428320,7,3225469801800,31,5,1,5283900574854,0,2]) ++ ([23,56420019905,15,4031837252250,47,5,1,828935458412,0,1,15,26306662834460,63,6,1,22568007962,0,2,47,4838204702700,31,31567995401352,71,4,1,6953556321944,0,1,7,-3408017170636,79,5,1,6942272317963,0,2,71,56420019905,15,-4260021463295,87,5,1,6147188871494,0,2,71,4031837252250] ++ ([23,-4260021463295,95,6,1,6135904867513,0,3,87,67704023886,79,4838204702700,31,-5112025755954,111,6,1,1680939751071,0,2,79,31567995401352,47,-5112025755954,127,7,1,874572300621,0,3,111,5644572153150,95,36829327968244,63,-5964030048613,207,6,1,6067700017342,0,1,79,5247433803726,223,7,1,5261332566892] ++ [0,2,207,5644572153150,95,6122006104347,239,7,1,806367450450,0,2,207,36829327968244,111,6122006104347,255,8,1,0,0,3,239,6450939603600,223,42090660535136,127,6996578404968])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239,255],23,255,-23401877178828,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3021916180167,0,19836304489081,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] [⟨1,3010632176186,0,19825020485100,[(0, 11284003981)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3010632176186,0,19825020485100,[(0, 11284003981)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2999348172205,0,19802452477138,[(2, 22568007962),(1, 22568007962)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2999348172205,0,22667250700642,[(1, 22568007962)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6101552029285,0,32222551909439,[(5, -9306611571240),(3, -9306611571240)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2988064168224,0,19768600465195,[(3, 33852011943)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6090268025304,0,32177415893515,[(11, -12408815428320),(7, 45136015924)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2192980721755,0,20248148349292,[(5, 2419102351350)],[21,23,31,63,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5295184578835,0,32656963777612,[(21, -12408815428320),(7, 3225469801800)],[23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5283900574854,0,32600543757707,[(23, 56420019905),(15, 4031837252250)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,828935458412,0,5870753059055,[(15, 26306662834460)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,22568007962,0,1032548356355,[(47, 4838204702700),(31, 31567995401352)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,6953556321944,0,44197361129204,[(7, -3408017170636)],[71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6942272317963,0,44140941109299,[(71, 56420019905),(15, -4260021463295)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6147188871494,0,43893610397098,[(71, 4031837252250),(23, -4260021463295)],[87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6135904867513,0,43825906373212,[(87, 67704023886),(79, 4838204702700),(31, -5112025755954)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1680939751071,0,12572945707947,[(79, 31567995401352),(47, -5112025755954)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,874572300621,0,6996578404968,[(111, 5644572153150),(95, 36829327968244),(63, -5964030048613)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨19,6067700017342,0,43280267571844,[(79, 5247433803726)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5261332566892,0,42090660535136,[(207, 5644572153150),(95, 6122006104347)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,806367450450,0,6450939603600,[(207, 36829327968244),(111, 6122006104347)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 6450939603600),(223, 42090660535136),(127, 6996578404968)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(22, 104, 923937611385495),(21, 21, 7836266170150),(20, 32, -875863675408418),(19, 8, -256773817886362),(18, 51, -47231346829557),(17, 13, -109610619045951),(16, 24, -811174581251584),(15, 7, -234897774875543),(14, 8, -298753288316170),(13, 3, -108247961726283),(12, 14, -233035080246),(11, 5, -37841165160827),(10, 9, -270694852045087),(9, 4, -121705239052830),(8, 1, -20948922815535),(7, 5, -169374479333127),(6, 2, -46668346309884),(5, 3, -98023910214375),(4, 1, -23368025166885),(3, 2, -46736050333770),(2, 1, -23390593174847),(1, 1, -23390593174847),(0, 1, -23401877178828)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07116

namespace NOTTKernel.R07116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07116

namespace NOTTKernel.R07116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07116

namespace NOTTKernel.R07116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07116

namespace NOTTKernel.R07116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07116

namespace NOTTKernel.R07116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07116

namespace NOTTKernel.R07116
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07116
