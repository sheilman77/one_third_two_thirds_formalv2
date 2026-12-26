import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,7,5,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002110133493,[],[[664615712412900000,0,0,1],[292896016355700000,0,3,4],[13385103519700000,0,5,6],[14551583855800000000,25,6,20,157],[3014476420000000,1,0],[3014476420000000,1,1],[3014476420000000,1,2],[3014476420000000,1,3],[3014476420000000,1,4],[3014476420000000,1,5],[3014476420000000,1,6]]⟩
def wire : List Int := (([7,1,-5535791720237,18,0,0,0,293141810610,0,0,1,1,1,292840362968,0,1,0,301447642,2,1,1,292840362968,0,1,0,6646458571771,3,2,1,292538915326,0,2,2,602895284,1,602895284,5,2,1,292538915326,0,1,1,602895284,7,3,1,292237467684] ++ [0,2,5,904342926,3,904342926,10,2,1,292538915326,0,1,2,602895284,11,3,1,292237467684,0,2,10,904342926,3,904342926,15,4,1,291936020042,0,2,11,1205790568,7,1205790568,23,4,1,291936020042,0,1,7,2930165954125,31,5,1,291634572400,0,2]) ++ ([23,1507238210,15,1507238210,37,3,1,292237467684,0,1,5,904342926,39,4,1,291936020042,0,2,37,1205790568,7,1205790568,47,5,1,291634572400,0,2,39,1507238210,15,1507238210,55,5,1,291634572400,0,2,39,2930467401767,23,1507238210,63,6,1,291333124758,0,3] ++ [55,1808685852,47,1808685852,31,1808685852,95,6,1,301447642,0,1,31,1881849783745,127,7,1,0,0,2,95,2110133494,63,2039331873306]))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,95,127],18,127,-5535791720237,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,293141810610,0,1888481631869,[],[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨1,292840362968,0,1888180184227,[(0, 301447642)],[1,3,5,7,11,15,23,31,37,39,47,55,63,95,127]⟩] [⟨2,292840362968,0,1888180184227,[(0, 6646458571771)],[2,3,7,10,11,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,292538915326,0,1887577288943,[(2, 602895284),(1, 602895284)],[3,7,11,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,292538915326,0,1887577288943,[(1, 602895284)],[5,7,15,23,31,37,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,292237467684,0,1886672946017,[(5, 904342926),(3, 904342926)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨6,292538915326,0,1887577288943,[(2, 602895284)],[10,11,15,31,47,63,95,127]⟩] [⟨7,292237467684,0,1886672946017,[(10, 904342926),(3, 904342926)],[11,15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,291936020042,0,1885467155449,[(11, 1205790568),(7, 1205790568)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,291936020042,0,1885467155449,[(7, 2930165954125)],[23,31,55,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,291634572400,0,1883959917239,[(23, 1507238210),(15, 1507238210)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,292237467684,0,2043853587936,[(5, 904342926)],[37,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,291936020042,0,2042647797368,[(37, 1205790568),(7, 1205790568)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,291634572400,0,2041140559158,[(39, 1507238210),(15, 1507238210)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,291634572400,0,2041140559158,[(39, 2930467401767),(23, 1507238210)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,291333124758,0,2039331873306,[(55, 1808685852),(47, 1808685852),(31, 1808685852)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,301447642,0,2110133494,[(31, 1881849783745)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(95, 2110133494),(63, 2039331873306)],[127]⟩])))))).toArray,[1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(17, 35, 7553525461061),(16, 9, 2526726990429),(15, 26, -48014821436770),(14, 7, -4923854646092),(13, 10, -28728071559554),(12, 4, -15484951851139),(11, 1, -5533983034385),(10, 9, -14409921063276),(9, 3, -1165294116651),(8, 6, -13258192090515),(7, 3, -3309634854897),(6, 1, 1111269746818),(5, 3, -9955791979026),(4, 1, -5534887377311),(3, 2, -4423617630493),(2, 1, 1110666851534),(1, 1, -5535490272595),(0, 1, -5535791720237)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,84,[]⟩,⟨2,4,[]⟩]
def batchB002 : List Choice := [⟨3,6,[]⟩,⟨5,36,[]⟩,⟨7,8,[]⟩,⟨10,0,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06677

namespace NOTTKernel.R06677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06677

namespace NOTTKernel.R06677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06677

namespace NOTTKernel.R06677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06677

namespace NOTTKernel.R06677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06677

namespace NOTTKernel.R06677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06677

namespace NOTTKernel.R06677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06677

namespace NOTTKernel.R06677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,7,5,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06677
