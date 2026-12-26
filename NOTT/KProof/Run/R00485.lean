import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002144048739,[],[[210165116745600000,0,1,2],[333611742450400000,0,2,3],[436442222371700000,0,3,4],[9890459216150000000,25,6,20,157],[3062926770000000,1,0],[3062926770000000,1,1],[3062926770000000,1,2],[3062926770000000,1,3],[3062926770000000,1,4],[3062926770000000,1,5],[3062926770000000,1,6]]⟩
def wire : List Int := (([7,4,-4835285283371,23,0,0,0,199953233062,0,0,1,1,1,199646940385,0,1,0,306292677,2,1,1,199646940385,0,1,0,306292677,3,2,1,199340647708,0,2,2,612585354,1,612585354,5,2,1,199340647708,0,1,1,2102263752810,7,3,1,199034355031] ++ [0,2,5,918878031,3,918878031,9,2,1,199340647708,0,1,1,3336730009858,11,3,1,199034355031,0,2,9,918878031,3,3337036302535,13,3,1,199034355031,0,2,9,2102570045487,5,918878031,15,4,1,198728062354,0,3,13,1225170708,11,1225170708,7,1225170708,18,2]) ++ ([1,199340647708,0,1,2,4365034809071,19,3,1,199034355031,0,2,18,918878031,3,4365341101748,23,4,1,198728062354,0,2,19,1225170708,7,4365647394425,27,4,1,198728062354,0,2,19,3337342595212,11,1225170708,31,5,1,198421769677,0,3,27,1531463385,23,1531463385,15,1531463385] ++ ([37,3,1,199034355031,0,1,5,918878031,39,4,1,198728062354,0,2,37,1225170708,7,1225170708,45,4,1,198728062354,0,2,37,1225170708,13,1225170708,47,5,1,198421769677,0,3,45,1531463385,39,1531463385,15,1531463385,55,5,1,198421769677,0,2,39,4365953687102] ++ [23,1531463385,63,6,1,198115477000,0,3,55,1837756062,47,1837756062,31,1837756062,95,6,1,306292677,0,1,31,1188692862000,127,7,1,0,0,2,95,2144048739,63,1386808339000])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,95,127],23,127,-4835285283371,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,199953233062,0,1195431300894,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,95,127]⟩] [⟨1,199646940385,0,1195125008217,[(0, 306292677)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127]⟩]) (HAppend.hAppend [⟨2,199646940385,0,1195125008217,[(0, 306292677)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨3,199340647708,0,1194512422863,[(2, 612585354),(1, 612585354)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,199340647708,0,1194512422863,[(1, 2102263752810)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,199034355031,0,1193593544832,[(5, 918878031),(3, 918878031)],[7,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,199340647708,0,1194512422863,[(1, 3336730009858)],[9,11,13,15,27,31,45,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,199034355031,0,1193593544832,[(9, 918878031),(3, 3337036302535)],[11,15,27,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,199034355031,0,1193593544832,[(9, 2102570045487),(5, 918878031)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,198728062354,0,1192368374124,[(13, 1225170708),(11, 1225170708),(7, 1225170708)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,199340647708,0,1194512422863,[(2, 4365034809071)],[18,19,23,27,31,55,63,95,127]⟩] (HAppend.hAppend [⟨11,199034355031,0,1193593544832,[(18, 918878031),(3, 4365341101748)],[19,23,27,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,198728062354,0,1192368374124,[(19, 1225170708),(7, 4365647394425)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,198728062354,0,1192368374124,[(19, 3337342595212),(11, 1225170708)],[27,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,198421769677,0,1190836910739,[(27, 1531463385),(23, 1531463385),(15, 1531463385)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,199034355031,0,1391402729155,[(5, 918878031)],[37,39,45,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,198728062354,0,1390177558447,[(37, 1225170708),(7, 1225170708)],[39,47,55,63,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,198728062354,0,1390177558447,[(37, 1225170708),(13, 1225170708)],[45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,198421769677,0,1388646095062,[(45, 1531463385),(39, 1531463385),(15, 1531463385)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,198421769677,0,1388646095062,[(39, 4365953687102),(23, 1531463385)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,198115477000,0,1386808339000,[(55, 1837756062),(47, 1837756062),(31, 1837756062)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,306292677,0,2144048739,[(31, 1188692862000)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(95, 2144048739),(63, 1386808339000)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,95]⟩
def initial : Sparse.Cells := [(22, 65, 17849034491870),(21, 20, 8207618303997),(20, 45, -52807840041907),(19, 10, 1642266807378),(18, 15, -38966566936072),(17, 3, -4855596142931),(16, 4, -15125587091492),(15, 1, -2731796359853),(14, 20, -15566238936003),(13, 6, 4116637078569),(12, 6, -705149629848),(11, 3, -1407075910776),(10, 1, -469944181623),(9, 8, -19008355652424),(8, 2, -2127475295202),(7, 3, -4491990308415),(6, 1, -1498248980836),(5, 3, -12398691414471),(4, 1, -2732715237884),(3, 2, -9668732810680),(2, 1, -4834978990694),(1, 1, -4834978990694),(0, 1, -4835285283371)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,121,[]⟩]
def hB001P00000_1 : List Nat := [96]
def hB001P00000_2 : List Nat := [106,121,129]
def batchB001 : List Choice := [⟨2,130,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,49,[40,48]⟩]
def batchB003 : List Choice := [⟨5,54,[31,36,53]⟩,⟨7,22,[12,21]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩]
def batchB008 : List Choice := [⟨15,5,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,14,[13]⟩,⟨39,5,[4]⟩,⟨45,2,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 20, 2897554449203372896090493750260096117091714388974868349310051168678098766377959075449915103837891210775367092338241185451905277852139817302744287400830181552710099910752778914619156929017393997272924661831945781295983394340259281167647390082400432794583208771218786756335235124249256495409636900109332687722284484116961880595280443260727934484758937299278727787650973929358531094642238814184770933160991845319917765925165169487239840272676685621615472262306709897758763700583991039913738058455708566618903916782722763722768233024909539070585437366285452611851880825489727686936762890755664490265715015019757299900867493593499624102091625993778010342993942)] 12 125005869674080526373180872898218301441)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 20, 2897554449203372896090493750260096117091714388974868349310051168678098766377959075449915103837891210775367092338241185451905277852139817302744287400830181552710099910752778914619156929017393997272924661831945781295983394340259281167647390082400432794583208771218786756335235124249256495409636900109332687722284484116961880595280443260727934484758937299278727787650973929358531094642238814184770933160991845319917765925165169487239840272676685621615472262306709897758763700583991039913738058455708566618903916782722763722768233024909539070585437366285452611851880825489727686936762890755664490265715015019757299900867493593499624102091625993778010342993942)] 8 7105761009943337647495177)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 121 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 25 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 16, 16328770918801676538889903248154687335081854421678478676711234906718207895335028862307209061214138975538844942169333766882736340520738878771885708281818306109883237107137827379591988677642410365241890751270677313687962708018468858592896622155206590130978918516139970895192291752288759435442977692173095979479226004959115335357568737152953851569504214939472208013299022453551027521230613822917760140089091223316134121784753016744486672040815874128418878151384522585119762946059888852000885969196847945148329971800617440997398)] 7 3469393272918444611586)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 10, 605561168459804867463592106012802005949174467428474182762521658834596072192294538521583220016985673294463738841297190141209508630354725484947742923198285063345909149635353181465387525182990162478695175281869734276327667804529510498257672157566541079605916916932469758039104884098849997717002319221360040137712802957787234974707343382)] 4 403890534407),(Sparse.frame 127 [(562949953421312, 16, 16328770918801676538889903248154687335081854421678478676711234906718207895335028862307209061214138975538844942169333766882736340520738878771885708281818306109883237107137827379591988677642410365241890751270677313687962708018468858592896622155206590130978918516139970895192291752288759435442977692173095979479226004959115335357568737152953851569504214939472208013299022453551027521230613822917760140089091223316134121784753016744486672040815874128418878151384522585119762946059888852000885969196847945148329971800617440997398)] 4 403890534411)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 130 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 34 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R00485

namespace NOTTKernel.R00485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00485
