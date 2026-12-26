import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043906542432,[],[[22129018216380000,7,5,6],[38935490891810000,7,6,7],[194677454459050000000,25,7,20,173],[54883178040000000,1,0],[54883178040000000,1,1],[54883178040000000,1,2],[54883178040000000,1,3],[54883178040000000,1,4],[54883178040000000,1,5],[54883178040000000,1,6],[54883178040000000,1,7]]⟩
def wire : List Int := (([8,1,-30280075298619,19,0,0,0,3937455631611,0,0,1,1,1,3931967313807,0,1,0,5488317804,2,1,1,4899708939923,0,1,0,-962253308312,3,2,1,4894220622119,0,2,2,10976635608,1,-1924506616624,5,2,1,3926478996003,0,1,1,10976635608,7,3,1,4888732304315] ++ [0,2,5,-2886759924936,3,16464953412,15,4,1,4883243986511,0,1,7,21953271216,31,5,1,5427772416476,0,1,15,-2722642149825,63,6,1,2659365529266,0,1,31,16610441323260,95,6,1,2773895205014,0,1,31,15923263268772,127,7,1,5488317804,0,2,95,19378848210470,63,18577140480234]) ++ ([130,2,1,4894220622119,0,1,2,10976635608,131,3,1,4888732304315,0,2,130,16464953412,3,16464953412,135,4,1,4883243986511,0,2,131,21953271216,7,21953271216,143,5,1,4877755668707,0,2,135,27441589020,15,27441589020,159,6,1,5422284098672,0,2,143,-3267170579790,31,32929906824] ++ [191,7,1,2653877211462,0,2,159,19378848210470,63,38418224628,223,7,1,2768406887210,0,2,159,18577140480234,95,38418224628,255,8,1,0,0,3,223,22147255097680,191,21231017691696,127,43906542432]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,130,131,135,143,159,191,223,255],19,255,-30280075298619,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3937455631611,0,29660504495793,[],[0,1,2,3,5,7,15,31,63,95,127,130,131,135,143,159,191,223,255]⟩] [⟨1,3931967313807,0,29655016177989,[(0, 5488317804)],[1,3,5,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,4899708939923,0,32558241056337,[(0, -962253308312)],[2,3,7,15,31,63,95,127,130,131,135,143,159,191,223,255]⟩] [⟨3,4894220622119,0,32547264420729,[(2, 10976635608),(1, -1924506616624)],[3,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3926478996003,0,29644039542381,[(1, 10976635608)],[5,7,15,31,63,95,127,135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4888732304315,0,32530799467317,[(5, -2886759924936),(3, 16464953412)],[7,15,31,63,95,127,135,143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4883243986511,0,32508846196101,[(7, 21953271216)],[15,31,63,95,127,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5427772416476,0,35231488345926,[(15, -2722642149825)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,2659365529266,0,18621047022666,[(31, 16610441323260)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,2773895205014,0,19422754752902,[(31, 15923263268772)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,5488317804,0,43906542432,[(95, 19378848210470),(63, 18577140480234)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨11,4894220622119,0,37408555136024,[(2, 10976635608)],[130,131,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨12,4888732304315,0,37392090182612,[(130, 16464953412),(3, 16464953412)],[131,135,143,159,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,4883243986511,0,37370136911396,[(131, 21953271216),(7, 21953271216)],[135,143,159,191,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4877755668707,0,37342695322376,[(135, 27441589020),(15, 27441589020)],[143,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,5422284098672,0,40609865902166,[(143, -3267170579790),(31, 32929906824)],[159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2653877211462,0,21231017691696,[(159, 19378848210470),(63, 38418224628)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,2768406887210,0,22147255097680,[(159, 18577140480234),(95, 38418224628)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 22147255097680),(191, 21231017691696),(127, 43906542432)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,95,127,130,131,135,143,159,191,223]⟩
def initial : Sparse.Cells := [(18, 36, 154671650349254),(17, 15, -255058541192333),(16, 15, -243376514266037),(15, 12, -421219318867433),(14, 9, -287263620801887),(13, 6, -191028568984634),(12, 3, -94612402679849),(11, 1, -31231351971323),(10, 6, 2169174712392),(9, 3, -56880162761592),(8, 3, -54818628598128),(7, 3, -104649952567908),(6, 3, -96482026118433),(5, 3, -96547885932081),(4, 1, -30263610345207),(3, 2, -63430445568762),(2, 1, -31242328606931),(1, 1, -30274586980815),(0, 1, -30280075298619)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07985

namespace NOTTKernel.R07985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07985

namespace NOTTKernel.R07985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07985

namespace NOTTKernel.R07985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07985

namespace NOTTKernel.R07985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07985

namespace NOTTKernel.R07985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07985

namespace NOTTKernel.R07985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07985
