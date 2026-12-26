import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,2,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027568427034,[],[[191465662659700000,0,4,5],[85337697967200000,4,1,2],[114760069177600000,4,3,4],[315824848271800000,4,4,5],[22460866417590000000,1,6],[683968924198000000000,5,5,6],[39383467190000000,1,0],[39383467190000000,1,1],[39383467190000000,1,2],[39383467190000000,1,3],[39383467190000000,1,4],[39383467190000000,1,5]]⟩
def wire : List Int := (([7,2,-17524624390400,27,0,0,0,2331842566189,0,0,1,1,0,2473575393953,0,1,0,-141732827764,2,1,1,2326290809418,0,1,0,5551756771,3,2,1,2468023637182,0,2,2,-283465655528,1,11103513542,5,2,1,3574354002690,0,1,1,-2201557217474,7,3,1,3568802245919] ++ ([0,2,5,16655270313,3,-3302335826211,9,2,1,1238491025097,0,1,1,2470168737712,11,3,1,1232939268326,0,2,9,16655270313,3,3705253106568,13,3,1,2339269633834,0,2,9,-3302335826211,5,3705253106568,15,4,1,2333717877063,0,3,13,22207027084,11,-4403114434948,7,4940337475424,21,3] ++ [1,1246302045126,0,1,5,6984155872692,23,4,1,1240750288355,0,2,21,22207027084,7,9312207830256,29,4,1,11217676270,0,2,21,4940337475424,13,9312207830256,31,5,1,5665919499,0,3,29,27758783855,23,6175421844280,15,11640259787820,34,2,1,3882742607480,0,1,2,-1198246969527,35,3])) ++ ([1,4024475435244,0,2,34,-425198483292,3,-2754698767589,39,4,1,5125254043981,0,2,35,-4403114434948,7,-4311150565651,43,4,1,2789391066388,0,2,35,4940337475424,11,-4311150565651,47,5,1,3890169675125,0,3,43,-5503893043685,39,6175421844280,15,-5867602363713,55,5,1,2797202086417,0,2,39,11640259787820] ++ ([23,-7782258990310,63,6,1,1562117717561,0,3,55,7410506213136,47,13968311745384,31,-9338710788372,99,4,1,2462357717683,0,1,35,6248470870244,103,5,1,3563136326420,0,2,99,-5503893043685,39,7810588587805,107,5,1,1227273348827,0,2,99,6175421844280,43,7810588587805,111,6,1,2328051957564,0,3] ++ [107,-6604671652422,103,7410506213136,47,9372706305366,119,6,1,1235084368856,0,2,103,13968311745384,55,9372706305366,127,7,1,0,0,3,119,8645590581992,111,16296363702948,63,10934824022927])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,99,103,107,111,119,127],27,127,-17524624390400,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2331842566189,0,9962179932403,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨1,2473575393953,0,10103912760167,[(0, -141732827764)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] [⟨2,2326290809418,0,12255046038467,[(0, 5551756771)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,99,103,107,111,119,127]⟩])) (HAppend.hAppend [⟨3,2468023637182,0,12538511693995,[(2, -283465655528),(1, 11103513542)],[3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3574354002690,0,13548365366526,[(1, -2201557217474)],[5,7,13,15,21,23,29,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3568802245919,0,17083742909091,[(5, 16655270313),(3, -3302335826211)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1238491025097,0,7633744022455,[(1, 2470168737712)],[9,11,13,15,29,31,43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1232939268326,0,8833258587427,[(9, 16655270313),(3, 3705253106568)],[11,15,31,43,47,63,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2339269633834,0,10936079848666,[(9, -3302335826211),(5, 3705253106568)],[13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2333717877063,0,13236373022375,[(13, 22207027084),(11, -4403114434948),(7, 4940337475424)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1246302045126,0,6564209493834,[(5, 6984155872692)],[21,23,29,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1240750288355,0,7771535078835,[(21, 22207027084),(7, 9312207830256)],[23,31,55,63,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,11217676270,0,1623872018410,[(21, 4940337475424),(13, 9312207830256)],[29,31,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5665919499,0,1596113234555,[(29, 27758783855),(23, 6175421844280),(15, 11640259787820)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,3882742607480,0,21690386281758,[(2, -1198246969527)],[34,35,39,43,47,55,63,99,103,107,111,119,127]⟩] [⟨15,4024475435244,0,22115584765050,[(34, -425198483292),(3, -2754698767589)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5125254043981,0,29658556675178,[(35, -4403114434948),(7, -4311150565651)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2789391066388,0,17502280638331,[(35, 4940337475424),(11, -4311150565651)],[43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,3890169675125,0,24903135768311,[(43, -5503893043685),(39, 6175421844280),(15, -5867602363713)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,2797202086417,0,18018296887358,[(39, 11640259787820),(23, -7782258990310)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1562117717561,0,10934824022927,[(55, 7410506213136),(47, 13968311745384),(31, -9338710788372)],[63,127]⟩] (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨21,2462357717683,0,15867113894806,[(35, 6248470870244)],[99,103,107,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,3563136326420,0,22613902327376,[(99, -5503893043685),(39, 7810588587805)],[103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1227273348827,0,9691692050526,[(99, 6175421844280),(43, 7810588587805)],[107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,2328051957564,0,16296363702948,[(107, -6604671652422),(103, 7410506213136),(47, 9372706305366)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1235084368856,0,8645590581992,[(103, 13968311745384),(55, 9372706305366)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 8645590581992),(111, 16296363702948),(63, 10934824022927)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,99,103,107,111,119]⟩
def initial : Sparse.Cells := [(26, 102, 242366349495537),(25, 19, -96029152795178),(24, 38, -472567976379926),(23, 9, -77423463821871),(22, 9, -159178668037626),(21, 3, -41364295004673),(20, 45, -464631644130946),(19, 10, -156292353519668),(18, 20, -430672481674175),(17, 6, -101448965876868),(16, 6, -148166225428728),(15, 3, -60109707615405),(14, 1, -18717319603156),(13, 15, -91057444150563),(12, 3, -23980191062743),(11, 4, -46838650856620),(10, 1, -12883758562946),(9, 8, -138145644262445),(8, 2, -34661185635733),(7, 3, -43226818990782),(6, 1, -15196188480452),(5, 3, -61913722811526),(4, 1, -19867914435638),(3, 2, -35457791993779),(2, 1, -17519072633629),(1, 1, -17666357218164),(0, 1, -17524624390400)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,8,[]⟩,⟨5,30,[]⟩,⟨7,6,[]⟩,⟨9,27,[]⟩]
def batchB005 : List Choice := [⟨11,8,[]⟩,⟨13,12,[]⟩,⟨15,2,[]⟩,⟨21,14,[]⟩,⟨23,4,[]⟩,⟨29,5,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R03154

namespace NOTTKernel.R03154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03154

namespace NOTTKernel.R03154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03154

namespace NOTTKernel.R03154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03154

namespace NOTTKernel.R03154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03154

namespace NOTTKernel.R03154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03154

namespace NOTTKernel.R03154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R03154

namespace NOTTKernel.R03154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,2,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03154
