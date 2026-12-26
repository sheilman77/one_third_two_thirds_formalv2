import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,23,3],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003483206281,[],[[266613538848400000,0,2,3],[488770797100500000,0,3,4],[128793501628000000,0,5,6],[5513272810990000,7,6,7],[60689434313300000,6,7],[4354007850000000,1,0],[4354007850000000,1,1],[4354007850000000,1,2],[4354007850000000,1,3],[4354007850000000,1,4],[4354007850000000,1,5],[4354007850000000,1,6],[4354007850000000,1,7]]⟩
def wire : List Int := ((([8,2,-8691817739378,40,0,0,0,610377549412,0,0,1,1,0,609942148627,0,1,0,435400785,2,1,1,609942148627,0,1,0,435400785,3,2,1,802980317471,0,2,2,-386076337688,1,-386076337688,5,2,1,609506747842,0,1,1,870801570,7,3,1,802544916686] ++ [0,2,5,-579114506532,3,1306202355,9,2,1,609506747842,0,1,1,2667006190054,11,3,1,802544916686,0,2,9,-579114506532,3,2667441590839,13,3,1,609071347057,0,2,9,1306202355,5,1306202355,15,4,1,802109515901,0,3,13,-772152675376,11,1741603140,7,1741603140,19,3]) ++ ([1,802544916686,0,1,3,4889014173360,23,4,1,802109515901,0,2,19,1741603140,7,4889449574145,27,4,1,802109515901,0,2,19,2667876991624,11,1741603140,31,5,1,801674115116,0,3,27,2177003925,23,2177003925,15,2177003925,37,3,1,609071347057,0,1,5,1306202355,39,4] ++ [1,802109515901,0,2,37,-772152675376,7,1741603140,45,4,1,608635946272,0,2,37,1741603140,13,1741603140,47,5,1,801674115116,0,3,45,-965190844220,39,2177003925,15,2177003925,55,5,1,801674115116,0,2,39,4889884974930,23,2177003925,63,6,1,801238714331,0,3,55,2612404710])) ++ (([47,2612404710,31,2612404710,87,5,1,113314438300,0,1,23,4731910404285,95,6,1,112879037515,0,2,87,2612404710,31,5420705481886,119,6,1,112879037515,0,2,87,2612404710,55,4132770465606,127,7,1,112443636730,0,3,119,3047805495,95,3047805495,63,4821565543207,131,3,1,690536680741] ++ [0,1,3,337330910190,135,4,1,690101279956,0,2,131,1741603140,7,449774546920,139,4,1,690101279956,0,2,131,2667876991624,11,449774546920,143,5,1,689665879171,0,3,139,2177003925,135,2177003925,15,562218183650,147,4,1,690101279956,0,2,131,4889449574145,19,449774546920,151,5]) ++ ([1,689665879171,0,3,147,2177003925,135,4889884974930,23,562218183650,155,5,1,689665879171,0,3,147,2668312392409,139,2177003925,27,562218183650,159,6,1,689230478386,0,4,155,2612404710,151,2612404710,143,2612404710,31,674661820380,167,5,1,689665879171,0,2,135,2177003925,39,562218183650,175,6] ++ ([1,689230478386,0,3,167,2612404710,143,2612404710,47,674661820380,183,6,1,689230478386,0,3,167,4890320375715,151,2612404710,55,674661820380,191,7,1,688795077601,0,4,183,3047805495,175,3047805495,159,3047805495,63,787105457110,215,6,1,870801570,0,2,151,5420705481886,87,674661820380,223,7] ++ [1,435400785,0,3,215,3047805495,159,6109500559487,95,787105457110,247,7,1,435400785,0,3,215,3047805495,183,4821565543207,119,787105457110,255,8,1,0,0,4,247,3483206280,223,3483206280,191,5510360620808,127,899549093840]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255],40,255,-8691817739378,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,610377549412,0,4762890205387,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩] [⟨1,609942148627,0,4762454804602,[(0, 435400785)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,609942148627,0,5342875513489,[(0, 435400785)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩] [⟨3,802980317471,0,5728951851177,[(2, -386076337688),(1, -386076337688)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,609506747842,0,4761584003032,[(1, 870801570)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,802544916686,0,5727645648822,[(5, -579114506532),(3, 1306202355)],[7,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,609506747842,0,4761584003032,[(1, 2667006190054)],[9,11,13,15,27,31,45,47,63,95,127,139,143,155,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,802544916686,0,5727645648822,[(9, -579114506532),(3, 2667441590839)],[11,15,27,31,47,63,95,127,139,143,155,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,609071347057,0,4760277800677,[(9, 1306202355),(5, 1306202355)],[13,15,31,45,47,63,95,127,143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,802109515901,0,5725904045682,[(13, -772152675376),(11, 1741603140),(7, 1741603140)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,802544916686,0,4927277736061,[(3, 4889014173360)],[19,23,27,31,55,63,87,95,119,127,147,151,155,159,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,802109515901,0,4925536132921,[(19, 1741603140),(7, 4889449574145)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,802109515901,0,5725904045682,[(19, 2667876991624),(11, 1741603140)],[27,31,63,95,127,155,159,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,801674115116,0,5723727041757,[(27, 2177003925),(23, 2177003925),(15, 2177003925)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,609071347057,0,4760277800677,[(5, 1306202355)],[37,39,45,47,55,63,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,802109515901,0,5725904045682,[(37, -772152675376),(7, 1741603140)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,608635946272,0,4758536197537,[(37, 1741603140),(13, 1741603140)],[45,47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,801674115116,0,5723727041757,[(45, -965190844220),(39, 2177003925),(15, 2177003925)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,801674115116,0,4923359128996,[(39, 4889884974930),(23, 2177003925)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,801238714331,0,5721114637047,[(55, 2612404710),(47, 2612404710),(31, 2612404710)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,113314438300,0,681192832155,[(23, 4731910404285)],[87,95,119,127,215,223,247,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,112879037515,0,790588663390,[(87, 2612404710),(31, 5420705481886)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,112879037515,0,790588663390,[(87, 2612404710),(55, 4132770465606)],[119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,112443636730,0,899549093840,[(119, 3047805495),(95, 3047805495),(63, 4821565543207)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,690536680741,0,5519939438078,[(3, 337330910190)],[131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,690101279956,0,5518197834938,[(131, 1741603140),(7, 449774546920)],[135,143,151,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨26,690101279956,0,5518197834938,[(131, 2667876991624),(11, 449774546920)],[139,143,155,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,689665879171,0,5516020831013,[(139, 2177003925),(135, 2177003925),(15, 562218183650)],[143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,690101279956,0,4829838158122,[(131, 4889449574145),(19, 449774546920)],[147,151,155,159,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨29,689665879171,0,4827661154197,[(147, 2177003925),(135, 4889884974930),(23, 562218183650)],[151,159,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,689665879171,0,5516020831013,[(147, 2668312392409),(139, 2177003925),(27, 562218183650)],[155,159,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨31,689230478386,0,5513408426303,[(155, 2612404710),(151, 2612404710),(143, 2612404710),(31, 674661820380)],[159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,689665879171,0,5516020831013,[(135, 2177003925),(39, 562218183650)],[167,175,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,689230478386,0,5513408426303,[(167, 2612404710),(143, 2612404710),(47, 674661820380)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,689230478386,0,4825048749487,[(167, 4890320375715),(151, 2612404710),(55, 674661820380)],[183,191,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨35,688795077601,0,5510360620808,[(183, 3047805495),(175, 3047805495),(159, 3047805495),(63, 787105457110)],[191,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨36,870801570,0,6531011775,[(151, 5420705481886),(87, 674661820380)],[215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,435400785,0,3483206280,[(215, 3047805495),(159, 6109500559487),(95, 787105457110)],[223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨38,435400785,0,3483206280,[(215, 3047805495),(183, 4821565543207),(119, 787105457110)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨39,0,0,0,[(247, 3483206280),(223, 3483206280),(191, 5510360620808),(127, 899549093840)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(39, 430, 147740933964073),(38, 65, 76816584223905),(37, 106, 98196436967160),(36, 19, 29209909568818),(35, 180, -1017001875362250),(34, 32, -119066740257157),(33, 42, -326552732927656),(32, 9, -78167686114355),(31, 64, -333662343010011),(30, 14, -54361608561641),(29, 14, -52585840232377),(28, 4, -15178696295894),(27, 18, -132340153732354),(26, 5, -30218702734129),(25, 5, -43549379676549),(24, 2, -17480255532182),(23, 79, -73795130297422),(22, 14, 1305932825675),(21, 23, -6520499216750),(20, 5, 2532563952891),(19, 42, -271199085524356),(18, 9, -38434627341220),(17, 15, -126235355313817),(16, 3, -23396255806100),(15, 4, -36878064192031),(14, 1, -8689205334668),(13, 18, -106638823867139),(12, 5, -22459435039129),(11, 5, -21126988068534),(10, 2, -8376889005842),(9, 8, -63091586830126),(8, 2, -14712275280852),(7, 3, -19423524825955),(6, 1, -6024376148539),(5, 3, -27421930991407),(4, 1, -8690511537023),(3, 2, -18154917352562),(2, 1, -8691382338593),(1, 1, -8691382338593),(0, 1, -8691817739378)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,56,[]⟩]
def batchB001 : List Choice := [⟨3,42,[]⟩]
def batchB002 : List Choice := [⟨5,56,[]⟩,⟨7,20,[]⟩,⟨9,12,[]⟩]
def batchB005 : List Choice := [⟨11,9,[]⟩,⟨13,10,[]⟩,⟨15,6,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,18,[]⟩,⟨39,6,[]⟩,⟨45,6,[4]⟩,⟨47,5,[3]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨131,16,[]⟩]
def batchB023 : List Choice := [⟨135,8,[]⟩,⟨139,3,[]⟩,⟨143,2,[]⟩,⟨147,0,[]⟩,⟨151,0,[]⟩,⟨155,0,[]⟩,⟨159,0,[]⟩,⟨167,2,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB023)))⟩
end NOTTKernel.R02437

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02437

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02437

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02437

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02437

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02437

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02437

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02437

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02437

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB023)))
end NOTTKernel.R02437

namespace NOTTKernel.R02437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,23,3],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02437
