import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,21],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004810364296,[],[[846441154354100000,0,3,4],[2083932957510000000,1,5],[8248307316410000000,1,7],[5035670201410000,7,6,7],[6012955370000000,1,0],[6012955370000000,1,1],[6012955370000000,1,2],[6012955370000000,1,3],[6012955370000000,1,4],[6012955370000000,1,6]]⟩
def wire : List Int := ((([8,7,-11929136167608,35,0,0,0,1036831800613,0,0,1,1,0,1036230505076,0,1,0,601295537,2,1,0,1036230505076,0,1,0,601295537,3,2,1,1035629209539,0,2,2,1202591074,1,1202591074,5,2,1,1035629209539,0,1,1,1202591074,7,3,1,1035027914002] ++ [0,2,5,1803886611,3,1803886611,11,3,1,1035027914002,0,1,3,1803886611,15,4,1,1034426618465,0,2,11,2405182148,7,2405182148,21,3,1,1160189496859,0,1,5,8090730681581,23,4,1,1159588201322,0,2,21,2405182148,7,7966170394261,31,5,1,1158986905785,0,2]) ++ ([23,3006477685,15,-622801436600,37,3,1,827235913788,0,1,5,625179887253,39,4,1,826634618251,0,2,37,2405182148,7,833573183004,47,5,1,826033322714,0,2,39,3006477685,15,1041966478755,53,4,1,951796201108,0,2,37,7966170394261,21,833573183004,55,5,1,951194905571,0,3] ++ [53,3006477685,39,7841610106941,23,1041966478755,63,6,1,950593610034,0,3,55,3607773222,47,-747361723920,31,1250359774506,85,4,1,530859598325,0,1,21,2517319594136,87,5,1,530258302788,0,2,85,3006477685,23,3146649492670,95,6,1,529657007251,0,2,87,3607773222,31,3775979391204,117,5])) ++ (([1,322466302574,0,2,85,1041966478755,53,3146649492670,119,6,1,321865007037,0,3,117,3607773222,87,1250359774506,55,3775979391204,127,7,1,321263711500,0,3,119,4209068759,95,1458753070257,63,4405309289738,149,4,1,838925785359,0,1,21,1285054846000,151,5,1,838324489822,0,2,149,3006477685] ++ [23,1606318557500,159,6,1,837723194285,0,2,151,3607773222,31,1927582269000,181,5,1,630532489608,0,2,149,1041966478755,53,1606318557500,183,6,1,629931194071,0,3,181,3607773222,151,1250359774506,55,1927582269000,191,7,1,629329898534,0,3,183,4209068759,159,1458753070257,63,2248845980500,213,5]) ++ ([1,209595886825,0,2,149,3146649492670,85,1606318557500,215,6,1,208994591288,0,3,213,3607773222,151,3775979391204,87,1927582269000,223,7,1,208393295751,0,3,215,4209068759,159,4405309289738,95,2248845980500,245,6,1,1202591074,0,3,213,1250359774506,181,3775979391204,117,1927582269000,247,7,1,601295537] ++ [0,4,245,4209068759,215,1458753070257,183,4405309289738,119,2248845980500,255,8,1,0,0,4,247,4810364296,223,1667146366008,191,5034639188272,127,2570109692000])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,149,151,159,181,183,191,213,215,223,245,247,255],35,255,-11929136167608,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1036831800613,0,6860452691515,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,149,151,159,181,183,191,213,215,223,245,247,255]⟩] [⟨1,1036230505076,0,6859851395978,[(0, 601295537)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,149,151,159,181,183,191,213,215,223,245,247,255]⟩]) (HAppend.hAppend [⟨2,1036230505076,0,7067643396192,[(0, 601295537)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] [⟨3,1035629209539,0,7066440805118,[(2, 1202591074),(1, 1202591074)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1035629209539,0,6858648804904,[(1, 1202591074)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,149,151,159,181,183,191,213,215,223,245,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1035027914002,0,7064636918507,[(5, 1803886611),(3, 1803886611)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1035027914002,0,7071575483260,[(3, 1803886611)],[11,15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1034426618465,0,7069170301112,[(11, 2405182148),(7, 2405182148)],[15,31,47,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1160189496859,0,5383017359197,[(5, 8090730681581)],[21,23,31,53,55,63,85,87,95,117,119,127,149,151,159,181,183,191,213,215,223,245,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1159588201322,0,6537795196223,[(21, 2405182148),(7, 7966170394261)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1158986905785,0,7691971737712,[(23, 3006477685),(15, -622801436600)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,827235913788,0,6233468917651,[(5, 625179887253)],[37,39,47,53,55,63,117,119,127,181,183,191,245,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,826634618251,0,6231063735503,[(37, 2405182148),(7, 833573183004)],[39,47,55,63,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,826033322714,0,6228057257818,[(39, 3006477685),(15, 1041966478755)],[47,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,951796201108,0,5083251194725,[(37, 7966170394261),(21, 833573183004)],[53,55,63,117,119,127,181,183,191,245,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,951194905571,0,6029635736000,[(53, 3006477685),(39, 7841610106941),(23, 1041966478755)],[55,63,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,950593610034,0,6975418981738,[(55, 3607773222),(47, -747361723920),(31, 1250359774506)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨17,530859598325,0,2865697765061,[(21, 2517319594136)],[85,87,95,117,119,127,213,215,223,245,247,255]⟩] (List.replicate 1 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,530258302788,0,3391145703553,[(85, 3006477685),(23, 3146649492670)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,529657007251,0,3915992346508,[(87, 3607773222),(31, 3775979391204)],[95,127,223,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,322466302574,0,1936601702055,[(85, 1041966478755),(53, 3146649492670)],[117,119,127,245,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,321865007037,0,2253656344796,[(117, 3607773222),(87, 1250359774506),(55, 3775979391204)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,321263711500,0,2570109692000,[(119, 4209068759),(95, 1458753070257),(63, 4405309289738)],[127,255]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨23,838925785359,0,4406028700231,[(21, 1285054846000)],[149,151,159,181,183,191,213,215,223,245,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,838324489822,0,5239542825757,[(149, 3006477685),(23, 1606318557500)],[151,159,183,191,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,837723194285,0,6072455655746,[(151, 3607773222),(31, 1927582269000)],[159,191,223,255]⟩] (List.replicate 21 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,630532489608,0,3784998824259,[(149, 1041966478755),(53, 1606318557500)],[181,183,191,245,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨27,629931194071,0,4410119654034,[(181, 3607773222),(151, 1250359774506),(55, 1927582269000)],[183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,629329898534,0,5034639188272,[(183, 4209068759),(159, 1458753070257),(63, 2248845980500)],[191,255]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨29,209595886825,0,1259379207561,[(149, 3146649492670),(85, 1606318557500)],[213,215,223,245,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,208994591288,0,1463563434553,[(213, 3607773222),(151, 3775979391204),(87, 1927582269000)],[215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨31,208393295751,0,1667146366008,[(215, 4209068759),(159, 4405309289738),(95, 2248845980500)],[223,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,1202591074,0,9019433055,[(213, 1250359774506),(181, 3775979391204),(117, 1927582269000)],[245,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨33,601295537,0,4810364296,[(245, 4209068759),(215, 1458753070257),(183, 4405309289738),(119, 2248845980500)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,0,0,0,[(247, 4810364296),(223, 1667146366008),(191, 5034639188272),(127, 2570109692000)],[255]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,149,151,159,181,183,191,213,215,223,245,247]⟩
def initial : Sparse.Cells := [(34, 216, 343788050303570),(33, 56, 152128993500520),(32, 8, 15534563288462),(31, 40, -15430725956616),(30, 12, 13129678701006),(29, 2, 882139291474),(28, 60, -215375503337099),(27, 18, -22019619537860),(26, 3, -4635953575556),(25, 14, -72899124927357),(24, 5, -11835536463374),(23, 1, -2551546753416),(22, 60, -100774881760451),(21, 18, 8170866791472),(20, 3, -323026957080),(19, 14, -48869962338705),(18, 5, -4441947974558),(17, 1, -1319282005280),(16, 28, -203922752547142),(15, 10, -31086574381126),(14, 2, -6339010415895),(13, 9, -98969370602417),(12, 4, -44575612845742),(11, 1, -11302152393744),(10, 9, -78429867751093),(9, 4, -15712270417643),(8, 1, -3836601599416),(7, 5, -59615616061190),(6, 2, -23851056788772),(5, 3, -35776585183158),(4, 1, -11927332280997),(3, 2, -23854664561994),(2, 1, -11928534872071),(1, 1, -11928534872071),(0, 1, -11929136167608)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,29,[]⟩,⟨5,23,[]⟩,⟨7,12,[]⟩,⟨11,22,[1,9]⟩]
def batchB004 : List Choice := [⟨15,11,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨245,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08318

namespace NOTTKernel.R08318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08318

namespace NOTTKernel.R08318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08318

namespace NOTTKernel.R08318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08318

namespace NOTTKernel.R08318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08318

namespace NOTTKernel.R08318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08318

namespace NOTTKernel.R08318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08318

namespace NOTTKernel.R08318
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08318
