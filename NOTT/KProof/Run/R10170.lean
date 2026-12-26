import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023874436104,[],[[38571219664430000,7,3,4],[38507307062100000,3,5,6,5],[1390718883634000000000,5,4,6],[22813634318180000,7,6,7],[208572264748400000,6,7],[29843045130000000,1,0],[29843045130000000,1,1],[29843045130000000,1,2],[29843045130000000,1,3],[29843045130000000,1,4],[29843045130000000,1,5],[29843045130000000,1,6],[29843045130000000,1,7]]⟩
def wire : List Int := (([8,7,-17661435028287,26,0,0,0,2109597083585,0,0,1,1,0,2106612779072,0,1,0,2984304513,2,1,0,2106612779072,0,1,0,2984304513,3,2,1,2103628474559,0,2,2,5968609026,1,5968609026,5,2,1,2864633561754,0,1,1,-1516041565364,7,3,1,5246867601203] ++ ([0,2,5,-7146702118347,3,-9429717379932,15,4,1,428073665488,0,1,7,19275175742860,23,4,1,6319567495865,0,1,7,-4290799578648,31,5,1,1500773560150,0,2,23,24093969678575,15,-5363499473310,39,4,1,4822998430502,0,1,7,1695476682804,47,5,1,4204494787,0,2,39,24093969678575] ++ [15,2119345853505,55,5,1,5895698325164,0,2,39,-5363499473310,23,2119345853505,63,6,1,1076904389449,0,3,55,28912763614290,47,-6436199367972,31,2543215024206,95,6,1,425184897096,0,1,31,6453531978324,127,7,1,1315726395,0,2,95,2967084194907,63,7529120641378,133,3,1,2863317835359,0,1])) ++ ([5,3947179185,135,4,1,5245551874808,0,2,133,-9528936157796,7,5262905580,143,5,1,426757939093,0,2,135,24093969678575,15,6578631975,151,5,1,6318251769470,0,2,135,-5363499473310,23,6578631975,159,6,1,1499457833755,0,3,151,28912763614290,143,-6436199367972,31,7894358370,167,5,1,4821682704107] ++ ([0,2,135,2119345853505,39,6578631975,175,6,1,2888768392,0,3,167,28912763614290,143,2543215024206,47,7894358370,183,6,1,5894382598769,0,3,167,-6436199367972,151,2543215024206,55,7894358370,191,7,1,1075588663054,0,4,183,33731557550005,175,-7508899262634,159,2967084194907,63,9210084765,223,7,1,423869170701] ++ [0,2,159,7529120641378,95,9210084765,255,8,1,0,0,3,223,3390953365608,191,8604709304432,127,10525811160])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,133,135,143,151,159,167,175,183,191,223,255],26,255,-17661435028287,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2109597083585,0,13077204214538,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,133,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,2106612779072,0,13074219910025,[(0, 2984304513)],[1,3,5,7,15,23,31,39,47,55,63,95,127,133,135,143,151,159,167,175,183,191,223,255]⟩] [⟨2,2106612779072,0,13074219910025,[(0, 2984304513)],[2,3,7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,2103628474559,0,13068251300999,[(2, 5968609026),(1, 5968609026)],[3,7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2864633561754,0,15351266562584,[(1, -1516041565364)],[5,7,15,23,31,39,47,55,63,95,127,133,135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5246867601203,0,22497968680931,[(5, -7146702118347),(3, -9429717379932)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,428073665488,0,3222792938071,[(7, 19275175742860)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6319567495865,0,33525111662966,[(7, -4290799578648)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,1500773560150,0,9431141984391,[(23, 24093969678575),(15, -5363499473310)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,4822998430502,0,25197416763141,[(7, 1695476682804)],[39,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4204494787,0,1103447084566,[(39, 24093969678575),(15, 2119345853505)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5895698325164,0,36452410066828,[(39, -5363499473310),(23, 2119345853505)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,1076904389449,0,7539646452538,[(55, 28912763614290),(47, -6436199367972),(31, 2543215024206)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,425184897096,0,2977610006067,[(31, 6453531978324)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1315726395,0,10525811160,[(95, 2967084194907),(63, 7529120641378)],[127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,2863317835359,0,18204058586783,[(5, 3947179185)],[133,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,5245551874808,0,27732994744579,[(133, -9528936157796),(7, 5262905580)],[135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,426757939093,0,3639025066004,[(135, 24093969678575),(15, 6578631975)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,6318251769470,0,39832837621276,[(135, -5363499473310),(23, 6578631975)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1499457833755,0,10920074006986,[(151, 28912763614290),(143, -6436199367972),(31, 7894358370)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4821682704107,0,30008573656088,[(135, 2119345853505),(39, 6578631975)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,2888768392,0,1095810041798,[(167, 28912763614290),(143, 2543215024206),(47, 7894358370)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5894382598769,0,42336266854437,[(167, -6436199367972),(151, 2543215024206),(55, 7894358370)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1075588663054,0,8604709304432,[(183, 33731557550005),(175, -7508899262634),(159, 2967084194907),(63, 9210084765)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,423869170701,0,3390953365608,[(159, 7529120641378),(95, 9210084765)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 3390953365608),(191, 8604709304432),(127, 10525811160)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,95,127,133,135,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(25, 128, 449976696420609),(24, 26, -32306391873830),(23, 78, -301905994000626),(22, 20, -605726010661079),(21, 20, -10685133793002),(20, 7, -176071329986342),(19, 20, -161838609394665),(18, 7, -223961540077958),(17, 7, -35433737505894),(16, 4, -109169285947854),(15, 1, -19170545109953),(14, 24, 24604349575721),(13, 6, -21105455815315),(12, 18, -107616871323210),(11, 6, -178489616340637),(10, 6, -19419282920458),(9, 3, -75399163348433),(8, 6, -59826647685259),(7, 3, -93357992132789),(6, 3, -22660066168265),(5, 3, -80485593396845),(4, 1, -19174492289138),(3, 2, -35304964229496),(2, 1, -17658450723774),(1, 1, -17658450723774),(0, 1, -17661435028287)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,22,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,3,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10170

namespace NOTTKernel.R10170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10170

namespace NOTTKernel.R10170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10170

namespace NOTTKernel.R10170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10170

namespace NOTTKernel.R10170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10170

namespace NOTTKernel.R10170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10170

namespace NOTTKernel.R10170
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10170
