import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,11,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025665334543,[],[[305000211947000000,4,1,2],[34749989402650000,7,4,5],[424996820794000000000,5,5,7],[3050002119470000000,27,8688],[32081668180000000,1,0],[32081668180000000,1,1],[32081668180000000,1,2],[32081668180000000,1,3],[32081668180000000,1,4],[32081668180000000,1,5],[32081668180000000,1,6],[32081668180000000,1,7]]⟩
def wire : List Int := (([8,6,-24304975563198,25,0,0,0,3297707608309,-18300012716820,0,1,1,0,3516539595789,-18300012716820,1,0,-218831987480,2,1,1,22457167724,0,1,0,3275250440585,3,2,1,241289155204,0,2,2,-437663974960,1,6550500881170,5,2,1,7630001201541,-18300012716820,1,1,-8226923211504,7,3,1,4354750760956] ++ ([0,2,5,9825751321755,3,-12340384817256,9,2,1,3513331428971,-18300012716820,1,1,6416333636,11,3,1,238080988386,0,2,9,9825751321755,3,9624500454,13,3,1,7626793034723,-18300012716820,2,9,-12340384817256,5,9624500454,15,4,1,4351542594138,0,3,13,13101001762340,11,-16453846423008,7,12832667272,23,4] ++ [1,12832667271,0,1,7,17367672374740,31,5,1,9624500453,0,2,23,16040834090,15,21709590468425,37,3,1,10251798333400,-18300012716820,1,5,-7865391395577,39,4,1,6976547892815,0,2,37,13101001762340,7,-10487188527436,45,4,1,10248590166582,-18300012716820,2,37,12832667272,13,-10487188527436,47,5,1,6973339725997])) ++ ([0,3,45,16376252202925,39,16040834090,15,-13108985659295,55,5,1,2634629799130,0,2,39,21709590468425,23,-13108985659295,63,6,1,2631421632312,0,3,55,19249000908,47,26051508562110,31,-15730782791154,75,4,1,234872821568,0,1,11,12832667272,79,5,1,4348334427320,0,2,75,-20567308028760,15,16040834090] ++ ([95,6,1,6416333635,0,2,79,26051508562110,31,19249000908,111,6,1,6970131559179,0,2,79,-15730782791154,47,19249000908,127,7,1,2628213465494,0,3,111,30393426655795,95,-18352579923013,63,22457167726,191,7,1,3208166818,0,1,63,18397494258458,255,8,1,0,0,2,191,25665334544] ++ [127,21025707723952])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,191,255],25,255,-24304975563198,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3297707608309,-18300012716820,10573291659046,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,191,255]⟩] [⟨1,3516539595789,-18300012716820,14286206074591,[(0, -218831987480)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,22457167724,0,7298041218461,[(0, 3275250440585)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,241289155204,0,7735705193421,[(2, -437663974960),(1, 6550500881170)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7630001201541,-18300012716820,29901841332432,[(1, -8226923211504)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4354750760956,0,20076090010677,[(5, 9825751321755),(3, -12340384817256)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3513331428971,-18300012716820,17773872169019,[(1, 6416333636)],[9,11,13,15,31,45,47,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,238080988386,0,7948120847264,[(9, 9825751321755),(3, 9624500454)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,7626793034723,-18300012716820,37502969032612,[(9, -12340384817256),(5, 9624500454)],[13,15,31,45,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4351542594138,0,24401967270272,[(13, 13101001762340),(11, -16453846423008),(7, 12832667272)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,12832667271,0,2708417635937,[(7, 17367672374740)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,9624500453,0,2692376801847,[(23, 16040834090),(15, 21709590468425)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,10251798333400,-18300012716820,53253000824675,[(5, -7865391395577)],[37,39,45,47,55,63,111,127,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6976547892815,0,40151999062335,[(37, 13101001762340),(7, -10487188527436)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,10248590166582,-18300012716820,60850920358037,[(37, 12832667272),(13, -10487188527436)],[45,47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6973339725997,0,44474668155112,[(45, 16376252202925),(39, 16040834090),(15, -13108985659295)],[47,63,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2634629799130,0,18442408593910,[(39, 21709590468425),(23, -13108985659295)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,2631421632312,0,18423159593002,[(55, 19249000908),(47, 26051508562110),(31, -15730782791154)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,234872821568,0,8157328334289,[(11, 12832667272)],[75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,4348334427320,0,28724636363049,[(75, -20567308028760),(15, 16040834090)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,6416333635,0,2673127800939,[(79, 26051508562110),(31, 19249000908)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6970131559179,0,51419134379747,[(79, -15730782791154),(47, 19249000908)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2628213465494,0,21025707723952,[(111, 30393426655795),(95, -18352579923013),(63, 22457167726)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,3208166818,0,25665334544,[(63, 18397494258458)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 25665334544),(127, 21025707723952)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(24, 114, 296492021321663),(23, 33, 29674788080139),(22, 81, -1437112048438540),(21, 26, -1089035609836703),(20, 22, -157847337432204),(19, 11, -349527637615238),(18, 3, -54074588659644),(17, 33, -577442522448975),(16, 7, -133455153641732),(15, 15, -566758096532391),(14, 3, -186076586991845),(13, 4, -146023130819747),(12, 1, -58916134874579),(11, 11, -95098033010164),(10, 3, -34943427717800),(9, 8, -233879451542034),(8, 2, -106198907729666),(7, 3, -54113086661460),(6, 1, -42817403933862),(5, 3, -87046444842020),(4, 1, -51050743479002),(3, 2, -39440695767081),(2, 1, -21029725122613),(1, 1, -42823820267498),(0, 1, -42604988280018)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,187,[]⟩]
def batchB001 : List Choice := [⟨3,71,[]⟩]
def batchB002 : List Choice := [⟨5,48,[]⟩,⟨7,25,[]⟩]
def batchB004 : List Choice := [⟨9,49,[]⟩,⟨11,16,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 18, 1492899309289844462926977090292072801441739198694381479238240786611083641260231458285026189207863640179184198856703954850773980998012415506329326390468137538589537546757617169848058189534690465919574997999658564413015771713117137578256210319001592575566301033145930508089026245602303337423302161259001199402234219062051848257177915116876220859013337703645170788209375273944786429515273190957450389789442427817318122681618200009944190183642170003217961811316291738004130860044856583703665384850342547545681467468461027542201472919196842874841297778591449922586830006250329788879386332403496679438007474285581930393158259950406791259192376004632)] 10 60237864162584566910119902713858)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 18, 1492899309289844462926977090292072801441739198694381479238240786611083641260231458285026189207863640179184198856703954850773980998012415506329326390468137538589537546757617169848058189534690465919574997999658564413015771713117137578256210319001592575566301033145930508089026245602303337423302161259001199402234219062051848257177915116876220859013337703645170788209375273944786429515273190957450389789442427817318122681618200009944190183642170003217961811316291738004130860044856583703665384850342547545681467468461027542201472919196842874841297778591449922586830006250329788879386332403496679438007474285581930393158259950406791259192376004632)] 9 29413019610636995561581983747)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 187 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 91 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R05500

namespace NOTTKernel.R05500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,11,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05500
