import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,47,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005173867989,[],[[679517264458200000,0,4,5],[27247456876500000,4,6,7],[14113787562420000,7,7,8],[15209740304110000000,32,8,100,997,9970,5],[5748742210000000,1,0],[5748742210000000,1,1],[5748742210000000,1,2],[5748742210000000,1,3],[5748742210000000,1,4],[5748742210000000,1,5],[5748742210000000,1,6],[5748742210000000,1,7],[5748742210000000,1,8]]⟩
def wire : List Int := ((([9,7,-16594409617750,36,0,0,0,1526147898398,0,0,1,1,0,1525573024177,0,1,0,574874221,2,1,0,1525573024177,0,1,0,574874221,3,2,1,1524998149956,0,2,2,1149748442,1,1149748442,5,2,1,1524998149956,0,1,1,1149748442,7,3,1,1875221465599] ++ [0,2,5,-1050669946929,3,-1050669946929,11,3,1,1544259424342,0,1,3,-57783823158,15,4,1,1894482739985,0,2,11,-1400893262572,7,-77045097544,21,3,1,1524423275735,0,1,5,1724622663,23,4,1,1874646591378,0,2,21,-1400893262572,7,2299496884,31,5,1,1893907865764,0,2]) ++ ([23,-96306371930,15,2874371105,47,5,1,1913744014371,0,1,15,6698866272652,63,6,1,1913169140150,0,2,47,3449245326,31,-115567646316,75,4,1,1251373832750,0,1,11,1171542366368,79,5,1,1601597148393,0,2,75,-1751116578215,15,1464427957960,95,6,1,1601022274172,0,2,79,3449245326] ++ [31,1757313549552,111,6,1,1620858422779,0,2,79,6679604998266,47,1757313549552,127,7,1,1620283548558,0,3,111,4024119547,95,-134828920702,63,2050199141144,175,6,1,403630614203,0,1,47,9060680401008,191,7,1,403055739982,0,2,175,4024119547,63,10570793801176,239,7,1,110745022611,0,2])) ++ (([175,2050199141144,111,10570793801176,255,8,1,110170148390,0,3,239,4598993768,191,2343084732736,127,12080907201344,263,4,1,1765051317209,0,1,7,440680593560,271,5,1,1784312591595,0,2,263,-96306371930,15,550850741950,279,5,1,1764476442988,0,2,263,2874371105,23,550850741950,287,6,1,1783737717374] ++ [0,3,279,-115567646316,271,3449245326,31,661020890340,303,6,1,1803573865981,0,2,271,6679604998266,47,661020890340,319,7,1,1802998991760,0,3,303,4024119547,287,-134828920702,63,771191038730,335,6,1,1491427000003,0,2,271,1757313549552,79,661020890340,351,7,1,1490852125782,0,3,335,4024119547]) ++ ([287,2050199141144,95,771191038730,367,7,1,1510688274389,0,3,335,6660343723880,303,2050199141144,111,771191038730,383,8,1,1510113400168,0,4,367,4598993768,351,-154090195088,319,2343084732736,127,881361187120,431,7,1,293460465813,0,2,303,10570793801176,175,771191038730,447,8,1,292885591592,0,3,431,4598993768] ++ [319,12080907201344,191,881361187120,495,8,1,574874221,0,3,431,2343084732736,367,12080907201344,239,881361187120,511,9,1,0,0,4,495,5173867989,447,2635970324328,383,13591020601512,255,991531335510])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511],36,511,-16594409617750,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1526147898398,0,12296091833930,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨1,1525573024177,0,12295516959709,[(0, 574874221)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,1525573024177,0,12304850574915,[(0, 574874221)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨3,1524998149956,0,12303700826473,[(2, 1149748442),(1, 1149748442)],[3,7,11,15,23,31,47,63,75,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1524998149956,0,12294367211267,[(1, 1149748442)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1875221465599,0,13695835348060,[(5, -1050669946929),(3, -1050669946929)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1544259424342,0,12361484649631,[(3, -57783823158)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1894482739985,0,13792716594211,[(11, -1400893262572),(7, -77045097544)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1524423275735,0,12292642588604,[(5, 1724622663)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1874646591378,0,13693535851176,[(21, -1400893262572),(7, 2299496884)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1893907865764,0,13789842223106,[(23, -96306371930),(15, 2874371105)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1913744014371,0,11997414597261,[(15, 6698866272652)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1913169140150,0,13905409869422,[(47, 3449245326),(31, -115567646316)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨13,1251373832750,0,11189942283263,[(11, 1171542366368)],[75,79,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1601597148393,0,12941058861478,[(75, -1751116578215),(15, 1464427957960)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1601022274172,0,12937609616152,[(79, 3449245326),(31, 1757313549552)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1620858422779,0,11457328856285,[(79, 6679604998266),(47, 1757313549552)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,1620283548558,0,13072438536854,[(111, 4024119547),(95, -134828920702),(63, 2050199141144)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨18,403630614203,0,2936734196253,[(47, 9060680401008)],[175,191,239,255,431,447,495,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,403055739982,0,3334616068246,[(175, 4024119547),(63, 10570793801176)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,110745022611,0,886535055109,[(175, 2050199141144),(111, 10570793801176)],[239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,110170148390,0,991531335510,[(239, 4598993768),(191, 2343084732736),(127, 12080907201344)],[255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1765051317209,0,14469355329759,[(7, 440680593560)],[263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,1784312591595,0,14585497850296,[(263, -96306371930),(15, 550850741950)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1764476442988,0,14466480958654,[(263, 2874371105),(23, 550850741950)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1783737717374,0,14582048604970,[(279, -115567646316),(271, 3449245326),(31, 661020890340)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨26,1803573865981,0,12919052401901,[(271, 6679604998266),(47, 661020890340)],[303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,1802998991760,0,14716877525672,[(303, 4024119547),(287, -134828920702),(63, 771191038730)],[319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨28,1491427000003,0,13440954525971,[(271, 1757313549552),(79, 661020890340)],[335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,1490852125782,0,13436930406424,[(335, 4024119547),(287, 2050199141144),(95, 771191038730)],[351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,1510688274389,0,12086081069333,[(335, 6660343723880),(303, 2050199141144),(111, 771191038730)],[367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,1510113400168,0,13591020601512,[(367, 4598993768),(351, -154090195088),(319, 2343084732736),(127, 881361187120)],[383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨32,293460465813,0,2348258600725,[(303, 10570793801176),(175, 771191038730)],[431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,292885591592,0,2635970324328,[(431, 4598993768),(319, 12080907201344),(191, 881361187120)],[447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨34,574874221,0,5173867989,[(431, 2343084732736),(367, 12080907201344),(239, 881361187120)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,0,0,0,[(495, 5173867989),(447, 2635970324328),(383, 13591020601512),(255, 991531335510)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(35, 429, 367566499474399),(34, 75, 189404732146842),(33, 88, -214729515989806),(32, 18, -6624177514024),(31, 188, -2385630015823604),(30, 40, -354372713438870),(29, 55, -849729951721444),(28, 15, -236122828653624),(27, 51, -761263039699446),(26, 13, -137434261210948),(25, 24, -414099619097812),(24, 7, -120311016934645),(23, 8, -138406612731722),(22, 3, -51608023045368),(21, 78, -86283446753108),(20, 17, 10006669675688),(19, 19, -79797210487984),(18, 5, -10466190912014),(17, 42, -568487801213300),(16, 12, -116627660732130),(15, 16, -261111701770349),(14, 7, -116401870550698),(13, 2, -30957852903754),(12, 14, -217342253390169),(11, 5, -55769592917054),(10, 9, -160549797882901),(9, 4, -70915019970392),(8, 1, -16590960372424),(7, 5, -89263924280314),(6, 2, -33300937636490),(5, 3, -52930064826048),(4, 1, -16592684995087),(3, 2, -33185369990174),(2, 1, -16593834743529),(1, 1, -16593834743529),(0, 1, -16594409617750)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,15,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩,⟨11,10,[]⟩,⟨15,8,[]⟩,⟨21,12,[8]⟩,⟨23,10,[]⟩]
def batchB007 : List Choice := [⟨31,8,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨75,5,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,2,[]⟩,⟨239,0,[]⟩,⟨255,1,[]⟩,⟨263,6,[]⟩,⟨271,4,[]⟩,⟨279,3,[]⟩,⟨287,2,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,2,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R09200

namespace NOTTKernel.R09200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09200

namespace NOTTKernel.R09200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09200

namespace NOTTKernel.R09200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09200

namespace NOTTKernel.R09200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09200

namespace NOTTKernel.R09200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09200

namespace NOTTKernel.R09200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R09200

namespace NOTTKernel.R09200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,47,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09200
