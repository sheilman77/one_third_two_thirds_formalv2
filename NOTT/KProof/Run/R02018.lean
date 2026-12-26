import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,7,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015488664696,[],[[151280199351200000,4,3,4],[233485830270700000,4,4,5],[30761698518910000,7,5,6],[23367943857940000000,1,7],[741311549183000000000,5,6,7],[19360830870000000,1,0],[19360830870000000,1,1],[19360830870000000,1,2],[19360830870000000,1,3],[19360830870000000,1,4],[19360830870000000,1,5],[19360830870000000,1,6]]⟩
def wire : List Int := (([8,2,-19423856223115,31,0,0,0,2350346967399,0,0,1,1,0,2458542869440,0,1,0,-108195902041,2,1,1,2628520553877,0,1,0,-278173586478,3,2,1,2736716455918,0,2,2,-216391804082,1,-556347172956,5,2,1,2456606786353,0,1,1,3872166174,7,3,1,4410651623140] ++ ([0,2,5,-5862134510361,3,-5021805501666,9,2,1,833672807714,0,1,1,3249740123452,11,3,1,1111846394192,0,2,9,-834520759434,3,4874610185178,13,3,1,831736724627,0,2,9,5808249261,5,4874610185178,15,4,1,2785781561414,0,3,13,-7816179347148,11,-6695740668888,7,6499480246904,18,2] ++ [1,1524418492031,0,1,2,2208204123692,19,3,1,1632614394072,0,2,18,-324587706123,3,3312306185538,23,4,1,3306549561294,0,2,19,-6695740668888,7,4416408247384,27,4,1,7744332346,0,2,19,6499480246904,11,4416408247384,31,5,1,1681679499568,0,3,27,-8369675836110,23,8124350308630,15,5520510309230])) ++ (([39,4,1,2732844289745,0,1,7,6711229333580,47,5,1,1107974228019,0,2,39,8124350308630,15,8389036666975,55,5,1,1628742227899,0,2,39,5520510309230,23,8389036666975,63,6,1,3872166173,0,3,55,9749220370356,47,6624612371076,31,10066844000370,71,4,1,6002262293578,0,1,7,-6366442681752] ++ [79,5,1,4377392231852,0,2,71,8124350308630,15,-7958053352190,87,5,1,4898160231732,0,2,71,5520510309230,23,-7958053352190,95,6,1,3273290170006,0,3,87,9749220370356,79,6624612371076,31,-9549664022628,103,5,1,4324454960183,0,2,71,8389036666975,39,-7958053352190,111,6,1,2699584898457,0,3]) ++ ([103,9749220370356,79,10066844000370,47,-9549664022628,119,6,1,3220352898337,0,3,103,6624612371076,87,10066844000370,55,-9549664022628,127,7,1,1595482836611,0,4,119,11374090432082,111,7728714432922,95,11744651333765,63,-11141274693066,215,6,1,3302677395121,0,1,87,9572897019666,223,7,1,1677807333395,0,2,215,11374090432082] ++ [95,11168379856277,247,7,1,1624870061726,0,2,215,11744651333765,119,11168379856277,255,8,1,0,0,3,247,12998960493808,223,13422458667160,127,12763862692888])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255],31,255,-19423856223115,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2350346967399,0,10043187873443,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,2458542869440,0,10151383775484,[(0, -108195902041)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,2628520553877,0,11702852828555,[(0, -278173586478)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2736716455918,0,12610774596644,[(2, -216391804082),(1, -556347172956)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2456606786353,0,13694667875903,[(1, 3872166174)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4410651623140,0,23082780013108,[(5, -5862134510361),(3, -5021805501666)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,833672807714,0,6901643652032,[(1, 3249740123452)],[9,11,13,15,27,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1111846394192,0,7736164411466,[(9, -834520759434),(3, 4874610185178)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,831736724627,0,8820057690725,[(9, 5808249261),(5, 4874610185178)],[13,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2785781561414,0,16636237037873,[(13, -7816179347148),(11, -6695740668888),(7, 6499480246904)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1524418492031,0,9494648704863,[(2, 2208204123692)],[18,19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩] [⟨11,1632614394072,0,9819236410986,[(18, -324587706123),(3, 3312306185538)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3306549561294,0,19760845037153,[(19, -6695740668888),(7, 4416408247384)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,7744332346,0,3319756164082,[(19, 6499480246904),(11, 4416408247384)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,1681679499568,0,11689432000192,[(27, -8369675836110),(23, 8124350308630),(15, 5520510309230)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2732844289745,0,16371550679528,[(7, 6711229333580)],[39,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1107974228019,0,8247200370898,[(39, 8124350308630),(15, 8389036666975)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1628742227899,0,11371808370178,[(39, 5520510309230),(23, 8389036666975)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3872166173,0,1622587999822,[(55, 9749220370356),(47, 6624612371076),(31, 10066844000370)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6002262293578,0,38630834163141,[(7, -6366442681752)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4377392231852,0,30559421126180,[(71, 8124350308630),(15, -7958053352190)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4898160231732,0,34204797125340,[(71, 5520510309230),(23, -7958053352190)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,3273290170006,0,24508514026653,[(87, 9749220370356),(79, 6624612371076),(31, -9549664022628)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4324454960183,0,30241797496166,[(71, 8389036666975),(39, -7958053352190)],[103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2699584898457,0,20492577125810,[(103, 9749220370356),(79, 10066844000370),(47, -9549664022628)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3220352898337,0,24137953124970,[(103, 6624612371076),(87, 10066844000370),(55, -9549664022628)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1595482836611,0,12763862692888,[(119, 11374090432082),(111, 7728714432922),(95, 11744651333765),(63, -11141274693066)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨27,3302677395121,0,24743611827573,[(87, 9572897019666)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1677807333395,0,13422458667160,[(215, 11374090432082),(95, 11168379856277)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨29,1624870061726,0,12998960493808,[(215, 11744651333765),(119, 11168379856277)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 12998960493808),(223, 13422458667160),(127, 12763862692888)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(30, 214, 309066041424696),(29, 33, -284555968541069),(28, 49, -543912800808051),(27, 9, -173050156019883),(26, 132, -1633961235673904),(25, 24, -485248791075719),(24, 28, -521955831682219),(23, 6, -148554182869085),(22, 40, -919964652927986),(21, 9, -259206229196877),(20, 11, -303797843494874),(19, 3, -94540074429718),(18, 40, -220309200107724),(17, 9, -121890673035891),(16, 11, -133788107295558),(15, 3, -55307058383722),(14, 20, -326581019198715),(13, 6, -65827389752440),(12, 6, -133479365581709),(11, 3, -51200621932735),(10, 1, -17493825685901),(9, 8, -169966393173526),(8, 2, -30930073526247),(7, 3, -47374433302569),(6, 1, -16282312001704),(5, 3, -75440746384462),(4, 1, -19528179958982),(3, 2, -40006820911787),(2, 1, -19702029809593),(1, 1, -19532052125156),(0, 1, -19423856223115)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,42,[]⟩,⟨3,31,[]⟩,⟨5,12,[]⟩]
def batchB003 : List Choice := [⟨7,8,[]⟩,⟨9,51,[]⟩,⟨11,23,[]⟩]
def batchB006 : List Choice := [⟨13,18,[]⟩,⟨15,12,[]⟩,⟨18,25,[]⟩,⟨19,17,[]⟩,⟨23,6,[]⟩,⟨27,8,[]⟩]
def batchB012 : List Choice := [⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB006 batchB012))⟩
end NOTTKernel.R02018

namespace NOTTKernel.R02018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02018

namespace NOTTKernel.R02018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02018

namespace NOTTKernel.R02018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02018

namespace NOTTKernel.R02018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02018

namespace NOTTKernel.R02018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02018

namespace NOTTKernel.R02018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02018

namespace NOTTKernel.R02018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02018

namespace NOTTKernel.R02018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB006 passB012))
end NOTTKernel.R02018

namespace NOTTKernel.R02018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,7,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02018
