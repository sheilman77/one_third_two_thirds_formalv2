import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004855863545,[],[[98099663251000000,0,1,2],[472404291271500000,0,2,3],[215129923671400000,0,3,4],[176450321077500000,0,4,5],[3799673178760000000,1,5],[8093105910000000,1,0],[8093105910000000,1,1],[8093105910000000,1,2],[8093105910000000,1,3],[8093105910000000,1,4]]⟩
def wire : List Int := (([6,3,-6024677413425,28,0,0,0,384013870831,0,0,1,1,1,383204560240,0,1,0,809310591,2,1,1,383204560240,0,1,0,809310591,3,2,1,382395249649,0,2,2,1618621182,1,1618621182,5,2,1,382395249649,0,1,1,982615253692,7,3,1,381585939058] ++ ([0,2,5,2427931773,3,2427931773,9,2,1,382395249649,0,1,1,4725661533897,11,3,1,381585939058,0,2,9,2427931773,3,4726470844488,13,3,1,381585939058,0,2,9,983424564283,5,2427931773,15,4,1,380776628467,0,3,13,3237242364,11,3237242364,7,3237242364,16,1] ++ [1,383204560240,0,1,0,2152108547305,17,2,1,382395249649,0,2,16,1618621182,1,2152917857896,18,2,1,382395249649,0,2,16,1618621182,2,2152917857896,19,3,1,381585939058,0,3,18,2427931773,17,2427931773,3,2153727168487,21,3,1,381585939058,0,2,17,983424564283,5,2153727168487])) ++ (([23,4,1,380776628467,0,3,21,3237242364,19,3237242364,7,2154536479078,25,3,1,381585939058,0,2,17,4726470844488,9,2427931773,27,4,1,380776628467,0,3,25,3237242364,19,4727280155079,11,3237242364,29,4,1,380776628467,0,3,25,984233874874,21,3237242364,13,3237242364,31,5] ++ [1,379967317876,0,4,29,4046552955,27,4046552955,23,4046552955,15,4046552955,41,3,1,2427931773,0,1,9,2904405164403,43,4,1,1618621182,0,2,41,3237242364,11,3284372482279,45,4,1,1618621182,0,2,41,984233874874,13,3284372482279,47,5,1,809310591,0,3,45,4046552955]) ++ ([43,4046552955,15,3664339800155,57,4,1,1618621182,0,2,41,3237242364,25,1519869271504,59,5,1,809310591,0,3,57,4046552955,43,4046552955,27,1899836589380,61,5,1,809310591,0,3,57,985043185465,45,4046552955,29,1899836589380,63,6,1,0,0,4,61,4855863546,59,4855863546] ++ [47,4855863546,31,2279803907256])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,41,43,45,47,57,59,61,63],28,63,-6024677413425,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,384013870831,0,2291943566121,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,41,43,45,47,57,59,61,63]⟩] (HAppend.hAppend [⟨1,383204560240,0,2291134255530,[(0, 809310591)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,41,43,45,47,57,59,61,63]⟩] [⟨2,383204560240,0,2291134255530,[(0, 809310591)],[2,3,7,11,15,18,19,23,27,31,43,47,59,63]⟩])) (HAppend.hAppend [⟨3,382395249649,0,2289515634348,[(2, 1618621182),(1, 1618621182)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,382395249649,0,1910357627063,[(1, 982615253692)],[5,7,13,15,21,23,29,31,45,47,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,381585939058,0,2287087702575,[(5, 2427931773),(3, 2427931773)],[7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,382395249649,0,1531199619778,[(1, 4725661533897)],[9,11,13,15,25,27,29,31,41,43,45,47,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,381585939058,0,1907929695290,[(9, 2427931773),(3, 4726470844488)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,381585939058,0,1907929695290,[(9, 983424564283),(5, 2427931773)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,380776628467,0,2283850460211,[(13, 3237242364),(11, 3237242364),(7, 3237242364)],[15,31,47,63]⟩] (HAppend.hAppend [⟨10,383204560240,0,2291134255530,[(0, 2152108547305)],[16,17,18,19,21,23,25,27,29,31,57,59,61,63]⟩] [⟨11,382395249649,0,2289515634348,[(16, 1618621182),(1, 2152917857896)],[17,19,21,23,25,27,29,31,57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨12,382395249649,0,2289515634348,[(16, 1618621182),(2, 2152917857896)],[18,19,23,27,31,59,63]⟩] (HAppend.hAppend [⟨13,381585939058,0,2287087702575,[(18, 2427931773),(17, 2427931773),(3, 2153727168487)],[19,23,27,31,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨14,381585939058,0,1907929695290,[(17, 983424564283),(5, 2153727168487)],[21,23,29,31,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,380776628467,0,2283850460211,[(21, 3237242364),(19, 3237242364),(7, 2154536479078)],[23,31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,381585939058,0,1528771688005,[(17, 4726470844488),(9, 2427931773)],[25,27,29,31,57,59,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,380776628467,0,1904692452926,[(25, 3237242364),(19, 4727280155079),(11, 3237242364)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,380776628467,0,1904692452926,[(25, 984233874874),(21, 3237242364),(13, 3237242364)],[29,31,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,379967317876,0,2279803907256,[(29, 4046552955),(27, 4046552955),(23, 4046552955),(15, 4046552955)],[31,63]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend [⟨20,2427931773,0,12139658865,[(9, 2904405164403)],[41,43,45,47,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,1618621182,0,8902416501,[(41, 3237242364),(11, 3284372482279)],[43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,1618621182,0,8902416501,[(41, 984233874874),(13, 3284372482279)],[45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨23,809310591,0,4855863546,[(45, 4046552955),(43, 4046552955),(15, 3664339800155)],[47,63]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨24,1618621182,0,8902416501,[(41, 3237242364),(25, 1519869271504)],[57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,809310591,0,4855863546,[(57, 4046552955),(43, 4046552955),(27, 1899836589380)],[59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨26,809310591,0,4855863546,[(57, 985043185465),(45, 4046552955),(29, 1899836589380)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,0,0,0,[(61, 4855863546),(59, 4855863546),(47, 4855863546),(31, 2279803907256)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,41,43,45,47,57,59,61]⟩
def initial : Sparse.Cells := [(27, 90, 85940727708258),(26, 15, 18908848277308),(25, 20, 38689832239765),(24, 4, 6584306214278),(23, 15, 14430319246245),(22, 3, 3805570512875),(21, 4, 7575217373175),(20, 1, 1606198595466),(19, 40, -77523221522600),(18, 8, -10632033565610),(17, 12, 1699897156112),(16, 3, 415262561936),(15, 12, -42459434319572),(14, 3, -8662577041965),(13, 6, -23211133878990),(12, 2, -7741900489876),(11, 2, -7741900489876),(10, 1, -3872568866120),(9, 8, -26293512911730),(8, 2, -5353606922023),(7, 3, -3887335911492),(6, 1, -1298206568937),(5, 3, -17078468017127),(4, 1, -5041252849142),(3, 2, -12044498963304),(2, 1, -6023868102834),(1, 1, -6023868102834),(0, 1, -6024677413425)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[]⟩,⟨2,31,[]⟩,⟨3,14,[]⟩,⟨5,14,[]⟩]
def batchB004 : List Choice := [⟨7,7,[]⟩,⟨9,0,[]⟩,⟨11,2,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨16,15,[]⟩,⟨17,4,[]⟩,⟨18,6,[]⟩,⟨19,2,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨57,0,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R00163

namespace NOTTKernel.R00163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00163

namespace NOTTKernel.R00163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00163

namespace NOTTKernel.R00163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00163

namespace NOTTKernel.R00163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00163

namespace NOTTKernel.R00163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00163

namespace NOTTKernel.R00163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R00163

namespace NOTTKernel.R00163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00163
