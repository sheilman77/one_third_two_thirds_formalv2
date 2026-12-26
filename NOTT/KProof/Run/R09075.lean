import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,47,85],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043105706020,[],[[1333405647500000,4,4,5],[49933329717630000,7,5,6],[30099965595490000000,1,8],[1988125935105000000000,5,6,8],[47895228910000000,1,0],[47895228910000000,1,1],[47895228910000000,1,2],[47895228910000000,1,3],[47895228910000000,1,4],[47895228910000000,1,5],[47895228910000000,1,6],[47895228910000000,1,7]]⟩
def wire : List Int := (([9,7,-29739382705995,30,0,0,0,3048312742675,0,0,1,1,0,3043523219784,0,1,0,4789522891,2,1,0,3043523219784,0,1,0,4789522891,3,2,1,3038733696893,0,2,2,9579045782,1,9579045782,5,2,1,6268923261442,0,1,1,-6450800083316,7,3,1,6264133738551] ++ ([0,2,5,14368568673,3,-9676200124974,11,3,1,3033944174002,0,1,3,14368568673,15,4,1,6260314934972,0,2,11,-12905483043880,7,15275214316,21,3,1,6249828962765,0,1,5,57282896031,23,4,1,6245039439874,0,2,21,19158091564,7,76377194708,31,5,1,6241220636295,0,2] ++ [23,19094017895,15,95471493385,47,5,1,33462867350,0,1,15,31134260338110,63,6,1,14368568673,0,2,47,114565792062,31,37361112405732,69,3,1,7281214840104,0,1,5,-3036874735986,71,4,1,7276425317213,0,2,69,19158091564,7,-4049166314648,79,5,1,7272606513634,0,2,71,19094017895])) ++ (([15,-5061457893310,85,4,1,7262120541427,0,2,69,76377194708,21,-4049166314648,87,5,1,7257331018536,0,3,85,23947614455,71,95471493385,23,-5061457893310,95,6,1,7253512214957,0,3,87,22912821474,79,114565792062,31,-6073749471972,111,6,1,1045754446012,0,2,79,37361112405732,47,-6073749471972,127,7] ++ [1,1026660147335,0,3,111,133660090739,95,43587964473354,63,-7086041050634,175,6,1,28673344459,0,1,47,28737137346,191,7,1,9579045782,0,2,175,133660090739,63,33526660237,239,7,1,1040964923121,0,2,175,-7086041050634,111,33526660237,255,8,1,1021870624444,0,3,239,152754389416,191,-8098332629296]) ++ ([127,38316183128,341,5,1,6240249916983,0,1,85,5109353122220,343,6,1,6235460394092,0,2,341,28737137346,87,6131223746664,351,7,1,6231641590513,0,2,343,26731625053,95,7153094371108,383,8,1,4789522891,0,2,351,49814816540976,127,8174964995552,511,9,1,0,0,2,383,43105706019] ++ [255,9196835619996])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,341,343,351,383,511],30,511,-29739382705995,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3048312742675,0,19504109874575,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,341,343,351,383,511]⟩] (HAppend.hAppend [⟨1,3043523219784,0,19499320351684,[(0, 4789522891)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,341,343,351,383,511]⟩] [⟨2,3043523219784,0,19499320351684,[(0, 4789522891)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,343,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3038733696893,0,19489741305902,[(2, 9579045782),(1, 9579045782)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6268923261442,0,32410499564098,[(1, -6450800083316)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,341,343,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6264133738551,0,32396130995425,[(5, 14368568673),(3, -9676200124974)],[7,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3033944174002,0,19475372737229,[(3, 14368568673)],[11,15,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6260314934972,0,32380855781109,[(11, -12905483043880),(7, 15275214316)],[15,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6249828962765,0,38531394166128,[(5, 57282896031)],[21,23,31,63,85,87,95,127,191,255,341,343,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6245039439874,0,38512236074564,[(21, 19158091564),(7, 76377194708)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6241220636295,0,38493142056669,[(23, 19094017895),(15, 95471493385)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,33462867350,0,1246595442999,[(15, 31134260338110)],[47,63,111,127,175,191,239,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,14368568673,0,1132029650937,[(47, 114565792062),(31, 37361112405732)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,7281214840104,0,45751095307501,[(5, -3036874735986)],[69,71,79,85,87,95,111,127,239,255,341,343,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,7276425317213,0,45731937215937,[(69, 19158091564),(7, -4049166314648)],[71,79,87,95,111,127,239,255,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7272606513634,0,45712843198042,[(71, 19094017895),(15, -5061457893310)],[79,95,111,127,239,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,7262120541427,0,51852895610854,[(69, 76377194708),(21, -4049166314648)],[85,87,95,127,255,341,343,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,7257331018536,0,51828947996399,[(85, 23947614455),(71, 95471493385),(23, -5061457893310)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,7253512214957,0,51806035174925,[(87, 22912821474),(79, 114565792062),(31, -6073749471972)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1045754446012,0,8351730792310,[(79, 37361112405732),(47, -6073749471972)],[111,127,239,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1026660147335,0,8218070701571,[(111, 133660090739),(95, 43587964473354),(63, -7086041050634)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,28673344459,0,1232163081439,[(47, 28737137346)],[175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,9579045782,0,1098502990700,[(175, 133660090739),(63, 33526660237)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,1040964923121,0,9349590009412,[(175, -7086041050634),(111, 33526660237)],[239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1021870624444,0,9196835619996,[(239, 152754389416),(191, -8098332629296),(127, 38316183128)],[255,511]⟩] (List.replicate 85 (default : Site))) (HAppend.hAppend [⟨25,6240249916983,0,49913391009394,[(85, 5109353122220)],[341,343,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,6235460394092,0,49884653872048,[(341, 28737137346),(87, 6131223746664)],[343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6231641590513,0,49857922246995,[(343, 26731625053),(95, 7153094371108)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,4789522891,0,43105706019,[(351, 49814816540976),(127, 8174964995552)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨29,0,0,0,[(383, 43105706019),(255, 9196835619996)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,341,343,351,383]⟩
def initial : Sparse.Cells := [(29, 190, 869488493119338),(28, 96, 737840416505305),(27, 40, -1435338245694661),(26, 12, -424051303364653),(25, 2, -69104461248295),(24, 94, -736992619443415),(23, 19, -209627908535736),(22, 19, -101332391415141),(21, 5, -44344897427169),(20, 56, -277212039189986),(19, 14, -130322179098715),(18, 28, -1211894364221668),(17, 10, -416316553857690),(16, 2, -79323167492735),(15, 9, -391714860276544),(14, 4, -166324062077125),(13, 1, -39222268002406),(12, 14, -58125167684985),(11, 5, -44488583113899),(10, 9, -350459425182984),(9, 4, -150853273917040),(8, 1, -36128110370389),(7, 5, -200159884804449),(6, 2, -59421291137298),(5, 3, -114973453222339),(4, 1, -36185393266420),(3, 2, -59450028274644),(2, 1, -29734593183104),(1, 1, -29734593183104),(0, 1, -29739382705995)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,49,[]⟩,⟨5,24,[]⟩]
def batchB002 : List Choice := [⟨7,22,[]⟩,⟨11,35,[]⟩,⟨15,27,[]⟩,⟨21,5,[]⟩]
def batchB006 : List Choice := [⟨23,4,[]⟩,⟨31,3,[]⟩]
def hB008P00000_1 : List Nat := [1,2,3,4,34,49,50,68,69,70,90,91,92,93]
def batchB008 : List Choice := [⟨47,110,(HAppend.hAppend hB008P00000_1 [])⟩]
def batchB009 : List Choice := [⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,21,[1,2,3,4]⟩,⟨191,1,[]⟩,⟨239,1,[]⟩,⟨255,0,[]⟩,⟨341,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB006 (HAppend.hAppend batchB008 batchB009)))⟩
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB008P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 10, 157814657346707861967118631369095309338487337064781816283427125487544463397222881145350973420410833809313959910187878703348132021318215968064821473541057873853726083966253335009963490412940854155105754007184939007423785157094164474086144852069890965490230612827473423699484420650978740745144270310491002928519190419597476553515544769465049644473614365)] 6 8614244098771122223)]
theorem rootB008 : Sparse.beginGate view 47 = some sB008P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB008P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(18014398509481984, 5, 1255840185620009543893697516012265855343731783048205517439762332523132899239884795052830154519006219342838136619429256604195128362850419995396530011684489163874998432426948395037)] 3 1070037183),(Sparse.frame 124 [(18014398509481984, 5, 1259968150577522626275752216721583100758330827500330889051354970604331841272533696825420390321637744574545524968253065380235137950984790965903355397813919429414164800662108323869)] 3 1070037183),(Sparse.frame 125 [(18014398509481984, 5, 1264096115535035708657806917430900346164643837331448173677830021489298683581171023006932329963059520879504063550747661194797731163082863449293568083411027569865790151251137396765)] 3 1070037183),(Sparse.frame 126 [(9007199254740992, 5, 2477000157212009357499729722945729276464243133422105050979418482092643341690206946044476658808232494679030604281148558681510034688433918245416062897871580016281108040349024285)] 3 1070037183),(Sparse.frame 127 [(9007199254740992, 10, 157814657346707861967118631369095309338487337064781816283427125487544463397222881145350973420410833809313959910187878703348132021318215968064821473541057873853726083966253335009963490412940854155105754007184939007423785157094164474086144852069890965490230612827473423699484420650978740745144270310491002928519190419597476553515544769465049644473614365)] 2 489663)]
theorem passB008P00000_1 : Sparse.Segment view sB008P00000_0 0 hB008P00000_1 sB008P00000_1 96 :=
  FilterStep.segment view sB008P00000_0 0 hB008P00000_1 sB008P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB008P00000_2 : Sparse.Segment view sB008P00000_1 96 [] [] 110 :=
  FilterStep.segment view sB008P00000_1 96 [] [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 47 rootB008 (Sparse.join passB008P00000_1 passB008P00000_2)
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB006 (Sparse.both passB008 passB009)))
end NOTTKernel.R09075

namespace NOTTKernel.R09075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,85],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09075
