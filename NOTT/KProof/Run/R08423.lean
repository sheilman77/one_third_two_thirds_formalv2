import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003828699064,[],[[350436340078400000,0,3,4],[609412485309100000,0,4,5],[80467407180000000,1,6],[3944221801730000000,1,7],[4785873830000000,1,0],[4785873830000000,1,1],[4785873830000000,1,2],[4785873830000000,1,3],[4785873830000000,1,4],[4785873830000000,1,5]]⟩
def wire : List Int := (([8,7,-6976033507232,22,0,0,0,405340445189,0,0,1,1,0,404861857806,0,1,0,478587383,2,1,0,404861857806,0,1,0,478587383,3,2,1,404383270423,0,2,2,957174766,1,957174766,5,2,1,404383270423,0,1,1,957174766,7,3,1,403904683040] ++ [0,2,5,1435762149,3,1435762149,11,3,1,403904683040,0,1,3,1435762149,15,4,1,403426095657,0,2,11,1914349532,7,1914349532,21,3,1,403904683040,0,1,5,3505799162933,23,4,1,403426095657,0,2,21,1914349532,7,3506277750316,31,5,1,402947508274,0,2]) ++ ([23,2392936915,15,2392936915,37,3,1,403904683040,0,1,5,6095560615240,39,4,1,403426095657,0,2,37,1914349532,7,6096039202623,47,5,1,402947508274,0,2,39,2392936915,15,6096517790006,53,4,1,403426095657,0,2,37,3506277750316,21,1914349532,55,5,1,402947508274,0,3] ++ ([53,2392936915,39,3506756337699,23,2392936915,63,6,1,402468920891,0,3,55,2871524298,47,2871524298,31,2871524298,95,6,1,394900767556,0,1,31,48280444308,127,7,1,394422180173,0,2,95,3350111681,63,56327185026,175,6,1,8525328101,0,1,47,2366533081038,191,7,1,8046740718] ++ [0,2,175,3350111681,63,2760955261211,255,8,1,0,0,2,191,64373925744,127,3155377441384])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,175,191,255],22,255,-6976033507232,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,405340445189,0,2835379521998,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,175,191,255]⟩] [⟨1,404861857806,0,2834900934615,[(0, 478587383)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,404861857806,0,2834900934615,[(0, 478587383)],[2,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,404383270423,0,2833943759849,[(2, 957174766),(1, 957174766)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,404383270423,0,2833943759849,[(1, 957174766)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,403904683040,0,2832507997700,[(5, 1435762149),(3, 1435762149)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,403904683040,0,2832507997700,[(3, 1435762149)],[11,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,403426095657,0,2830593648168,[(11, 1914349532),(7, 1914349532)],[15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,403904683040,0,2832507997700,[(5, 3505799162933)],[21,23,31,53,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,403426095657,0,2830593648168,[(21, 1914349532),(7, 3506277750316)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,402947508274,0,2828200711253,[(23, 2392936915),(15, 2392936915)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,403904683040,0,2438564404910,[(5, 6095560615240)],[37,39,47,53,55,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,403426095657,0,2436650055378,[(37, 1914349532),(7, 6096039202623)],[39,47,55,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,402947508274,0,2434257118463,[(39, 2392936915),(15, 6096517790006)],[47,63,127,175,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,403426095657,0,2830593648168,[(37, 3506277750316),(21, 1914349532)],[53,55,63,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,402947508274,0,2828200711253,[(53, 2392936915),(39, 3506756337699),(23, 2392936915)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,402468920891,0,2825329186955,[(55, 2871524298),(47, 2871524298),(31, 2871524298)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,394900767556,0,3158727553065,[(31, 48280444308)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,394422180173,0,3155377441384,[(95, 3350111681),(63, 56327185026)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,8525328101,0,67724037425,[(47, 2366533081038)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,8046740718,0,64373925744,[(175, 3350111681),(63, 2760955261211)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 64373925744),(127, 3155377441384)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(21, 74, 41896139026849),(20, 37, 30094434190773),(19, 9, 13426229138778),(18, 37, -107329095747660),(17, 9, -48267714666475),(16, 28, -60668693267042),(15, 10, -4174288691575),(14, 2, -839643612145),(13, 9, -7872568590564),(12, 4, -3508491121244),(11, 1, -879037129843),(10, 9, -48702238665247),(9, 4, -13867536930472),(8, 1, -3468798582150),(7, 5, -34856238167010),(6, 2, -13946323965868),(5, 3, -20919485948802),(4, 1, -6974597745083),(3, 2, -13949195490166),(2, 1, -6975554919849),(1, 1, -6975554919849),(0, 1, -6976033507232)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,70,[]⟩]
def batchB001 : List Choice := [⟨5,31,[]⟩,⟨7,19,[]⟩,⟨11,27,[21]⟩,⟨15,10,[5]⟩]
def batchB005 : List Choice := [⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R08423

namespace NOTTKernel.R08423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08423

namespace NOTTKernel.R08423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08423

namespace NOTTKernel.R08423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08423

namespace NOTTKernel.R08423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08423

namespace NOTTKernel.R08423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08423

namespace NOTTKernel.R08423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08423

namespace NOTTKernel.R08423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R08423

namespace NOTTKernel.R08423
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08423
