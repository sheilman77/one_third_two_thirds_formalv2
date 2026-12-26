import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009831493728,[],[[30595750370890000,7,5,6],[32127496174120000,7,6,7],[3727675345499000000,27,8688],[12289367160000000,1,0],[12289367160000000,1,1],[12289367160000000,1,2],[12289367160000000,1,3],[12289367160000000,1,4],[12289367160000000,1,5],[12289367160000000,1,6],[12289367160000000,1,7]]⟩
def wire : List Int := (([8,6,-29684815260998,22,0,0,0,3737506839225,-22366052072994,0,1,1,0,3736277902509,-22366052072994,1,0,1228936716,2,1,1,3736277902509,0,1,0,1228936716,3,2,1,3735048965793,0,2,2,2457873432,1,2457873432,5,2,1,3735048965793,-22366052072994,1,1,2457873432,7,3,1,4532348946485] ++ [0,2,5,-2391899942076,3,-2391899942076,9,2,1,3735048965793,-22366052072994,1,1,2457873432,11,3,1,3733820029077,0,2,9,3686810148,3,3686810148,13,3,1,3733820029077,-22366052072994,2,9,3686810148,5,3686810148,15,4,1,4531120009769,0,3,13,-3189199922768,11,-3189199922768,7,4915746864,23,4]) ++ ([1,4531120009769,0,1,7,4915746864,31,5,1,5290348448522,0,2,23,-3796142193765,15,-3796142193765,63,6,1,1469087099249,0,1,31,22927568095638,95,6,1,4337416014076,0,1,31,5717594606676,127,7,1,516154664803,0,2,95,26748829444911,63,6670527041122,135,4,1,4016194281682,0,1] ++ ([7,2064618659212,143,5,1,4014965344966,0,2,135,6144683580,15,2580773324015,151,5,1,4014965344966,0,2,135,6144683580,23,2580773324015,159,6,1,4774193783719,0,3,151,-4555370632518,143,-4555370632518,31,3096927988818,191,7,1,952932434446,0,2,159,26748829444911,63,3613082653621,223,7,1,3821261349273] ++ [0,2,159,6670527041122,95,3613082653621,255,8,1,0,0,3,223,30570090794184,191,7623459475568,127,4129237318424])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,135,143,151,159,191,223,255],22,255,-29684815260998,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3737506839225,-22366052072994,26749363958947,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,135,143,151,159,191,223,255]⟩] [⟨1,3736277902509,-22366052072994,26748135022231,[(0, 1228936716)],[1,3,5,7,9,11,13,15,23,31,63,95,127,135,143,151,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,3736277902509,0,26748135022231,[(0, 1228936716)],[2,3,7,11,15,23,31,63,95,127,135,143,151,159,191,223,255]⟩] (HAppend.hAppend [⟨3,3735048965793,0,26745677148799,[(2, 2457873432),(1, 2457873432)],[3,7,11,15,23,31,63,95,127,135,143,151,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3735048965793,-22366052072994,26745677148799,[(1, 2457873432)],[5,7,13,15,23,31,63,95,127,135,143,151,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4532348946485,0,29936106008283,[(5, -2391899942076),(3, -2391899942076)],[7,15,23,31,63,95,127,135,143,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3735048965793,-22366052072994,26745677148799,[(1, 2457873432)],[9,11,13,15,31,63,95,127,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3733820029077,0,26741990338651,[(9, 3686810148),(3, 3686810148)],[11,15,31,63,95,127,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3733820029077,-22366052072994,26741990338651,[(9, 3686810148),(5, 3686810148)],[13,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4531120009769,0,29931190261419,[(13, -3189199922768),(11, -3189199922768),(7, 4915746864)],[15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4531120009769,0,29931190261419,[(7, 4915746864)],[23,31,63,95,127,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5290348448522,0,33727332455184,[(23, -3796142193765),(15, -3796142193765)],[31,63,95,127,159,191,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,1469087099249,0,10799764359546,[(31, 22927568095638)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨13,4337416014076,0,30878066763335,[(31, 5717594606676)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,516154664803,0,4129237318424,[(95, 26748829444911),(63, 6670527041122)],[127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4016194281682,0,29823062971541,[(7, 2064618659212)],[135,143,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4014965344966,0,29816918287961,[(135, 6144683580),(15, 2580773324015)],[143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4014965344966,0,29816918287961,[(135, 6144683580),(23, 2580773324015)],[151,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,4774193783719,0,34372288920479,[(151, -4555370632518),(143, -4555370632518),(31, 3096927988818)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,952932434446,0,7623459475568,[(159, 26748829444911),(63, 3613082653621)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,3821261349273,0,30570090794184,[(159, 6670527041122),(95, 3613082653621)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 30570090794184),(191, 7623459475568),(127, 4129237318424)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,135,143,151,159,191,223]⟩
def initial : Sparse.Cells := [(21, 100, 98947174748353),(20, 39, -1059328748941760),(19, 39, -307826573257086),(18, 28, -950241508131306),(17, 6, -178468813116543),(16, 11, -329898154313818),(15, 3, -90025229201142),(14, 22, -114289184578457),(13, 11, -335605907151701),(12, 11, -146296198773119),(11, 11, -398499447825137),(10, 3, -96204337938186),(9, 8, -260537545755536),(8, 2, -104086987427392),(7, 3, -89032324922106),(6, 1, -52047180523844),(5, 3, -96219085178778),(4, 1, -52047180523844),(3, 2, -59362256901700),(2, 1, -29683586324282),(1, 1, -52049638397276),(0, 1, -52050867333992)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,11,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,3,[2]⟩,⟨95,0,[]⟩,⟨127,2,[1]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06569

namespace NOTTKernel.R06569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06569

namespace NOTTKernel.R06569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06569

namespace NOTTKernel.R06569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06569

namespace NOTTKernel.R06569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06569

namespace NOTTKernel.R06569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06569

namespace NOTTKernel.R06569
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06569
