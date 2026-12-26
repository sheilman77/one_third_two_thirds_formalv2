import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,17],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10110549983223,[],[[23362553888520000,7,2,3],[33814896513970000,7,3,4],[17091698229020000000,1,5],[1690744825698000000000,5,4,5],[900765308354000,13,1,3,4],[184249972040000000,1,0],[184249972040000000,1,1],[184249972040000000,1,2],[184249972040000000,1,3],[184249972040000000,1,4]]⟩
def wire : List Int := (([6,3,-9142739451392,28,0,0,0,4332508887473,0,0,1,1,1,4894760167169,0,1,0,-562251279696,2,1,1,3413318581915,0,1,0,919190305558,3,2,1,3975569861611,0,2,2,-1124502559392,1,1838380611116,5,2,1,1959403504214,0,1,1,5870713325910,7,3,1,1040213198656] ++ ([0,2,5,2757570916674,3,8806069988865,9,2,1,3891396962920,0,1,1,2006726408498,11,3,1,2972206657362,0,2,9,2757570916674,3,3010089612747,13,3,1,956040299965,0,2,9,8806069988865,5,3010089612747,15,4,1,36849994407,0,3,13,3676761222232,11,11741426651820,7,4013452816996,16,1] ++ [1,4314083890270,0,1,0,18424997203,17,2,1,4876335169966,0,2,16,-1124502559392,1,36849994406,18,2,1,3394893584712,0,2,16,1838380611116,2,36849994406,19,3,1,3957144864408,0,3,18,-1686753839088,17,2757570916674,3,55274991609,21,3,1,1940978507011,0,2,17,8806069988865,5,55274991609])) ++ (([23,4,1,1021788201453,0,3,21,3676761222232,19,11741426651820,7,73699988812,25,3,1,3872971965717,0,2,17,3010089612747,9,55274991609,27,4,1,2953781660159,0,3,25,3676761222232,19,4013452816996,11,73699988812,29,4,1,937615302762,0,3,25,11741426651820,21,4013452816996,13,73699988812,31,5] ++ [1,18424997204,0,4,29,4595951527790,27,14676783314775,23,5016816021245,15,92124986015,49,3,1,4857910172762,0,1,17,55274991612,51,4,1,3938719867204,0,2,49,3676761222232,19,73699988816,53,4,1,1922553509807,0,2,49,11741426651820,21,73699988816,55,5,1,1003363204249,0,3,53,4595951527790]) ++ ([51,14676783314775,23,92124986020,57,4,1,3854546968513,0,2,49,4013452816996,25,73699988816,59,5,1,2935356662955,0,3,57,4595951527790,51,5016816021245,27,92124986020,61,5,1,919190305558,0,3,57,14676783314775,53,5016816021245,29,92124986020,63,6,1,0,0,4,61,5515141833348,59,17612139977730] ++ [55,6020179225494,31,110549983224])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63],28,63,-9142739451392,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4332508887473,0,12197987850432,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩] (HAppend.hAppend [⟨1,4894760167169,0,12760239130128,[(0, -562251279696)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩] [⟨2,3413318581915,0,11897695215708,[(0, 919190305558)],[2,3,7,11,15,18,19,23,27,31,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,3975569861611,0,13022197775100,[(2, -1124502559392),(1, 1838380611116)],[3,7,11,15,19,23,27,31,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1959403504214,0,6889525804218,[(1, 5870713325910)],[5,7,13,15,21,23,29,31,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1040213198656,0,4216127786235,[(5, 2757570916674),(3, 8806069988865)],[7,15,23,31,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3891396962920,0,12685506180336,[(1, 2006726408498)],[9,11,13,15,25,27,29,31,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2972206657362,0,11944101621059,[(9, 2757570916674),(3, 3010089612747)],[11,15,27,31,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,956040299965,0,3879436191471,[(9, 8806069988865),(5, 3010089612747)],[13,15,29,31,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,36849994407,0,202674969239,[(13, 3676761222232),(11, 11741426651820),(7, 4013452816996)],[15,31,63]⟩] (HAppend.hAppend [⟨10,4314083890270,0,16401521757483,[(0, 18424997203)],[16,17,18,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩] [⟨11,4876335169966,0,17526024316875,[(16, -1124502559392),(1, 36849994406)],[17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨12,3394893584712,0,15182038817201,[(16, 1838380611116),(2, 36849994406)],[18,19,23,27,31,51,55,59,63]⟩] (HAppend.hAppend [⟨13,3957144864408,0,16868792656289,[(18, -1686753839088),(17, 2757570916674),(3, 55274991609)],[19,23,27,31,51,55,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨14,1940978507011,0,8719954328010,[(17, 8806069988865),(5, 55274991609)],[21,23,29,31,53,55,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1021788201453,0,5127366004469,[(21, 3676761222232),(19, 11741426651820),(7, 73699988812)],[23,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,3872971965717,0,16447928162834,[(17, 3010089612747),(9, 55274991609)],[25,27,29,31,57,59,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,2953781660159,0,14787333297999,[(25, 3676761222232),(19, 4013452816996),(11, 73699988812)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,937615302762,0,4706501511014,[(25, 11741426651820),(21, 4013452816996),(13, 73699988812)],[29,31,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,18424997204,0,110549983224,[(29, 4595951527790),(27, 14676783314775),(23, 5016816021245),(15, 92124986015)],[31,63]⟩] (List.replicate 17 (default : Site)))) (HAppend.hAppend [⟨20,4857910172762,0,22273384506413,[(17, 55274991612)],[49,51,53,55,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,3938719867204,0,20696962540269,[(49, 3676761222232),(19, 73699988816)],[51,55,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,1922553509807,0,10531957854593,[(49, 11741426651820),(21, 73699988816)],[53,55,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨23,1003363204249,0,6020179225494,[(53, 4595951527790),(51, 14676783314775),(23, 92124986020)],[55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,3854546968513,0,20191925148123,[(49, 4013452816996),(25, 73699988816)],[57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,2935356662955,0,17612139977730,[(57, 4595951527790),(51, 5016816021245),(27, 92124986020)],[59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨26,919190305558,0,5515141833348,[(57, 14676783314775),(53, 5016816021245),(29, 92124986020)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,0,0,0,[(61, 5515141833348),(59, 17612139977730),(55, 6020179225494),(31, 110549983224)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,49,51,53,55,57,59,61]⟩
def initial : Sparse.Cells := [(27, 108, 1099971586178434),(26, 18, 83992620078922),(25, 25, -83936049960284),(24, 5, -33098170022349),(23, 25, 101535322075492),(22, 5, -2186274683053),(21, 8, -62362753821251),(20, 2, -19806407767039),(19, 40, 303877161574480),(18, 8, 20072068216064),(17, 12, -52694911757834),(16, 3, -21539767855750),(15, 12, 24584826590406),(14, 3, -6083820186102),(13, 6, -50352068431572),(12, 2, -15472632994501),(11, 2, -19916957750263),(10, 1, -9124314454189),(9, 8, 38087374383164),(8, 2, 283617873844),(7, 3, -16135176005620),(6, 1, -7698264322590),(5, 3, -679228335972),(4, 1, -3834277405178),(3, 2, -17214661825198),(2, 1, -8223549145834),(1, 1, -9704990731088),(0, 1, -9142739451392)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨49,0,[]⟩,⟨51,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨57,0,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00168

namespace NOTTKernel.R00168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00168

namespace NOTTKernel.R00168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00168

namespace NOTTKernel.R00168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00168

namespace NOTTKernel.R00168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00168

namespace NOTTKernel.R00168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00168

namespace NOTTKernel.R00168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,17],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00168
