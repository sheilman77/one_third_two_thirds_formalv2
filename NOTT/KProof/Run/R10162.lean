import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,15,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007017937712,[],[[31604610022010000,7,3,4],[34197694988990000,7,4,5],[20648652929230000000,1,7],[1355781448191000000000,5,5,7],[8772422140000000,1,0],[8772422140000000,1,1],[8772422140000000,1,2],[8772422140000000,1,3],[8772422140000000,1,4],[8772422140000000,1,5],[8772422140000000,1,6]]⟩
def wire : List Int := (([8,7,-17167849488195,20,0,0,0,2071005988419,0,0,1,1,0,2070128746205,0,1,0,877242214,2,1,0,2070128746205,0,1,0,877242214,3,2,1,2069251503991,0,2,2,1754484428,1,1754484428,5,2,1,2069251503991,0,1,1,1754484428,7,3,1,5059672001018] ++ [0,2,5,-8971261491081,3,-8971261491081,15,4,1,1112801174506,0,1,7,15787483306048,23,4,1,3949502553155,0,1,7,4440677791452,31,5,1,2631726643,0,2,23,19734354132560,15,5550847239315,39,4,1,5767001361321,0,1,7,-2829317441212,47,5,1,1820130534809,0,2,39,19734354132560]) ++ ([15,-3536646801515,55,5,1,4656831913458,0,2,39,5550847239315,23,-3536646801515,63,6,1,709961086946,0,3,55,23681224959072,47,6661016687178,31,-4243976161818,79,5,1,1111923932292,0,1,15,4386211070,95,6,1,1754484429,0,2,79,6661016687178,31,5263453284,111,6,1,1819253292595,0,2] ++ [79,-4243976161818,47,5263453284,127,7,1,709083844732,0,3,111,7771186135041,95,-4951305522121,63,6140695498,183,6,1,3947748068726,0,1,55,4254503068392,191,7,1,877242214,0,2,183,27628095785584,63,4963586913124,255,8,1,0,0,2,191,7017937712,127,5672670757856]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,183,191,255],20,255,-17167849488195,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2071005988419,0,13096329469942,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] [⟨1,2070128746205,0,13095452227728,[(0, 877242214)],[1,3,5,7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,2070128746205,0,13095452227728,[(0, 877242214)],[2,3,7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] [⟨3,2069251503991,0,13093697743300,[(2, 1754484428),(1, 1754484428)],[3,7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2069251503991,0,13093697743300,[(1, 1754484428)],[5,7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5059672001018,0,22064959234381,[(5, -8971261491081),(3, -8971261491081)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1112801174506,0,6277475928333,[(7, 15787483306048)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3949502553155,0,20460982821578,[(7, 4440677791452)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2631726643,0,726628689018,[(23, 19734354132560),(15, 5550847239315)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,5767001361321,0,31365975670574,[(7, -2829317441212)],[39,47,55,63,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1820130534809,0,11631621538014,[(39, 19734354132560),(15, -3536646801515)],[47,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4656831913458,0,28651829809908,[(39, 5550847239315),(23, -3536646801515)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,709961086946,0,4970604850836,[(55, 23681224959072),(47, 6661016687178),(31, -4243976161818)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1111923932292,0,7382381922913,[(15, 4386211070)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,1754484429,0,721365235735,[(79, 6661016687178),(31, 5263453284)],[95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1819253292595,0,13443856892897,[(79, -4243976161818),(47, 5263453284)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,709083844732,0,5672670757856,[(111, 7771186135041),(95, -4951305522121),(63, 6140695498)],[127,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3947748068726,0,27635113723296,[(55, 4254503068392)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,877242214,0,7017937712,[(183, 27628095785584),(63, 4963586913124)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 7017937712),(127, 5672670757856)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(19, 60, 62223292236240),(18, 24, 55715320127472),(17, 6, -120415174741332),(16, 36, -197876605679136),(15, 9, -113085432900459),(14, 9, -31297986532989),(13, 3, -31033829206548),(12, 18, -78982644280932),(11, 6, -145942193151684),(10, 6, -69351255928161),(9, 3, -86897390081538),(8, 6, -20278788107679),(7, 3, -65087404383546),(6, 3, -31046987839758),(5, 3, -78409437757902),(4, 1, -17165217761553),(3, 2, -34330435523106),(2, 1, -17166972245981),(1, 1, -17166972245981),(0, 1, -17167849488195)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,11,[]⟩,⟨7,8,[]⟩,⟨15,14,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10162

namespace NOTTKernel.R10162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10162

namespace NOTTKernel.R10162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10162

namespace NOTTKernel.R10162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10162

namespace NOTTKernel.R10162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10162

namespace NOTTKernel.R10162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10162

namespace NOTTKernel.R10162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,15,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10162
