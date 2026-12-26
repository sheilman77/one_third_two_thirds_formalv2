import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,2,34],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042377237420,[],[[156244791400800000,4,1,2],[242279518821900000,4,4,5],[1499212389353000000000,5,5,6],[1885018577944000,12,3,5],[131526296523800000000,25,6,20,157],[60538910600000000,1,0],[60538910600000000,1,1],[60538910600000000,1,2],[60538910600000000,1,3],[60538910600000000,1,4],[60538910600000000,1,5],[60538910600000000,1,6]]⟩
def wire : List Int := (([7,4,-16754613162932,28,0,0,0,2786649376032,0,0,1,1,1,2894341693112,0,1,0,-107692317080,2,1,1,2779993241881,0,1,0,6656134151,3,2,1,2887685558961,0,2,2,-215384634160,1,13312268302,5,2,1,4513368997624,0,1,1,-3238054609024,7,3,1,4506712863473] ++ ([0,2,5,19968402453,3,-4857081913536,9,2,1,1003269224108,0,1,1,3782144938008,11,3,1,996613089957,0,2,9,19968402453,3,5673217407012,13,3,1,2622296528620,0,2,9,-4857081913536,5,5673217407012,15,4,1,2615640394469,0,3,13,26624536604,11,-6476109218048,7,7564289876016,21,3] ++ [1,1908140428643,0,1,5,7815685706943,23,4,1,1901484294492,0,2,21,26624536604,7,10420914275924,29,4,1,17067959639,0,2,21,7564289876016,13,10420914275924,31,5,1,10411825488,0,3,29,33280670755,23,9455362345020,15,13026142844905,34,2,1,3906948848576,0,1,2,-2253911213390,35,3])) ++ ([1,4014641165656,0,2,34,-323076951240,3,-3380866820085,39,4,1,5633668470168,0,2,35,-6476109218048,7,-4507822426780,43,4,1,2123568696652,0,2,35,7564289876016,11,-4507822426780,47,5,1,3742596001164,0,3,43,-8095136522560,39,9455362345020,15,-5634778033475,55,5,1,3028439901187,0,2,39,13026142844905] ++ ([23,-5634778033475,63,6,1,1137367432183,0,3,55,11346434814024,47,15631371413886,31,-6761733640170,98,3,1,2769581416393,0,1,34,3412102296549,99,4,1,2877273733473,0,2,98,-430769268320,35,4549469728732,103,5,1,4496301037985,0,2,99,-8095136522560,39,5686837160915,107,5,1,986201264469,0,2] ++ [99,9455362345020,43,5686837160915,111,6,1,2605228568981,0,3,107,-9714163827072,103,11346434814024,47,6824204593098,119,6,1,1891072469004,0,2,103,15631371413886,55,6824204593098,127,7,1,0,0,3,119,13237507283028,111,18236599982867,63,7961572025281])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,98,99,103,107,111,119,127],28,127,-16754613162932,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2786649376032,0,10471404039182,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,98,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨1,2894341693112,0,10579096356262,[(0, -107692317080)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] [⟨2,2779993241881,0,13207704784820,[(0, 6656134151)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,98,99,103,107,111,119,127]⟩])) (HAppend.hAppend [⟨3,2887685558961,0,13423089418980,[(2, -215384634160),(1, 13312268302)],[3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4513368997624,0,16613094638825,[(1, -3238054609024)],[5,7,13,15,21,23,29,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4506712863473,0,21076115006055,[(5, 19968402453),(3, -4857081913536)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1003269224108,0,6796951418254,[(1, 3782144938008)],[9,11,13,15,29,31,43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,996613089957,0,7749872011968,[(9, 19968402453),(3, 5673217407012)],[11,15,31,43,47,63,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2622296528620,0,11654033331790,[(9, -4857081913536),(5, 5673217407012)],[13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2615640394469,0,14225981230016,[(13, 26624536604),(11, -6476109218048),(7, 7564289876016)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1908140428643,0,8797408931882,[(5, 7815685706943)],[21,23,29,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1901484294492,0,10655200730131,[(21, 26624536604),(7, 10420914275924)],[23,31,55,63,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,17067959639,0,1233119055866,[(21, 7564289876016),(13, 10420914275924)],[29,31,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,10411825488,0,1199838385111,[(29, 33280670755),(23, 9455362345020),(15, 13026142844905)],[31,63,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3906948848576,0,20959131529044,[(2, -2253911213390)],[34,35,39,43,47,55,63,98,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨15,4014641165656,0,21773563192726,[(34, -323076951240),(3, -3380866820085)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,5633668470168,0,32334149684210,[(35, -6476109218048),(7, -4507822426780)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,2123568696652,0,14209273316710,[(35, 7564289876016),(11, -4507822426780)],[43,47,63,107,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,3742596001164,0,23592943439167,[(43, -8095136522560),(39, 9455362345020),(15, -5634778033475)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨19,3028439901187,0,19308006839305,[(39, 13026142844905),(23, -5634778033475)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1137367432183,0,7961572025281,[(55, 11346434814024),(47, 15631371413886),(31, -6761733640170)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 34 (default : Site)) (HAppend.hAppend [⟨21,2769581416393,0,17547029232495,[(34, 3412102296549)],[98,99,103,107,111,119,127]⟩] [⟨22,2877273733473,0,17977798500815,[(98, -430769268320),(35, 4549469728732)],[99,103,107,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,4496301037985,0,28868878696914,[(99, -8095136522560),(39, 5686837160915)],[103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,986201264469,0,8522436155795,[(99, 9455362345020),(43, 5686837160915)],[107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,2605228568981,0,18236599982867,[(107, -9714163827072),(103, 11346434814024),(47, 6824204593098)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1891072469004,0,13237507283028,[(103, 15631371413886),(55, 6824204593098)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(119, 13237507283028),(111, 18236599982867),(63, 7961572025281)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,98,99,103,107,111,119]⟩
def initial : Sparse.Cells := [(27, 105, 390553843759408),(26, 20, -137874753323425),(25, 40, -548575779715080),(24, 10, -76584370951110),(23, 10, -216988361891750),(22, 4, -62271139735978),(21, 1, -15589765945622),(20, 45, -275480509314972),(19, 10, -145442151501515),(18, 20, -407809848603700),(17, 6, -86255703560702),(16, 6, -156457699031022),(15, 3, -59899013708232),(14, 1, -19001868242171),(13, 15, -46894281025167),(12, 3, -16242941091793),(11, 4, -44602197406023),(10, 1, -12284674382093),(9, 8, -128179576678936),(8, 2, -32364385137564),(7, 3, -35526092200178),(6, 1, -13080160542004),(5, 3, -63606890388306),(4, 1, -20100360089036),(3, 2, -33812334874651),(2, 1, -16747957028781),(1, 1, -16862305480012),(0, 1, -16754613162932)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,15,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,20,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨98,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00743

namespace NOTTKernel.R00743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00743

namespace NOTTKernel.R00743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00743

namespace NOTTKernel.R00743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00743

namespace NOTTKernel.R00743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00743

namespace NOTTKernel.R00743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00743

namespace NOTTKernel.R00743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,2,34],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00743
