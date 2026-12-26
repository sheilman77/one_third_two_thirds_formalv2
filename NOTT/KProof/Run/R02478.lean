import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,27,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002074791544,[],[[207852465363400000,0,1,2],[370171330329300000,0,2,3],[402170910348600000,0,3,4],[1983122885300000000,1,7],[2593489430000000,1,0],[2593489430000000,1,1],[2593489430000000,1,2],[2593489430000000,1,3],[2593489430000000,1,4],[2593489430000000,1,5],[2593489430000000,1,6]]⟩
def wire : List Int := (([8,2,-5136843537045,24,0,0,0,200127731131,0,0,1,1,0,199868382188,0,1,0,259348943,2,1,1,199868382188,0,1,0,259348943,3,2,1,199609033245,0,2,2,518697886,1,518697886,5,2,1,199609033245,0,1,1,2079043351520,7,3,1,199349684302] ++ [0,2,5,778046829,3,778046829,9,2,1,199609033245,0,1,1,3702232001179,11,3,1,199349684302,0,2,9,778046829,3,3702491350122,13,3,1,199349684302,0,2,9,2079302700463,5,778046829,15,4,1,199090335359,0,3,13,1037395772,11,1037395772,7,1037395772,19,3]) ++ ([1,199349684302,0,1,3,4022487150315,23,4,1,199090335359,0,2,19,1037395772,7,4022746499258,27,4,1,199090335359,0,2,19,3702750699065,11,1037395772,31,5,1,198830986416,0,3,27,1296744715,23,1296744715,15,1296744715,37,3,1,199349684302,0,1,5,778046829,39,4] ++ ([1,199090335359,0,2,37,1037395772,7,1037395772,45,4,1,199090335359,0,2,37,1037395772,13,1037395772,47,5,1,198830986416,0,3,45,1296744715,39,1296744715,15,1296744715,55,5,1,198830986416,0,2,39,4023005848201,23,1296744715,63,6,1,198571637473,0,3,55,1556093658] ++ [47,1556093658,31,1556093658,91,5,1,198830986416,0,1,27,1296744715,95,6,1,198571637473,0,2,91,1556093658,31,1556093658,127,7,1,198312288530,0,2,95,1815442601,63,1815442601,255,8,1,0,0,1,127,1586498308240])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,255],24,255,-5136843537045,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,200127731131,0,1593760078644,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,255]⟩] [⟨1,199868382188,0,1593500729701,[(0, 259348943)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,255]⟩]) (HAppend.hAppend [⟨2,199868382188,0,1593500729701,[(0, 259348943)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,255]⟩] (HAppend.hAppend [⟨3,199609033245,0,1592982031815,[(2, 518697886),(1, 518697886)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,199609033245,0,1592982031815,[(1, 2079043351520)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,199349684302,0,1592203984986,[(5, 778046829),(3, 778046829)],[7,15,23,31,39,47,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,199609033245,0,1592982031815,[(1, 3702232001179)],[9,11,13,15,27,31,45,47,63,91,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,199349684302,0,1592203984986,[(9, 778046829),(3, 3702491350122)],[11,15,27,31,47,63,91,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,199349684302,0,1592203984986,[(9, 2079302700463),(5, 778046829)],[13,15,31,45,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,199090335359,0,1591166589214,[(13, 1037395772),(11, 1037395772),(7, 1037395772)],[15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,199349684302,0,1592203984986,[(3, 4022487150315)],[19,23,27,31,55,63,91,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,199090335359,0,1591166589214,[(19, 1037395772),(7, 4022746499258)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,199090335359,0,1591166589214,[(19, 3702750699065),(11, 1037395772)],[27,31,63,91,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,198830986416,0,1589869844499,[(27, 1296744715),(23, 1296744715),(15, 1296744715)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,199349684302,0,1592203984986,[(5, 778046829)],[37,39,45,47,55,63,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,199090335359,0,1591166589214,[(37, 1037395772),(7, 1037395772)],[39,47,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,199090335359,0,1591166589214,[(37, 1037395772),(13, 1037395772)],[45,47,63,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,198830986416,0,1589869844499,[(45, 1296744715),(39, 1296744715),(15, 1296744715)],[47,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,198830986416,0,1589869844499,[(39, 4023005848201),(23, 1296744715)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,198571637473,0,1588313750841,[(55, 1556093658),(47, 1556093658),(31, 1556093658)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 27 (default : Site)) [⟨20,198830986416,0,1589869844499,[(27, 1296744715)],[91,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,198571637473,0,1588313750841,[(91, 1556093658),(31, 1556093658)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,198312288530,0,1586498308240,[(95, 1815442601),(63, 1815442601)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(127, 1586498308240)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127]⟩
def initial : Sparse.Cells := [(23, 65, 13382243702335),(22, 65, -89740146333265),(21, 23, -21688669020554),(20, 5, 887218208937),(19, 42, -68169481081776),(18, 9, -3765623833824),(17, 15, -41857535797963),(16, 3, -5465462878650),(15, 4, -16379950883192),(14, 1, -3056762789753),(13, 18, -22611677383625),(12, 5, 880734485362),(11, 5, -3484180067011),(10, 2, -2227156679802),(9, 8, -20031573206846),(8, 2, -2411812276213),(7, 3, -4300722420282),(6, 1, -1434352186923),(5, 3, -13327337676527),(4, 1, -3057540836582),(3, 2, -10272130980432),(2, 1, -5136584188102),(1, 1, -5136584188102),(0, 1, -5136843537045)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,125,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩]
def batchB002 : List Choice := [⟨5,57,[]⟩,⟨7,26,[]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩]
def batchB006 : List Choice := [⟨13,6,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,15,[]⟩,⟨39,6,[]⟩,⟨45,3,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R02478

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02478

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02478

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02478

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 96954988038298737985863753194283206937824537147592748060974764593790140559585609478562317178788098618307701496878742757974078468608140513180181869512866466250852939897593138447384861500696222149553867350234776468924190491125843325857009594252591260391258112045185060826854861852289426336952933922173925602366108082074416034953972775061776688775430057785024565166656432079774247749067404762020347771303337725271049637039913748140727147312577549896743183338407396837214043293057098846278943937807362399330596774692829696744924639314037206665868202229809505727401377815)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 11, 72954064746490510483442358717110271577713922318930658368757131946831684456966224540450125787640883113972521043331267055018395120742011714001331739072955760179575304527090028777739409497763507058349899184008887129239504430943032841409185184571471305119327499759210989740621212202624185261485100781229034257084576010268575049485190980632223767)] 3 197212175),(Sparse.frame 126 [(2251799813685248, 11, 160898364552701810795767177550374259289512127795602025183154007279688641242281966055172066487094909962490199469654778486654510913091815863858396982413852733522399273388314914855155138677136731513627462430907788986693391934215755757305238527006788450260833219336728151960733107634029972023870605402363892746268982507155090901284783719005524177661772357730672396072806191127)] 3 197212175),(Sparse.frame 127 [(1125899906842624, 17, 96954988038298737985863753194283206937824537147592748060974764593790140559585609478562317178788098618307701496878742757974078468608140513180181869512866466250852939897593138447384861500696222149553867350234776468924190491125843325857009594252591260391258112045185060826854861852289426336952933922173925602366108082074416034953972775061776688775430057785024565166656432079774247749067404762020347771303337725271049637039913748140727147312577549896743183338407396837214043293057098846278943937807362399330596774692829696744924639314037206665868202229809505727401377815)] 4 403890534411)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 125 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 29 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02478

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02478

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02478

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02478

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02478

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R02478

namespace NOTTKernel.R02478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,27,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02478
