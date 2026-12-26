import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037095128046,[],[[50000000000000000,7,5,6],[2092576381107000000000,5,6,8],[145371180944650000000,26,8,20,177],[41216808940000000,1,0],[41216808940000000,1,1],[41216808940000000,1,2],[41216808940000000,1,3],[41216808940000000,1,4],[41216808940000000,1,5],[41216808940000000,1,6],[41216808940000000,1,7],[41216808940000000,1,8]]⟩
def wire : List Int := (([9,4,-24300874051613,21,0,0,0,2944518746939,0,0,1,1,1,2940397066045,0,1,0,4121680894,2,1,1,2940397066045,0,1,0,4121680894,3,2,1,2936275385151,0,2,2,8243361788,1,8243361788,5,2,1,2936275385151,0,1,1,8243361788,7,3,1,2932153704257] ++ [0,2,5,12365042682,3,12365042682,9,2,1,2936275385151,0,1,1,8243361788,11,3,1,2932153704257,0,2,9,12365042682,3,12365042682,13,3,1,2932153704257,0,2,9,12365042682,5,12365042682,15,4,1,2928032023363,0,3,13,16486723576,11,16486723576,7,16486723576,23,4]) ++ ([1,6263358404470,0,1,7,-13324818800852,31,5,1,6259236723576,0,2,23,20608404470,15,-16656023501065,63,6,1,12365042682,0,1,31,37481230085364,87,5,1,7074083961362,0,1,23,-4053627784460,95,6,1,7069962280468,0,2,87,24730085364,31,-4864353341352,127,7,1,823090599574,0,2] ++ ([95,43728101766258,63,-5675078898244,191,7,1,8243361788,0,1,63,28851766258,255,8,1,818968918680,0,2,191,-6485804455136,127,32973447152,351,7,1,6250993361788,0,1,95,5732782430760,383,8,1,4121680894,0,2,351,49974973447152,127,6551751349440,511,9,1,0,0,2,383,37095128046] ++ [255,7370720268120])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,351,383,511],21,511,-24300874051613,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2944518746939,0,21780190972481,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,351,383,511]⟩] [⟨1,2940397066045,0,21776069291587,[(0, 4121680894)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,2940397066045,0,21776069291587,[(0, 4121680894)],[2,3,7,11,15,23,31,63,87,95,127,191,255,351,383,511]⟩] [⟨3,2936275385151,0,21767825929799,[(2, 8243361788),(1, 8243361788)],[3,7,11,15,23,31,63,87,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2936275385151,0,21767825929799,[(1, 8243361788)],[5,7,13,15,23,31,63,87,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2932153704257,0,21755460887117,[(5, 12365042682),(3, 12365042682)],[7,15,23,31,63,87,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2936275385151,0,21767825929799,[(1, 8243361788)],[9,11,13,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2932153704257,0,21755460887117,[(9, 12365042682),(3, 12365042682)],[11,15,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2932153704257,0,21755460887117,[(9, 12365042682),(5, 12365042682)],[13,15,31,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2928032023363,0,21738974163541,[(13, 16486723576),(11, 16486723576),(7, 16486723576)],[15,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6263358404470,0,38415606069076,[(7, -13324818800852)],[23,31,63,87,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6259236723576,0,38394997664606,[(23, 20608404470),(15, -16656023501065)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,12365042682,0,913767579242,[(31, 37481230085364)],[63,127,191,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7074083961362,0,50341678329108,[(23, -4053627784460)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,7069962280468,0,50316948243744,[(87, 24730085364),(31, -4864353341352)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,823090599574,0,6588846477486,[(95, 43728101766258),(63, -5675078898244)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,8243361788,0,884915812984,[(63, 28851766258)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,818968918680,0,7370720268120,[(191, -6485804455136),(127, 32973447152)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6250993361788,0,50012068575198,[(95, 5732782430760)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,4121680894,0,37095128046,[(351, 49974973447152),(127, 6551751349440)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 37095128046),(255, 7370720268120)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(20, 75, 301117110097721),(19, 39, 228768990392383),(18, 14, -538205023160620),(17, 36, -194444519940776),(16, 11, -27455608669955),(15, 25, -96469398443125),(14, 14, -618463977191260),(13, 3, -124963771654683),(12, 11, -27772978098793),(11, 11, -440066509037797),(10, 3, -112802888301303),(9, 8, -194077257941384),(8, 2, -48552287932498),(7, 3, -72828431898747),(6, 1, -24288509008931),(5, 3, -72828431898747),(4, 1, -24288509008931),(3, 2, -48577018017862),(2, 1, -24296752370719),(1, 1, -24296752370719),(0, 1, -24300874051613)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,4,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01344

namespace NOTTKernel.R01344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01344

namespace NOTTKernel.R01344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01344

namespace NOTTKernel.R01344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01344

namespace NOTTKernel.R01344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01344

namespace NOTTKernel.R01344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01344

namespace NOTTKernel.R01344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01344
