import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,45],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016494878519,[],[[180906538168000000,0,4,5],[54174921232300000,4,1,2],[36312055067520000,7,2,3],[2008989949623000000000,5,3,5],[386774392493000000000,5,5,6],[81110777856450000000,25,6,20,157],[23564112170000000,1,0],[23564112170000000,1,1],[23564112170000000,1,2],[23564112170000000,1,3],[23564112170000000,1,4],[23564112170000000,1,5],[23564112170000000,1,6]]⟩
def wire : List Int := (([7,4,-12006067416961,21,0,0,0,1678149778303,0,0,1,1,1,4626758788071,0,1,0,-2948609009768,2,1,1,1094604812106,0,1,0,583544966197,3,2,1,4043213821874,0,2,2,-5897218019536,1,1167089932394,5,2,1,592970611065,0,1,1,8067576354012,7,3,1,9425644868] ++ [0,2,5,1750634898591,3,12101364531018,9,2,1,4237627984360,0,1,1,778261607422,11,3,1,3654083018163,0,2,9,1750634898591,3,1167392411133,13,3,1,590614199847,0,2,9,10941041353539,5,7069233654,15,4,1,7069233650,0,3,13,2334179864788,11,14588055138052,7,9425644872,18,2]) ++ ([1,1092248400889,0,1,2,4712822434,19,3,1,4040857410657,0,2,18,-8845827029304,3,7069233651,23,4,1,7069233651,0,2,19,16135152708024,7,9425644868,27,4,1,3651726606946,0,2,19,1556523214844,11,9425644868,31,5,1,4712822433,0,3,27,18235068922565,23,11782056090,15,11782056085] ++ ([45,4,1,1823698953267,0,1,13,-3123273632000,47,5,1,1240153987070,0,2,45,2917724830985,15,-4356358385420,63,6,1,1237797575853,0,2,47,14138467302,31,-7398508520520,109,5,1,585901377414,0,1,45,6188987879265,111,6,1,2356411217,0,2,109,3501269797182,47,7426785455118,127,7] ++ [1,0,0,2,111,16494878519,63,8664583030971])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,109,111,127],21,127,-12006067416961,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1678149778303,0,8074973689087,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,109,111,127]⟩] [⟨1,4626758788071,0,11105493464011,[(0, -2948609009768)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend [⟨2,1094604812106,0,7491428722890,[(0, 583544966197)],[2,3,7,11,15,18,19,23,27,31,47,63,111,127]⟩] [⟨3,4043213821874,0,13388646742426,[(2, -5897218019536),(1, 1167089932394)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,592970611065,0,3037917109999,[(1, 8067576354012)],[5,7,13,15,23,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,9425644868,0,1287282211408,[(5, 1750634898591),(3, 12101364531018)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4237627984360,0,14553077784863,[(1, 778261607422)],[9,11,13,15,27,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3654083018163,0,15865911704588,[(9, 1750634898591),(3, 1167392411133)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,590614199847,0,3612036431324,[(9, 10941041353539),(5, 7069233654)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,7069233650,0,1277856566536,[(13, 2334179864788),(11, 14588055138052),(7, 9425644872)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1092248400889,0,8567182245261,[(2, 4712822434)],[18,19,23,27,31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4040857410657,0,17413009274565,[(18, -8845827029304),(3, 7069233651)],[19,23,27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,7069233651,0,1277856566541,[(19, 16135152708024),(7, 9425644868)],[23,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3651726606946,0,19501143433016,[(19, 1556523214844),(11, 9425644868)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,4712822433,0,1266074510451,[(27, 18235068922565),(23, 11782056090),(15, 11782056085)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨15,1823698953267,0,9706752554966,[(13, -3123273632000)],[45,47,63,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,1240153987070,0,7443280333637,[(45, 2917724830985),(15, -4356358385420)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1237797575853,0,8664583030971,[(47, 14138467302),(31, -7398508520520)],[63,127]⟩] (List.replicate 45 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,585901377414,0,3517764675701,[(45, 6188987879265)],[109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,2356411217,0,16494878519,[(109, 3501269797182),(47, 7426785455118)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 16494878519),(63, 8664583030971)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,109,111]⟩
def initial : Sparse.Cells := [(20, 42, 60910270498578),(19, 12, 17015061978729),(18, 2, -3983975810301),(17, 30, -216240220951509),(16, 10, -60271356356514),(15, 2, -16361951568831),(14, 20, -8140078857615),(13, 6, -87857300638916),(12, 6, -14964153173016),(11, 3, -51356825154967),(10, 1, -11417809628330),(9, 8, -14893987366293),(8, 2, -10115404304831),(7, 3, -41198322063085),(6, 1, -14176414819307),(5, 3, -12041063076725),(4, 1, -6887100072717),(3, 2, -31107326964635),(2, 1, -11422522450764),(1, 1, -14954676426729),(0, 1, -12006067416961)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,31,[]⟩,⟨2,15,[]⟩,⟨3,13,[]⟩]
def batchB003 : List Choice := [⟨5,75,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,9,[]⟩,⟨15,3,[]⟩,⟨18,1,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00547

namespace NOTTKernel.R00547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00547

namespace NOTTKernel.R00547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00547

namespace NOTTKernel.R00547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00547

namespace NOTTKernel.R00547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00547

namespace NOTTKernel.R00547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00547

namespace NOTTKernel.R00547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00547

namespace NOTTKernel.R00547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R00547

namespace NOTTKernel.R00547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,45],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00547
