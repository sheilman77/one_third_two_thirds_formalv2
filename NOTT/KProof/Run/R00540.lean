import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008613112200,[],[[738933985337400000,0,2,3],[40893127988400000,0,4,5],[32215182710100000,4,1,2],[6554179817300000,7,2,3],[5687410761810000,7,5,6],[32770899086500000000,25,6,20,157],[12304446000000000,1,0],[12304446000000000,1,1],[12304446000000000,1,2],[12304446000000000,1,3],[12304446000000000,1,4],[12304446000000000,1,5],[12304446000000000,1,6]]⟩
def wire : List Int := (([7,4,-7260367089447,24,0,0,0,687483746940,0,0,1,1,1,872610094712,0,1,0,-185126347772,2,1,1,340648822227,0,1,0,346834924713,3,2,1,525775169999,0,2,2,-370252695544,1,693669849426,5,2,1,351756703112,0,1,1,1041706783200,7,3,1,4921778399] ++ [0,2,5,1040504774139,3,1562560174800,9,2,1,1526797631842,0,1,1,6080964779114,11,3,1,1179962707129,0,2,9,1040504774139,3,5426777241984,13,3,1,1147304834727,0,2,9,1138478391345,5,-2386644394845,15,4,1,800469910014,0,3,13,1387339698852,11,1517971188460,7,-3182192526460,18,2]) ++ ([1,339418377627,0,1,2,2460889200,19,3,1,524544725399,0,2,18,-555379043316,3,3691333800,23,4,1,3691333799,0,2,19,2083413566400,7,4921778400,27,4,1,1178732262529,0,2,19,4772589704854,11,4921778400,31,5,1,799239465414,0,3,27,1897463985575,23,-3977740658075,15,6152223000] ++ ([45,4,1,435972719462,0,1,13,3254259740944,47,5,1,89137794749,0,2,45,1734174623565,15,3965591856209,63,6,1,87907350149,0,2,47,7382667600,31,4267992691590,77,4,1,1059397484578,0,1,13,351629400596,79,5,1,712562559865,0,2,77,1734174623565,15,439536750745,95,6] ++ [1,711332115265,0,2,79,7382667600,31,527444100894,109,5,1,348065369313,0,2,77,3965591856209,45,439536750745,111,6,1,1230444600,0,3,109,2081009548278,79,4676923971474,47,527444100894,127,7,1,0,0,3,111,8613112200,95,4979324806855,63,615351451043])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,77,79,95,109,111,127],24,127,-7260367089447,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,687483746940,0,2449667666927,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,77,79,95,109,111,127]⟩] [⟨1,872610094712,0,2992736820297,[(0, -185126347772)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,77,79,95,109,111,127]⟩]) (HAppend.hAppend [⟨2,340648822227,0,2102832742214,[(0, 346834924713)],[2,3,7,11,15,18,19,23,27,31,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨3,525775169999,0,2473085437758,[(2, -370252695544),(1, 693669849426)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,351756703112,0,1951030037097,[(1, 1041706783200)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4921778399,0,910525262958,[(5, 1040504774139),(3, 1562560174800)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1526797631842,0,6662969968948,[(1, 6080964779114)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1179962707129,0,6019620257763,[(9, 1040504774139),(3, 5426777241984)],[11,15,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1147304834727,0,5524491577603,[(9, 1138478391345),(5, -2386644394845)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,800469910014,0,4501649069303,[(13, 1387339698852),(11, 1517971188460),(7, -3182192526460)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,339418377627,0,2433638007642,[(2, 2460889200)],[18,19,23,27,31,63,95,127]⟩])) (HAppend.hAppend [⟨11,524544725399,0,2989017050958,[(18, -555379043316),(3, 3691333800)],[19,23,27,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3691333799,0,905603484558,[(19, 2083413566400),(7, 4921778400)],[23,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1178732262529,0,6780808128208,[(19, 4772589704854),(11, 4921778400)],[27,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,799239465414,0,4883344142633,[(27, 1897463985575),(23, -3977740658075),(15, 6152223000)],[31,63,95,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,435972719462,0,2270231836659,[(13, 3254259740944)],[45,47,63,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,89137794749,0,536057213094,[(45, 1734174623565),(15, 3965591856209)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,87907350149,0,615351451043,[(47, 7382667600),(31, 4267992691590)],[63,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1059397484578,0,6055214516687,[(13, 351629400596)],[77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,712562559865,0,4685537083674,[(77, 1734174623565),(15, 439536750745)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,711332115265,0,4979324806855,[(79, 7382667600),(31, 527444100894)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨21,348065369313,0,2089622660478,[(77, 3965591856209),(45, 439536750745)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨22,1230444600,0,8613112200,[(109, 2081009548278),(79, 4676923971474),(47, 527444100894)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 8613112200),(95, 4979324806855),(63, 615351451043)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,77,79,95,109,111]⟩
def initial : Sparse.Cells := [(23, 84, 89879183283560),(22, 24, 27684707267576),(21, 4, -2010927134260),(20, 30, -107338599876042),(19, 10, -32342893019682),(18, 2, -8313222514432),(17, 30, 1486073462286),(16, 10, 1670808504726),(15, 2, -2507961833736),(14, 20, -85618415550240),(13, 6, -10668219497628),(12, 6, -31503440043272),(11, 3, -21494676099321),(10, 1, -6911071275534),(9, 8, -31014313758340),(8, 2, -9016481315624),(7, 3, -3506077848069),(6, 1, -1364528658105),(5, 3, -16273769978351),(4, 1, -6403786654019),(3, 2, -14035608448071),(2, 1, -6913532164734),(1, 1, -7445493437219),(0, 1, -7260367089447)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[]⟩]
def batchB001 : List Choice := [⟨2,66,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,43,[19,20,30,37]⟩,⟨7,24,[1,2,12,18]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,15,[]⟩,⟨19,6,[]⟩]
def batchB011 : List Choice := [⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R00540

namespace NOTTKernel.R00540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00540

namespace NOTTKernel.R00540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00540

namespace NOTTKernel.R00540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00540

namespace NOTTKernel.R00540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00540

namespace NOTTKernel.R00540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00540

namespace NOTTKernel.R00540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00540

namespace NOTTKernel.R00540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00540

namespace NOTTKernel.R00540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB011))
end NOTTKernel.R00540

namespace NOTTKernel.R00540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00540
