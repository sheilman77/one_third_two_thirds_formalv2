import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,5,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026706501744,[],[[137565736863100000,4,4,5],[37763034846420000,7,5,6],[24507313434340000000,1,7],[1328910453926000000000,5,6,7],[1071735662085000,13,3,5,6],[33383127180000000,1,0],[33383127180000000,1,1],[33383127180000000,1,2],[33383127180000000,1,3],[33383127180000000,1,4],[33383127180000000,1,5],[33383127180000000,1,6]]⟩
def wire : List Int := ((([8,2,-19808539736699,34,0,0,0,2474099532458,0,0,1,1,0,2470761219740,0,1,0,3338312718,2,1,1,2470761219740,0,1,0,3338312718,3,2,1,2567570763459,0,2,2,-193619087438,1,-193619087438,5,2,1,4835081448493,0,1,1,-4728640457506,7,3,1,4931890992212] ++ [0,2,5,-290428631157,3,-7092960686259,9,2,1,1395687244937,0,1,1,2150147949606,11,3,1,1492496788656,0,2,9,-290428631157,3,3225221924409,13,3,1,3760007473690,0,2,9,-7092960686259,5,3225221924409,15,4,1,3856817017409,0,3,13,-387238174876,11,-9457280915012,7,4300295899212,19,3]) ++ ([1,1088427225674,0,1,3,4437430613355,23,4,1,3452747454427,0,2,19,-9457280915012,7,5916574151140,27,4,1,13353250871,0,2,19,4300295899212,11,5916574151140,31,5,1,2377673479624,0,3,27,-11821601143765,23,5375369874015,15,7395717688925,37,3,1,2464084594305,0,1,5,7112990562564,39,4] ++ [1,2560894138024,0,2,37,-387238174876,7,9483987416752,45,4,1,1389010619502,0,2,37,4300295899212,13,9483987416752,47,5,1,1485820163221,0,3,45,-484047718595,39,5375369874015,15,11854984270940,55,5,1,1081750600239,0,2,39,7395717688925,23,11854984270940,63,6,1,6676625436,0,3,55,6450443848818])) ++ (([47,8874861226710,31,14225981125128,69,3,1,5950225712565,0,1,5,-3345432792216,71,4,1,6047035256284,0,2,69,-387238174876,7,-4460577056288,77,4,1,4875151737762,0,2,69,4300295899212,13,-4460577056288,79,5,1,4971961281481,0,3,77,-484047718595,71,5375369874015,15,-5575721320360,87,5,1,4567891718499] ++ [0,2,71,7395717688925,23,-5575721320360,95,6,1,3492817743696,0,3,87,6450443848818,79,8874861226710,31,-6690865584432,101,4,1,3579228858377,0,2,69,9483987416752,37,-4460577056288,103,5,1,3676038402096,0,3,101,-484047718595,71,11854984270940,39,-5575721320360,109,5,1,2504154883574,0,3,101,5375369874015]) ++ ([77,11854984270940,45,-5575721320360,111,6,1,2600964427293,0,4,109,-580857262314,103,6450443848818,79,14225981125128,47,-6690865584432,119,6,1,2196894864311,0,3,103,8874861226710,87,14225981125128,55,-6690865584432,127,7,1,1121820889508,0,4,119,7525517823621,111,10354004764495,95,16596977979316,63,-7806009848504,223,7,1,2370996854188] ++ [0,1,95,7852746226556,255,8,1,0,0,2,223,18967974833504,127,8974567116064])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,223,255],34,255,-19808539736699,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2474099532458,0,11352569031230,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,223,255]⟩] [⟨1,2470761219740,0,11349230718512,[(0, 3338312718)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,223,255]⟩]) (HAppend.hAppend [⟨2,2470761219740,0,12117044674052,[(0, 3338312718)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] [⟨3,2567570763459,0,12310663761490,[(2, -193619087438),(1, -193619087438)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4835081448493,0,20972657237451,[(1, -4728640457506)],[5,7,13,15,23,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4931890992212,0,24498706222055,[(5, -290428631157),(3, -7092960686259)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1395687244937,0,9199082768906,[(1, 2150147949606)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1492496788656,0,9489511400063,[(9, -290428631157),(3, 3225221924409)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3760007473690,0,19043358192427,[(9, -7092960686259),(5, 3225221924409)],[13,15,31,45,47,63,77,79,95,109,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3856817017409,0,21898402765210,[(13, -387238174876),(11, -9457280915012),(7, 4300295899212)],[15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1088427225674,0,7873233148135,[(3, 4437430613355)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,3452747454427,0,19473985387318,[(19, -9457280915012),(7, 5916574151140)],[23,31,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,13353250871,0,3572937248923,[(19, 4300295899212),(11, 5916574151140)],[27,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2377673479624,0,15394538392688,[(27, -11821601143765),(23, 5375369874015),(15, 7395717688925)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2464084594305,0,13859666674887,[(5, 7112990562564)],[37,39,45,47,55,63,101,103,109,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2560894138024,0,15014718805303,[(37, -387238174876),(7, 9483987416752)],[39,47,55,63,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,1389010619502,0,9559370775675,[(37, 4300295899212),(13, 9483987416752)],[45,47,63,109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,1485820163221,0,10043418494270,[(45, -484047718595),(39, 5375369874015),(15, 11854984270940)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1081750600239,0,7619001116378,[(39, 7395717688925),(23, 11854984270940)],[55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6676625436,0,1168557267560,[(55, 6450443848818),(47, 8874861226710),(31, 14225981125128)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,5950225712565,0,33607071909012,[(5, -3345432792216)],[69,71,77,79,87,95,101,103,109,111,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6047035256284,0,37229930437335,[(69, -387238174876),(7, -4460577056288)],[71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,4875151737762,0,30602698889185,[(69, 4300295899212),(13, -4460577056288)],[77,79,95,109,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,4971961281481,0,33554553005687,[(77, -484047718595),(71, 5375369874015),(15, -5575721320360)],[79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4567891718499,0,30726066064813,[(71, 7395717688925),(23, -5575721320360)],[87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3492817743696,0,25571545095380,[(87, 6450443848818),(79, 8874861226710),(31, -6690865584432)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨26,3579228858377,0,24123084492260,[(69, 9483987416752),(37, -4460577056288)],[101,103,109,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,3676038402096,0,25374946166395,[(101, -484047718595),(71, 11854984270940),(39, -5575721320360)],[103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,2504154883574,0,18747714618245,[(101, 5375369874015),(77, 11854984270940),(45, -5575721320360)],[109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,2600964427293,0,19328571880559,[(109, -580857262314),(103, 6450443848818),(79, 14225981125128),(47, -6690865584432)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,2196894864311,0,16500084939685,[(103, 8874861226710),(87, 14225981125128),(55, -6690865584432)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,1121820889508,0,8974567116064,[(119, 7525517823621),(111, 10354004764495),(95, 16596977979316),(63, -7806009848504)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨32,2370996854188,0,18967974833504,[(95, 7852746226556)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(223, 18967974833504),(127, 8974567116064)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,223]⟩
def initial : Sparse.Cells := [(33, 202, 522435400081674),(32, 42, -579691036116264),(31, 160, -1130459245379470),(30, 28, -369632029184804),(29, 48, -764776049490326),(28, 8, -129454168741090),(27, 10, -205147796344018),(26, 2, -40276715632162),(25, 42, -909506377631616),(24, 9, -230247264852275),(23, 15, -416571855855243),(22, 3, -78556767004779),(21, 4, -120656076925443),(20, 1, -27879274673703),(19, 42, -163472178323976),(18, 9, -90801620121875),(17, 15, -186486542050083),(16, 3, -40209214703919),(15, 4, -68363960151543),(14, 1, -17420851318923),(13, 18, -333428589444334),(12, 5, -56265144823836),(11, 5, -111295452080732),(10, 2, -31122779796128),(9, 8, -192802577702416),(8, 2, -46056634117712),(7, 3, -51492679279552),(6, 1, -17655053474375),(5, 3, -79007832908000),(4, 1, -24533841881487),(3, 2, -39997641022838),(2, 1, -19805201423981),(1, 1, -19805201423981),(0, 1, -19808539736699)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,28,[]⟩,⟨3,20,[]⟩,⟨5,4,[]⟩,⟨7,8,[]⟩,⟨9,17,[]⟩,⟨11,11,[]⟩]
def batchB006 : List Choice := [⟨13,6,[]⟩,⟨15,4,[]⟩,⟨19,17,[]⟩,⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R02253

namespace NOTTKernel.R02253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02253

namespace NOTTKernel.R02253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02253

namespace NOTTKernel.R02253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02253

namespace NOTTKernel.R02253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02253

namespace NOTTKernel.R02253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02253

namespace NOTTKernel.R02253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R02253

namespace NOTTKernel.R02253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,5,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02253
