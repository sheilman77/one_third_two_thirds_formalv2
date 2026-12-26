import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006939872247,[],[[33496721302840000,7,5,6],[33555826807200000,7,6,7],[329474518899500000,6,7],[8674840310000000,1,0],[8674840310000000,1,1],[8674840310000000,1,2],[8674840310000000,1,3],[8674840310000000,1,4],[8674840310000000,1,5],[8674840310000000,1,6],[8674840310000000,1,7]]⟩
def wire : List Int := (([8,7,-29087476958835,18,0,0,0,3301685061240,0,0,1,1,0,3300817577209,0,1,0,867484031,2,1,0,3300817577209,0,1,0,867484031,3,2,1,4440391471048,0,2,2,-2279147787678,1,-2279147787678,5,2,1,3299950093178,0,1,1,1734968062,7,3,1,4439523987017] ++ [0,2,5,-3418721681517,3,2602452093,15,4,1,4438656502986,0,1,7,3469936124,31,5,1,5270350026938,0,1,15,-4158467619760,63,6,1,1087249404641,0,1,31,25098603733782,95,6,1,4429541917179,0,1,31,5044848658554,127,7,1,246441294882,0,2,95,29281704356079,63,5885656768313]) ++ ([131,3,1,4193950176166,0,1,3,739323884646,135,4,1,4193082692135,0,2,131,3469936124,7,985765179528,143,5,1,4192215208104,0,2,135,4337420155,15,1232206474410,159,6,1,5023908732056,0,2,143,-4990161143712,31,1478647769292,191,7,1,840808109759,0,2,159,29281704356079,63,1725089064174] ++ [223,7,1,4183100622297,0,2,159,5885656768313,95,1725089064174,255,8,1,0,0,3,223,33464804978376,191,6726464878072,127,1971530359056]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,131,135,143,159,191,223,255],18,255,-29087476958835,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3301685061240,0,25384673948091,[],[0,1,2,3,5,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩] [⟨1,3300817577209,0,25383806464060,[(0, 867484031)],[1,3,5,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,3300817577209,0,26524247841930,[(0, 867484031)],[2,3,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩] [⟨3,4440391471048,0,28803395629608,[(2, -2279147787678),(1, -2279147787678)],[3,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3299950093178,0,25382071495998,[(1, 1734968062)],[5,7,15,31,63,95,127,135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4439523987017,0,28800793177515,[(5, -3418721681517),(3, 2602452093)],[7,15,31,63,95,127,135,143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4438656502986,0,28797323241391,[(7, 3469936124)],[15,31,63,95,127,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5270350026938,0,32955790861151,[(15, -4158467619760)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,1087249404641,0,7857187127369,[(31, 25098603733782)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,4429541917179,0,31253234715135,[(31, 5044848658554)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,246441294882,0,1971530359056,[(95, 29281704356079),(63, 5885656768313)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,4193950176166,0,31025815446718,[(3, 739323884646)],[131,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4193082692135,0,31022345510594,[(131, 3469936124),(7, 985765179528)],[135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4192215208104,0,31018008090439,[(135, 4337420155),(15, 1232206474410)],[143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5023908732056,0,36008169234151,[(143, -4990161143712),(31, 1478647769292)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,840808109759,0,6726464878072,[(159, 29281704356079),(63, 1725089064174)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,4183100622297,0,33464804978376,[(159, 5885656768313),(95, 1725089064174)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 33464804978376),(191, 6726464878072),(127, 1971530359056)],[255]⟩])))))).toArray,[3,5,7,15,31,63,95,127,131,135,143,159,191,223]⟩
def initial : Sparse.Cells := [(17, 34, 50881726520772),(16, 14, -410842832572620),(15, 14, -93325043881510),(14, 11, -388199971332302),(13, 8, -245019726630537),(12, 5, -153518537153877),(11, 2, -61252866755672),(10, 6, -19457357169706),(9, 3, -92560352884283),(8, 3, -32399087658599),(7, 3, -107694898859945),(6, 3, -95219496000665),(5, 3, -95229905809037),(4, 1, -29084874506742),(3, 2, -62731514524964),(2, 1, -29086609474804),(1, 1, -29086609474804),(0, 1, -29087476958835)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,9,[4,5,6,7,8]⟩,⟨95,0,[]⟩,⟨127,5,[1,2,3,4]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10711

namespace NOTTKernel.R10711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10711

namespace NOTTKernel.R10711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10711

namespace NOTTKernel.R10711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10711

namespace NOTTKernel.R10711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10711

namespace NOTTKernel.R10711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10711

namespace NOTTKernel.R10711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10711
