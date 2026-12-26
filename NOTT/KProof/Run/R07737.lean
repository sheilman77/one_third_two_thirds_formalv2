import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036039524787,[],[[5000000000000000,12,5,7],[250000000000000000000,26,8,20,177],[40043916430000000,1,0],[40043916430000000,1,1],[40043916430000000,1,2],[40043916430000000,1,3],[40043916430000000,1,4],[40043916430000000,1,5],[40043916430000000,1,6],[40043916430000000,1,7],[40043916430000000,1,8]]⟩
def wire : List Int := (([9,1,-37656211387682,21,0,0,0,5036039524787,0,0,1,1,1,5032035133144,0,1,0,4004391643,2,1,1,5032035133144,0,1,0,4004391643,3,2,1,5028030741501,0,2,2,8008783286,1,8008783286,5,2,1,5028030741501,0,1,1,8008783286,7,3,1,5024026349858] ++ [0,2,5,12013174929,3,12013174929,15,4,1,5020021958215,0,1,7,16017566572,23,4,1,5020021958215,0,1,7,16017566572,31,5,1,5016017566572,0,2,23,20021958215,15,20021958215,47,5,1,16017566572,0,1,15,25020021958215,63,6,1,12013174929,0,2,47,24026349858]) ++ ([31,30024026349858,79,5,1,5016017566572,0,1,15,20021958215,95,6,1,5012013174929,0,2,79,24026349858,31,24026349858,111,6,1,12013174929,0,2,79,30024026349858,47,24026349858,127,7,1,8008783286,0,3,111,28030741501,95,35028030741501,63,28030741501,159,6,1,10012013174929,0,1] ++ ([31,-29975973650142,191,7,1,5008008783286,0,2,159,35028030741501,63,-34971969258499,223,7,1,10008008783286,0,2,159,28030741501,95,-34971969258499,255,8,1,5004004391643,0,3,223,40032035133144,191,32035133144,127,-39967964866856,447,8,1,4004391643,0,1,191,40032035133144,511,9,1,0,0,2] ++ [447,36039524787,255,45036039524787])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511],21,511,-37656211387682,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5036039524787,0,30180197623935,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] [⟨1,5032035133144,0,30176193232292,[(0, 4004391643)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,5032035133144,0,30176193232292,[(0, 4004391643)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] [⟨3,5028030741501,0,30168184449006,[(2, 8008783286),(1, 8008783286)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5028030741501,0,30168184449006,[(1, 8008783286)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5024026349858,0,30156171274077,[(5, 12013174929),(3, 12013174929)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5020021958215,0,30140153707505,[(7, 16017566572)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5020021958215,0,35140153707505,[(7, 16017566572)],[23,31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5016017566572,0,35120131749290,[(23, 20021958215),(15, 20021958215)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,16017566572,0,5120131749290,[(15, 25020021958215)],[47,63,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,12013174929,0,5096105399432,[(47, 24026349858),(31, 30024026349858)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5016017566572,0,35120131749290,[(15, 20021958215)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5012013174929,0,40096105399432,[(79, 24026349858),(31, 24026349858)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,12013174929,0,5096105399432,[(79, 30024026349858),(47, 24026349858)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,8008783286,0,5068074657931,[(111, 28030741501),(95, 35028030741501),(63, 28030741501)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,10012013174929,0,75096105399432,[(31, -29975973650142)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,5008008783286,0,40068074657931,[(159, 35028030741501),(63, -34971969258499)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,10008008783286,0,85068074657931,[(159, 28030741501),(95, -34971969258499)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5004004391643,0,45036039524787,[(223, 40032035133144),(191, 32035133144),(127, -39967964866856)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨19,4004391643,0,36039524787,[(191, 40032035133144)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 36039524787),(255, 45036039524787)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(20, 69, 264155050301457),(19, 15, 7319200671990),(18, 54, -2175650877580836),(17, 15, -1058161326325170),(16, 15, -593161326325170),(15, 6, -405432714979074),(14, 24, -166058122120272),(13, 6, -60432714979074),(12, 9, -338149072468611),(11, 3, -112788436539111),(10, 9, -83149072468611),(9, 3, -37788436539111),(8, 6, -225576873078222),(7, 3, -112848502413756),(6, 3, -112848502413756),(5, 3, -112896555113472),(4, 1, -37644198212753),(3, 2, -75288396425506),(2, 1, -37652206996039),(1, 1, -37652206996039),(0, 1, -37656211387682)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,26,[]⟩,⟨3,25,[]⟩]
def batchB003 : List Choice := [⟨5,25,[]⟩,⟨7,24,[]⟩,⟨15,22,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,4,[]⟩,⟨95,0,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R07737

namespace NOTTKernel.R07737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07737

namespace NOTTKernel.R07737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07737

namespace NOTTKernel.R07737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07737

namespace NOTTKernel.R07737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07737

namespace NOTTKernel.R07737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07737

namespace NOTTKernel.R07737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07737

namespace NOTTKernel.R07737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R07737

namespace NOTTKernel.R07737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07737
