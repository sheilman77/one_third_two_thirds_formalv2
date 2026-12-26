import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,2,31,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001830533295,[],[[239571135782500000,0,1,2],[85325019527200000,0,3,4],[410102075558600000,0,4,5],[250001668992100000,0,5,6],[1502298180570000000,1,7],[2288166620000000,1,0],[2288166620000000,1,1],[2288166620000000,1,2],[2288166620000000,1,3],[2288166620000000,1,4],[2288166620000000,1,5],[2288166620000000,1,6]]⟩
def wire : List Int := (([8,2,-4701680974008,25,0,0,0,151831534691,0,0,1,1,0,151602718029,0,1,0,228816662,2,1,1,151602718029,0,1,0,228816662,3,2,1,151373901367,0,2,2,457633324,1,457633324,5,2,1,151373901367,0,1,1,2396168991149,7,3,1,151145084705] ++ ([0,2,5,686449986,3,686449986,9,2,1,151373901367,0,1,1,457633324,11,3,1,151145084705,0,2,9,686449986,3,686449986,13,3,1,151145084705,0,2,9,2396397807811,5,686449986,15,4,1,150916268043,0,3,13,915266648,11,915266648,7,915266648,21,3] ++ [1,151145084705,0,1,5,853936645258,23,4,1,150916268043,0,2,21,915266648,7,854165461920,29,4,1,150916268043,0,2,21,915266648,13,915266648,31,5,1,150687451381,0,3,29,1144083310,23,1144083310,15,1144083310,34,2,1,151373901367,0,1,2,4101478388910,35,3])) ++ ([1,151145084705,0,2,34,686449986,3,4101707205572,39,4,1,150916268043,0,2,35,915266648,7,4101936022234,43,4,1,150916268043,0,2,35,915266648,11,4101936022234,47,5,1,150687451381,0,3,43,1144083310,39,1144083310,15,4102164838896,55,5,1,150687451381,0,2,39,854394278582] ++ ([23,1144083310,63,6,1,150458634719,0,3,55,1372899972,47,1372899972,31,1372899972,95,6,1,150458634719,0,1,31,2501389589893,127,7,1,150229818057,0,2,95,1601716634,63,1601716634,223,7,1,228816662,0,1,95,1051608726399,255,8,1,0,0,2,223,1830533296] ++ [127,1201838544456])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,95,127,223,255],25,255,-4701680974008,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,151831534691,0,1208245410992,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,95,127,223,255]⟩] [⟨1,151602718029,0,1208016594330,[(0, 228816662)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,151602718029,0,1208016594330,[(0, 228816662)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,151373901367,0,1207558961006,[(2, 457633324),(1, 457633324)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,151373901367,0,1207558961006,[(1, 2396168991149)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,151145084705,0,1206872511020,[(5, 686449986),(3, 686449986)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,151373901367,0,1207558961006,[(1, 457633324)],[9,11,13,15,29,31,43,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,151145084705,0,1206872511020,[(9, 686449986),(3, 686449986)],[11,15,31,43,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,151145084705,0,1206872511020,[(9, 2396397807811),(5, 686449986)],[13,15,29,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,150916268043,0,1205957244372,[(13, 915266648),(11, 915266648),(7, 915266648)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,151145084705,0,1206872511020,[(5, 853936645258)],[21,23,29,31,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,150916268043,0,1205957244372,[(21, 915266648),(7, 854165461920)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,150916268043,0,1205957244372,[(21, 915266648),(13, 915266648)],[29,31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,150687451381,0,1204813161062,[(29, 1144083310),(23, 1144083310),(15, 1144083310)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,151373901367,0,1207558961006,[(2, 4101478388910)],[34,35,39,43,47,55,63,127,255]⟩] [⟨15,151145084705,0,1206872511020,[(34, 686449986),(3, 4101707205572)],[35,39,43,47,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,150916268043,0,1205957244372,[(35, 915266648),(7, 4101936022234)],[39,47,55,63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,150916268043,0,1205957244372,[(35, 915266648),(11, 4101936022234)],[43,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,150687451381,0,1204813161062,[(43, 1144083310),(39, 1144083310),(15, 4102164838896)],[47,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,150687451381,0,1204813161062,[(39, 854394278582),(23, 1144083310)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,150458634719,0,1203440261090,[(55, 1372899972),(47, 1372899972),(31, 1372899972)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,150458634719,0,1053439259695,[(31, 2501389589893)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,150229818057,0,1201838544456,[(95, 1601716634),(63, 1601716634)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,228816662,0,1830533296,[(95, 1051608726399)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 1830533296),(127, 1201838544456)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(24, 75, 12967665070116),(23, 15, 6253185722170),(22, 60, -65423291318854),(21, 15, -9520945173815),(20, 45, -55998449143079),(19, 10, -6656726681069),(18, 20, -2361713938540),(17, 6, -3590232310812),(16, 6, -1194520952987),(15, 3, -1797861955350),(14, 1, -599973768436),(13, 15, -47041789022210),(12, 3, -6057794153417),(11, 4, -10593147732814),(10, 1, -1451346520939),(9, 8, -30408008385629),(8, 2, -4609193432422),(7, 3, -14100924222108),(6, 1, -4700994524022),(5, 3, -11705212864283),(4, 1, -2305283166197),(3, 2, -9401989048044),(2, 1, -4701452157346),(1, 1, -4701452157346),(0, 1, -4701680974008)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,203,[]⟩]
def batchB001 : List Choice := [⟨3,103,[]⟩]
def batchB002 : List Choice := [⟨5,69,[]⟩]
def batchB003 : List Choice := [⟨7,26,[]⟩,⟨9,67,[]⟩]
def batchB005 : List Choice := [⟨11,24,[]⟩,⟨13,24,[]⟩,⟨15,10,[]⟩,⟨21,21,[]⟩,⟨23,10,[]⟩]
def batchB010 : List Choice := [⟨29,8,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB010)))⟩
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 231984289562864554635902330113008277806618851968329505311084211545267895778665317266837270110970026899310261811157821585895344820674438578997487226498045661465639738406969239967341946915288663218966716306080863212036400049553433391864175158994621206029251199675432820915521037866899275211348064804010551575312896889814353850941969720415944391201308804326839991848514520134830932021380440733877062995945160668391505583260904547517056487360811035804308283415585794825971938162468304565275219359089132017132520425848581545353110611018816621615937757566579316325608252984660459913999807352373373713645592)] 7 2288225191448729884674)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 6, 10070838116405920222199446453402567343053526067860587358789378031358921736938274686128640581995783000563335928743877964912795708268151099928029221376911053608758663627381569989914825439151326138194632728)] 2 129055),(Sparse.frame 127 [(1125899906842624, 18, 231984289562864554635902330113008277806618851968329505311084211545267895778665317266837270110970026899310261811157821585895344820674438578997487226498045661465639738406969239967341946915288663218966716306080863212036400049553433391864175158994621206029251199675432820915521037866899275211348064804010551575312896889814353850941969720415944391201308804326839991848514520134830932021380440733877062995945160668391505583260904547517056487360811035804308283415585794825971938162468304565275219359089132017132520425848581545353110611018816621615937757566579316325608252984660459913999807352373373713645592)] 6 1117297456762075139)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 6, 800358304691785194253877516859376135640111627957055975677036945596244247473884652571098538937119888564132685485745496498352840337227583759864090306755314278577828394147343317974938688441504579608)] 1 63),(Sparse.frame 127 [(1125899906842624, 18, 231984289562864554635902330113008277806618851968329505311084211545267895778665317266837270110970026899310261811157821585895344820674438578997487226498045661465639738406969239967341946915288663218966716306080863212036400049553433391864175158994621206029251199675432820915521037866899275211348064804010551575312896889814353850941969720415944391201308804326839991848514520134830932021380440733877062995945160668391505583260904547517056487360811035804308283415585794825971938162468304565275219359089132017132520425848581545353110611018816621615937757566579316325608252984660459913999807352373373713645592)] 2 63511)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 [] sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 [] [] 203 :=
  FilterStep.segment view sB000P00000_2 192 [] [] 11 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 68834742351844243691881242016401789329714449808469397004454907499694872111268395077682344522083053867587296755998329193016900926197995565924659248014282899601857340415677522294935652641168934489264402143455766630924772600030999739515943316095348115161150148437213115572026955839631177735617593563896329968365862907362124281581550920604173362977355315213935061406401248976213615479386951129611634186384926955592451921132703823624416206005720746246266458107235230371078478261342171545098587942345210883222269109299995956647901039198232)] 6 1117297456762075139)]
theorem rootB001 : Sparse.beginGate view 3 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 8, 4979032128251470385176425191615446808054348540216060398668673339332812410085890510190424388593265312533525880696439883086557428487241703472790855125212894670056738927487509066064676028079615967360115207635440972491882574718141794372638282570288699936938078812717080)] 2 129079),(Sparse.frame 127 [(1125899906842624, 16, 68834742351844243691881242016401789329714449808469397004454907499694872111268395077682344522083053867587296755998329193016900926197995565924659248014282899601857340415677522294935652641168934489264402143455766630924772600030999739515943316095348115161150148437213115572026955839631177735617593563896329968365862907362124281581550920604173362977355315213935061406401248976213615479386951129611634186384926955592451921132703823624416206005720746246266458107235230371078478261342171545098587942345210883222269109299995956647901039198232)] 1 31)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 103 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB010)))
end NOTTKernel.R03151

namespace NOTTKernel.R03151
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,2,31,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03151
