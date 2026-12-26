import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,23,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012019016760,[],[[168816332125800000,4,1,2],[74262347711400000,3,3,4,3],[37846066008140000,7,4,5],[1477899806555000000000,5,5,7],[2306706794259000000,27,8688],[15023770950000000,1,0],[15023770950000000,1,1],[15023770950000000,1,2],[15023770950000000,1,3],[15023770950000000,1,4],[15023770950000000,1,5],[15023770950000000,1,6],[15023770950000000,1,7]]⟩
def wire : List Int := (([8,6,-17865789144556,26,0,0,0,2441624100803,-13840240765554,0,1,1,0,2632083996868,-13840240765554,1,0,-190459896065,2,1,1,629060112663,0,1,0,1812563988140,3,2,1,819520008728,0,2,2,-380919792130,1,3625127976280,5,2,1,6614410428432,-13840240765554,1,1,-7964652863128,7,3,1,4801846440292] ++ ([0,2,5,5437691964420,3,-11946979294692,9,2,1,1818894159288,-13840240765554,1,1,1626379675160,11,3,1,6330171148,0,2,9,5437691964420,3,2439569512740,13,3,1,5801220590852,-13840240765554,2,9,-11946979294692,5,2439569512740,15,4,1,3988656602712,0,3,13,7250255952560,11,-15929305726256,7,3252759350320,23,4] ++ [1,817696968865,0,1,7,15936597885708,31,5,1,4507131285,0,2,23,4065949187900,15,19920747357135,37,3,1,7441715039041,-13840240765554,1,5,-2481913831827,39,4,1,5629151050901,0,2,37,7250255952560,7,-3309218442436,45,4,1,6628525201461,-13840240765554,2,37,3252759350320,13,-3309218442436,47,5,1,4815961213321])) ++ ([0,3,45,9062819940700,39,4065949187900,15,-4136523053045,55,5,1,1645001579474,0,2,39,19920747357135,23,-4136523053045,63,6,1,831811741894,0,3,55,4879139025480,47,23904896828562,31,-4963827663654,87,5,1,816194591770,0,1,23,7511885475,95,6,1,3004754190,0,2,87,4879139025480,31,9014262570] ++ ([119,6,1,1643499202379,0,2,87,-4963827663654,55,9014262570,127,7,1,830309364799,0,3,119,5692328863060,95,-5791132274263,63,10516639665,183,6,1,814692214675,0,1,55,4981856188794,191,7,1,1502377095,0,2,183,5692328863060,63,5812165553593,247,7,1,813189837580,0,2,183,10516639665] ++ [119,5812165553593,255,8,1,0,0,3,247,6505518700640,191,12019016760,127,6642474918392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,183,191,247,255],26,255,-17865789144556,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2441624100803,-13840240765554,8723012246328,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2632083996868,-13840240765554,10916496026598,[(0, -190459896065)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,183,191,247,255]⟩] [⟨2,629060112663,0,6910448258188,[(0, 1812563988140)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,819520008728,0,7291368050318,[(2, -380919792130),(1, 3625127976280)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6614410428432,-13840240765554,26300595944727,[(1, -7964652863128)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4801846440292,0,20862903980307,[(5, 5437691964420),(3, -11946979294692)],[7,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1818894159288,-13840240765554,10289490501998,[(1, 1626379675160)],[9,11,13,15,31,45,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6330171148,0,4851798537578,[(9, 5437691964420),(3, 2439569512740)],[11,15,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5801220590852,-13840240765554,28031360216394,[(9, -11946979294692),(5, 2439569512740)],[13,15,31,45,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3988656602712,0,20781104263834,[(13, 7250255952560),(11, -15929305726256),(7, 3252759350320)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,817696968865,0,4926306094599,[(7, 15936597885708)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4507131285,0,860356906699,[(23, 4065949187900),(15, 19920747357135)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,7441715039041,-13840240765554,37857207378309,[(5, -2481913831827)],[37,39,45,47,55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5629151050901,0,30606951425749,[(37, 7250255952560),(7, -3309218442436)],[39,47,55,63,119,127,183,191,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,6628525201461,-13840240765554,38791901339615,[(37, 3252759350320),(13, -3309218442436)],[45,47,63,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,4815961213321,0,29729081398915,[(45, 9062819940700),(39, 4065949187900),(15, -4136523053045)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1645001579474,0,10686204068614,[(39, 19920747357135),(23, -4136523053045)],[55,63,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,831811741894,0,5824184570353,[(55, 4879139025480),(47, 23904896828562),(31, -4963827663654)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,816194591770,0,5730481669609,[(23, 7511885475)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3004754190,0,851342644129,[(87, 4879139025480),(31, 9014262570)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,1643499202379,0,12317684254233,[(87, -4963827663654),(55, 9014262570)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,830309364799,0,6642474918392,[(119, 5692328863060),(95, -5791132274263),(63, 10516639665)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨22,814692214675,0,5704347879820,[(55, 4981856188794)],[183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1502377095,0,12019016760,[(183, 5692328863060),(63, 5812165553593)],[191,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨24,813189837580,0,6505518700640,[(183, 10516639665),(119, 5812165553593)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 6505518700640),(191, 12019016760),(127, 6642474918392)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(25, 114, 136662888723686),(24, 17, -82833963579870),(23, 40, 59508178708787),(22, 7, -31908876945437),(21, 57, -329706975334855),(20, 10, -109120358648018),(19, 14, -56550392930935),(18, 3, -27510105228051),(17, 33, -140230709655765),(16, 7, -66781870266995),(15, 15, -367797299027772),(14, 3, -125347396617952),(13, 4, -106522649651924),(12, 1, -42343056501130),(11, 11, -43776861667594),(10, 3, -27532640884476),(9, 8, -187808047203898),(8, 2, -79638662582270),(7, 3, -36978304388448),(6, 1, -30270110131015),(5, 3, -75342434541600),(4, 1, -39861142669303),(3, 2, -30865266012887),(2, 1, -16053225156416),(1, 1, -31896489806175),(0, 1, -31706029910110)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,62,[]⟩]
def batchB001 : List Choice := [⟨3,33,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,49,[]⟩,⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,18,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R05543

namespace NOTTKernel.R05543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05543

namespace NOTTKernel.R05543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05543

namespace NOTTKernel.R05543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05543

namespace NOTTKernel.R05543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05543

namespace NOTTKernel.R05543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05543

namespace NOTTKernel.R05543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05543

namespace NOTTKernel.R05543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05543

namespace NOTTKernel.R05543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB009))
end NOTTKernel.R05543

namespace NOTTKernel.R05543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,23,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05543
