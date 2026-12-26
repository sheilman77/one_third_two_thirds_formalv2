import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006994308057,[],[[254263098075900000,4,4,5],[37286845096210000,7,5,6],[25435052692660000000,1,7],[1186053528862000000000,5,6,7],[8742885070000000,1,0],[8742885070000000,1,1],[8742885070000000,1,2],[8742885070000000,1,3],[8742885070000000,1,4],[8742885070000000,1,5],[8742885070000000,1,6]]⟩
def wire : List Int := (([8,7,-21608972202322,19,0,0,0,2549625288812,0,0,1,1,0,2548751000305,0,1,0,874288507,2,1,0,2548751000305,0,1,0,874288507,3,2,1,2547876711798,0,2,2,1748577014,1,1748577014,5,2,1,2547876711798,0,1,1,1748577014,7,3,1,2732105958691] ++ [0,2,5,-552687740679,3,-552687740679,15,4,1,5029153269313,0,1,7,-9188189242488,23,4,1,3497154026,0,1,7,10914435218660,31,5,1,2300544464648,0,2,23,-11485236553110,15,13643044023325,47,5,1,2730357381679,0,1,15,11493979438170,63,6,1,1748577014,0,2,47,16371652827990]) ++ ([31,13792775325804,79,5,1,6384856432703,0,1,15,-6778515816950,95,6,1,3656247628038,0,2,79,16371652827990,31,-8134218980340,111,6,1,4086060545069,0,2,79,13792775325804,47,-8134218980340,127,7,1,1357451740404,0,3,111,19100261632655,95,16091571213438,63,-9489922143730,207,6,1,5027404692299,0,1] ++ [79,8144710442424,223,7,1,2298795887634,0,2,207,19100261632655,95,9502162182828,239,7,1,2728608804665,0,2,207,16091571213438,111,9502162182828,255,8,1,0,0,3,239,21828870437320,223,18390367101072,127,10859613923232]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,207,223,239,255],19,255,-21608972202322,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2549625288812,0,14041600895698,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,2548751000305,0,14040726607191,[(0, 874288507)],[1,3,5,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2548751000305,0,14040726607191,[(0, 874288507)],[2,3,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨3,2547876711798,0,14038978030177,[(2, 1748577014),(1, 1748577014)],[3,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2547876711798,0,14038978030177,[(1, 1748577014)],[5,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2732105958691,0,14591665770856,[(5, -552687740679),(3, -552687740679)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5029153269313,0,28805511128631,[(7, -9188189242488)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3497154026,0,3677230552196,[(7, 10914435218660)],[23,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2300544464648,0,15162467105306,[(23, -11485236553110),(15, 13643044023325)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2730357381679,0,17741344607492,[(15, 11493979438170)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1748577014,0,1369691779502,[(47, 16371652827990),(31, 13792775325804)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,6384856432703,0,43322837964660,[(15, -6778515816950)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3656247628038,0,26951185136670,[(79, 16371652827990),(31, -8134218980340)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4086060545069,0,29959875555887,[(79, 13792775325804),(47, -8134218980340)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1357451740404,0,10859613923232,[(111, 19100261632655),(95, 16091571213438),(63, -9489922143730)],[127,255]⟩] (List.replicate 79 (default : Site))) (HAppend.hAppend [⟨15,5027404692299,0,37490628733727,[(79, 8144710442424)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2298795887634,0,18390367101072,[(207, 19100261632655),(95, 9502162182828)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,2728608804665,0,21828870437320,[(207, 16091571213438),(111, 9502162182828)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 21828870437320),(223, 18390367101072),(127, 10859613923232)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(18, 45, 86361049602432),(17, 9, -141616706365956),(16, 12, -182492494474608),(15, 3, -89943095083482),(14, 24, -267304722863316),(13, 6, -156961298019756),(12, 9, -235369643934543),(11, 3, -114377226410754),(10, 9, -48990192332319),(9, 3, -59559740645394),(8, 6, -121302062125719),(7, 3, -33733805576460),(6, 3, -94041678959904),(5, 3, -66477111232440),(4, 1, -21606349336801),(3, 2, -43212698673602),(2, 1, -21608097913815),(1, 1, -21608097913815),(0, 1, -21608972202322)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,17,[]⟩,⟨5,17,[]⟩,⟨7,13,[]⟩,⟨15,4,[]⟩,⟨23,12,[8]⟩,⟨31,4,[]⟩,⟨47,2,[]⟩,⟨63,4,[1]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10330

namespace NOTTKernel.R10330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10330

namespace NOTTKernel.R10330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10330

namespace NOTTKernel.R10330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10330

namespace NOTTKernel.R10330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10330

namespace NOTTKernel.R10330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10330

namespace NOTTKernel.R10330
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10330
