import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,175],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051580990827,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[57312212030000000,1,0],[57312212030000000,1,1],[57312212030000000,1,2],[57312212030000000,1,3],[57312212030000000,1,4],[57312212030000000,1,5],[57312212030000000,1,6],[57312212030000000,1,7],[57312212030000000,1,8]]⟩
def wire : List Int := (([9,1,-41254805111712,21,0,0,0,5051580990827,0,0,1,1,1,5045849769624,0,1,0,5731221203,2,1,1,5045849769624,0,1,0,5731221203,3,2,1,5040118548421,0,2,2,11462442406,1,11462442406,5,2,1,5040118548421,0,1,1,11462442406,7,3,1,5034387327218] ++ [0,2,5,17193663609,3,17193663609,11,3,1,5034387327218,0,1,3,17193663609,15,4,1,5028656106015,0,2,11,22924884812,7,22924884812,21,3,1,5034387327218,0,1,5,17193663609,23,4,1,5028656106015,0,2,21,22924884812,7,22924884812,31,5,1,5022924884812,0,2]) ++ ([23,28656106015,15,28656106015,47,5,1,5022924884812,0,1,15,28656106015,63,6,1,5017193663609,0,2,47,34387327218,31,34387327218,95,6,1,17193663609,0,1,31,30034387327218,127,7,1,11462442406,0,2,95,40118548421,63,35040118548421,175,6,1,10017193663609,0,1,47,-29965612672782] ++ [191,7,1,10011462442406,0,2,175,40118548421,63,-34959881451579,255,8,1,5005731221203,0,2,191,40045849769624,127,-39954150230376,431,7,1,5011462442406,0,1,175,35040118548421,447,8,1,5005731221203,0,2,431,45849769624,191,40045849769624,511,9,1,0,0,2,447,45051580990827,255,45051580990827]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,431,447,511],21,511,-41254805111712,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5051580990827,0,35257904954135,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,431,447,511]⟩] [⟨1,5045849769624,0,35252173732932,[(0, 5731221203)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,5045849769624,0,35252173732932,[(0, 5731221203)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩] [⟨3,5040118548421,0,35240711290526,[(2, 11462442406),(1, 11462442406)],[3,7,11,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5040118548421,0,35240711290526,[(1, 11462442406)],[5,7,15,21,23,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5034387327218,0,35223517626917,[(5, 17193663609),(3, 17193663609)],[7,15,23,31,47,63,95,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5034387327218,0,35223517626917,[(3, 17193663609)],[11,15,31,47,63,95,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5028656106015,0,35200592742105,[(11, 22924884812),(7, 22924884812)],[15,31,47,63,95,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5034387327218,0,35223517626917,[(5, 17193663609)],[21,23,31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5028656106015,0,35200592742105,[(21, 22924884812),(7, 22924884812)],[23,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5022924884812,0,35171936636090,[(23, 28656106015),(15, 28656106015)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5022924884812,0,40171936636090,[(15, 28656106015)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5017193663609,0,40137549308872,[(47, 34387327218),(31, 34387327218)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,17193663609,0,5137549308872,[(31, 30034387327218)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,11462442406,0,5097430760451,[(95, 40118548421),(63, 35040118548421)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,10017193663609,0,80137549308872,[(47, -29965612672782)],[175,191,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,10011462442406,0,85097430760451,[(175, 40118548421),(63, -34959881451579)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,5005731221203,0,45051580990827,[(191, 40045849769624),(127, -39954150230376)],[255,511]⟩] (List.replicate 175 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5011462442406,0,45097430760451,[(175, 35040118548421)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,5005731221203,0,45051580990827,[(431, 45849769624),(191, 40045849769624)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 45051580990827),(255, 45051580990827)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(20, 66, 369204589599918),(19, 24, -840163547561696),(18, 5, -180471654590140),(17, 42, -1764036208232968),(16, 19, -1420792287442532),(15, 5, -355672247332245),(14, 23, -185169611114644),(13, 9, -100210045198041),(12, 14, -575882292530286),(11, 5, -205844183968335),(10, 9, -370519531143003),(9, 4, -164789971598728),(8, 1, -41220417784494),(7, 5, -205987464498410),(6, 2, -82440835568988),(5, 3, -123661253353482),(4, 1, -41237611448103),(3, 2, -82475222896206),(2, 1, -41249073890509),(1, 1, -41249073890509),(0, 1, -41254805111712)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩]
def batchB012 : List Choice := [⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R07261

namespace NOTTKernel.R07261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07261

namespace NOTTKernel.R07261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07261

namespace NOTTKernel.R07261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07261

namespace NOTTKernel.R07261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07261

namespace NOTTKernel.R07261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07261

namespace NOTTKernel.R07261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R07261

namespace NOTTKernel.R07261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,175],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07261
