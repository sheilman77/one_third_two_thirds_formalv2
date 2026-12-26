import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004208629474,[],[[369432057845000000,0,2,3],[501816022316600000,0,3,4],[79286700254500000,0,5,6],[4952534286210000000,1,6],[6012327820000000,1,0],[6012327820000000,1,1],[6012327820000000,1,2],[6012327820000000,1,3],[6012327820000000,1,4],[6012327820000000,1,5]]⟩
def wire : List Int := (([7,2,-7329785183448,29,0,0,0,498860825313,0,0,1,1,0,498259592531,0,1,0,601232782,2,1,1,498259592531,0,1,0,601232782,3,2,1,497658359749,0,2,2,1202465564,1,1202465564,5,2,1,497658359749,0,1,1,1202465564,7,3,1,497057126967] ++ ([0,2,5,1803698346,3,1803698346,9,2,1,497658359749,0,1,1,3695523044014,11,3,1,497057126967,0,2,9,1803698346,3,3696124276796,13,3,1,497057126967,0,2,9,1803698346,5,1803698346,15,4,1,496455894185,0,3,13,2404931128,11,2404931128,7,2404931128,18,2] ++ [1,497658359749,0,1,2,5019362688730,19,3,1,497057126967,0,2,18,1803698346,3,5019963921512,23,4,1,496455894185,0,2,19,2404931128,7,5020565154294,27,4,1,496455894185,0,2,19,3696725509578,11,2404931128,31,5,1,495854661403,0,3,27,3006163910,23,3006163910,15,3006163910])) ++ (([34,2,1,497658359749,0,1,2,1202465564,35,3,1,497057126967,0,2,34,1803698346,3,1803698346,39,4,1,496455894185,0,2,35,2404931128,7,2404931128,43,4,1,496455894185,0,2,35,3696725509578,11,2404931128,47,5,1,495854661403,0,3,43,3006163910,39,3006163910] ++ [15,3006163910,50,3,1,497057126967,0,2,34,5019963921512,18,1803698346,51,4,1,496455894185,0,3,50,2404931128,35,5020565154294,19,2404931128,55,5,1,495854661403,0,3,51,3006163910,39,5021166387076,23,3006163910,59,5,1,495854661403,0,3,51,3697326742360,43,3006163910,27,3006163910]) ++ ([63,6,1,495253428621,0,4,59,3607396692,55,3607396692,47,3607396692,31,3607396692,87,5,1,1202465564,0,1,23,3269134145650,95,6,1,601232782,0,2,87,3607396692,31,3764387574271,119,6,1,601232782,0,2,87,3607396692,55,2971520571726,127,7,1,0,0,3] ++ [119,4208629474,95,4208629474,63,3466774000347])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,87,95,119,127],29,127,-7329785183448,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,498860825313,0,3479399888769,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend [⟨1,498259592531,0,3478798655987,[(0, 601232782)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] [⟨2,498259592531,0,3478798655987,[(0, 601232782)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,497658359749,0,3477596190423,[(2, 1202465564),(1, 1202465564)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,497658359749,0,3477596190423,[(1, 1202465564)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,497057126967,0,3475792492077,[(5, 1803698346),(3, 1803698346)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,497658359749,0,3477596190423,[(1, 3695523044014)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,497057126967,0,3475792492077,[(9, 1803698346),(3, 3696124276796)],[11,15,27,31,43,47,59,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,497057126967,0,3475792492077,[(9, 1803698346),(5, 1803698346)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,496455894185,0,3473387560949,[(13, 2404931128),(11, 2404931128),(7, 2404931128)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,497658359749,0,2982943994584,[(2, 5019362688730)],[18,19,23,27,31,50,51,55,59,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,497057126967,0,2981140296238,[(18, 1803698346),(3, 5019963921512)],[19,23,27,31,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,496455894185,0,2978735365110,[(19, 2404931128),(7, 5020565154294)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,496455894185,0,3473387560949,[(19, 3696725509578),(11, 2404931128)],[27,31,59,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,495854661403,0,3470381397039,[(27, 3006163910),(23, 3006163910),(15, 3006163910)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,497658359749,0,3477596190423,[(2, 1202465564)],[34,35,39,43,47,50,51,55,59,63,119,127]⟩] [⟨16,497057126967,0,3475792492077,[(34, 1803698346),(3, 1803698346)],[35,39,43,47,51,55,59,63,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,496455894185,0,3473387560949,[(35, 2404931128),(7, 2404931128)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,496455894185,0,3473387560949,[(35, 3696725509578),(11, 2404931128)],[43,47,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,495854661403,0,3470381397039,[(43, 3006163910),(39, 3006163910),(15, 3006163910)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,497057126967,0,2981140296238,[(34, 5019963921512),(18, 1803698346)],[50,51,55,59,63,119,127]⟩]) (HAppend.hAppend [⟨21,496455894185,0,2978735365110,[(50, 2404931128),(35, 5020565154294),(19, 2404931128)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,495854661403,0,2975729201200,[(51, 3006163910),(39, 5021166387076),(23, 3006163910)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,495854661403,0,3470381397039,[(51, 3697326742360),(43, 3006163910),(27, 3006163910)],[59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,495253428621,0,3466774000347,[(59, 3607396692),(55, 3607396692),(47, 3607396692),(31, 3607396692)],[63,127]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1202465564,0,7816026166,[(23, 3269134145650)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,601232782,0,4208629474,[(87, 3607396692),(31, 3764387574271)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,601232782,0,4208629474,[(87, 3607396692),(55, 2971520571726)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(119, 4208629474),(95, 4208629474),(63, 3466774000347)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,87,95,119]⟩
def initial : Sparse.Cells := [(28, 132, 76650151649062),(27, 26, 19181055522760),(26, 26, 16781838903334),(25, 6, 5781129079128),(24, 80, -236873511537440),(23, 20, -17329159810534),(22, 20, -46052129371040),(21, 8, -18444901059696),(20, 2, -4616035127180),(19, 20, -109472128049860),(18, 6, -21776713663068),(17, 6, -43942637133768),(16, 3, -21978533360268),(15, 1, -7327981485102),(14, 20, -64308686041366),(13, 6, -6722232993570),(12, 6, -13833675794772),(11, 3, -6924052690770),(10, 1, -2309821261936),(9, 8, -43812900531224),(8, 2, -10958034995062),(7, 3, -10895571624918),(6, 1, -3633660906652),(5, 3, -21978533360268),(4, 1, -7327981485102),(3, 2, -14655962970204),(2, 1, -7329183950666),(1, 1, -7329183950666),(0, 1, -7329785183448)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,28,[]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,16,[]⟩,⟨35,10,[]⟩]
def batchB015 : List Choice := [⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB015))⟩
end NOTTKernel.R01845

namespace NOTTKernel.R01845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01845

namespace NOTTKernel.R01845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01845

namespace NOTTKernel.R01845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01845

namespace NOTTKernel.R01845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01845

namespace NOTTKernel.R01845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01845

namespace NOTTKernel.R01845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01845

namespace NOTTKernel.R01845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB015))
end NOTTKernel.R01845

namespace NOTTKernel.R01845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01845
