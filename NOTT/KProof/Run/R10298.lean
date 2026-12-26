import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037046817270,[],[[50000000000000000,7,5,6],[25000000000000000000,32,8,200,1849,9245,3],[41163130300000000,1,0],[41163130300000000,1,1],[41163130300000000,1,2],[41163130300000000,1,3],[41163130300000000,1,4],[41163130300000000,1,5],[41163130300000000,1,6],[41163130300000000,1,7],[41163130300000000,1,8]]⟩
def wire : List Int := (([9,7,-44794867767875,21,0,0,0,5037046817270,0,0,1,1,0,5032930504240,0,1,0,4116313030,2,1,0,5032930504240,0,1,0,4116313030,3,2,1,5028814191210,0,2,2,8232626060,1,8232626060,5,2,1,5028814191210,0,1,1,8232626060,7,3,1,5024697878180] ++ [0,2,5,12348939090,3,12348939090,15,4,1,6263331565150,0,1,7,-4954534747880,23,4,1,5020581565150,0,1,7,16465252120,31,5,1,6259215252120,0,2,23,-6193168434850,15,20581565150,47,5,1,16465252120,0,1,15,31234331565150,63,6,1,12348939090,0,2,47,24697878180]) ++ ([31,37481197878180,79,5,1,11259215252120,0,1,15,-24979418434850,95,6,1,11255098939090,0,2,79,24697878180,31,-29975302121820,111,6,1,5012348939090,0,2,79,37481197878180,47,-29975302121820,127,7,1,5008232626060,0,3,111,28814191210,95,43728064191210,63,-34971185808790,159,6,1,6255098939090,0,1] ++ ([31,24697878180,191,7,1,8232626060,0,2,159,43728064191210,63,28814191210,223,7,1,11250982626060,0,2,159,-34971185808790,95,28814191210,255,8,1,5004116313030,0,3,223,49974930504240,191,-39967069495760,127,32930504240,479,8,1,6246866313030,0,1,223,40032930504240,511,9,1,0,0,2] ++ [479,56221796817270,255,45037046817270])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511],21,511,-44794867767875,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5037046817270,0,31427984086350,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] [⟨1,5032930504240,0,31423867773320,[(0, 4116313030)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,5032930504240,0,31423867773320,[(0, 4116313030)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] [⟨3,5028814191210,0,31415635147260,[(2, 8232626060),(1, 8232626060)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5028814191210,0,31415635147260,[(1, 8232626060)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5024697878180,0,31403286208170,[(5, 12348939090),(3, 12348939090)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6263331565150,0,36357820956050,[(7, -4954534747880)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5020581565150,0,36386820956050,[(7, 16465252120)],[23,31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6259215252120,0,42579989390900,[(23, -6193168434850),(15, 20581565150)],[31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,16465252120,0,5123489390900,[(15, 31234331565150)],[47,63,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,12348939090,0,5098791512720,[(47, 24697878180),(31, 37481197878180)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,11259215252120,0,82579989390900,[(15, -24979418434850)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,11255098939090,0,88798041512720,[(79, 24697878180),(31, -29975302121820)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5012348939090,0,45098791512720,[(79, 37481197878180),(47, -29975302121820)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,5008232626060,0,45069977321510,[(111, 28814191210),(95, 43728064191210),(63, -34971185808790)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6255098939090,0,48798041512720,[(31, 24697878180)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,8232626060,0,5069977321510,[(159, 43728064191210),(63, 28814191210)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,11250982626060,0,95011977321510,[(159, -34971185808790),(95, 28814191210)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5004116313030,0,45037046817270,[(223, 49974930504240),(191, -39967069495760),(127, 32930504240)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨19,6246866313030,0,56221796817270,[(223, 40032930504240)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(479, 56221796817270),(255, 45037046817270)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(20, 69, 404271525974775),(19, 15, -616721707481925),(18, 54, -2254334246934930),(17, 15, -1217215665045525),(16, 15, -171639915045525),(15, 6, -301804801165470),(14, 24, -1016386914072840),(13, 6, -257065801165470),(12, 9, -705843076748205),(11, 3, -224112369217275),(10, 9, -132462826748205),(9, 3, -55471119217275),(8, 6, -301952988434550),(7, 3, -134261113912725),(6, 3, -149174113912725),(5, 3, -134310509669085),(4, 1, -44782518828785),(3, 2, -89565037657570),(2, 1, -44790751454845),(1, 1, -44790751454845),(0, 1, -44794867767875)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,50,[]⟩]
def batchB001 : List Choice := [⟨5,49,[]⟩,⟨7,37,[]⟩]
def batchB003 : List Choice := [⟨15,30,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10298

namespace NOTTKernel.R10298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10298

namespace NOTTKernel.R10298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10298

namespace NOTTKernel.R10298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10298

namespace NOTTKernel.R10298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10298

namespace NOTTKernel.R10298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10298

namespace NOTTKernel.R10298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10298

namespace NOTTKernel.R10298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10298

namespace NOTTKernel.R10298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10298
