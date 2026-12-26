import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000615688570,[],[[273075623489800000,0,1,2],[414227316556700000,0,4,5],[225859967916200000,0,5,6],[50813556411400000,0,7,8],[7999008163600000,4,7,8],[280245274624000000,27,9418],[684098410000000,1,0],[684098410000000,1,1],[684098410000000,1,2],[684098410000000,1,3],[684098410000000,1,4],[684098410000000,1,5],[684098410000000,1,6],[684098410000000,1,7],[684098410000000,1,8]]⟩
def wire : List Int := (([9,6,-5828947104577,24,0,0,0,280860963191,-1681471647744,0,1,1,0,280792553350,-1681471647744,1,0,68409841,2,1,1,280792553350,0,1,0,68409841,3,2,1,280724143509,0,2,2,136819682,1,136819682,5,2,1,280724143509,-1681471647744,1,1,2730893054580,7,3,1,280655733668] ++ [0,2,5,205229523,3,205229523,9,2,1,280724143509,-1681471647744,1,1,136819682,11,3,1,280655733668,0,2,9,205229523,3,205229523,13,3,1,280655733668,-1681471647744,2,9,2730961464421,5,205229523,15,4,1,280587323827,0,3,13,273639364,11,273639364,7,273639364,23,4]) ++ ([1,280587323827,0,1,7,273639364,31,5,1,280518913986,0,2,23,342049205,15,342049205,39,4,1,280587323827,0,1,7,4142546804931,47,5,1,286342191930,0,2,39,-28774340515,15,4113498825052,55,5,1,280518913986,0,2,39,342049205,23,342049205,63,6,1,286273782089] ++ ([0,3,55,-34529208618,47,410459046,31,-34529208618,95,6,1,286273782089,0,1,31,2224070470544,127,7,1,292028650192,0,2,95,-40284076721,63,-40284076721,223,7,1,200392012669,0,1,95,601172385940,255,8,1,206146880772,0,2,223,-46038944824,127,687054155360,303,6,1,80195311158] ++ [0,1,47,1745016848746,319,7,1,80126901317,0,2,303,478868887,63,1951163729518,383,8,1,85881769420,0,2,319,-46038944824,127,2157310610290,511,9,1,0,0,2,383,772935924780,255,1855321926948])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,303,319,383,511],24,511,-5828947104577,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,280860963191,-1681471647744,2468588944584,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,303,319,383,511]⟩] [⟨1,280792553350,-1681471647744,2468520534743,[(0, 68409841)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,280792553350,0,2468520534743,[(0, 68409841)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,303,319,383,511]⟩] (HAppend.hAppend [⟨3,280724143509,0,2468383715061,[(2, 136819682),(1, 136819682)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,280724143509,-1681471647744,2468383715061,[(1, 2730893054580)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,280655733668,0,2468178485538,[(5, 205229523),(3, 205229523)],[7,15,23,31,39,47,55,63,95,127,223,255,303,319,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,280724143509,-1681471647744,2468383715061,[(1, 136819682)],[9,11,13,15,31,47,63,95,127,223,255,303,319,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,280655733668,0,2468178485538,[(9, 205229523),(3, 205229523)],[11,15,31,47,63,95,127,223,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,280655733668,-1681471647744,2468178485538,[(9, 2730961464421),(5, 205229523)],[13,15,31,47,63,95,127,223,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,280587323827,0,2467904846174,[(13, 273639364),(11, 273639364),(7, 273639364)],[15,31,47,63,95,127,223,255,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,280587323827,0,2467904846174,[(7, 273639364)],[23,31,55,63,95,127,223,255,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,280518913986,0,2467562796969,[(23, 342049205),(15, 342049205)],[31,63,95,127,223,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,280587323827,0,2443618357074,[(7, 4142546804931)],[39,47,55,63,127,255,303,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,286342191930,0,2472392697589,[(39, -28774340515),(15, 4113498825052)],[47,63,127,255,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,280518913986,0,2467562796969,[(39, 342049205),(23, 342049205)],[55,63,127,255,319,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,286273782089,0,2502092005587,[(55, -34529208618),(47, 410459046),(31, -34529208618)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,286273782089,0,2410455368064,[(31, 2224070470544)],[95,127,223,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,292028650192,0,2542376082308,[(95, -40284076721),(63, -40284076721)],[127,255,383,511]⟩] (List.replicate 95 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,200392012669,0,1809282982124,[(95, 601172385940)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,206146880772,0,1855321926948,[(223, -46038944824),(127, 687054155360)],[255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,80195311158,0,727375848843,[(47, 1745016848746)],[303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,80126901317,0,726896979956,[(303, 478868887),(63, 1951163729518)],[319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,85881769420,0,772935924780,[(319, -46038944824),(127, 2157310610290)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(383, 772935924780),(255, 1855321926948)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,303,319,383]⟩
def initial : Sparse.Cells := [(23, 128, 8534294659454),(22, 78, -39627482006033),(21, 39, -12891505644144),(20, 11, 11255804283533),(19, 50, -104893321814753),(18, 11, -22106434165666),(17, 39, -109075571315063),(16, 11, -28719330411006),(15, 28, -78785161911938),(14, 6, -17079193775275),(13, 11, -7939381052673),(12, 3, -2327213286902),(11, 11, -53184105586990),(10, 3, -14754032783603),(9, 8, -38433835344642),(8, 2, -9558504116754),(7, 3, -17485609936593),(6, 1, -7510213522798),(5, 3, -14754853701695),(4, 1, -4779457287900),(3, 2, -11657483750108),(2, 1, -5828878694736),(1, 1, -7510350342480),(0, 1, -7510418752321)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,166,[]⟩]
def batchB001 : List Choice := [⟨3,88,[]⟩]
def batchB002 : List Choice := [⟨5,57,[]⟩,⟨7,34,[]⟩]
def batchB004 : List Choice := [⟨9,56,[]⟩,⟨11,23,[]⟩,⟨13,14,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,39,[]⟩,⟨31,9,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,3,[]⟩,⟨95,0,[]⟩,⟨127,2,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 100935538141000827988984907228448900049738608768564305133242463927738354056745937459513127694595765774760320307038526043960979756707218594319553208662877820731609380792111895408346207293690881719157912594958736503872595976015750282686896919503771061083493099045045942062784039863271091605795893788361102286737575880568711873535056500356302018524582468115415991581384008585361308162739603732585018214298695923671365941888944623648472395256922235648810758681994828749361480914013450318164061643345376084202475507191381961127828831373116455755771886287571876622505649508560377452600101462110734097339524303053998147092193224239475903714208268517399)] 15 5825657811036357195294644882444923019028338841602)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 18, 50694665965497133329085426936912413004691366462719489183472734951638170197564218095370036679897084313661352727485727445179012170649484431322144094500071768785347850981510936063328433761772490766529825965033136676217956408733945761076026402991516306536482489656409957462995821487560776846183495020980792019907790434700065609510601817882600750269168622297772141949339240413453200656902911703189373617850671245262382751887316627549520144725809093619759526314084144007961212520555111508372924566232561696518906927655378926411078761406815741066174336152510282104684457441966863729961053364210160645568560377734385848309235735)] 3 264353839),(Sparse.frame 127 [(2251799813685248, 19, 100935538141000827988984907228448900049738608768564305133242463927738354056745937459513127694595765774760320307038526043960979756707218594319553208662877820731609380792111895408346207293690881719157912594958736503872595976015750282686896919503771061083493099045045942062784039863271091605795893788361102286737575880568711873535056500356302018524582468115415991581384008585361308162739603732585018214298695923671365941888944623648472395256922235648810758681994828749361480914013450318164061643345376084202475507191381961127828831373116455755771886287571876622505649508560377452600101462110734097339524303053998147092193224239475903714208268517399)] 13 1388945057639207171271954746829252962834439)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 166 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 70 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R06257

namespace NOTTKernel.R06257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06257
