import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002837969743,[],[[492773787364400000,0,3,4],[447422248700400000,0,4,5],[2990198196760000,7,0,1],[14950990983800000000,25,6,20,157],[4054242490000000,1,0],[4054242490000000,1,1],[4054242490000000,1,2],[4054242490000000,1,3],[4054242490000000,1,4],[4054242490000000,1,5],[4054242490000000,1,6]]⟩
def wire : List Int := ([7,1,-5400332831706,14,0,0,0,376179165599,0,0,1,1,1,2432545494,0,1,0,373746620105,2,1,1,674793561026,0,1,0,-298614395427,3,2,1,301046940921,0,2,2,747493240210,1,-597228790854,5,2,1,2027121245,0,1,1,810848498,7,3,1,300641516672] ++ ([0,2,5,-895843186281,3,1216272747,15,4,1,300236092423,0,1,7,1621696996,19,3,1,300641516672,0,1,3,4928954146391,23,4,1,300236092423,0,2,19,1621696996,7,4929359570640,31,5,1,299830668174,0,2,23,2027121245,15,2027121245,47,5,1,299830668174,0,1] ++ [15,4476249608249,63,6,1,299425243925,0,2,47,2432545494,31,2432545494,111,6,1,405424249,0,1,47,1796551463550,127,7,1,0,0,2,111,2837969743,63,2095976707475]))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,47,63,111,127],14,127,-5400332831706,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,376179165599,0,1580772353532,[],[0,1,2,3,5,7,15,19,23,31,47,63,111,127]⟩] (HAppend.hAppend [⟨1,2432545494,0,1207025733427,[(0, 373746620105)],[1,3,5,7,15,19,23,31,47,63,111,127]⟩] [⟨2,674793561026,0,2850767584167,[(0, -298614395427)],[2,3,7,15,19,23,31,47,63,111,127]⟩])) (HAppend.hAppend [⟨3,301046940921,0,2103274343957,[(2, 747493240210),(1, -597228790854)],[3,7,15,19,23,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2027121245,0,1206214884929,[(1, 810848498)],[5,7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,300641516672,0,2102058071210,[(5, -895843186281),(3, 1216272747)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,300236092423,0,2100436374214,[(7, 1621696996)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,300641516672,0,2102058071210,[(3, 4928954146391)],[19,23,31,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,300236092423,0,2100436374214,[(19, 1621696996),(7, 4929359570640)],[23,31,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,299830668174,0,2098409252969,[(23, 2027121245),(15, 2027121245)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,299830668174,0,1799389433293,[(15, 4476249608249)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,299425243925,0,2095976707475,[(47, 2432545494),(31, 2432545494)],[63,127]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨12,405424249,0,2837969743,[(47, 1796551463550)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,0,0,0,[(111, 2837969743),(63, 2095976707475)],[127]⟩])))))).toArray,[1,2,3,5,7,15,19,23,31,47,63,111]⟩
def initial : Sparse.Cells := [(13, 14, 3465121411200),(12, 3, 2328813313117),(11, 11, -21927949593371),(10, 3, -3060841077533),(9, 8, -18893866516272),(8, 5, -2420493583952),(7, 2, -717360696596),(6, 3, -16489589902280),(5, 3, -16494454993268),(4, 1, -5025775363103),(3, 2, -10575268989378),(2, 1, -5698947227133),(1, 1, -5026586211601),(0, 1, -5400332831706)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,67,[]⟩]
def batchB001 : List Choice := [⟨2,33,[]⟩,⟨3,19,[]⟩,⟨5,23,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]
def batchB010 : List Choice := [⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB010))⟩
end NOTTKernel.R07585

namespace NOTTKernel.R07585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07585

namespace NOTTKernel.R07585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07585

namespace NOTTKernel.R07585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07585

namespace NOTTKernel.R07585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07585

namespace NOTTKernel.R07585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07585

namespace NOTTKernel.R07585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07585

namespace NOTTKernel.R07585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB010))
end NOTTKernel.R07585

namespace NOTTKernel.R07585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07585
