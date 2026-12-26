import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,255],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008210444121,[],[[50000000000000000,7,6,7],[38218771002820000000,1,8],[1179035171287000000000,5,7,8],[9122715690000000,1,0],[9122715690000000,1,1],[9122715690000000,1,2],[9122715690000000,1,3],[9122715690000000,1,4],[9122715690000000,1,5],[9122715690000000,1,6],[9122715690000000,1,7]]⟩
def wire : List Int := (([9,2,-37971664060085,28,0,0,0,3829175272834,0,0,1,1,0,3828263001265,0,1,0,912271569,2,1,1,3828263001265,0,1,0,912271569,3,2,1,3827350729696,0,2,2,1824543138,1,1824543138,5,2,1,3827350729696,0,1,1,1824543138,7,3,1,3826438458127] ++ ([0,2,5,2736814707,3,2736814707,9,2,1,3827350729696,0,1,1,1824543138,11,3,1,3826438458127,0,2,9,2736814707,3,2736814707,13,3,1,3826438458127,0,2,9,2736814707,5,2736814707,15,4,1,3825526186558,0,3,13,3649086276,11,3649086276,7,3649086276,23,4] ++ [1,6247311357845,0,1,7,-9683491598872,31,5,1,6246399086276,0,2,23,4561357845,15,-12104364498590,34,2,1,3827350729696,0,1,2,1824543138,35,3,1,3826438458127,0,2,34,2736814707,3,2736814707,39,4,1,3825526186558,0,2,35,3649086276,7,3649086276,43,4,1,3825526186558])) ++ ([0,2,35,3649086276,11,3649086276,47,5,1,3824613914989,0,3,43,4561357845,39,4561357845,15,4561357845,55,5,1,6246399086276,0,2,39,-12104364498590,23,4561357845,63,6,1,6245486814707,0,3,55,5473629414,47,-14525237398308,31,5473629414,95,6,1,2736814707,0,1,31,37461973629414] ++ ([127,7,1,1824543138,0,2,95,6385900983,63,43705635900983,151,5,1,8888328743702,0,1,23,-13205086929285,159,6,1,8887416472133,0,2,151,5473629414,31,-15846104315142,183,6,1,8887416472133,0,2,151,5473629414,55,-15846104315142,191,7,1,8886504200564,0,3,183,6385900983,159,6385900983] ++ [63,-18487121700999,223,7,1,2643754200564,0,2,159,43705635900983,95,-18487121700999,255,8,1,2642841928995,0,3,223,7298172552,191,49949298172552,127,-21128139086856,511,9,1,0,0,1,255,23785577360955])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,511],28,511,-37971664060085,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3829175272834,0,28030556021596,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend [⟨1,3828263001265,0,28029643750027,[(0, 912271569)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,511]⟩] [⟨2,3828263001265,0,28029643750027,[(0, 912271569)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,3827350729696,0,28027819206889,[(2, 1824543138),(1, 1824543138)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3827350729696,0,28027819206889,[(1, 1824543138)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3826438458127,0,28025082392182,[(5, 2736814707),(3, 2736814707)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3827350729696,0,28027819206889,[(1, 1824543138)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3826438458127,0,28025082392182,[(9, 2736814707),(3, 2736814707)],[11,15,31,43,47,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3826438458127,0,28025082392182,[(9, 2736814707),(5, 2736814707)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3825526186558,0,28021433305906,[(13, 3649086276),(11, 3649086276),(7, 3649086276)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6247311357845,0,40130359162341,[(7, -9683491598872)],[23,31,55,63,95,127,151,159,183,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6246399086276,0,40125797804496,[(23, 4561357845),(15, -12104364498590)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3827350729696,0,31848784035602,[(2, 1824543138)],[34,35,39,43,47,55,63,127,183,191,255,511]⟩] [⟨13,3826438458127,0,31846047220895,[(34, 2736814707),(3, 2736814707)],[35,39,43,47,55,63,127,183,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3825526186558,0,31842398134619,[(35, 3649086276),(7, 3649086276)],[39,47,55,63,127,183,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,3825526186558,0,31842398134619,[(35, 3649086276),(11, 3649086276)],[43,47,63,127,191,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,3824613914989,0,31837836776774,[(43, 4561357845),(39, 4561357845),(15, 4561357845)],[47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6246399086276,0,46368547804496,[(39, -12104364498590),(23, 4561357845)],[55,63,127,183,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,6245486814707,0,46363074175082,[(55, 5473629414),(47, -14525237398308),(31, 5473629414)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,2736814707,0,2663824175082,[(31, 37461973629414)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,1824543138,0,2657438274099,[(95, 6385900983),(63, 43705635900983)],[127,255,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,8888328743702,0,67503985063904,[(23, -13205086929285)],[151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,8887416472133,0,67498511434490,[(151, 5473629414),(31, -15846104315142)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,8887416472133,0,73741261434490,[(151, 5473629414),(55, -15846104315142)],[183,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,8886504200564,0,73734875533507,[(183, 6385900983),(159, 6385900983),(63, -18487121700999)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2643754200564,0,23792875533507,[(159, 43705635900983),(95, -18487121700999)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2642841928995,0,23785577360955,[(223, 7298172552),(191, 49949298172552),(127, -21128139086856)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨27,0,0,0,[(255, 23785577360955)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255]⟩
def initial : Sparse.Cells := [(27, 142, 109697169889054),(26, 142, -3267854815366556),(25, 25, -623193977146425),(24, 66, -4444506379666562),(23, 12, -768499621897524),(22, 14, -900325642213778),(21, 3, -182564306876484),(20, 51, -419455498826145),(19, 11, -131388898835420),(18, 40, -2036362280940858),(17, 9, -443336797073004),(16, 20, -759159599731000),(15, 6, -227775248066370),(14, 6, -227775248066370),(13, 3, -113898571292013),(12, 1, -37968927245378),(11, 11, -543470608758974),(10, 3, -142949046088629),(9, 8, -303700330755160),(8, 2, -75932380861342),(7, 3, -113898571292013),(6, 1, -37968927245378),(5, 3, -113898571292013),(4, 1, -37968927245378),(3, 2, -75937854490756),(2, 1, -37970751788516),(1, 1, -37970751788516),(0, 1, -37971664060085)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,32,[]⟩,⟨11,10,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨34,8,[]⟩,⟨35,7,[]⟩]
def batchB012 : List Choice := [⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,5,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB012))⟩
end NOTTKernel.R04077

namespace NOTTKernel.R04077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04077

namespace NOTTKernel.R04077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04077

namespace NOTTKernel.R04077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04077

namespace NOTTKernel.R04077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04077

namespace NOTTKernel.R04077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04077

namespace NOTTKernel.R04077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04077

namespace NOTTKernel.R04077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB012))
end NOTTKernel.R04077

namespace NOTTKernel.R04077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,255],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04077
