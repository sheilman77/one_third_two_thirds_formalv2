import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063899066413,[],[[28119085278550000,7,4,5],[1339231481111000000000,5,5,6],[2188091472145000,12,2,5],[183038425944450000000,25,6,20,157],[91284380590000000,1,0],[91284380590000000,1,1],[91284380590000000,1,2],[91284380590000000,1,3],[91284380590000000,1,4],[91284380590000000,1,5],[91284380590000000,1,6]]⟩
def wire : List Int := (([7,4,-23207941856133,26,0,0,0,3724667585301,0,0,1,1,1,3715539147242,0,1,0,9128438059,2,1,1,3715539147242,0,1,0,9128438059,3,2,1,5744542054893,0,2,2,-4058005815302,1,-4058005815302,5,2,1,1518319237038,0,1,1,4394439820408,7,3,1,3547322144689] ++ ([0,2,5,-6087008722953,3,6591659730612,9,2,1,3706410709183,0,1,1,18256876118,11,3,1,5735413616834,0,2,9,-6087008722953,3,27385314177,13,3,1,1509190798979,0,2,9,6591659730612,5,27385314177,15,4,1,3538193706630,0,3,13,-8116011630604,11,8788879640816,7,36513752236,19,3] ++ [1,2224605224381,0,1,3,10559810491536,23,4,1,27385314177,0,2,19,8788879640816,7,14079747322048,27,4,1,2215476786322,0,2,19,36513752236,11,14079747322048,31,5,1,18256876118,0,3,27,10986099551020,23,45642190295,15,17599684152560,35,3,1,8056950654612,0,1,3,-6937225799157,39,4])) ++ ([1,5859730744408,0,2,35,8788879640816,7,-9249634398876,43,4,1,8047822216553,0,2,35,36513752236,11,-9249634398876,47,5,1,5850602306349,0,3,43,10986099551020,39,45642190295,15,-11562042998595,51,4,1,4537013824100,0,2,35,14079747322048,19,-9249634398876,55,5,1,2339793913896,0,3,51,10986099551020] ++ ([39,17599684152560,23,-11562042998595,59,5,1,4527885386041,0,3,51,45642190295,43,17599684152560,27,-11562042998595,63,6,1,2330665475837,0,4,59,13183319461224,55,54770628354,47,21119620983072,31,-13874451598314,107,5,1,5717156740716,0,1,43,11653327379185,111,6,1,3519936830512,0,2,107,13183319461224,47,13983992855022] ++ [123,6,1,2197219910204,0,2,107,21119620983072,59,13983992855022,127,7,1,0,0,3,123,15380539371428,111,24639557813584,63,16314658330859])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127],26,127,-23207941856133,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3724667585301,0,14882155780402,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend [⟨1,3715539147242,0,14873027342343,[(0, 9128438059)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] [⟨2,3715539147242,0,17776533239890,[(0, 9128438059)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend [⟨3,5744542054893,0,21834539055192,[(2, -4058005815302),(1, -4058005815302)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1518319237038,0,10478587521935,[(1, 4394439820408)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3547322144689,0,16565596244888,[(5, -6087008722953),(3, 6591659730612)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3706410709183,0,18515538985113,[(1, 18256876118)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5735413616834,0,27506053605613,[(9, -6087008722953),(3, 27385314177)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1509190798979,0,11923879254501,[(9, 6591659730612),(5, 27385314177)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3538193706630,0,20039890885105,[(13, -8116011630604),(11, 8788879640816),(7, 36513752236)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,2224605224381,0,11274728563656,[(3, 10559810491536)],[19,23,27,31,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,27385314177,0,2485848922840,[(19, 8788879640816),(7, 14079747322048)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2215476786322,0,13426306283565,[(19, 36513752236),(11, 14079747322048)],[27,31,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,18256876118,0,2440206732545,[(27, 10986099551020),(23, 45642190295),(15, 17599684152560)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,8056950654612,0,41435275832281,[(3, -6937225799157)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,5859730744408,0,33969113111773,[(35, 8788879640816),(7, -9249634398876)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,8047822216553,0,46964216379010,[(35, 36513752236),(11, -9249634398876)],[43,47,59,63,107,111,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,5850602306349,0,37434279313931,[(43, 10986099551020),(39, 45642190295),(15, -11562042998595)],[47,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,4537013824100,0,27355528510233,[(35, 14079747322048),(19, -9249634398876)],[51,55,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,2339793913896,0,16369428959213,[(51, 10986099551020),(39, 17599684152560),(23, -11562042998595)],[55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,4527885386041,0,29364532226450,[(51, 45642190295),(43, 17599684152560),(27, -11562042998595)],[59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,2330665475837,0,16314658330859,[(59, 13183319461224),(55, 54770628354),(47, 21119620983072),(31, -13874451598314)],[63,127]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨22,5717156740716,0,36500160354500,[(43, 11653327379185)],[107,111,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,3519936830512,0,24639557813584,[(107, 13183319461224),(47, 13983992855022)],[111,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨24,2197219910204,0,15380539371428,[(107, 21119620983072),(59, 13983992855022)],[123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,0,0,0,[(123, 15380539371428),(111, 24639557813584),(63, 16314658330859)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123]⟩
def initial : Sparse.Cells := [(25, 106, 591832922415671),(24, 19, -136499444227233),(23, 23, -340874125323350),(22, 5, -121523761964604),(21, 64, -833871718978286),(20, 14, -316349687148297),(19, 14, -202568930596757),(18, 4, -92121881702402),(17, 18, -536978832055262),(16, 5, -179790398860529),(15, 5, -144780935306209),(14, 2, -68388090065066),(13, 18, -93720579357706),(12, 5, -74808181116371),(11, 5, -39798717562051),(10, 2, -33394017483680),(9, 8, -175069862606339),(8, 2, -35365885094833),(7, 3, -83726433103307),(6, 1, -23180556541956),(5, 3, -66221701326147),(4, 1, -18804373597666),(3, 2, -54513638466752),(2, 1, -23198813418074),(1, 1, -23198813418074),(0, 1, -23207941856133)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,13,[]⟩,⟨7,6,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,12,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]
def batchB020 : List Choice := [⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB020)⟩
end NOTTKernel.R00609

namespace NOTTKernel.R00609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00609

namespace NOTTKernel.R00609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00609

namespace NOTTKernel.R00609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00609

namespace NOTTKernel.R00609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00609

namespace NOTTKernel.R00609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00609

namespace NOTTKernel.R00609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB020)
end NOTTKernel.R00609

namespace NOTTKernel.R00609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00609
