import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004546930402,[],[[417973902528700000,0,3,4],[503611434699500000,0,4,5],[3920733138590000,7,2,3],[19603665692950000000,25,6,20,157],[6495614860000000,1,0],[6495614860000000,1,1],[6495614860000000,1,2],[6495614860000000,1,3],[6495614860000000,1,4],[6495614860000000,1,5],[6495614860000000,1,6]]⟩
def wire : List Int := (([7,4,-6046858116571,21,0,0,0,396620244260,0,0,1,1,1,493420504934,0,1,0,-96800260674,2,1,1,395970682774,0,1,0,649561486,3,2,1,492770943448,0,2,2,-193600521348,1,1299122972,5,2,1,3247807430,0,1,1,980345395008,7,3,1,2598245944] ++ [0,2,5,1948684458,3,1470518092512,9,2,1,884844257307,0,1,1,-782847504746,11,3,1,884194695821,0,2,9,1948684458,3,-1174271257119,13,3,1,394671559803,0,2,9,1470518092512,5,-1174271257119,15,4,1,394021998317,0,3,13,2598245944,11,1960690790016,7,-1565695009492,19,3]) ++ ([1,492121381962,0,1,3,4181687709745,23,4,1,1948684458,0,2,19,1960690790016,7,4182337271231,27,4,1,883545134335,0,2,19,-1565695009492,11,2598245944,31,5,1,393372436831,0,3,27,2450863487520,23,-1957118761865,15,3247807430,37,3,1,2598245944,0,1,5,5038063031453,39,4] ++ ([1,1948684458,0,2,37,2598245944,7,5038712592939,45,4,1,394021998317,0,2,37,-1565695009492,13,5038712592939,47,5,1,393372436831,0,3,45,3247807430,39,-1957118761865,15,5039362154425,55,5,1,1299122972,0,2,39,4182986832717,23,3247807430,63,6,1,392722875345,0,3,55,-2348542514238] ++ [47,3897368916,31,3897368916,127,7,1,0,0,1,63,2749060127415])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,127],21,127,-6046858116571,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,396620244260,0,2076004113061,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,127]⟩] [⟨1,493420504934,0,2172804373735,[(0, -96800260674)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,127]⟩]) (HAppend.hAppend [⟨2,395970682774,0,2467427865433,[(0, 649561486)],[2,3,7,11,15,19,23,27,31,39,47,55,63,127]⟩] [⟨3,492770943448,0,2661028386781,[(2, -193600521348),(1, 1299122972)],[3,7,11,15,19,23,27,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3247807430,0,1192458978727,[(1, 980345395008)],[5,7,13,15,23,31,37,39,45,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2598245944,0,1190510294269,[(5, 1948684458),(3, 1470518092512)],[7,15,23,31,39,47,55,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,884844257307,0,4229321642217,[(1, -782847504746)],[9,11,13,15,27,31,45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,884194695821,0,4716896093777,[(9, 1948684458),(3, -1174271257119)],[11,15,27,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,394671559803,0,2758803549705,[(9, 1470518092512),(5, -1174271257119)],[13,15,31,45,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,394021998317,0,2756205303761,[(13, 2598245944),(11, 1960690790016),(7, -1565695009492)],[15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,492121381962,0,2364456210623,[(3, 4181687709745)],[19,23,27,31,55,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1948684458,0,403765420607,[(19, 1960690790016),(7, 4182337271231)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,883545134335,0,5203820983851,[(19, -1565695009492),(11, 2598245944)],[27,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,393372436831,0,2752957496331,[(27, 2450863487520),(23, -1957118761865),(15, 3247807430)],[31,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,2598245944,0,798436980410,[(5, 5038063031453)],[37,39,45,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1948684458,0,795838734466,[(37, 2598245944),(7, 5038712592939)],[39,47,55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,394021998317,0,2756205303761,[(37, -1565695009492),(13, 5038712592939)],[45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,393372436831,0,2752957496331,[(45, 3247807430),(39, -1957118761865),(15, 5039362154425)],[47,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1299122972,0,400517613177,[(39, 4182986832717),(23, 3247807430)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,392722875345,0,2749060127415,[(55, -2348542514238),(47, 3897368916),(31, 3897368916)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(63, 2749060127415)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63]⟩
def initial : Sparse.Cells := [(20, 42, 16740447901903),(19, 42, -98720077449527),(18, 9, 14986280037582),(17, 15, -17381089243800),(16, 3, -3407091803233),(15, 4, 390989630516),(14, 1, -125249950784),(13, 18, -75316998789395),(12, 5, -28797656234845),(11, 5, -2152895960952),(10, 2, -4018792911216),(9, 8, -46861152681313),(8, 2, -11793572028835),(7, 3, -21655268042477),(6, 1, -6926505881991),(5, 3, -14602496443461),(4, 1, -5163312982237),(3, 2, -12382168330706),(2, 1, -6046208555085),(1, 1, -6143658377245),(0, 1, -6046858116571)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,103,[]⟩]
def batchB001 : List Choice := [⟨2,41,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,46,[]⟩,⟨7,14,[]⟩,⟨9,21,[]⟩,⟨11,10,[]⟩]
def batchB007 : List Choice := [⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R00633

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00633

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00633

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00633

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 747924568571125008490945563589490164886862275745682276931441755796699151064323590525393808192176120937776565277043647245188502614129496011637929686266833255019781513480610128331979305347436904976126167964855004254862351078503054928777554171571122435266552777704626442082634634180279912630577573419726631905657266569539883851441067828041909499065540420829972866947453964384734588589468396556848140732172521858883358740573248594533527916161005810010221125415397088485544037623510094717749958157915203355262034020482483923888248672101016479504712436743497962412846377242392068552717752748367295412805531521898715734294244945046019350548)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 747924568571125008490945563589490164886862275745682276931441755796699151064323590525393808192176120937776565277043647245188502614129496011637929686266833255019781513480610128331979305347436904976126167964855004254862351078503054928777554171571122435266552777704626442082634634180279912630577573419726631905657266569539883851441067828041909499065540420829972866947453964384734588589468396556848140732172521858883358740573248594533527916161005810010221125415397088485544037623510094717749958157915203355262034020482483923888248672101016479504712436743497962412846377242392068552717752748367295412805531521898715734294244945046019350548)] 5 545589792118799)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 103 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00633

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00633

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00633

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00633

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00633

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R00633

namespace NOTTKernel.R00633
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00633
