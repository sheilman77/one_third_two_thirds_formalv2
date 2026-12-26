import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065355809822,[],[[43484836134530000,7,5,6],[13102945297400000000,1,7],[27091822276220000000,1,8],[1646563142478000000000,5,6,8],[72617566470000000,1,0],[72617566470000000,1,1],[72617566470000000,1,2],[72617566470000000,1,3],[72617566470000000,1,4],[72617566470000000,1,5],[72617566470000000,1,6]]⟩
def wire : List Int := ((([9,7,-39155248480170,35,0,0,0,4070309053890,0,0,1,1,0,4063047297243,0,1,0,7261756647,2,1,0,4063047297243,0,1,0,7261756647,3,2,1,4055785540596,0,2,2,14523513294,1,14523513294,5,2,1,6783164285198,0,1,1,-5440233975910,7,3,1,6775902528551] ++ [0,2,5,21785269941,3,-8160350963865,11,3,1,4048523783949,0,1,3,21785269941,15,4,1,6768640771904,0,2,11,-10880467951820,7,29047026588,21,3,1,6775902528551,0,1,5,21785269941,23,4,1,6768640771904,0,2,21,29047026588,7,29047026588,31,5,1,6761379015257,0,2]) ++ ([23,36308783235,15,36308783235,47,5,1,1332079799681,0,1,15,27182804861115,63,6,1,1324818043034,0,2,47,43570539882,31,32619365833338,69,3,1,7831259857048,0,1,5,-3144286715550,71,4,1,7823998100401,0,2,69,29047026588,7,-4192382287400,79,5,1,7816736343754,0,2,71,36308783235] ++ [15,-5240477859250,85,4,1,7823998100401,0,2,69,29047026588,21,-4192382287400,87,5,1,7816736343754,0,3,85,36308783235,71,36308783235,23,-5240477859250,95,6,1,7809474587107,0,3,87,43570539882,79,43570539882,31,-6288573431100,111,6,1,2380175371531,0,2,79,32619365833338,47,-6288573431100,127,7])) ++ (([1,2372913614884,0,3,111,50832296529,95,38055926805561,63,-7336669002950,149,4,1,5465607998811,0,1,21,5241178118960,151,5,1,5458346242164,0,2,149,36308783235,23,6551472648700,159,6,1,5451084485517,0,2,151,43570539882,31,7861767178440,191,7,1,14523513294,0,2,159,38055926805561,63,9172061708180] ++ [213,5,1,6513703570661,0,2,149,-5240477859250,85,6551472648700,215,6,1,6506441814014,0,3,213,43570539882,151,-6288573431100,87,7861767178440,223,7,1,6499180057367,0,3,215,50832296529,159,-7336669002950,95,9172061708180,255,8,1,1062619085144,0,3,223,43492487777784,191,-8384764574800,127,10482356237920,335,6]) ++ ([1,6754117258610,0,1,79,6375714510864,351,7,1,6746855501963,0,2,335,50832296529,95,7438333596008,367,7,1,1317556286387,0,2,335,38055926805561,111,7438333596008,383,8,1,1310294529740,0,3,367,58094053176,351,43492487777784,127,8500952681152,479,8,1,5436560972223,0,2,351,10482356237920,223,8500952681152] ++ [511,9,1,0,0,3,479,48929048750007,383,11792650767660,255,9563571766296])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,335,351,367,383,479,511],35,511,-39155248480170,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4070309053890,0,26740346888735,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,335,351,367,383,479,511]⟩] [⟨1,4063047297243,0,26733085132088,[(0, 7261756647)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend [⟨2,4063047297243,0,26733085132088,[(0, 7261756647)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479,511]⟩] [⟨3,4055785540596,0,26718561618794,[(2, 14523513294),(1, 14523513294)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6783164285198,0,37628076597202,[(1, -5440233975910)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6775902528551,0,37606291327261,[(5, 21785269941),(3, -8160350963865)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4048523783949,0,26696776348853,[(3, 21785269941)],[11,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6768640771904,0,37577244300673,[(11, -10880467951820),(7, 29047026588)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6775902528551,0,43035590542837,[(5, 21785269941)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6768640771904,0,43006543516249,[(21, 29047026588),(7, 29047026588)],[23,31,63,87,95,127,151,159,191,215,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6761379015257,0,42970234733014,[(23, 36308783235),(15, 36308783235)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1332079799681,0,10394439439558,[(15, 27182804861115)],[47,63,111,127,191,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1324818043034,0,10350868899676,[(47, 43570539882),(31, 32619365833338)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,7831259857048,0,51973800060005,[(5, -3144286715550)],[69,71,79,85,87,95,111,127,213,215,223,255,335,351,367,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,7823998100401,0,51944753033417,[(69, 29047026588),(7, -4192382287400)],[71,79,87,95,111,127,215,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7816736343754,0,51908444250182,[(71, 36308783235),(15, -5240477859250)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,7823998100401,0,58181734132894,[(69, 29047026588),(21, -4192382287400)],[85,87,95,127,213,215,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,7816736343754,0,58145425349659,[(85, 36308783235),(71, 36308783235),(23, -5240477859250)],[87,95,127,215,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,7809474587107,0,58101854809777,[(87, 43570539882),(79, 43570539882),(31, -6288573431100)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2380175371531,0,19289078416844,[(79, 32619365833338),(47, -6288573431100)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,2372913614884,0,20045928004216,[(111, 50832296529),(95, 38055926805561),(63, -7336669002950)],[127,255,383,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨21,5465607998811,0,39314613320174,[(21, 5241178118960)],[149,151,159,191,213,215,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,5458346242164,0,39278304536939,[(149, 36308783235),(23, 6551472648700)],[151,159,191,215,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,5451084485517,0,39234733997057,[(151, 43570539882),(31, 7861767178440)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,14523513294,0,1178807191496,[(159, 38055926805561),(63, 9172061708180)],[191,255,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨25,6513703570661,0,53150462380491,[(149, -5240477859250),(85, 6551472648700)],[213,215,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,6506441814014,0,53106891840609,[(213, 43570539882),(151, -6288573431100),(87, 7861767178440)],[215,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,6499180057367,0,53056059544080,[(215, 50832296529),(159, -7336669002950),(95, 9172061708180)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,1062619085144,0,9563571766296,[(223, 43492487777784),(191, -8384764574800),(127, 10482356237920)],[255,511]⟩] (List.replicate 79 (default : Site))) (HAppend.hAppend [⟨29,6754117258610,0,49906671626397,[(79, 6375714510864)],[335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,6746855501963,0,55285138545444,[(335, 50832296529),(95, 7438333596008)],[351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨31,1317556286387,0,11850744820836,[(335, 38055926805561),(111, 7438333596008)],[367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,1310294529740,0,11792650767660,[(367, 58094053176),(351, 43492487777784),(127, 8500952681152)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨33,5436560972223,0,48929048750007,[(351, 10482356237920),(223, 8500952681152)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,0,0,0,[(479, 48929048750007),(383, 11792650767660),(255, 9563571766296)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,335,351,367,383,479]⟩
def initial : Sparse.Cells := [(34, 357, 2510281211600379),(33, 97, -3356874542521066),(32, 116, -837320829515096),(31, 23, -266070401987512),(30, 37, -1641317203520624),(29, 9, -407161609075941),(28, 144, -786742968509322),(27, 60, -2613461680672602),(26, 18, -777552239734412),(25, 3, -127925067977669),(24, 28, -118524310580352),(23, 14, -548042358261784),(22, 5, -196687369033317),(21, 1, -39325257310532),(20, 56, -1016544785152528),(19, 14, -305548804505732),(18, 28, -1442886425801668),(17, 10, -500245318971972),(16, 2, -96462278105287),(15, 9, -464543039673717),(14, 4, -199434671028275),(13, 1, -47732507414983),(12, 14, -231673791510942),(11, 5, -103137190176557),(10, 9, -422328746533837),(9, 4, -183604311100820),(8, 1, -44566435429492),(7, 5, -239051214482132),(6, 2, -78223355880576),(5, 3, -139154063777680),(4, 1, -44588220699433),(3, 2, -78266926420458),(2, 1, -39147986723523),(1, 1, -39147986723523),(0, 1, -39155248480170)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,11,[]⟩,⟨7,9,[]⟩,⟨11,12,[]⟩,⟨15,11,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨47,11,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩]
def batchB014 : List Choice := [⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,1,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R09002

namespace NOTTKernel.R09002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09002

namespace NOTTKernel.R09002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09002

namespace NOTTKernel.R09002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09002

namespace NOTTKernel.R09002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09002

namespace NOTTKernel.R09002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09002

namespace NOTTKernel.R09002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R09002

namespace NOTTKernel.R09002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09002
