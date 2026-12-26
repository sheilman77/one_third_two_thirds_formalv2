import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015999814180,[],[[34396056331430000,7,2,3],[63983414315800000,4,4,5],[1127940579088000000000,5,3,5],[23613882688320000,7,5,6],[121561568788950000000,25,6,20,157],[22856877400000000,1,0],[22856877400000000,1,1],[22856877400000000,1,2],[22856877400000000,1,3],[22856877400000000,1,4],[22856877400000000,1,5],[22856877400000000,1,6]]⟩
def wire : List Int := (([7,4,-16989492697169,26,0,0,0,2447231189956,0,0,1,1,1,4427800061422,0,1,0,-1980568871466,2,1,1,2444945502216,0,1,0,2285687740,3,2,1,5059017353523,0,2,2,-5228143702614,1,-1262434584202,5,2,1,130994760422,0,1,1,8593610602000,7,3,1,762212052523] ++ ([0,2,5,-1893651876303,3,12890415903000,9,2,1,5609238848649,0,1,1,-2362877574454,11,3,1,6240456140750,0,2,9,-1893651876303,3,-3544316361681,13,3,1,1312433547649,0,2,9,12890415903000,5,-3544316361681,15,4,1,1990230765372,0,3,13,-2711188870892,11,17000901501512,7,-4912074851396,19,3] ++ [1,4370317597004,0,1,3,2066099269557,23,4,1,73512296004,0,2,19,17187221204000,7,2754799026076,27,4,1,5551756384231,0,2,19,-4725755148908,11,2754799026076,31,5,1,1301531008853,0,3,27,21251126876890,23,-6140093564245,15,3443498782595,47,5,1,760828551206,0,1,15,6147011070830,63,6])) ++ ([1,72128794687,0,2,47,4132198539114,31,7376413284996,67,3,1,4986888558836,0,1,3,216386384061,71,4,1,690083257836,0,2,67,17187221204000,7,288515178748,75,4,1,6168327346063,0,2,67,-4725755148908,11,288515178748,79,5,1,1918101970685,0,3,75,21251126876890,71,-6140093564245,15,360643973435] ++ ([83,4,1,4298188802317,0,2,67,2754799026076,19,288515178748,87,5,1,1383501317,0,3,83,21484026505000,71,3443498782595,23,360643973435,91,5,1,5479627589544,0,3,83,-5907193936135,75,3443498782595,27,360643973435,95,6,1,1229402214166,0,4,91,25501352252268,87,-7368112277094,79,4132198539114,31,432772768122] ++ [111,6,1,688699756519,0,2,79,7376413284996,47,432772768122,127,7,1,0,0,3,111,4820898295633,95,8605815499162,63,504901562809])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127],26,127,-16989492697169,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2447231189956,0,9072536075810,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨1,4427800061422,0,11053104947276,[(0, -1980568871466)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] [⟨2,2444945502216,0,12015418421965,[(0, 2285687740)],[2,3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩])) (HAppend.hAppend [⟨3,5059017353523,0,17243562124579,[(2, -5228143702614),(1, -1262434584202)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,130994760422,0,2459494345276,[(1, 8593610602000)],[5,7,13,15,23,31,47,63,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,762212052523,0,4353146221579,[(5, -1893651876303),(3, 12890415903000)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5609238848649,0,20963338204861,[(1, -2362877574454)],[9,11,13,15,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6240456140750,0,27785012674265,[(9, -1893651876303),(3, -3544316361681)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1312433547649,0,8072922301861,[(9, 12890415903000),(5, -3544316361681)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1990230765372,0,10784111172753,[(13, -2711188870892),(11, 17000901501512),(7, -4912074851396)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,4370317597004,0,18785568399503,[(3, 2066099269557)],[19,23,27,31,63,83,87,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,73512296004,0,1598347195503,[(19, 17187221204000),(7, 2754799026076)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,5551756384231,0,29132441724695,[(19, -4725755148908),(11, 2754799026076)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1301531008853,0,7881314847805,[(27, 21251126876890),(23, -6140093564245),(15, 3443498782595)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,760828551206,0,4637100101923,[(15, 6147011070830)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,72128794687,0,504901562809,[(47, 4132198539114),(31, 7376413284996)],[63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,4986888558836,0,21868423208663,[(3, 216386384061)],[67,71,75,79,83,87,91,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,690083257836,0,4681202004663,[(67, 17187221204000),(7, 288515178748)],[71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,6168327346063,0,33448438457519,[(67, -4725755148908),(11, 288515178748)],[75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,1918101970685,0,12197311580629,[(75, 21251126876890),(71, -6140093564245),(15, 360643973435)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,4298188802317,0,22721729727068,[(67, 2754799026076),(19, 288515178748)],[83,87,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,1383501317,0,1237703222068,[(83, 21484026505000),(71, 3443498782595),(23, 360643973435)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5479627589544,0,34107167751430,[(83, -5907193936135),(75, 3443498782595),(27, 360643973435)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,1229402214166,0,8605815499162,[(91, 25501352252268),(87, -7368112277094),(79, 4132198539114),(31, 432772768122)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,688699756519,0,4820898295633,[(79, 7376413284996),(47, 432772768122)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 4820898295633),(95, 8605815499162),(63, 504901562809)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(25, 116, 293463698999278),(24, 26, -81661039066633),(23, 64, -308912010400484),(22, 14, -314482097596218),(21, 14, -29613405008414),(20, 4, -74244094012876),(19, 18, -173855372038884),(18, 5, -123364109465964),(17, 5, -35712204054332),(16, 2, -42015074096758),(15, 26, -5206239799465),(14, 8, -44043288302653),(13, 18, -126995978939652),(12, 5, -112265832152988),(11, 5, -24613926741356),(10, 2, -38315648325766),(9, 8, -93219376869293),(8, 2, -22363290568405),(7, 3, -72763070607634),(6, 1, -21332939143089),(5, 3, -28937117901818),(4, 1, -10376450966635),(3, 2, -42447846864880),(2, 1, -16987207009429),(1, 1, -18970061568635),(0, 1, -16989492697169)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,38,[]⟩,⟨2,13,[]⟩,⟨3,12,[]⟩]
def batchB003 : List Choice := [⟨5,78,[1,46,47,73]⟩]
def batchB004 : List Choice := [⟨7,22,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,4,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00712

namespace NOTTKernel.R00712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00712

namespace NOTTKernel.R00712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00712

namespace NOTTKernel.R00712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00712

namespace NOTTKernel.R00712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00712

namespace NOTTKernel.R00712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00712

namespace NOTTKernel.R00712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00712

namespace NOTTKernel.R00712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R00712

namespace NOTTKernel.R00712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00712
