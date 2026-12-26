import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008541283240,[],[[747072891703000000,0,2,3],[38899592519100000,0,4,5],[40749505092400000,4,1,2],[6076268199340000,7,2,3],[5175264669870000,7,5,6],[30381340996700000000,25,6,20,157],[12201833200000000,1,0],[12201833200000000,1,1],[12201833200000000,1,2],[12201833200000000,1,3],[12201833200000000,1,4],[12201833200000000,1,5],[12201833200000000,1,6]]⟩
def wire : List Int := (([7,4,-6905122361664,21,0,0,0,645833742878,0,0,1,1,1,825304845361,0,1,0,-179471102483,2,1,1,207452868927,0,1,0,438380873951,3,2,1,386923971410,0,2,2,-358942204966,1,876761747902,5,2,1,443261607230,0,1,1,764086476262,7,3,1,4880733279] ++ [0,2,5,1315142621853,3,1146129714393,9,2,1,1431711481975,0,1,1,6257915643802,11,3,1,993330608024,0,2,9,1315142621853,3,5651509007188,13,3,1,1178299447214,0,2,9,760236104283,5,-2205113519952,15,4,1,739918573263,0,3,13,1753523495804,11,1013648139044,7,-2940151359936,19,3]) ++ ([1,385703788090,0,1,3,3660549960,23,4,1,3660549959,0,2,19,1528172952524,7,4880733280,27,4,1,992110424704,0,2,19,5045102370574,11,4880733280,31,5,1,738698389943,0,3,27,1267060173805,23,-3675189199920,15,6100916600,47,5,1,92540719587,0,1,15,3625885193571,63,6] ++ ([1,91320536267,0,2,47,7321099920,31,3884267122056,77,4,1,1086978910947,0,1,13,365282145068,79,5,1,648598036996,0,2,77,2191904369755,15,456602681335,95,6,1,647377853676,0,2,79,7321099920,31,547923217602,111,6,1,1220183320,0,2,79,4273263047247,47,547923217602,127,7] ++ [1,0,0,3,111,8541283240,95,4531644975732,63,639243753869])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,77,79,95,111,127],21,127,-6905122361664,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,645833742878,0,2078770792663,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,77,79,95,111,127]⟩] [⟨1,825304845361,0,2876093871580,[(0, -179471102483)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,207452868927,0,1640389918712,[(0, 438380873951)],[2,3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩] [⟨3,386923971410,0,1999332123678,[(2, -358942204966),(1, 876761747902)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,443261607230,0,2168345031138,[(1, 764086476262)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4880733279,0,853202409285,[(5, 1315142621853),(3, 1146129714393)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1431711481975,0,6511140455310,[(1, 6257915643802)],[9,11,13,15,27,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,993330608024,0,5195997833457,[(9, 1315142621853),(3, 5651509007188)],[11,15,27,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1178299447214,0,5935873190217,[(9, 760236104283),(5, -2205113519952)],[13,15,31,47,63,77,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,739918573263,0,4182349694413,[(13, 1753523495804),(11, 1013648139044),(7, -2940151359936)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,385703788090,0,2376494628529,[(3, 3660549960)],[19,23,27,31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,3660549959,0,848321676005,[(19, 1528172952524),(7, 4880733280)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,992110424704,0,5790571049730,[(19, 5045102370574),(11, 4880733280)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,738698389943,0,4523510875925,[(27, 1267060173805),(23, -3675189199920),(15, 6100916600)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,92540719587,0,556464500842,[(15, 3625885193571)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,91320536267,0,639243753869,[(47, 7321099920),(31, 3884267122056)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,1086978910947,0,6473708700242,[(13, 365282145068)],[77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,648598036996,0,4281804330487,[(77, 2191904369755),(15, 456602681335)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,647377853676,0,4531644975732,[(79, 7321099920),(31, 547923217602)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1220183320,0,8541283240,[(79, 4273263047247),(47, 547923217602)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 8541283240),(95, 4531644975732),(63, 639243753869)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(20, 72, 78218634131794),(19, 18, 20591874349927),(18, 28, -87452438805008),(17, 10, -27678045577750),(16, 2, -7861497933763),(15, 26, 1419058567465),(14, 8, 1153903714391),(13, 18, -69710222143294),(12, 5, -4163379961056),(11, 5, -25701826550286),(10, 2, -13026194309004),(9, 8, -27853177834177),(8, 2, -8592062223899),(7, 3, -1242032593040),(6, 1, -826677820345),(5, 3, -15746620346170),(4, 1, -6320506987885),(3, 2, -13033515408924),(2, 1, -6466741487713),(1, 1, -7084593464147),(0, 1, -6905122361664)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[]⟩]
def batchB001 : List Choice := [⟨2,68,[54]⟩]
def batchB002 : List Choice := [⟨3,29,[]⟩,⟨5,42,[18,19,29,36]⟩]
def batchB004 : List Choice := [⟨7,31,[1,2,19,25]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R00717

namespace NOTTKernel.R00717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00717

namespace NOTTKernel.R00717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00717

namespace NOTTKernel.R00717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00717

namespace NOTTKernel.R00717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00717

namespace NOTTKernel.R00717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00717

namespace NOTTKernel.R00717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00717

namespace NOTTKernel.R00717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00717

namespace NOTTKernel.R00717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R00717

namespace NOTTKernel.R00717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00717
