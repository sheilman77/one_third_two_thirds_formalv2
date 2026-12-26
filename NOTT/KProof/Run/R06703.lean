import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,5,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034483020166,[],[[122060788397900000,4,2,3],[43896960580100000,7,3,4],[23152656267410000000,1,6],[2079356577008000000000,5,4,6],[49261457380000000,1,0],[49261457380000000,1,1],[49261457380000000,1,2],[49261457380000000,1,3],[49261457380000000,1,4],[49261457380000000,1,5]]⟩
def wire : List Int := (([7,3,-17562145411504,26,0,0,0,2344822501167,0,0,1,1,1,5599172141610,0,1,0,-3254349640443,2,1,1,2339896355429,0,1,0,4926145738,3,2,1,5683106249826,0,2,2,-6686419788794,1,-167868216432,5,2,1,4284777857940,0,1,1,2628788567340,7,3,1,4368711966156] ++ ([0,2,5,-251802324648,3,3943182851010,11,3,1,1329172720885,0,1,3,13061800586823,15,4,1,14778437215,0,2,11,5257577134680,7,17415734115764,17,2,1,5825228899866,0,1,1,-452113516512,19,3,1,5909163008082,0,2,17,-251802324648,3,-678170274768,21,3,1,4510834616196,0,2] ++ [17,3943182851010,5,-678170274768,23,4,1,4594768724412,0,3,21,-335736432864,19,5257577134680,7,-904227033024,27,4,1,1555229479141,0,2,19,17415734115764,11,-904227033024,31,5,1,240835195471,0,3,27,6571971418350,23,21769667644705,15,-1130283791280,37,3,1,4279851712202,0,1,5,14778437214,39,4])) ++ ([1,4363785820418,0,2,37,-335736432864,7,19704582952,47,5,1,9852291477,0,2,39,21769667644705,15,24630728690,53,4,1,4505908470458,0,2,37,-904227033024,21,19704582952,55,5,1,4589842578674,0,3,53,-419670541080,39,-1130283791280,23,24630728690,63,6,1,235909049733,0,3,55,26123601173646] ++ ([47,-1356340549536,31,29556874428,83,4,1,5673253958349,0,1,19,943636198932,87,5,1,4358859674679,0,2,83,6571971418350,23,1179545248665,91,5,1,1319320429408,0,2,83,21769667644705,27,1179545248665,95,6,1,4926145738,0,3,91,7886365702020,87,26123601173646,31,1415454298398,119,6,1,4353933528941] ++ [0,2,87,29556874428,55,1415454298398,127,7,1,0,0,3,119,30477534702587,95,34483020166,63,1651363348131])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,83,87,91,95,119,127],26,127,-17562145411504,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2344822501167,0,11957537605731,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨1,5599172141610,0,18471163032355,[(0, -3254349640443)],[1,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,83,87,91,95,119,127]⟩] [⟨2,2339896355429,0,11952611459993,[(0, 4926145738)],[2,3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩])) (HAppend.hAppend [⟨3,5683106249826,0,18639031248787,[(2, -6686419788794),(1, -167868216432)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4284777857940,0,17483585318400,[(1, 2628788567340)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4368711966156,0,17735387643048,[(5, -251802324648),(3, 3943182851010)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,1329172720885,0,5577230661964,[(3, 13061800586823)],[11,15,27,31,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,14778437215,0,319653527284,[(11, 5257577134680),(7, 17415734115764)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5825228899866,0,25185840528030,[(1, -452113516512)],[17,19,21,23,27,31,53,55,63,83,87,91,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5909163008082,0,25437642852678,[(17, -251802324648),(3, -678170274768)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,4510834616196,0,22883868530405,[(17, 3943182851010),(5, -678170274768)],[21,23,31,53,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,4594768724412,0,23219604963269,[(21, -335736432864),(19, 5257577134680),(7, -904227033024)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1555229479141,0,8021908736914,[(19, 17415734115764),(11, -904227033024)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,240835195471,0,1449937318564,[(27, 6571971418350),(23, 21769667644705),(15, -1130283791280)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,4279851712202,0,21728954010436,[(5, 14778437214)],[37,39,47,53,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,4363785820418,0,22064690443300,[(37, -335736432864),(7, 19704582952)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,9852291477,0,295022798595,[(39, 21769667644705),(15, 24630728690)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,4505908470458,0,27355293980697,[(37, -904227033024),(21, 19704582952)],[53,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,4589842578674,0,27774964521777,[(53, -419670541080),(39, -1130283791280),(23, 24630728690)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,235909049733,0,1651363348131,[(55, 26123601173646),(47, -1356340549536),(31, 29556874428)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) (HAppend.hAppend [⟨20,5673253958349,0,29690516366891,[(19, 943636198932)],[83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,4358859674679,0,26158084193812,[(83, 6571971418350),(23, 1179545248665)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,1319320429408,0,7920848722186,[(83, 21769667644705),(27, 1179545248665)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,4926145738,0,34483020166,[(91, 7886365702020),(87, 26123601173646),(31, 1415454298398)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,4353933528941,0,30477534702587,[(87, 29556874428),(55, 1415454298398)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 30477534702587),(95, 34483020166),(63, 1651363348131)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(25, 105, 687207873619199),(24, 26, -444984722808170),(23, 37, 166064558577901),(22, 8, -30837522624977),(21, 11, -183810193157756),(20, 3, -65273845168786),(19, 42, 103079003214562),(18, 15, -282731469745092),(17, 3, -55229048391337),(16, 9, 847938097880),(15, 4, -74230696161575),(14, 1, -18172928047393),(13, 18, 4783558463204),(12, 5, -36770406633631),(11, 8, -147688624233340),(10, 2, -36191302476824),(9, 3, -68104753765582),(8, 1, -21268608568459),(7, 5, -12123189962815),(6, 2, -19104401149293),(5, 3, -55781145430174),(4, 1, -18187706484607),(3, 2, -45228002322939),(2, 1, -17557219265766),(1, 1, -20816495051947),(0, 1, -17562145411504)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,21,[9,10,11,12]⟩,⟨15,11,[1,2,3]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06703

namespace NOTTKernel.R06703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06703

namespace NOTTKernel.R06703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06703

namespace NOTTKernel.R06703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06703

namespace NOTTKernel.R06703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06703

namespace NOTTKernel.R06703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06703

namespace NOTTKernel.R06703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,5,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06703
