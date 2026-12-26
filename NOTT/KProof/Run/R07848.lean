import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019846379132,[],[[14815648880970000,7,7,8],[1185157090325000000,26,6,5000,37427],[129632483013850000000,26,8,20,177],[22051532370000000,1,0],[22051532370000000,1,1],[22051532370000000,1,2],[22051532370000000,1,3],[22051532370000000,1,4],[22051532370000000,1,5],[22051532370000000,1,6],[22051532370000000,1,7],[22051532370000000,1,8]]⟩
def wire : List Int := (([9,1,-66934463551882,18,0,0,0,8538281491034,0,0,1,1,1,8536076337797,0,1,0,2205153237,2,1,1,8536076337797,0,1,0,2205153237,3,2,1,8533871184560,0,2,2,4410306474,1,4410306474,5,2,1,8533871184560,0,1,1,4410306474,7,3,1,8531666031323] ++ [0,2,5,6615459711,3,6615459711,15,4,1,8529460878086,0,1,7,8820612948,23,4,1,8529460878086,0,1,7,8820612948,31,5,1,8527255724849,0,2,23,11025766185,15,11025766185,47,5,1,8527255724849,0,1,15,11025766185,63,6,1,8893293524549,0,2,47,-2196226798200]) ++ ([31,-2196226798200,127,7,1,2965302919687,0,1,63,41495934234034,191,7,1,7041280530279,0,1,63,12964090959890,255,8,1,1113289925417,0,2,191,47423924838896,127,14816103954160,319,7,1,7780003599132,0,1,63,7793029477919,383,8,1,1852012994270,0,2,319,47423924838896,127,8906319403336,447,8] ++ [1,5927990604862,0,2,319,14816103954160,191,8906319403336,511,9,1,0,0,3,447,53351915443758,383,16668116948430,255,10019609328753]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,319,383,447,511],18,511,-66934463551882,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,8538281491034,0,64168498017302,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,319,383,447,511]⟩] [⟨1,8536076337797,0,64166292864065,[(0, 2205153237)],[1,3,5,7,15,23,31,47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,8536076337797,0,64166292864065,[(0, 2205153237)],[2,3,7,15,23,31,47,63,127,191,255,319,383,447,511]⟩] [⟨3,8533871184560,0,64161882557591,[(2, 4410306474),(1, 4410306474)],[3,7,15,23,31,47,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,8533871184560,0,64161882557591,[(1, 4410306474)],[5,7,15,23,31,47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,8531666031323,0,64155267097880,[(5, 6615459711),(3, 6615459711)],[7,15,23,31,47,63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,8529460878086,0,64146446484932,[(7, 8820612948)],[15,31,47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,8529460878086,0,64146446484932,[(7, 8820612948)],[23,31,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,8527255724849,0,64135420718747,[(23, 11025766185),(15, 11025766185)],[31,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,8527255724849,0,64135420718747,[(15, 11025766185)],[47,63,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,8893293524549,0,66331647516947,[(47, -2196226798200),(31, -2196226798200)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,2965302919687,0,24835713282913,[(63, 41495934234034)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,7041280530279,0,57443534167649,[(63, 12964090959890)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,1113289925417,0,10019609328753,[(191, 47423924838896),(127, 14816103954160)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,7780003599132,0,64092041787326,[(63, 7793029477919)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1852012994270,0,16668116948430,[(319, 47423924838896),(127, 8906319403336)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,5927990604862,0,53351915443758,[(319, 14816103954160),(191, 8906319403336)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 53351915443758),(383, 16668116948430),(255, 10019609328753)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(17, 54, 110631697822710),(16, 18, -843441140769741),(15, 18, -293184163339821),(14, 9, -551741252162472),(13, 18, -193456549044666),(12, 9, -505201698824733),(11, 9, -248415109357437),(10, 9, -621878517463743),(9, 3, -200704158759981),(8, 6, -401408317519962),(7, 3, -200737236058536),(6, 3, -200737236058536),(5, 3, -200763697897380),(4, 1, -66927848092171),(3, 2, -133855696184342),(2, 1, -66932258398645),(1, 1, -66932258398645),(0, 1, -66934463551882)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07848

namespace NOTTKernel.R07848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07848

namespace NOTTKernel.R07848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07848

namespace NOTTKernel.R07848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07848

namespace NOTTKernel.R07848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07848

namespace NOTTKernel.R07848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07848

namespace NOTTKernel.R07848
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07848
