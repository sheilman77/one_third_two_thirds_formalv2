import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016046164928,[],[[79986938452800000,3,3,4,3],[43680906426150000,7,4,5],[4659551008580000000,1,6],[27699669882390000000,1,7],[1600129424992000000000,5,5,7],[20057706160000000,1,0],[20057706160000000,1,1],[20057706160000000,1,2],[20057706160000000,1,3],[20057706160000000,1,4],[20057706160000000,1,5]]⟩
def wire : List Int := (([8,2,-28072312216474,27,0,0,0,3247956712791,0,0,1,1,0,3320338794937,0,1,0,-72382082146,2,1,1,3245950942175,0,1,0,2005770616,3,2,1,6004151378535,0,2,2,-5516400872720,1,-5367625167196,5,2,1,3318333024321,0,1,1,4011541232,7,3,1,6002145607919] ++ ([0,2,5,-8051437750794,3,6017311848,9,2,1,2444075787032,0,1,1,1752526015810,11,3,1,5127888370630,0,2,9,-8051437750794,3,2628789023715,13,3,1,2442070016416,0,2,9,6017311848,5,2628789023715,15,4,1,5125882600014,0,3,13,-10735250334392,11,8023082464,7,3505052031620,23,4] ++ [1,1346229649995,0,1,7,18623663831696,31,5,1,469966642090,0,2,23,4381315039525,15,23279579789620,35,3,1,7169977400550,0,1,3,-3497478066045,39,4,1,7167971629934,0,2,35,8023082464,7,-4663304088060,43,4,1,6293714392645,0,2,35,3505052031620,11,-4663304088060,47,5,1,6291708622029])) ++ ([0,3,43,10028853080,39,4381315039525,15,-5829130110075,55,5,1,2512055672010,0,2,39,23279579789620,23,-5829130110075,63,6,1,1635792664105,0,3,55,5257578047430,47,27935495747544,31,-6994956132090,75,4,1,4661933269772,0,1,11,1863820403432,79,5,1,4659927499156,0,2,75,10028853080,15,2329775504290] ++ ([95,6,1,4011541232,0,2,79,27935495747544,31,2795730605148,107,5,1,5827759291787,0,2,75,-5829130110075,43,2329775504290,111,6,1,5825753521171,0,3,107,12034623696,79,-6994956132090,47,2795730605148,127,7,1,1169837563247,0,3,111,32591411705468,95,-8160782154105,63,3261685706006,183,6,1,1342218108763] ++ [0,1,55,7019025379482,191,7,1,465955100858,0,2,183,6133841055335,63,8188862942729,255,8,1,0,0,2,191,3727640806864,127,9358700505976])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255],27,255,-28072312216474,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3247956712791,0,18224139657759,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255]⟩] (HAppend.hAppend [⟨1,3320338794937,0,18296521739905,[(0, -72382082146)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255]⟩] [⟨2,3245950942175,0,21488244267368,[(0, 2005770616)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,6004151378535,0,27004645140088,[(2, -5516400872720),(1, -5367625167196)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3318333024321,0,18947190077446,[(1, 4011541232)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6002145607919,0,26998627828240,[(5, -8051437750794),(3, 6017311848)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2444075787032,0,16543995724095,[(1, 1752526015810)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5127888370630,0,27281251829103,[(9, -8051437750794),(3, 2628789023715)],[11,15,31,43,47,63,75,79,95,107,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2442070016416,0,16537978412247,[(9, 6017311848),(5, 2628789023715)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5125882600014,0,27273228746639,[(13, -10735250334392),(11, 8023082464),(7, 3505052031620)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1346229649995,0,8374963996544,[(7, 18623663831696)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,469966642090,0,3993648957019,[(23, 4381315039525),(15, 23279579789620)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,7169977400550,0,40168110113765,[(3, -3497478066045)],[35,39,43,47,55,63,107,111,127,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,7167971629934,0,40160087031301,[(35, 8023082464),(7, -4663304088060)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6293714392645,0,39862028350217,[(35, 3505052031620),(11, -4663304088060)],[43,47,63,107,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6291708622029,0,39851999497137,[(43, 10028853080),(39, 4381315039525),(15, -5829130110075)],[47,63,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2512055672010,0,16880507241681,[(39, 23279579789620),(23, -5829130110075)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1635792664105,0,11916503749593,[(55, 5257578047430),(47, 27935495747544),(31, -6994956132090)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,4661933269772,0,29143442952495,[(11, 1863820403432)],[75,79,95,107,111,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,4659927499156,0,29133414099415,[(75, 10028853080),(15, 2329775504290)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4011541232,0,1197918351871,[(79, 27935495747544),(31, 2795730605148)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,5827759291787,0,41962146835140,[(75, -5829130110075),(43, 2329775504290)],[107,111,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,5825753521171,0,41950112211444,[(107, 12034623696),(79, -6994956132090),(47, 2795730605148)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1169837563247,0,9358700505976,[(111, 32591411705468),(95, -8160782154105),(63, 3261685706006)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨24,1342218108763,0,9861481862199,[(55, 7019025379482)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,465955100858,0,3727640806864,[(183, 6133841055335),(63, 8188862942729)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 3727640806864),(127, 9358700505976)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,183,191]⟩
def initial : Sparse.Cells := [(26, 141, 207993622287349),(25, 45, -169719899408985),(24, 8, -83692371204677),(23, 96, -688465563186242),(22, 37, -1290610448725922),(21, 8, -273890952257039),(20, 22, -106796325766587),(19, 11, -334418790437327),(18, 3, -90693593560272),(17, 37, -438086185527961),(16, 8, -139844574240533),(15, 18, -655775616460798),(14, 5, -177358845887992),(13, 5, -191346961684616),(12, 2, -74093982916484),(11, 11, -110421025208872),(10, 3, -47408121173792),(9, 8, -262393487470615),(8, 2, -51898044704635),(7, 3, -96285054770568),(6, 1, -26392168282810),(5, 3, -103279112668880),(4, 1, -28140682757388),(3, 2, -67099026784394),(2, 1, -28070306445858),(1, 1, -28144694298620),(0, 1, -28072312216474)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,15,[]⟩,⟨7,11,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04295

namespace NOTTKernel.R04295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04295

namespace NOTTKernel.R04295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04295

namespace NOTTKernel.R04295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04295

namespace NOTTKernel.R04295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04295

namespace NOTTKernel.R04295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04295

namespace NOTTKernel.R04295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04295

namespace NOTTKernel.R04295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04295
