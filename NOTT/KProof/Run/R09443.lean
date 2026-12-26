import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨294840000000000,2949036392767832640,[1,1,1,2,1,3,2,5,1,4,9,5,14,4,13,27,13,40],[[126725646958619436000000,0,3,4],[54441229327846452000000,15],[479861996743911600000000,1,7],[795490959790800000000,1,0],[795490959790800000000,1,1],[795490959790800000000,1,2],[795490959790800000000,1,3],[795490959790800000000,1,4],[795490959790800000000,1,5],[795490959790800000000,1,6],[1,33,5,0,1633236879835393560000000000],[1,34,5,1,1633236879835393560000000000],[1,33,7,0,1633236879835393560000000000],[1,34,7,1,544412293278464520000000000],[1,33,15,0,1633236879835393560000000000],[1,34,15,1,326647375967078712000000000],[1,33,21,0,1633236879835393560000000000],[1,34,21,1,1633236879835393560000000000],[1,33,23,0,3266473759670787120000000000],[1,34,23,1,816618439917696780000000000],[1,33,31,0,4899710639506180680000000000],[1,34,31,1,544412293278464520000000000],[1,33,47,0,1633236879835393560000000000],[1,34,47,1,326647375967078712000000000],[1,33,63,0,6532947519341574240000000000],[1,34,63,1,466639108524398160000000000],[1,33,87,0,3266473759670787120000000000],[1,34,87,1,816618439917696780000000000],[1,33,95,0,8166184399176967800000000000],[1,34,95,1,628168030705920600000000000],[1,33,127,0,14699131918518542040000000000],[1,34,127,1,544412293278464520000000000],[1,33,223,0,8166184399176967800000000000],[1,34,223,1,628168030705920600000000000],[1,33,255,0,22865316317695509840000000000],[1,34,255,1,571632907942387746000000000]]⟩
def wire : List Int := (([8,7,-1125371088218,18,0,0,0,164641986658,0,0,1,1,0,164372182371,0,1,0,269804287,2,1,0,164372182371,0,1,0,269804287,3,2,1,164102378084,0,2,2,539608574,1,539608574,5,2,1,164102378084,-5539400623509,1,1,539608574,7,3,1,163832573797] ++ [-1846466874503,2,5,809412861,3,809412861,11,3,1,163832573797,0,1,3,809412861,15,4,1,163562769510,-1107880124702,2,11,1079217148,7,1079217148,21,3,1,163832573797,-5539400623509,1,5,4298925236990,23,4,1,163562769510,-2769700311755,2,21,1079217148,7,4299195041277,31,5,1,163292965223,-1846466874503,2]) ++ ([23,1349021435,15,1349021435,47,5,1,163292965223,-1107880124702,1,15,1349021435,63,6,1,163023160936,-1582685892432,2,47,1618825722,31,1618825722,87,5,1,163292965223,-2769700311755,1,23,1349021435,95,6,1,163023160936,-2130538701350,2,87,1618825722,31,1618825722,127,7,1,162753356649,-1846466874503,2,95,1888630009] ++ [63,1888630009,223,7,1,269804287,-2130538701350,1,95,1139273496543,255,8,1,0,-1938790218229,2,223,2158434296,127,1302026853192]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,223,255],18,255,-1125371088218,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,164641986658,0,1147097820866,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,223,255]⟩] [⟨1,164372182371,0,1146828016579,[(0, 269804287)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,164372182371,0,1146828016579,[(0, 269804287)],[2,3,7,11,15,23,31,47,63,87,95,127,223,255]⟩] [⟨3,164102378084,0,1146288408005,[(2, 539608574),(1, 539608574)],[3,7,11,15,23,31,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,164102378084,-5539400623509,1146288408005,[(1, 539608574)],[5,7,15,21,23,31,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,163832573797,-1846466874503,1145478995144,[(5, 809412861),(3, 809412861)],[7,15,23,31,47,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,163832573797,0,1145478995144,[(3, 809412861)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,163562769510,-1107880124702,1144399777996,[(11, 1079217148),(7, 1079217148)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,163832573797,-5539400623509,1145478995144,[(5, 4298925236990)],[21,23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,163562769510,-2769700311755,1144399777996,[(21, 1079217148),(7, 4299195041277)],[23,31,63,87,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,163292965223,-1846466874503,1143050756561,[(23, 1349021435),(15, 1349021435)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,163292965223,-1107880124702,1305534308923,[(15, 1349021435)],[47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,163023160936,-1582685892432,1303915483201,[(47, 1618825722),(31, 1618825722)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,163292965223,-2769700311755,1143050756561,[(23, 1349021435)],[87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,163023160936,-2130538701350,1141431930839,[(87, 1618825722),(31, 1618825722)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,162753356649,-1846466874503,1302026853192,[(95, 1888630009),(63, 1888630009)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨16,269804287,-2130538701350,2158434296,[(95, 1139273496543)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,-1938790218229,0,[(223, 2158434296),(127, 1302026853192)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,87,95,127,223]⟩
def initial : Sparse.Cells := [(17, 40, 13666832973114),(16, 13, 6942311354058),(15, 27, -28458263062947),(14, 13, -7868244101001),(13, 4, 1628365953844),(12, 14, -20641011972206),(11, 5, -11146020743075),(10, 9, -9517654789228),(9, 4, 1622969868104),(8, 1, -2365037061876),(7, 5, -11152765850250),(6, 2, -2247504524992),(5, 3, -8910657410997),(4, 1, -6663962298866),(3, 2, -2249123350714),(2, 1, -1125101283931),(1, 1, -1125101283931),(0, 1, -1125371088218)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩]
def hB001P00000_1 : List Nat := [84]
def batchB001 : List Choice := [⟨5,104,(HAppend.hAppend hB001P00000_1 [])⟩]
def batchB002 : List Choice := [⟨7,17,[]⟩,⟨11,7,[]⟩,⟨15,8,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09443

namespace NOTTKernel.R09443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09443

namespace NOTTKernel.R09443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09443

namespace NOTTKernel.R09443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09443

namespace NOTTKernel.R09443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09443

namespace NOTTKernel.R09443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 83746769098504616556425101387830156121966881762227865277591948707322286265103643979532936546878183479053425420465739723667040730083792408579233511054891454666460904429533503999147321837376050840420372919027426387869353547151758235199654786361347897136238216347137688476562888325047446261281492614969121713489110912292793391256376699882334421113577481594180086844955260600402141051546152077281612229501562284959551481069920273)] 8 9523759934648570464974853)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 9, 3118359134663336813706499322087068657878742574872093799241492038643450430797283769979591567611544522651418522102125148120893286579437460184041123121876827214173404530664145405775180215484247853754828418306128516617925063671706335124337911180016553196632043381663855305640306010602900308789641216017)] 2 47125),(Sparse.frame 127 [(562949953421312, 13, 83746769098504616556425101387830156121966881762227865277591948707322286265103643979532936546878183479053425420465739723667040730083792408579233511054891454666460904429533503999147321837376050840420372919027426387869353547151758235199654786361347897136238216347137688476562888325047446261281492614969121713489110912292793391256376699882334421113577481594180086844955260600402141051546152077281612229501562284959551481069920273)] 4 541363075095)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 104 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09443

namespace NOTTKernel.R09443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09443

namespace NOTTKernel.R09443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09443

namespace NOTTKernel.R09443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09443

namespace NOTTKernel.R09443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09443
