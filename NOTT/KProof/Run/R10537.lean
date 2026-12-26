import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10537
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020685064023,[],[[50000000000000000,8,4,5],[2142857142857000000000,5,5,8],[14285714285715000000,32,8,200,1849,9245,3],[22983404470000000,1,0],[22983404470000000,1,1],[22983404470000000,1,2],[22983404470000000,1,3],[22983404470000000,1,4],[22983404470000000,1,5],[22983404470000000,1,6],[22983404470000000,1,7],[22983404470000000,1,8]]⟩
def wire : List Int := (([9,7,-20730842731495,21,0,0,0,2877827921166,0,0,1,1,0,2875529580719,0,1,0,2298340447,2,1,0,2875529580719,0,1,0,2298340447,3,2,1,2873231240272,0,2,2,4596680894,1,4596680894,5,2,1,2873231240272,0,1,1,4596680894,7,3,1,5013790042682] ++ [0,2,5,-6421676407230,3,-6421676407230,15,4,1,5011491702235,0,1,7,9193361788,31,5,1,9193361788,0,1,15,25011491702235,39,4,1,5725777416521,0,1,7,-2847949495356,47,5,1,5723479076074,0,2,39,11491702235,15,-3559936869195,63,6,1,721180735627,0,2,47,30013790042682]) ++ ([31,-4271924243034,95,6,1,6895021341,0,1,31,13790042682,127,7,1,718882395180,0,2,95,-4983911616873,63,16088383129,159,6,1,6895021341,0,1,31,13790042682,191,7,1,718882395180,0,2,159,-4983911616873,63,16088383129,223,7,1,4596680894,0,2,159,16088383129,95,16088383129] ++ ([255,8,1,716584054733,0,3,223,-5695898990712,191,18386723576,127,18386723576,319,7,1,4596680894,0,1,63,5016088383131,383,8,1,2298340447,0,2,319,18386723576,127,5732672437864,447,8,1,2298340447,0,2,319,18386723576,191,5732672437864,511,9,1,0,0,3,447,20685064023] ++ [383,20685064023,255,6449256492597])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,319,383,447,511],21,511,-20730842731495,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2877827921166,0,19389139605830,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,319,383,447,511]⟩] [⟨1,2875529580719,0,19386841265383,[(0, 2298340447)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,2875529580719,0,19386841265383,[(0, 2298340447)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,319,383,447,511]⟩] [⟨3,2873231240272,0,19382244584489,[(2, 4596680894),(1, 4596680894)],[3,7,15,31,39,47,63,95,127,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2873231240272,0,19382244584489,[(1, 4596680894)],[5,7,15,31,39,47,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5013790042682,0,25803920991719,[(5, -6421676407230),(3, -6421676407230)],[7,15,31,39,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5011491702235,0,25794727629931,[(7, 9193361788)],[15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,9193361788,0,783235927696,[(15, 25011491702235)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5725777416521,0,35080441915647,[(7, -2847949495356)],[39,47,63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,5723479076074,0,35068950213412,[(39, 11491702235),(15, -3559936869195)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,721180735627,0,5055160170730,[(47, 30013790042682),(31, -4271924243034)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6895021341,0,769445885014,[(31, 13790042682)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,718882395180,0,5753357501887,[(95, -4983911616873),(63, 16088383129)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6895021341,0,769445885014,[(31, 13790042682)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,718882395180,0,5753357501887,[(159, -4983911616873),(63, 16088383129)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,4596680894,0,753357501885,[(159, 16088383129),(95, 16088383129)],[223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,716584054733,0,6449256492597,[(223, -5695898990712),(191, 18386723576),(127, 18386723576)],[255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,4596680894,0,39071787599,[(63, 5016088383131)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2298340447,0,20685064023,[(319, 18386723576),(127, 5732672437864)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,2298340447,0,20685064023,[(319, 18386723576),(191, 5732672437864)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 20685064023),(383, 20685064023),(255, 6449256492597)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,319,383,447]⟩
def initial : Sparse.Cells := [(20, 72, 164825946380724),(19, 21, 50675562302274),(18, 21, 50675562302274),(17, 9, 24001597209198),(16, 30, -130871645690700),(15, 6, -12570363765300),(14, 12, -42283584673476),(13, 3, -6333447032037),(12, 12, -42283584673476),(11, 3, -6333447032037),(10, 9, -21143198238981),(9, 6, -182035348605888),(8, 3, -89980720838220),(7, 3, -6374817160083),(6, 3, -81409292266788),(5, 3, -81436872352152),(4, 1, -20723947710154),(3, 2, -41447895420308),(2, 1, -20728544391048),(1, 1, -20728544391048),(0, 1, -20730842731495)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,5,[]⟩,⟨31,20,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10537

namespace NOTTKernel.R10537
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10537

namespace NOTTKernel.R10537
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10537

namespace NOTTKernel.R10537
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10537

namespace NOTTKernel.R10537
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10537

namespace NOTTKernel.R10537
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10537

namespace NOTTKernel.R10537
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10537
