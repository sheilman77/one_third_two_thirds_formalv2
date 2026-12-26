import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,191],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051486120387,[],[[50000000000000000,7,6,7],[2045858505896000000000,5,7,8],[2954141494104000000,27,9418],[57206800430000000,1,0],[57206800430000000,1,1],[57206800430000000,1,2],[57206800430000000,1,3],[57206800430000000,1,4],[57206800430000000,1,5],[57206800430000000,1,6],[57206800430000000,1,7],[57206800430000000,1,8]]⟩
def wire : List Int := (([9,6,-26483806327185,24,0,0,0,3005627614491,-17724848964624,0,1,1,0,2999906934448,-17724848964624,1,0,5720680043,2,1,1,2999906934448,0,1,0,5720680043,3,2,1,2994186254405,0,2,2,11441360086,1,11441360086,5,2,1,2994186254405,-17724848964624,1,1,11441360086,7,3,1,2988465574362] ++ [0,2,5,17162040129,3,17162040129,9,2,1,2994186254405,-17724848964624,1,1,11441360086,11,3,1,2988465574362,0,2,9,17162040129,3,17162040129,13,3,1,2988465574362,-17724848964624,2,9,17162040129,5,17162040129,15,4,1,2982744894319,0,3,13,22882720172,11,22882720172,7,22882720172,23,4]) ++ ([1,2982744894319,0,1,7,22882720172,31,5,1,6265632720172,0,2,23,-16414439129265,15,-16414439129265,39,4,1,2982744894319,0,1,7,22882720172,47,5,1,2977024214276,0,2,39,28603400215,15,28603400215,55,5,1,2977024214276,0,2,39,28603400215,23,28603400215,63,6,1,6259912040129] ++ ([0,3,55,-19697326955118,47,-19697326955118,31,34324080258,95,6,1,17162040129,0,1,31,37490824080258,127,7,1,11441360086,0,2,95,40044760301,63,43739294760301,159,6,1,7168195028337,0,1,31,-5415373848990,191,7,1,7162474348294,0,2,159,40044760301,63,-6317936157155,223,7,1,919724348294] ++ [0,2,159,43739294760301,95,-6317936157155,255,8,1,914003668251,0,3,223,45765440344,191,49987765440344,127,-7220498465320,447,8,1,6248470680043,0,1,191,7312029346008,511,9,1,0,0,2,447,56236236120387,255,8226033014259])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511],24,511,-26483806327185,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3005627614491,-17724848964624,22179171060663,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] [⟨1,2999906934448,-17724848964624,22173450380620,[(0, 5720680043)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2999906934448,0,22173450380620,[(0, 5720680043)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,2994186254405,0,22162009020534,[(2, 11441360086),(1, 11441360086)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2994186254405,-17724848964624,22162009020534,[(1, 11441360086)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2988465574362,0,22144846980405,[(5, 17162040129),(3, 17162040129)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2994186254405,-17724848964624,22162009020534,[(1, 11441360086)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2988465574362,0,22144846980405,[(9, 17162040129),(3, 17162040129)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2988465574362,-17724848964624,22144846980405,[(9, 17162040129),(5, 17162040129)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2982744894319,0,22121964260233,[(13, 22882720172),(11, 22882720172),(7, 22882720172)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2982744894319,0,22121964260233,[(7, 22882720172)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,6265632720172,0,38536403389498,[(23, -16414439129265),(15, -16414439129265)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2982744894319,0,25076105754337,[(7, 22882720172)],[39,47,55,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2977024214276,0,25047502354122,[(39, 28603400215),(15, 28603400215)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2977024214276,0,25047502354122,[(39, 28603400215),(23, 28603400215)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6259912040129,0,44744829309240,[(55, -19697326955118),(47, -19697326955118),(31, 34324080258)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,17162040129,0,1045579309240,[(31, 37490824080258)],[95,127,223,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,11441360086,0,1005534548939,[(95, 40044760301),(63, 43739294760301)],[127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,7168195028337,0,52011093214904,[(31, -5415373848990)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,7162474348294,0,58213798454603,[(159, 40044760301),(63, -6317936157155)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,919724348294,0,8271798454603,[(159, 43739294760301),(95, -6317936157155)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,914003668251,0,8226033014259,[(223, 45765440344),(191, 49987765440344),(127, -7220498465320)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨22,6248470680043,0,56236236120387,[(191, 7312029346008)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 56236236120387),(255, 8226033014259)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(23, 139, 780118765044298),(22, 39, -1676607465819395),(21, 100, -559090279257300),(20, 22, -178037953253886),(19, 39, -1961776610313707),(18, 11, -530820537555110),(17, 39, -88205967403211),(16, 11, -58852360333382),(15, 28, -1254494352721568),(14, 6, -158387976759240),(13, 11, -290377957391940),(12, 3, -79279798580265),(11, 11, -471251425216220),(10, 3, -79279798580265),(9, 8, -211412796214040),(8, 2, -88348662423102),(7, 3, -79348446740781),(6, 1, -44191493251680),(5, 3, -79348446740781),(4, 1, -44191493251680),(3, 2, -52933288574112),(2, 1, -26478085647142),(1, 1, -44202934611766),(0, 1, -44208655291809)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,24,[]⟩,⟨7,7,[]⟩,⟨9,19,[]⟩,⟨11,6,[]⟩,⟨13,9,[]⟩]
def batchB007 : List Choice := [⟨15,5,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,6,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R06239

namespace NOTTKernel.R06239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06239

namespace NOTTKernel.R06239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06239

namespace NOTTKernel.R06239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06239

namespace NOTTKernel.R06239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06239

namespace NOTTKernel.R06239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06239

namespace NOTTKernel.R06239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R06239

namespace NOTTKernel.R06239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,191],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06239
