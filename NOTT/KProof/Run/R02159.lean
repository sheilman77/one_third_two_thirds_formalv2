import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,18],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002637282976,[],[[213538209359600000,0,1,2],[348069836903900000,0,2,3],[404693467639800000,0,3,4],[12793442851400000,0,5,6],[49903806750000000,1,5],[2048135611990000000,1,6],[3767547110000000,1,0],[3767547110000000,1,1],[3767547110000000,1,2],[3767547110000000,1,3],[3767547110000000,1,4]]⟩
def wire : List Int := (([7,2,-5024423706785,24,0,0,0,211687715429,0,0,1,1,0,211310960718,0,1,0,376754711,2,1,1,211310960718,0,1,0,376754711,3,2,1,210934206007,0,2,2,753509422,1,753509422,5,2,1,210934206007,0,1,1,2136135603018,7,3,1,210557451296] ++ [0,2,5,1130264133,3,1130264133,9,2,1,210934206007,0,1,1,3481451878461,11,3,1,210557451296,0,2,9,1130264133,3,3481828633172,13,3,1,210557451296,0,2,9,2136512357729,5,1130264133,15,4,1,210180696585,0,3,13,1507018844,11,1507018844,7,1507018844,18,2]) ++ ([1,210934206007,0,1,2,4047688185820,19,3,1,210557451296,0,2,18,1130264133,3,4048064940531,23,4,1,210180696585,0,2,19,1507018844,7,4048441695242,27,4,1,210180696585,0,2,19,3482205387883,11,1507018844,31,5,1,209803941874,0,3,27,1883773555,23,1883773555,15,1883773555] ++ ([45,4,1,205567070621,0,1,13,19961522700,47,5,1,205190315910,0,2,45,1883773555,15,24951903375,63,6,1,204813561199,0,2,47,2260528266,31,29942284050,82,3,1,6120644808,0,1,18,742375112111,83,4,1,5743890097,0,2,82,1507018844,19,947188673310,87,5] ++ [1,5367135386,0,2,83,1883773555,23,1152002234509,91,5,1,5367135386,0,2,83,3482582142594,27,1152002234509,95,6,1,4990380675,0,3,91,2260528266,87,2260528266,31,1356815795708,127,7,1,0,0,2,95,34932664725,63,1433694928393])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,82,83,87,91,95,127],24,127,-5024423706785,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,211687715429,0,1397399781098,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,82,83,87,91,95,127]⟩] [⟨1,211310960718,0,1397023026387,[(0, 376754711)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,83,87,91,95,127]⟩]) (HAppend.hAppend [⟨2,211310960718,0,1397023026387,[(0, 376754711)],[2,3,7,11,15,18,19,23,27,31,47,63,82,83,87,91,95,127]⟩] (HAppend.hAppend [⟨3,210934206007,0,1396269516965,[(2, 753509422),(1, 753509422)],[3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,210934206007,0,1396269516965,[(1, 2136135603018)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,210557451296,0,1395139252832,[(5, 1130264133),(3, 1130264133)],[7,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,210934206007,0,1191832710477,[(1, 3481451878461)],[9,11,13,15,27,31,45,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,210557451296,0,1190702446344,[(9, 1130264133),(3, 3481828633172)],[11,15,27,31,47,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,210557451296,0,1395139252832,[(9, 2136512357729),(5, 1130264133)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,210180696585,0,1393632233988,[(13, 1507018844),(11, 1507018844),(7, 1507018844)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,210934206007,0,782959097501,[(2, 4047688185820)],[18,19,23,27,31,63,82,83,87,91,95,127]⟩])) (HAppend.hAppend [⟨11,210557451296,0,986265639856,[(18, 1130264133),(3, 4048064940531)],[19,23,27,31,63,83,87,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,210180696585,0,1189195427500,[(19, 1507018844),(7, 4048441695242)],[23,31,63,87,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,210180696585,0,1189195427500,[(19, 3482205387883),(11, 1507018844)],[27,31,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,209803941874,0,1391748460433,[(27, 1883773555),(23, 1883773555),(15, 1883773555)],[31,63,95,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,205567070621,0,1437839230214,[(13, 19961522700)],[45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,205190315910,0,1435955456659,[(45, 1883773555),(15, 24951903375)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,204813561199,0,1433694928393,[(47, 2260528266),(31, 29942284050)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 18 (default : Site)) [⟨18,6120644808,0,40583985390,[(18, 742375112111)],[82,83,87,91,95,127]⟩]) (HAppend.hAppend [⟨19,5743890097,0,39076966546,[(82, 1507018844),(19, 947188673310)],[83,87,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,5367135386,0,37193192991,[(83, 1883773555),(23, 1152002234509)],[87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,5367135386,0,37193192991,[(83, 3482582142594),(27, 1152002234509)],[91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,4990380675,0,34932664725,[(91, 2260528266),(87, 2260528266),(31, 1356815795708)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(95, 34932664725),(63, 1433694928393)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,82,83,87,91,95]⟩
def initial : Sparse.Cells := [(23, 70, 35439025956641),(22, 40, 32899811623988),(21, 10, 23426803141076),(20, 10, 2896005573476),(19, 4, -316596121732),(18, 1, -233983654143),(17, 30, -41868940108137),(16, 10, -21885867501753),(15, 2, -2252940755407),(14, 20, -20604523570044),(13, 6, 2901057285378),(12, 6, -3706946806066),(11, 3, -2925685506363),(10, 1, -976358766254),(9, 8, -19836309520456),(8, 2, -2292863800807),(7, 3, -4624394428440),(6, 1, -1542595073613),(5, 3, -12931107441961),(4, 1, -2887911349056),(3, 2, -10046586885304),(2, 1, -5024046952074),(1, 1, -5024046952074),(0, 1, -5024423706785)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,70,[]⟩]
def batchB001 : List Choice := [⟨3,37,[]⟩,⟨5,31,[20]⟩,⟨7,25,[13,22]⟩]
def batchB004 : List Choice := [⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,4,[]⟩,⟨18,9,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨82,39,[1,2,3,4,5,28]⟩,⟨83,3,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R02159

namespace NOTTKernel.R02159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02159

namespace NOTTKernel.R02159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02159

namespace NOTTKernel.R02159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02159

namespace NOTTKernel.R02159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02159

namespace NOTTKernel.R02159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02159

namespace NOTTKernel.R02159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02159

namespace NOTTKernel.R02159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R02159

namespace NOTTKernel.R02159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,18],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02159
