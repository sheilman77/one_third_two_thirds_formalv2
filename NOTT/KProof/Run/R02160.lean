import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002552235266,[],[[208782049074800000,0,1,2],[370875099202900000,0,2,3],[387454963996800000,0,3,4],[12349675349600000,0,5,6],[55810831050000000,1,5],[2005302507300000000,1,6],[3646050380000000,1,0],[3646050380000000,1,1],[3646050380000000,1,2],[3646050380000000,1,3],[3646050380000000,1,4]]⟩
def wire : List Int := (([7,2,-4993922052889,23,0,0,0,207934359025,0,0,1,1,0,207569753987,0,1,0,364605038,2,1,1,207569753987,0,1,0,364605038,3,2,1,207205148949,0,2,2,729210076,1,729210076,5,2,1,207205148949,0,1,1,2088549700824,7,3,1,206840543911] ++ [0,2,5,1093815114,3,1093815114,9,2,1,207205148949,0,1,1,3709480202105,11,3,1,206840543911,0,2,9,1093815114,3,3709844807143,13,3,1,206840543911,0,2,9,2088914305862,5,1093815114,15,4,1,206475938873,0,3,13,1458420152,11,1458420152,7,1458420152,18,2]) ++ ([1,207205148949,0,1,2,3875278850044,19,3,1,206840543911,0,2,18,1093815114,3,3875643455082,23,4,1,206475938873,0,2,19,1458420152,7,3876008060120,27,4,1,206475938873,0,2,19,3710209412181,11,1458420152,31,5,1,206111333835,0,3,27,1823025190,23,1823025190,15,1823025190] ++ ([45,4,1,201259460806,0,1,13,22324332420,47,5,1,200894855768,0,2,45,1823025190,15,27905415525,63,6,1,200530250730,0,2,47,2187630228,31,33486498630,83,4,1,6310293181,0,1,19,925617756416,87,5,1,5945688143,0,2,83,1823025190,23,1126148007146,91,5] ++ [1,5945688143,0,2,83,3710574017219,27,1126148007146,95,6,1,5581083105,0,3,91,2187630228,87,2187630228,31,1326678257876,127,7,1,0,0,2,95,39067581735,63,1403711755110])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,83,87,91,95,127],23,127,-4993922052889,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,207934359025,0,1371214915181,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,83,87,91,95,127]⟩] [⟨1,207569753987,0,1370850310143,[(0, 364605038)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,83,87,91,95,127]⟩]) (HAppend.hAppend [⟨2,207569753987,0,1370850310143,[(0, 364605038)],[2,3,7,11,15,18,19,23,27,31,47,63,83,87,91,95,127]⟩] (HAppend.hAppend [⟨3,207205148949,0,1370121100067,[(2, 729210076),(1, 729210076)],[3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,207205148949,0,1370121100067,[(1, 2088549700824)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,206840543911,0,1369027284953,[(5, 1093815114),(3, 1093815114)],[7,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,207205148949,0,1169955454375,[(1, 3709480202105)],[9,11,13,15,27,31,45,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,206840543911,0,1168861639261,[(9, 1093815114),(3, 3709844807143)],[11,15,27,31,47,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,206840543911,0,1369027284953,[(9, 2088914305862),(5, 1093815114)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,206475938873,0,1367568864801,[(13, 1458420152),(11, 1458420152),(7, 1458420152)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,207205148949,0,969789808683,[(2, 3875278850044)],[18,19,23,27,31,63,83,87,91,95,127]⟩] (HAppend.hAppend [⟨11,206840543911,0,968695993569,[(18, 1093815114),(3, 3875643455082)],[19,23,27,31,63,83,87,91,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,206475938873,0,1167403219109,[(19, 1458420152),(7, 3876008060120)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,206475938873,0,1167403219109,[(19, 3710209412181),(11, 1458420152)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,206111333835,0,1365745839611,[(27, 1823025190),(23, 1823025190),(15, 1823025190)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨15,201259460806,0,1407722410528,[(13, 22324332420)],[45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,200894855768,0,1405899385338,[(45, 1823025190),(15, 27905415525)],[47,63,127]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,200530250730,0,1403711755110,[(47, 2187630228),(31, 33486498630)],[63,127]⟩] (List.replicate 19 (default : Site))) (HAppend.hAppend [⟨18,6310293181,0,43078237153,[(19, 925617756416)],[83,87,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,5945688143,0,41255211963,[(83, 1823025190),(23, 1126148007146)],[87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,5945688143,0,41255211963,[(83, 3710574017219),(27, 1126148007146)],[91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,5581083105,0,39067581735,[(91, 2187630228),(87, 2187630228),(31, 1326678257876)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(95, 39067581735),(63, 1403711755110)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,83,87,91,95]⟩
def initial : Sparse.Cells := [(22, 68, 34120072544716),(21, 38, 29943147826081),(20, 9, 21248407872726),(19, 9, 1581118355117),(18, 3, -574701078831),(17, 30, -39418996040595),(16, 10, -20651281412089),(15, 2, -2054428206957),(14, 20, -19459320903386),(13, 6, 3934498857024),(12, 6, -4606537684498),(11, 3, -3351554348079),(10, 1, -1118278597807),(9, 8, -18823742579712),(8, 2, -2099076871797),(7, 3, -3848950291896),(6, 1, -1284077245746),(5, 3, -12887382777235),(4, 1, -2905007747027),(3, 2, -9985656475550),(2, 1, -4993557447851),(1, 1, -4993557447851),(0, 1, -4993922052889)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[]⟩]
def batchB001 : List Choice := [⟨3,40,[]⟩,⟨5,24,[20]⟩,⟨7,23,[13]⟩]
def batchB004 : List Choice := [⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,4,[]⟩,⟨18,3,[]⟩,⟨19,4,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨83,7,[1,2]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R02160

namespace NOTTKernel.R02160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02160

namespace NOTTKernel.R02160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02160

namespace NOTTKernel.R02160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02160

namespace NOTTKernel.R02160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02160

namespace NOTTKernel.R02160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02160

namespace NOTTKernel.R02160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02160

namespace NOTTKernel.R02160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R02160

namespace NOTTKernel.R02160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02160
