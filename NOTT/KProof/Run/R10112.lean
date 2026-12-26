import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,63,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002890059175,[],[[508291836108000000,0,1,2],[107405831959400000,0,4,5],[331144862966500000,0,5,6],[13289367241550000,2,1,2],[2657873448310000000,32,8,100,997,9970,3],[3211176860000000,1,0],[3211176860000000,1,1],[3211176860000000,1,2],[3211176860000000,1,3],[3211176860000000,1,4],[3211176860000000,1,5],[3211176860000000,1,6],[3211176860000000,1,7],[3211176860000000,1,8]]⟩
def wire : List Int := (([9,7,-5651238581633,21,0,0,0,268677404005,0,0,1,1,0,268356286319,0,1,0,321117686,2,1,0,2568941488,0,1,0,266108462517,3,2,1,2247823802,0,2,2,642235372,1,532216925034,5,2,1,533822513464,0,1,1,4551985906790,7,3,1,267714050947] ++ [0,2,5,798325387551,3,-796398681435,15,4,1,267392933261,0,1,7,1284470744,21,3,1,533501395778,0,1,5,963353058,23,4,1,267392933261,0,2,21,1064433850068,7,1284470744,31,5,1,267071815575,0,2,23,1605588430,15,1605588430,47,5,1,267071815575,0,1]) ++ ([15,1075663908024,63,6,1,266750697889,0,2,47,1926706116,31,1926706116,79,5,1,267071815575,0,1,15,3313054218095,95,6,1,266750697889,0,2,79,1926706116,31,3313375335781,111,6,1,266750697889,0,2,79,1075985025710,47,1926706116,127,7,1,266429580203,0,3,111,2247823802] ++ ([95,2247823802,63,2247823802,191,7,1,266429580203,0,1,63,2247823802,255,8,1,266108462517,0,2,191,2568941488,127,2568941488,351,7,1,642235372,0,1,95,1862759237619,383,8,1,321117686,0,2,351,2568941488,127,2128867700136,511,9,1,0,0,2,383,2890059174] ++ [255,2394976162653])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,351,383,511],21,511,-5651238581633,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,268677404005,0,1609174364856,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] [⟨1,268356286319,0,1874640592001,[(0, 321117686)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,2568941488,0,1343065902339,[(0, 266108462517)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] [⟨3,2247823802,0,1342423666967,[(2, 642235372),(1, 532216925034)],[3,7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,533822513464,0,2937147735953,[(1, 4551985906790)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,267714050947,0,2138822348402,[(5, 798325387551),(3, -796398681435)],[7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,267392933261,0,2137537877658,[(7, 1284470744)],[15,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨7,533501395778,0,3201971727726,[(5, 963353058)],[21,23,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,267392933261,0,2137537877658,[(21, 1064433850068),(7, 1284470744)],[23,31,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,267071815575,0,2135932289228,[(23, 1605588430),(15, 1605588430)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,267071815575,0,2135932289228,[(15, 1075663908024)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,266750697889,0,2134005583112,[(47, 1926706116),(31, 1926706116)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,267071815575,0,1870144944397,[(15, 3313054218095)],[79,95,111,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,266750697889,0,1868218238281,[(79, 1926706116),(31, 3313375335781)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,266750697889,0,2134005583112,[(79, 1075985025710),(47, 1926706116)],[111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,266429580203,0,2131757759310,[(111, 2247823802),(95, 2247823802),(63, 2247823802)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,266429580203,0,2397545104141,[(63, 2247823802)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,266108462517,0,2394976162653,[(191, 2568941488),(127, 2568941488)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,642235372,0,5459000662,[(95, 1862759237619)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,321117686,0,2890059174,[(351, 2568941488),(127, 2128867700136)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 2890059174),(255, 2394976162653)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(20, 72, 29739119468388),(19, 36, 23598564341751),(18, 10, 14565651635566),(17, 36, -80182628859135),(16, 10, -33931773840472),(15, 26, -46343336912231),(14, 6, -8385587511967),(13, 10, -4061940740624),(12, 3, -2453575888616),(11, 10, -33954252078492),(10, 3, -9165746818829),(9, 7, -24807772320823),(8, 4, -12426272896932),(7, 1, -1097968204099),(6, 3, -12392738542901),(5, 3, -12396591955133),(4, 1, -1098931557157),(3, 2, -10503188422657),(2, 1, -5385130119116),(1, 1, -5650917463947),(0, 1, -5651238581633)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [171]
def batchB000 : List Choice := [⟨3,176,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,19,[]⟩,⟨7,31,[]⟩,⟨15,18,[]⟩,⟨21,5,[]⟩,⟨23,13,[]⟩]
def batchB006 : List Choice := [⟨31,8,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB006))⟩
end NOTTKernel.R10112

namespace NOTTKernel.R10112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10112

namespace NOTTKernel.R10112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10112

namespace NOTTKernel.R10112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10112

namespace NOTTKernel.R10112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 79421436658186608888075039606203540031831096995262429354852128746882456941383474343356645880480194095816146065503621517496335142800188768133319952515118776434182299638527360871316531411580103957017857251507733069698947678411272544273936939062552353673218315483433412626557378869394405315374673500513047864237041223981455408053228631675197151979990589424463283063668269200700957773460138296918745671272711246878412178365597455960610251623465561450698985441212764218675489196776348269845890796907091022536924483338972303490439484399636)] 8 28867754216704861643225091)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 16, 156839158734733384457941766362760510577923235955535096004805890007390340435139932813678851220419643442125998279510849254666907750536039905339873946026708213877799175092030562177644157693660296701341627517779270230563474042413409888623168090874529800822648417515727411879983853580188499839551961260687350521608676972156839045468597218559947019427476849304482103220960909312259250063108513413434637018644070615295061036237200037642487081864068374419509952714504907719876821850930241678457183971135121334475637449063434501957889673508482610403782656020)] 2 391231),(Sparse.frame 127 [(1125899906842624, 16, 79421436658186608888075039606203540031831096995262429354852128746882456941383474343356645880480194095816146065503621517496335142800188768133319952515118776434182299638527360871316531411580103957017857251507733069698947678411272544273936939062552353673218315483433412626557378869394405315374673500513047864237041223981455408053228631675197151979990589424463283063668269200700957773460138296918745671272711246878412178365597455960610251623465561450698985441212764218675489196776348269845890796907091022536924483338972303490439484399636)] 7 14095583113625420724231)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 176 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 80 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10112

namespace NOTTKernel.R10112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10112

namespace NOTTKernel.R10112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10112

namespace NOTTKernel.R10112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10112

namespace NOTTKernel.R10112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB006))
end NOTTKernel.R10112

namespace NOTTKernel.R10112
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,63,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10112
