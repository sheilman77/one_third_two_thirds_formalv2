import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003227542370,[],[[283854862962500000,0,6,7],[516222936304500000,0,7,8],[97507043399300000,4,1,2],[254104668840000,7,6,7],[2367067245900000,4,7,8],[48753521699650000000,26,8,20,177],[3586158190000000,1,0],[3586158190000000,1,1],[3586158190000000,1,2],[3586158190000000,1,3],[3586158190000000,1,4],[3586158190000000,1,5],[3586158190000000,1,6],[3586158190000000,1,7],[3586158190000000,1,8]]⟩
def wire : List Int := (([9,4,-10922884223134,27,0,0,0,1049283103955,0,0,1,1,1,1119909615731,0,1,0,-70626511776,2,1,1,2868926549,0,1,0,1046414177406,3,2,1,73495438325,0,2,2,-141253023552,1,2092828354812,5,2,1,2023636306311,0,1,1,-1807453381160,7,3,1,977222128905] ++ ([0,2,5,3139242532218,3,-2711180071740,9,2,1,1119550999912,0,1,1,717231638,11,3,1,73136822506,0,2,9,3139242532218,3,1075847457,13,3,1,2023277690492,0,2,9,-2711180071740,5,1075847457,15,4,1,976863513086,0,3,13,4185656709624,11,-3614906762320,7,1434463276,23,4] ++ [1,976863513086,0,1,7,1434463276,31,5,1,984543893767,0,2,23,-38401903405,15,-38401903405,39,4,1,976863513086,0,1,7,1434463276,47,5,1,978228122223,0,2,39,-6823045685,15,-6823045685,55,5,1,976504897267,0,2,39,1793079095,23,1793079095,63,6,1,985908502904])) ++ ([0,3,55,-56421633822,47,-46082284086,31,-8187654822,95,6,1,952459039520,0,1,31,192509125482,127,7,1,953823648657,0,2,95,-9552263959,63,224593979729,159,6,1,984201847418,0,1,31,2840600907719,191,7,1,985566456555,0,2,159,-9552263959,63,2840942954068,223,7,1,952116993171] ++ ([0,2,159,224593979729,95,2394324443,255,8,1,953481602308,0,3,223,-10916873096,191,256678833976,127,2736370792,303,6,1,24746519915,0,1,47,10883118976893,319,7,1,32426900596,0,2,303,-53762664767,63,11836600579201,383,8,1,342046349,0,2,319,256678833976,127,12790082181509,447,8] ++ [1,32084854247,0,2,319,2841285000417,191,7627852818464,511,9,1,0,0,3,447,288763688223,383,3078417141,255,8581334420772])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511],27,511,-10922884223134,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1049283103955,0,6018249333187,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend [⟨1,1119909615731,0,7205916534145,[(0, -70626511776)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩] [⟨2,2868926549,0,4971835155781,[(0, 1046414177406)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,73495438325,0,5113088179333,[(2, -141253023552),(1, 2092828354812)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2023636306311,0,11867596089690,[(1, -1807453381160)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,977222128905,0,8728353557472,[(5, 3139242532218),(3, -2711180071740)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1119550999912,0,8251254864094,[(1, 717231638)],[9,11,13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,73136822506,0,5112012331876,[(9, 3139242532218),(3, 1075847457)],[11,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2023277690492,0,12912575803820,[(9, -2711180071740),(5, 1075847457)],[13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,976863513086,0,8726919094196,[(13, 4185656709624),(11, -3614906762320),(7, 1434463276)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,976863513086,0,8726919094196,[(7, 1434463276)],[23,31,55,63,95,127,159,191,223,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,984543893767,0,8765320997601,[(23, -38401903405),(15, -38401903405)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,976863513086,0,8754036216566,[(7, 1434463276)],[39,47,55,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,978228122223,0,8762582487207,[(39, -6823045685),(15, -6823045685)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,976504897267,0,8752243137471,[(39, 1793079095),(23, 1793079095)],[55,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,985908502904,0,8808664771293,[(55, -56421633822),(47, -46082284086),(31, -8187654822)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,952459039520,0,8572811872119,[(31, 192509125482)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,953823648657,0,8584070791564,[(95, -9552263959),(63, 224593979729)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,984201847418,0,7907064242728,[(31, 2840600907719)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,985566456555,0,7916616506687,[(159, -9552263959),(63, 2840942954068)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,952116993171,0,8570417547676,[(159, 224593979729),(95, 2394324443)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,953481602308,0,8581334420772,[(223, -10916873096),(191, 256678833976),(127, 2736370792)],[255,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,24746519915,0,205994586350,[(47, 10883118976893)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,32426900596,0,259757251117,[(303, -53762664767),(63, 11836600579201)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,342046349,0,3078417141,[(319, 256678833976),(127, 12790082181509)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,32084854247,0,288763688223,[(319, 2841285000417),(191, 7627852818464)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 288763688223),(383, 3078417141),(255, 8581334420772)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(26, 256, 88763996172891),(25, 78, 87736762538725),(24, 78, 85877286320182),(23, 39, 9823776446518),(22, 11, -4104185767331),(21, 100, -965747178981608),(20, 22, -212470642185045),(19, 39, -330383388844152),(18, 11, -92919251963165),(17, 39, -432770169730251),(16, 11, -122048261567772),(15, 28, -316905464691342),(14, 6, -67985609099194),(13, 11, -123818494513154),(12, 3, -33998183786882),(11, 11, -124165861948074),(10, 3, -33998183786882),(9, 8, -89745257223737),(8, 2, -26503861843625),(7, 3, -26769804725518),(6, 1, -10992793503272),(5, 3, -34002487176710),(4, 1, -12800964116070),(3, 2, -18918405449378),(2, 1, -9876470045728),(1, 1, -10993510734910),(0, 1, -10922884223134)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,69,[]⟩]
def batchB001 : List Choice := [⟨2,99,[]⟩]
def batchB002 : List Choice := [⟨3,61,[]⟩,⟨5,12,[]⟩]
def batchB004 : List Choice := [⟨7,24,[]⟩,⟨9,22,[]⟩,⟨11,24,[]⟩,⟨13,7,[]⟩,⟨15,10,[]⟩]
def batchB009 : List Choice := [⟨23,10,[]⟩,⟨31,8,[]⟩,⟨39,7,[]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,4,[]⟩,⟨127,2,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨303,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB009)))⟩
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 22, 136903470115545485865146288088858565036379126319583463806442291868076494502087038953364912151986806720536175801924517593911334446932902423788282044009718936529392440288982686163921067876269317270221291488144632608456836903081078456283703274284698696830122195737131848411503968076635257193954454313259987665990967940989077305385985578164246898604079569695736508644535282931456616510500752224125745774625339765250356348384470259835596935153681851323302628888674942820732234198811843381869096837048154518333125891687598111051146173844354128374326625287689804389435086695763433637829602634214287856224462321771227025655766357506922510960109202595815018247948543011962580265068487954495495072400037654236221661097858693183486637369844100848830814064994284559135680039271474940008550576619546)] 17 24434581321676646862411754390605222753467171298642761730)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 22, 136903470115545485865146288088858565036379126319583463806442291868076494502087038953364912151986806720536175801924517593911334446932902423788282044009718936529392440288982686163921067876269317270221291488144632608456836903081078456283703274284698696830122195737131848411503968076635257193954454313259987665990967940989077305385985578164246898604079569695736508644535282931456616510500752224125745774625339765250356348384470259835596935153681851323302628888674942820732234198811843381869096837048154518333125891687598111051146173844354128374326625287689804389435086695763433637829602634214287856224462321771227025655766357506922510960109202595815018247948543011962580265068487954495495072400037654236221661097858693183486637369844100848830814064994284559135680039271474940008550576619546)] 3 1070004415)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB009)))
end NOTTKernel.R01208

namespace NOTTKernel.R01208
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01208
