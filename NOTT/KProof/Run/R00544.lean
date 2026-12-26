import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002795286935,[],[[177473138008800000,0,1,2],[434384315693900000,0,2,3],[331087051629000000,0,3,4],[36358809666000000,0,5,6],[10348342501150000000,25,6,20,157],[3993267050000000,1,0],[3993267050000000,1,1],[3993267050000000,1,2],[3993267050000000,1,3],[3993267050000000,1,4],[3993267050000000,1,5],[3993267050000000,1,6]]⟩
def wire : List Int := (([7,4,-4907607682803,21,0,0,0,209762136958,0,0,1,1,1,209362810253,0,1,0,399326705,2,1,1,209362810253,0,1,0,399326705,3,2,1,208963483548,0,2,2,798653410,1,798653410,5,2,1,208963483548,0,1,1,1775530033498,7,3,1,208564156843] ++ [0,2,5,1197980115,3,1197980115,9,2,1,208963483548,0,1,1,4344641810349,11,3,1,208564156843,0,2,9,1197980115,3,4345041137054,13,3,1,208564156843,0,2,9,1775929360203,5,1197980115,15,4,1,208164830138,0,3,13,1597306820,11,1597306820,7,1597306820,18,2]) ++ ([1,208963483548,0,1,2,3311669169700,19,3,1,208564156843,0,2,18,1197980115,3,3312068496405,23,4,1,208164830138,0,2,19,1597306820,7,3312467823110,27,4,1,208164830138,0,2,19,4345440463759,11,1597306820,31,5,1,207765503433,0,3,27,1996633525,23,1996633525,15,1996633525] ++ ([45,4,1,208164830138,0,1,13,1597306820,47,5,1,207765503433,0,2,45,1996633525,15,1996633525,63,6,1,207366176728,0,2,47,2395960230,31,2395960230,87,5,1,798653410,0,1,23,1400418980300,95,6,1,399326705,0,2,87,2395960230,31,1607785157028,127,7] ++ [1,0,0,2,95,2795286935,63,1451563237096])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,87,95,127],21,127,-4907607682803,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,209762136958,0,1459949097901,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,87,95,127]⟩] [⟨1,209362810253,0,1459549771196,[(0, 399326705)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,87,95,127]⟩]) (HAppend.hAppend [⟨2,209362810253,0,1459549771196,[(0, 399326705)],[2,3,7,11,15,18,19,23,27,31,47,63,87,95,127]⟩] [⟨3,208963483548,0,1458751117786,[(2, 798653410),(1, 798653410)],[3,7,11,15,19,23,27,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,208963483548,0,1458751117786,[(1, 1775530033498)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,208564156843,0,1457553137671,[(5, 1197980115),(3, 1197980115)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,208963483548,0,1458751117786,[(1, 4344641810349)],[9,11,13,15,27,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,208564156843,0,1457553137671,[(9, 1197980115),(3, 4345041137054)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,208564156843,0,1457553137671,[(9, 1775929360203),(5, 1197980115)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,208164830138,0,1455955830851,[(13, 1597306820),(11, 1597306820),(7, 1597306820)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,208963483548,0,1408405514400,[(2, 3311669169700)],[18,19,23,27,31,63,87,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,208564156843,0,1407207534285,[(18, 1197980115),(3, 3312068496405)],[19,23,27,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,208164830138,0,1405610227465,[(19, 1597306820),(7, 3312467823110)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,208164830138,0,1455955830851,[(19, 4345440463759),(11, 1597306820)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,207765503433,0,1453959197326,[(27, 1996633525),(23, 1996633525),(15, 1996633525)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨15,208164830138,0,1455955830851,[(13, 1597306820)],[45,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,207765503433,0,1453959197326,[(45, 1996633525),(15, 1996633525)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,207366176728,0,1451563237096,[(47, 2395960230),(31, 2395960230)],[63,127]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,798653410,0,5191247165,[(23, 1400418980300)],[87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,399326705,0,2795286935,[(87, 2395960230),(31, 1607785157028)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(95, 2795286935),(63, 1451563237096)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,87,95]⟩
def initial : Sparse.Cells := [(20, 56, 22664681193579),(19, 26, 15093696858842),(18, 6, 620781865110),(17, 30, -36048590238453),(16, 10, -18423305137145),(15, 2, -1913922914391),(14, 20, -17697163908208),(13, 6, 6573983995986),(12, 6, -7781732016690),(11, 3, -4783023618849),(10, 1, -1595539186398),(9, 8, -16529348558004),(8, 2, -1917117528031),(7, 3, -1684105696902),(6, 1, -562566545749),(5, 3, -12940903787631),(4, 1, -3131678322600),(3, 2, -9812819405376),(2, 1, -4907208356098),(1, 1, -4907208356098),(0, 1, -4907607682803)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[]⟩,⟨2,47,[]⟩]
def batchB002 : List Choice := [⟨3,23,[]⟩,⟨5,20,[]⟩,⟨7,14,[]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00544

namespace NOTTKernel.R00544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00544

namespace NOTTKernel.R00544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00544

namespace NOTTKernel.R00544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00544

namespace NOTTKernel.R00544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00544

namespace NOTTKernel.R00544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00544

namespace NOTTKernel.R00544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00544

namespace NOTTKernel.R00544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00544
