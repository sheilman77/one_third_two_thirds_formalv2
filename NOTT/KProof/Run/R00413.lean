import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,1,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005648155770,[],[[364741087069000000,0,1,2],[587538113824200000,0,2,3],[192428435580000000,1,4],[4598478661000000000,1,5],[9413592950000000,1,0],[9413592950000000,1,1],[9413592950000000,1,2],[9413592950000000,1,3]]⟩
def wire : List Int := (([6,3,-6699155070426,26,0,0,0,482856146838,0,0,1,1,1,481914787543,0,1,0,941359295,2,1,1,481914787543,0,1,0,941359295,3,2,1,480973428248,0,2,2,1882718590,1,1882718590,5,2,1,480973428248,0,1,1,3649293589280,7,3,1,480032068953] ++ ([0,2,5,2824077885,3,2824077885,9,2,1,480973428248,0,1,1,5877263856832,11,3,1,480032068953,0,2,9,2824077885,3,5878205216127,13,3,1,480032068953,0,2,9,3650234948575,5,2824077885,15,4,1,479090709658,0,3,13,3765437180,11,3765437180,7,3765437180,17,2] ++ [1,462671943985,0,1,1,38485687116,19,3,1,461730584690,0,2,17,2824077885,3,57728530674,21,3,1,461730584690,0,2,17,3650234948575,5,57728530674,23,4,1,460789225395,0,3,21,3765437180,19,3765437180,7,76971374232,25,3,1,461730584690,0,2,17,5878205216127,9,57728530674])) ++ ([27,4,1,460789225395,0,3,25,3765437180,19,5879146575422,11,76971374232,29,4,1,460789225395,0,3,25,3651176307870,21,3765437180,13,76971374232,31,5,1,459847866100,0,4,29,4706796475,27,4706796475,23,4706796475,15,96214217790,41,3,1,21125562148,0,1,9,1379543598300,43,4] ++ ([1,20184202853,0,2,41,3765437180,11,1839391464400,45,4,1,20184202853,0,2,41,3651176307870,13,1839391464400,47,5,1,19242843558,0,3,45,4706796475,43,4706796475,15,2299239330500,57,4,1,1882718590,0,2,41,76971374232,25,1839391464400,59,5,1,941359295,0,3,57,4706796475] ++ [43,96214217790,27,2299239330500,61,5,1,941359295,0,3,57,3652117667165,45,96214217790,29,2299239330500,63,6,1,0,0,4,61,5648155770,59,5648155770,47,115457061348,31,2759087196600])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,41,43,45,47,57,59,61,63],26,63,-6699155070426,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,482856146838,0,2424109984798,[],[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,41,43,45,47,57,59,61,63]⟩] (HAppend.hAppend [⟨1,481914787543,0,2423168625503,[(0, 941359295)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,41,43,45,47,57,59,61,63]⟩] [⟨2,481914787543,0,2423168625503,[(0, 941359295)],[2,3,7,11,15,19,23,27,31,43,47,59,63]⟩])) (HAppend.hAppend [⟨3,480973428248,0,2421285906913,[(2, 1882718590),(1, 1882718590)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,480973428248,0,1944077915845,[(1, 3649293589280)],[5,7,13,15,21,23,29,31,45,47,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,480032068953,0,2418461829028,[(5, 2824077885),(3, 2824077885)],[7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,480973428248,0,1466869924777,[(1, 5877263856832)],[9,11,13,15,25,27,29,31,41,43,45,47,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,480032068953,0,1941253837960,[(9, 2824077885),(3, 5878205216127)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,480032068953,0,1941253837960,[(9, 3650234948575),(5, 2824077885)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,479090709658,0,2414696391848,[(13, 3765437180),(11, 3765437180),(7, 3765437180)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,462671943985,0,2770383508140,[(1, 38485687116)],[17,19,21,23,25,27,29,31,57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,461730584690,0,2767559430255,[(17, 2824077885),(3, 57728530674)],[19,23,27,31,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,461730584690,0,2308652923450,[(17, 3650234948575),(5, 57728530674)],[21,23,29,31,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,460789225395,0,2763793993075,[(21, 3765437180),(19, 3765437180),(7, 76971374232)],[23,31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,461730584690,0,1849746416645,[(17, 5878205216127),(9, 57728530674)],[25,27,29,31,57,59,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,460789225395,0,2304887486270,[(25, 3765437180),(19, 5879146575422),(11, 76971374232)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,460789225395,0,2304887486270,[(25, 3651176307870),(21, 3765437180),(13, 76971374232)],[29,31,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,459847866100,0,2759087196600,[(29, 4706796475),(27, 4706796475),(23, 4706796475),(15, 96214217790)],[31,63]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend [⟨18,21125562148,0,87326326477,[(9, 1379543598300)],[41,43,45,47,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,20184202853,0,101862373560,[(41, 3765437180),(11, 1839391464400)],[43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,20184202853,0,101862373560,[(41, 3651176307870),(13, 1839391464400)],[45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,19242843558,0,115457061348,[(45, 4706796475),(43, 4706796475),(15, 2299239330500)],[47,63]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨22,1882718590,0,10354952245,[(41, 76971374232),(25, 1839391464400)],[57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,941359295,0,5648155770,[(57, 4706796475),(43, 96214217790),(27, 2299239330500)],[59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,941359295,0,5648155770,[(57, 3652117667165),(45, 96214217790),(29, 2299239330500)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,0,0,0,[(61, 5648155770),(59, 5648155770),(47, 115457061348),(31, 2759087196600)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,41,43,45,47,57,59,61]⟩
def initial : Sparse.Cells := [(25, 72, 82947395790026),(24, 12, 35183364075110),(23, 15, 19131306457947),(22, 3, 2769603915520),(21, 15, 10650585840675),(20, 3, 7671742030981),(19, 4, 3626156245139),(18, 1, 558593744001),(17, 30, -66674832607716),(16, 6, -298413509256),(15, 8, -6057345607297),(14, 2, -1544744131513),(13, 8, -42118162101163),(12, 2, -6000684666617),(11, 3, -19934108869864),(10, 1, -6659728024015),(9, 8, -19074174654770),(8, 2, -216810949690),(7, 3, -2454377329242),(6, 1, -820949854299),(5, 3, -16433109873278),(4, 1, -3048920121851),(3, 2, -13392661985082),(2, 1, -6698213711131),(1, 1, -6698213711131),(0, 1, -6699155070426)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,28,[]⟩,⟨2,38,[21,22,23]⟩,⟨3,18,[6,7]⟩,⟨5,4,[]⟩]
def batchB004 : List Choice := [⟨7,9,[1,2]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,10,[]⟩,⟨19,4,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨57,0,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R00413

namespace NOTTKernel.R00413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00413

namespace NOTTKernel.R00413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00413

namespace NOTTKernel.R00413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00413

namespace NOTTKernel.R00413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00413

namespace NOTTKernel.R00413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00413

namespace NOTTKernel.R00413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R00413

namespace NOTTKernel.R00413
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,1,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00413
