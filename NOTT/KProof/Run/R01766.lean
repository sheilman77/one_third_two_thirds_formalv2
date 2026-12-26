import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,95],5)
def packet : Insertion.Rows.Replay.Packet := ⟨6126120000000000,61265778219837271080,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,14,9,51,14,65],[[533506519128478896000000,0,3,4],[960615584044356240000000,0,4,5],[1852686270064525896000000,0,5,6],[19203251177035926000000000,1,7],[2587336342740781632000000,23],[5722774788931200000000,1,0],[5722774788931200000000,1,1],[5722774788931200000000,1,2],[5722774788931200000000,1,3],[5722774788931200000000,1,4],[5722774788931200000000,1,5],[5722774788931200000000,1,6],[1,33,11,0,77620090282223448960000000000],[1,34,11,1,25873363427407816320000000000],[1,33,13,1,103493453709631265280000000000],[1,34,13,0,51746726854815632640000000000],[1,33,15,1,25873363427407816320000000000],[1,34,15,0,3234170428425977040000000000],[1,33,31,1,25873363427407816320000000000],[1,34,31,0,2352123947946165120000000000],[1,33,47,1,25873363427407816320000000000],[1,34,47,0,2352123947946165120000000000],[1,33,63,1,51746726854815632640000000000],[1,34,63,0,1848097387671986880000000000],[1,33,95,1,25873363427407816320000000000],[1,34,95,0,1848097387671986880000000000],[1,33,127,1,77620090282223448960000000000],[1,34,127,0,1521962554553400960000000000],[1,33,223,1,25873363427407816320000000000],[1,34,223,0,1848097387671986880000000000],[1,33,255,1,103493453709631265280000000000],[1,34,255,0,1592206980148173312000000000]]⟩
def wire : List Int := (([8,5,-4765247049559,22,0,0,0,314119060687,0,0,1,1,0,314025644711,0,1,0,93415976,2,1,0,314025644711,0,1,0,93415976,3,2,0,313932228735,0,2,2,186831952,1,186831952,5,2,1,313932228735,0,1,1,186831952,7,3,1,313838812759] ++ [0,2,5,280247928,3,280247928,9,2,1,313932228735,0,1,1,186831952,11,3,1,313838812759,-4223450312336,2,9,280247928,3,280247928,13,3,1,313838812759,8446900624672,2,9,280247928,5,280247928,15,4,1,313745396783,527931289042,3,13,373663904,11,373663904,7,373663904,23,4]) ++ ([1,313745396783,0,1,7,871245470412,31,5,1,313651980807,383950028394,2,23,467079880,15,467079880,39,4,1,313745396783,0,1,7,1568438905924,47,5,1,313651980807,383950028394,2,39,467079880,15,1568532321900,55,5,1,313651980807,0,2,39,871338886388,23,467079880,63,6,1,313558564831] ++ ([301675022309,3,55,560495856,47,560495856,31,560495856,87,5,1,313651980807,0,1,23,3024707986138,95,6,1,313558564831,301675022309,2,87,560495856,31,3024801402114,119,6,1,313558564831,0,2,87,560495856,55,560495856,127,7,1,313465148855,248438253666,3,119,653911832,95,653911832,63,653911832] ++ [223,7,1,93415976,301675022309,1,95,2194256041985,255,8,1,0,259904634605,2,223,747327808,127,2507721190840])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223,255],22,255,-4765247049559,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,314119060687,0,2510336838168,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] [⟨1,314025644711,0,2510243422192,[(0, 93415976)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend [⟨2,314025644711,0,2510243422192,[(0, 93415976)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend [⟨3,313932228735,0,2510056590240,[(2, 186831952),(1, 186831952)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,313932228735,0,2510056590240,[(1, 186831952)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,313838812759,0,2509776342312,[(5, 280247928),(3, 280247928)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,313932228735,0,2510056590240,[(1, 186831952)],[9,11,13,15,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,313838812759,-4223450312336,2509776342312,[(9, 280247928),(3, 280247928)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,313838812759,8446900624672,2509776342312,[(9, 280247928),(5, 280247928)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,313745396783,527931289042,2509402678408,[(13, 373663904),(11, 373663904),(7, 373663904)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,313745396783,0,2509402678408,[(7, 871245470412)],[23,31,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,313651980807,383950028394,2508935598528,[(23, 467079880),(15, 467079880)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,313745396783,0,2509402678408,[(7, 1568438905924)],[39,47,55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,313651980807,383950028394,2508935598528,[(39, 467079880),(15, 1568532321900)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,313651980807,0,2508935598528,[(39, 871338886388),(23, 467079880)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,313558564831,301675022309,2508375102672,[(55, 560495856),(47, 560495856),(31, 560495856)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,313651980807,0,2195563865649,[(23, 3024707986138)],[87,95,119,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,313558564831,301675022309,2195003369793,[(87, 560495856),(31, 3024801402114)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,313558564831,0,2508375102672,[(87, 560495856),(55, 560495856)],[119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,313465148855,248438253666,2507721190840,[(119, 653911832),(95, 653911832),(63, 653911832)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,93415976,301675022309,747327808,[(95, 2194256041985)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,259904634605,0,[(223, 747327808),(127, 2507721190840)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223]⟩
def initial : Sparse.Cells := [(21, 65, 12472164652182),(20, 14, 15821644029894),(19, 51, -131253722699897),(18, 9, -21254803123161),(17, 14, -14897940557896),(16, 3, -2606199291459),(15, 28, -95134328522260),(14, 6, -18653648294406),(13, 11, -30930135934555),(12, 3, -9588742943337),(11, 11, -45566238177251),(10, 3, -11680323249873),(9, 8, -33891052806056),(8, 2, 7364428141938),(7, 3, -26964410598117),(6, 1, -4764966801631),(5, 3, -14294059661109),(4, 1, -4764966801631),(3, 2, -9529933603262),(2, 1, -4765153633583),(1, 1, -4765153633583),(0, 1, -4765247049559)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,18,[]⟩,⟨7,24,[]⟩,⟨9,32,[]⟩]
def batchB003 : List Choice := [⟨11,68,[1,2,26,30,43,47,60,64]⟩,⟨13,5,[]⟩,⟨15,6,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩]
def batchB008 : List Choice := [⟨39,6,[]⟩,⟨47,3,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R01766

namespace NOTTKernel.R01766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01766

namespace NOTTKernel.R01766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01766

namespace NOTTKernel.R01766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01766

namespace NOTTKernel.R01766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01766

namespace NOTTKernel.R01766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01766

namespace NOTTKernel.R01766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01766

namespace NOTTKernel.R01766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R01766

namespace NOTTKernel.R01766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,95],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01766
