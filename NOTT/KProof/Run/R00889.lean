import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046683437729,[],[[23428579029600000,3,3,4,3],[48767067109690000,7,4,5],[2339920775962000000000,5,5,7],[615039388350000,25,6,20000,159707],[126839296750350000000,25,7,20,173],[58354297160000000,1,0],[58354297160000000,1,1],[58354297160000000,1,2],[58354297160000000,1,3],[58354297160000000,1,4],[58354297160000000,1,5],[58354297160000000,1,6],[58354297160000000,1,7]]⟩
def wire : List Int := (([8,4,-20586853942785,24,0,0,0,2595770160500,0,0,1,1,1,2611723309282,0,1,0,-15953148782,2,1,1,6141960959758,0,1,0,-3546190799258,3,2,1,6157914108540,0,2,2,-31906297564,1,-7092381598516,5,2,1,2605887879566,0,1,1,11670859432,7,3,1,6152078678824] ++ [0,2,5,-10638572397774,3,17506289148,9,2,1,2349813510773,0,1,1,523819597018,11,3,1,5896004310031,0,2,9,-10638572397774,3,785729395527,13,3,1,2343978081057,0,2,9,17506289148,5,785729395527,15,4,1,5890168880315,0,3,13,-14184763197032,11,23341718864,7,1047639194036,23,4]) ++ ([1,291716875424,0,1,7,23441447213600,31,5,1,29807076915,0,2,23,1309548992545,15,29301809017000,34,2,1,6332990689087,0,1,2,-382059458658,35,3,1,6348943837869,0,2,34,-47859446346,3,-573089187987,39,4,1,6343108408153,0,2,35,23341718864,7,-764118917316,43,4,1,6087034039360] ++ ([0,2,35,1047639194036,11,-764118917316,47,5,1,6081198609644,0,3,43,29177148580,39,1309548992545,15,-955148646645,55,5,1,482746604753,0,2,39,29301809017000,23,-955148646645,63,6,1,220836806244,0,3,55,1571458791054,47,35162170820400,31,-1146178375974,95,6,1,11670859432,0,1,31,108817304898] ++ [127,7,1,202700588761,0,2,95,-1337208105303,63,126953522381,183,6,1,280046015992,0,1,55,1216203532566,191,7,1,18136217483,0,2,183,1833368589563,63,1418904121327,255,8,1,0,0,2,191,145089739864,127,1621604710088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,183,191,255],24,255,-20586853942785,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2595770160500,0,14501355428704,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,183,191,255]⟩] [⟨1,2611723309282,0,14517308577486,[(0, -15953148782)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,6141960959758,0,25129810107412,[(0, -3546190799258)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,6157914108540,0,25161716404976,[(2, -31906297564),(1, -7092381598516)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2605887879566,0,14505637718054,[(1, 11670859432)],[5,7,13,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6152078678824,0,25144210115828,[(5, -10638572397774),(3, 17506289148)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2349813510773,0,15527766018799,[(1, 523819597018)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5896004310031,0,29718364645547,[(9, -10638572397774),(3, 785729395527)],[11,15,31,43,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2343978081057,0,15510259729651,[(9, 17506289148),(5, 785729395527)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5890168880315,0,29695022926683,[(13, -14184763197032),(11, 23341718864),(7, 1047639194036)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,291716875424,0,1702762902228,[(7, 23441447213600)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,29807076915,0,393213909683,[(23, 1309548992545),(15, 29301809017000)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6332990689087,0,32412743941763,[(2, -382059458658)],[34,35,39,43,47,55,63,127,183,191,255]⟩] [⟨13,6348943837869,0,32460603388109,[(34, -47859446346),(3, -573089187987)],[35,39,43,47,55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6343108408153,0,32437261669245,[(35, 23341718864),(7, -764118917316)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6087034039360,0,36755341830171,[(35, 1047639194036),(11, -764118917316)],[43,47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6081198609644,0,36726164681591,[(43, 29177148580),(39, 1309548992545),(15, -955148646645)],[47,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,482746604753,0,3135452652245,[(39, 29301809017000),(23, -955148646645)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,220836806244,0,1563993861191,[(55, 1571458791054),(47, 35162170820400),(31, -1146178375974)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,11670859432,0,284396604785,[(31, 108817304898)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,202700588761,0,1621604710088,[(95, -1337208105303),(63, 126953522381)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨21,280046015992,0,1978458329427,[(55, 1216203532566)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,18136217483,0,145089739864,[(183, 1833368589563),(63, 1418904121327)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 145089739864),(127, 1621604710088)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(23, 100, 458296601923611),(22, 49, 230981112272969),(21, 9, 8314296685286),(20, 51, 137504252182818),(19, 11, -2274932982625),(18, 40, 149410333428536),(17, 9, -2631535107808),(16, 20, -549264791518925),(15, 6, -157724961753510),(14, 6, -162846449129370),(13, 3, -77569281752711),(12, 1, -24515104200701),(11, 11, -3471923336503),(10, 3, -12730494140503),(9, 8, -229084548309635),(8, 2, -39866888042009),(7, 3, -81006240830959),(6, 1, -20078987494549),(5, 3, -83054835781303),(4, 1, -20591136232135),(3, 2, -51860139729690),(2, 1, -24133044742043),(1, 1, -20602807091567),(0, 1, -20586853942785)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,13,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00889

namespace NOTTKernel.R00889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00889

namespace NOTTKernel.R00889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00889

namespace NOTTKernel.R00889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00889

namespace NOTTKernel.R00889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00889

namespace NOTTKernel.R00889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00889

namespace NOTTKernel.R00889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00889
