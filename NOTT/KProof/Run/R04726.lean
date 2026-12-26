import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,13,479],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042396321000,[],[[90377660810600000,4,6,7],[41851985500330000,7,7,8],[20968389071170000000,1,9],[2092599275017000000000,5,8,9],[725826291827000,13,5,7,8],[42396321000000000,1,0],[42396321000000000,1,1],[42396321000000000,1,2],[42396321000000000,1,3],[42396321000000000,1,4],[42396321000000000,1,5],[42396321000000000,1,6],[42396321000000000,1,7],[42396321000000000,1,8]]⟩
def wire : List Int := ((([10,2,-21326526358633,39,0,0,0,2134995596014,0,0,1,1,0,2130755963914,0,1,0,4239632100,2,1,1,2130755963914,0,1,0,4239632100,3,2,1,2126516331814,0,2,2,8479264200,1,8479264200,5,2,1,2126516331814,0,1,1,8479264200,7,3,1,2122276699714] ++ [0,2,5,12718896300,3,12718896300,9,2,1,2126516331814,0,1,1,8479264200,11,3,1,2122276699714,0,2,9,12718896300,3,12718896300,13,3,1,5255107074342,0,2,9,-9385772227584,5,-9385772227584,15,4,1,5250867442242,0,3,13,16958528400,11,-12514362970112,7,-12514362970112,23,4]) ++ ([1,2183832004685,0,1,7,-246221219884,31,5,1,5378217684284,0,2,23,-15971928397995,15,-636751210210,35,3,1,1396450407887,0,1,3,2190197771781,39,4,1,1392210775787,0,2,35,16958528400,7,2920263695708,43,4,1,1392210775787,0,2,35,16958528400,11,2920263695708,47,5,1,4520801518315] ++ [0,3,43,-15642953712640,39,-15642953712640,15,3650329619635,55,5,1,1453766080758,0,2,39,-307776524855,23,3650329619635,63,6,1,4648151760357,0,3,55,-19166314077594,47,-764101452252,31,4380395543562,87,5,1,1210020827409,0,1,23,4869055886380,95,6,1,4404406507008,0,2,87,-19166314077594,31,5842867063656])) ++ (([119,6,1,479954903482,0,2,87,4380395543562,55,5842867063656,127,7,1,3674340583081,0,3,119,-22360699757193,95,5110461467489,63,6816678240932,159,6,1,1712356365404,0,1,31,21995167913280,191,7,1,982290441477,0,2,159,5110461467489,63,25661029232160,223,7,1,738545188128,0,2,159,6816678240932] ++ [95,25661029232160,255,8,1,8479264201,0,3,223,5840527391416,191,7790489418208,127,29326890551040,269,4,1,5250867442241,0,1,13,16958528404,271,5,1,5246627810141,0,2,269,21198160500,15,21198160505,287,6,1,5373978052183,0,2,271,-764101452252,31,25437792606,303,6,1,4516561886214,0,2]) ++ ([271,4380395543562,47,25437792606,319,7,1,4643912128256,0,3,303,-891451694294,287,5110461467489,63,29677424707,351,7,1,4400166874907,0,2,287,6816678240932,95,29677424707,383,8,1,3670100950980,0,3,351,5840527391416,319,7790489418208,127,33917056808,415,7,1,1708116733303,0,2,287,25661029232160,159,29677424707] ++ ([447,8,1,978050809376,0,3,415,5840527391416,319,29326890551040,191,33917056808,479,8,1,734305556027,0,3,415,7790489418208,351,29326890551040,223,33917056808,511,9,1,4239632100,0,4,479,6570593315343,447,8764300595484,383,32992751869920,255,38156688909,991,9,1,730065923927,0,1,479,38156688900,1023,10] ++ [1,0,0,2,991,7300659239270,511,42396321000]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,991,1023],39,1023,-21326526358633,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2134995596014,0,14801709539038,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] [⟨1,2130755963914,0,14797469906938,[(0, 4239632100)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend [⟨2,2130755963914,0,14797469906938,[(0, 4239632100)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] [⟨3,2126516331814,0,14788990642738,[(2, 8479264200),(1, 8479264200)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2126516331814,0,15514816934565,[(1, 8479264200)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2122276699714,0,15502098038265,[(5, 12718896300),(3, 12718896300)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2126516331814,0,20057999087393,[(1, 8479264200)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2122276699714,0,20045280191093,[(9, 12718896300),(3, 12718896300)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5255107074342,0,34113133873727,[(9, -9385772227584),(5, -9385772227584)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,5250867442242,0,34096175345327,[(13, 16958528400),(11, -12514362970112),(7, -12514362970112)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2183832004685,0,16296195233698,[(7, -246221219884)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5378217684284,0,34732926555537,[(23, -15971928397995),(15, -636751210210)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1396450407887,0,12598792870957,[(3, 2190197771781)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1392210775787,0,12581834342557,[(35, 16958528400),(7, 2920263695708)],[39,47,55,63,119,127,191,255,303,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,1392210775787,0,17125016495385,[(35, 16958528400),(11, 2920263695708)],[43,47,63,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4520801518315,0,32767970208025,[(43, -15642953712640),(39, -15642953712640),(15, 3650329619635)],[47,63,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,1453766080758,0,12889610867412,[(39, -307776524855),(23, 3650329619635)],[55,63,119,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4648151760357,0,33532071660277,[(55, -19166314077594),(47, -764101452252),(31, 4380395543562)],[63,127,191,255,319,383,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,1210020827409,0,11427139347318,[(23, 4869055886380)],[87,95,119,127,223,255,351,383,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,4404406507008,0,31582109633485,[(87, -19166314077594),(31, 5842867063656)],[95,127,223,255,351,383,479,511,991,1023]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,479954903482,0,7046743803756,[(87, 4380395543562),(55, 5842867063656)],[119,127,255,383,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,3674340583081,0,29407443560949,[(119, -22360699757193),(95, 5110461467489),(63, 6816678240932)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1712356365404,0,12737758642257,[(31, 21995167913280)],[159,191,223,255,415,447,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,982290441477,0,7871042428117,[(159, 5110461467489),(63, 25661029232160)],[191,255,447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,738545188128,0,5921080401325,[(159, 6816678240932),(95, 25661029232160)],[223,255,479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,8479264201,0,80553009909,[(223, 5840527391416),(191, 7790489418208),(127, 29326890551040)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨26,5250867442241,0,39321604994959,[(13, 16958528404)],[269,271,287,303,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,5246627810141,0,39300406834459,[(269, 21198160500),(15, 21198160505)],[271,287,303,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨28,5373978052183,0,40064508286711,[(271, -764101452252),(31, 25437792606)],[287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,4516561886214,0,37242135773230,[(271, 4380395543562),(47, 25437792606)],[303,319,383,447,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,4643912128256,0,38133587467524,[(303, -891451694294),(287, 5110461467489),(63, 29677424707)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,4400166874907,0,35939880187383,[(287, 6816678240932),(95, 29677424707)],[351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,3670100950980,0,33035148190920,[(351, 5840527391416),(319, 7790489418208),(127, 33917056808)],[383,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,1708116733303,0,14403479054551,[(287, 25661029232160),(159, 29677424707)],[415,447,479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,978050809376,0,8806696916484,[(415, 5840527391416),(319, 29326890551040),(191, 33917056808)],[447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨35,734305556027,0,6612989636343,[(415, 7790489418208),(351, 29326890551040),(223, 33917056808)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,4239632100,0,42396321000,[(479, 6570593315343),(447, 8764300595484),(383, 32992751869920),(255, 38156688909)],[511,1023]⟩] (List.replicate 479 (default : Site))) (HAppend.hAppend [⟨37,730065923927,0,7300659239270,[(479, 38156688900)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨38,0,0,0,[(991, 7300659239270),(511, 42396321000)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,991]⟩
def initial : Sparse.Cells := [(38, 668, 3364957987445274),(37, 92, -162526680212447),(36, 576, 2831403736748881),(35, 92, -166037095591247),(34, 166, -684843137634800),(33, 32, -315436850015167),(32, 183, -4551651117404142),(31, 35, -996288201834091),(30, 86, -2718162430072620),(29, 28, -859345782135144),(28, 21, -714682086835064),(27, 10, -325411212257890),(26, 2, -61365242323026),(25, 135, 131741858319095),(24, 25, -130896800831245),(23, 48, -361881340188549),(22, 11, -139962828727240),(21, 62, -1713703891684975),(20, 11, -138736238617077),(19, 14, -425171842004497),(18, 3, -50034761698611),(17, 37, -1227591669193608),(16, 8, -148585600058400),(15, 18, -578196405579782),(14, 5, -93355776935279),(13, 5, -93355776935279),(12, 2, -38247219381104),(11, 11, -381909675773320),(10, 3, -64641929357751),(9, 8, -264257951539904),(8, 2, -61399159379834),(7, 3, -63903265698099),(6, 1, -21313807462333),(5, 3, -63903265698099),(4, 1, -21313807462333),(3, 2, -42627614924666),(2, 1, -21322286726533),(1, 1, -21322286726533),(0, 1, -21326526358633)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,45,[]⟩,⟨3,35,[]⟩]
def batchB002 : List Choice := [⟨5,31,[]⟩,⟨7,21,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,12,[]⟩,⟨31,0,[]⟩,⟨35,14,[]⟩,⟨39,8,[]⟩]
def batchB012 : List Choice := [⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,0,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB012))⟩
end NOTTKernel.R04726

namespace NOTTKernel.R04726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04726

namespace NOTTKernel.R04726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04726

namespace NOTTKernel.R04726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04726

namespace NOTTKernel.R04726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04726

namespace NOTTKernel.R04726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04726

namespace NOTTKernel.R04726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04726

namespace NOTTKernel.R04726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB012))
end NOTTKernel.R04726

namespace NOTTKernel.R04726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,13,479],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04726
