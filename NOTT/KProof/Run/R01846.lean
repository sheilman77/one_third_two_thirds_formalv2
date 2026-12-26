import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004236314964,[],[[335679172000000,0,2,3],[749420294303800000,0,3,4],[112650102764800000,0,5,6],[6879696187970000,7,2,3],[6885748066490000000,1,6],[6051878520000000,1,0],[6051878520000000,1,1],[6051878520000000,1,2],[6051878520000000,1,3],[6051878520000000,1,4],[6051878520000000,1,5]]⟩
def wire : List Int := (([7,2,-8422784669267,29,0,0,0,692205933760,0,0,1,1,0,862595594660,0,1,0,-170389660900,2,1,1,691600745908,0,1,0,605187852,3,2,1,861990406808,0,2,2,-340779321800,1,1210375704,5,2,1,3025939260,0,1,1,1719139310800,7,3,1,2420751408] ++ ([0,2,5,1815563556,3,2578708966200,9,2,1,1549960025605,0,1,1,-1371372070170,11,3,1,1549354837753,0,2,9,1815563556,3,-2058736501115,13,3,1,690390370205,0,2,9,2578708966200,5,-2062093292835,15,4,1,689785182353,0,3,13,2420751408,11,3438278621600,7,-2749457723780,18,2] ++ [1,690995558056,0,1,2,7495413318742,19,3,1,861385218956,0,2,18,-511168982700,3,7496018506594,23,4,1,1815563556,0,2,19,3438278621600,7,7496623694446,27,4,1,1548749649901,0,2,19,-2746100932060,11,2420751408,31,5,1,689179994501,0,3,27,4297848277000,23,-3436822154725,15,3025939260])) ++ (([34,2,1,690995558056,0,1,2,1210375704,35,3,1,861385218956,0,2,34,-511168982700,3,1815563556,39,4,1,1815563556,0,2,35,3438278621600,7,2420751408,43,4,1,1548749649901,0,2,35,-2746100932060,11,2420751408,47,5,1,689179994501,0,3,43,4297848277000,39,-3436822154725] ++ [15,3025939260,50,3,1,690390370204,0,2,34,7496018506594,18,1815563556,51,4,1,860780031104,0,3,50,-681558643600,35,7496623694446,19,2420751408,55,5,1,1210375704,0,3,51,4297848277000,39,7497228882298,23,3025939260,59,5,1,1548144462049,0,3,51,-3433465363005,43,3025939260,27,3025939260]) ++ ([63,6,1,688574806649,0,4,59,5157417932400,55,-4124186585670,47,3631127112,31,3631127112,91,5,1,860174843252,0,1,27,4569375060893,95,6,1,605187852,0,2,91,5157417932400,31,5257949867542,123,6,1,859569655400,0,2,91,3631127112,59,4131448839894,127,7,1,0,0,3] ++ [123,6016987587800,95,4236314964,63,4820023646543])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,91,95,123,127],29,127,-8422784669267,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,692205933760,0,2939818583794,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,91,95,123,127]⟩] (HAppend.hAppend [⟨1,862595594660,0,3110208244694,[(0, -170389660900)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩] [⟨2,691600745908,0,3627183014738,[(0, 605187852)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,91,95,123,127]⟩])) (HAppend.hAppend [⟨3,861990406808,0,3967962336538,[(2, -340779321800),(1, 1210375704)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3025939260,0,1391068933894,[(1, 1719139310800)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2420751408,0,1389253370338,[(5, 1815563556),(3, 2578708966200)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1549960025605,0,7407810430523,[(1, -1371372070170)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1549354837753,0,8264959334515,[(9, 1815563556),(3, -2058736501115)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,690390370205,0,4829101464323,[(9, 2578708966200),(5, -2062093292835)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,689785182353,0,4826680712915,[(13, 2420751408),(11, 3438278621600),(7, -2749457723780)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,690995558056,0,3625972639033,[(2, 7495413318742)],[18,19,23,27,31,50,51,55,59,63,91,95,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,861385218956,0,4137141621733,[(18, -511168982700),(3, 7496018506594)],[19,23,27,31,51,55,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1815563556,0,698863000133,[(19, 3438278621600),(7, 7496623694446)],[23,31,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1548749649901,0,9121503050655,[(19, -2746100932060),(11, 2420751408)],[27,31,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,689179994501,0,4823654773655,[(27, 4297848277000),(23, -3436822154725),(15, 3025939260)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,690995558056,0,4313942257830,[(2, 1210375704)],[34,35,39,43,47,50,51,55,59,63,123,127]⟩] [⟨16,861385218956,0,4825111240530,[(34, -511168982700),(3, 1815563556)],[35,39,43,47,51,55,59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,1815563556,0,1386832618930,[(35, 3438278621600),(7, 2420751408)],[39,47,55,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1548749649901,0,9121503050655,[(35, -2746100932060),(11, 2420751408)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,689179994501,0,4823654773655,[(43, 4297848277000),(39, -3436822154725),(15, 3025939260)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,690390370204,0,4312126694273,[(34, 7496018506594),(18, 1815563556)],[50,51,55,59,63,123,127]⟩]) (HAppend.hAppend [⟨21,860780031104,0,4993685337873,[(50, -681558643600),(35, 7496623694446),(19, 2420751408)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,1210375704,0,695837060873,[(51, 4297848277000),(39, 7497228882298),(23, 3025939260)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1548144462049,0,9977441578943,[(51, -3433465363005),(43, 3025939260),(27, 3025939260)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,688574806649,0,4820023646543,[(59, 5157417932400),(55, -4124186585670),(47, 3631127112),(31, 3631127112)],[63,127]⟩] (List.replicate 27 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,860174843252,0,5161654247364,[(27, 4569375060893)],[91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,605187852,0,4236314964,[(91, 5157417932400),(31, 5257949867542)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 27 (default : Site)) [⟨27,859569655400,0,6016987587800,[(91, 3631127112),(59, 4131448839894)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,0,0,0,[(123, 6016987587800),(95, 4236314964),(63, 4820023646543)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,91,95,123]⟩
def initial : Sparse.Cells := [(28, 132, 151065649345491),(27, 26, -81048106378360),(26, 26, 26954792850657),(25, 6, -16050737663150),(24, 80, -336994750322110),(23, 20, -147648132275762),(22, 20, 43487285284780),(21, 8, -10800135756712),(20, 2, -1849901198234),(19, 20, -160545800918775),(18, 6, -65949596857622),(17, 6, -35031055881042),(16, 3, -26283429718977),(15, 1, -8420969105711),(14, 20, -93097974431433),(13, 6, -43466988028508),(12, 6, 9934161777186),(11, 3, -3800820889863),(10, 1, -926766162673),(9, 8, -64755512427841),(8, 2, -16321965746339),(7, 3, -31435126596689),(6, 1, -9964546400337),(5, 3, -19069724281089),(4, 1, -6874035019367),(3, 2, -17354922757678),(2, 1, -8422179481415),(1, 1, -8593174330167),(0, 1, -8422784669267)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,68,[]⟩]
def batchB001 : List Choice := [⟨3,32,[]⟩,⟨5,45,[]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,8,[]⟩,⟨15,3,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,16,[]⟩,⟨35,10,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R01846

namespace NOTTKernel.R01846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01846

namespace NOTTKernel.R01846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01846

namespace NOTTKernel.R01846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01846

namespace NOTTKernel.R01846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01846

namespace NOTTKernel.R01846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01846

namespace NOTTKernel.R01846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01846

namespace NOTTKernel.R01846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R01846

namespace NOTTKernel.R01846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01846
