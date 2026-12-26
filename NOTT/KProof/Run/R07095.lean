import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,69],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[181880363994300000,3,1,2,1],[25619034130730000,7,5,6],[2045299090014000000000,5,6,7],[1528694766956000,12,4,6],[102264954500700000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-14535098450269,29,0,0,0,2314447828527,0,0,1,1,1,2301947828527,0,1,0,12500000000,2,1,1,313995450070,0,1,0,2000452378457,3,2,1,301495450070,0,2,2,25000000000,1,4000904756914,5,2,1,6790311651804,0,1,1,-8976727646554,7,3,1,4789859273347] ++ ([0,2,5,6001357135371,3,-13465091469831,11,3,1,288995450070,0,1,3,37500000000,15,4,1,4777359273347,0,2,11,-17953455293108,7,50000000000,21,3,1,5249116884848,0,1,5,4623584300868,23,4,1,3248664506391,0,2,21,8001809513828,7,6164779067824,31,5,1,3236164506391,0,2] ++ [23,62500000000,15,7705973834780,47,5,1,1566194766955,0,1,15,16055822531960,63,6,1,24999999999,0,2,47,9247168601736,31,19266987038352,69,3,1,6777811651805,0,1,5,37499999997,71,4,1,4777359273348,0,2,69,8001809513828,7,49999999996,79,5,1,4764859273348,0,2,71,62500000000])) ++ ([15,62499999995,85,4,1,5236616884849,0,2,69,6164779067824,21,49999999996,87,5,1,3236164506392,0,3,85,10002261892285,71,7705973834780,23,62499999995,95,6,1,3223664506392,0,3,87,75000000000,79,9247168601736,31,74999999994,111,6,1,1553694766956,0,2,79,19266987038352,47,74999999994,127,7] ++ ([1,12500000000,0,3,111,10788363368692,95,22478151544744,63,87499999993,197,4,1,6765311651805,0,1,69,50000000000,199,5,1,4764859273348,0,2,197,10002261892285,71,62500000000,207,6,1,4752359273348,0,2,199,75000000000,79,75000000000,213,5,1,5224116884849,0,2,197,7705973834780,85,62500000000] ++ [215,6,1,3223664506392,0,3,213,12002714270742,199,9247168601736,87,75000000000,223,7,1,3211164506392,0,3,215,87500000000,207,10788363368692,95,87500000000,239,7,1,1541194766956,0,2,207,22478151544744,111,87500000000,255,8,1,0,0,3,239,12329558135648,223,25689316051136,127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255],29,255,-14535098450269,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2314447828527,0,9599988219038,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2301947828527,0,11575440597495,[(0, 12500000000)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] [⟨2,313995450070,0,7599535840581,[(0, 2000452378457)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend [⟨3,301495450070,0,7574535840581,[(2, 25000000000),(1, 4000904756914)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6790311651804,0,31541848269060,[(1, -8976727646554)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4789859273347,0,25540491133689,[(5, 6001357135371),(3, -13465091469831)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,288995450070,0,7537035840581,[(3, 37500000000)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4777359273347,0,25490491133689,[(11, -17953455293108),(7, 50000000000)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5249116884848,0,27518796552173,[(5, 4623584300868)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3248664506391,0,19516987038345,[(21, 8001809513828),(7, 6164779067824)],[23,31,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3236164506391,0,19454487038345,[(23, 62500000000),(15, 7705973834780)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1566194766955,0,9434668601729,[(15, 16055822531960)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,24999999999,0,187499999993,[(47, 9247168601736),(31, 19266987038352)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6777811651805,0,38219659920872,[(5, 37499999997)],[69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,4777359273348,0,30217850407044,[(69, 8001809513828),(7, 49999999996)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4764859273348,0,30155350407044,[(71, 62500000000),(15, 62499999995)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,5236616884849,0,32655413437029,[(69, 6164779067824),(21, 49999999996)],[85,87,95,127,213,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3236164506392,0,22653151544744,[(85, 10002261892285),(71, 7705973834780),(23, 62499999995)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3223664506392,0,22578151544744,[(87, 75000000000),(79, 9247168601736),(31, 74999999994)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1553694766956,0,10888363368692,[(79, 19266987038352),(47, 74999999994)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,12500000000,0,100000000000,[(111, 10788363368692),(95, 22478151544744),(63, 87499999993)],[127,255]⟩]) (HAppend.hAppend (List.replicate 69 (default : Site)) [⟨21,6765311651805,0,44884971572677,[(69, 50000000000)],[197,199,207,213,215,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,4764859273348,0,34882709680392,[(197, 10002261892285),(71, 62500000000)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4752359273348,0,34807709680392,[(199, 75000000000),(79, 75000000000)],[207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨24,5224116884849,0,37779530321878,[(197, 7705973834780),(85, 62500000000)],[213,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3223664506392,0,25776816051136,[(213, 12002714270742),(199, 9247168601736),(87, 75000000000)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,3211164506392,0,25689316051136,[(215, 87500000000),(207, 10788363368692),(95, 87500000000)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1541194766956,0,12329558135648,[(207, 22478151544744),(111, 87500000000)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 12329558135648),(223, 25689316051136),(127, 100000000000)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239]⟩
def initial : Sparse.Cells := [(28, 144, 1414300622788371),(27, 28, -67835197374102),(26, 60, -739103585110203),(25, 18, -192291692415451),(24, 3, -51703641087007),(23, 14, -303258822720812),(22, 5, -95929072453832),(21, 1, -23411826096826),(20, 56, 329052814406372),(19, 14, -80495496279706),(18, 28, -398615157135628),(17, 10, -127652964695518),(16, 2, -36122788824961),(15, 9, -208379750266980),(14, 4, -82769508249291),(13, 1, -23461826096826),(12, 14, 26513137407284),(11, 5, -45893629357864),(10, 9, -147231959588700),(9, 4, -59839086744936),(8, 1, -18875741795955),(7, 5, -126172742017664),(6, 2, -22956339765167),(5, 3, -67459491666281),(4, 1, -23499326096823),(3, 2, -23031339765167),(2, 1, -12534646071812),(1, 1, -14522598450269),(0, 1, -14535098450269)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,13,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨197,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07095

namespace NOTTKernel.R07095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07095

namespace NOTTKernel.R07095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07095

namespace NOTTKernel.R07095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07095

namespace NOTTKernel.R07095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07095

namespace NOTTKernel.R07095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07095

namespace NOTTKernel.R07095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,69],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07095
