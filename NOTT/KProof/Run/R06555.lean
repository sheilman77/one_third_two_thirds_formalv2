import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,63,383],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040844846570,[],[[50000000000000000,7,7,8],[1038805497736000000000,5,8,9],[3961194502264000000,27,10450],[40844846570000000,1,0],[40844846570000000,1,1],[40844846570000000,1,2],[40844846570000000,1,3],[40844846570000000,1,4],[40844846570000000,1,5],[40844846570000000,1,6],[40844846570000000,1,7],[40844846570000000,1,8],[40844846570000000,1,9]]⟩
def wire : List Int := (([10,6,-40008928206170,24,0,0,0,4002039348834,-23767167013584,0,1,1,0,3997954864177,-23767167013584,1,0,4084484657,2,1,1,3997954864177,0,1,0,4084484657,3,2,1,3993870379520,0,2,2,8168969314,1,8168969314,5,2,1,3993870379520,-23767167013584,1,1,8168969314,7,3,1,3989785894863] ++ [0,2,5,12253453971,3,12253453971,9,2,1,3993870379520,-23767167013584,1,1,8168969314,11,3,1,3989785894863,0,2,9,12253453971,3,12253453971,13,3,1,3989785894863,-23767167013584,2,9,12253453971,5,12253453971,15,4,1,3985701410206,0,3,13,16337938628,11,16337938628,7,16337938628,23,4]) ++ ([1,3985701410206,0,1,7,16337938628,31,5,1,3981616925549,0,2,23,20422423285,15,20422423285,63,6,1,6259087938628,0,1,31,-13664826078474,87,5,1,3981616925549,0,1,23,20422423285,95,6,1,3977532440892,0,2,87,24506907942,31,24506907942,127,7,1,6255003453971,0,2] ++ ([95,-15942297091553,63,28591392599,191,7,1,12253453971,0,1,63,43727841392599,255,8,1,8168969314,0,2,191,32675877256,127,49974675877256,319,7,1,9177392458499,0,1,63,-20428131639097,383,8,1,9173307973842,0,2,319,32675877256,127,-23346436158968,447,8,1,2930557973842,0,2,319,49974675877256] ++ [191,-23346436158968,511,9,1,2926473489185,0,3,447,36760361913,383,56221510361913,255,-26264740678839,895,9,1,6246834484657,0,1,383,26338261402665,1023,10,1,0,0,2,895,62468344846570,511,29264734891850])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,895,1023],24,1023,-40008928206170,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4002039348834,-23767167013584,33156952674247,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,895,1023]⟩] [⟨1,3997954864177,-23767167013584,33152868189590,[(0, 4084484657)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend [⟨2,3997954864177,0,33152868189590,[(0, 4084484657)],[2,3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511,895,1023]⟩] (HAppend.hAppend [⟨3,3993870379520,0,33144699220276,[(2, 8168969314),(1, 8168969314)],[3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3993870379520,-23767167013584,33144699220276,[(1, 8168969314)],[5,7,13,15,23,31,63,87,95,127,191,255,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3989785894863,0,33132445766305,[(5, 12253453971),(3, 12253453971)],[7,15,23,31,63,87,95,127,191,255,319,383,447,511,895,1023]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3993870379520,-23767167013584,33144699220276,[(1, 8168969314)],[9,11,13,15,31,63,95,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3989785894863,0,33132445766305,[(9, 12253453971),(3, 12253453971)],[11,15,31,63,95,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3989785894863,-23767167013584,33132445766305,[(9, 12253453971),(5, 12253453971)],[13,15,31,63,95,127,191,255,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3985701410206,0,33116107827677,[(13, 16337938628),(11, 16337938628),(7, 16337938628)],[15,31,63,95,127,191,255,319,383,447,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3985701410206,0,33116107827677,[(7, 16337938628)],[23,31,63,87,95,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,3981616925549,0,33095685404392,[(23, 20422423285),(15, 20422423285)],[31,63,95,127,191,255,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6259087938628,0,46760511482866,[(31, -13664826078474)],[63,127,191,255,319,383,447,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,3981616925549,0,37056879906656,[(23, 20422423285)],[87,95,127,255,383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3977532440892,0,37032372998714,[(87, 24506907942),(31, 24506907942)],[95,127,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6255003453971,0,52974670090267,[(95, -15942297091553),(63, 28591392599)],[127,255,383,511,895,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,12253453971,0,3032670090267,[(63, 43727841392599)],[191,255,447,511,1023]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,8168969314,0,2999994213011,[(191, 32675877256),(127, 49974675877256)],[255,511,1023]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,9177392458499,0,79276171131019,[(63, -20428131639097)],[319,383,447,511,895,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,9173307973842,0,85486245253763,[(319, 32675877256),(127, -23346436158968)],[383,511,895,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,2930557973842,0,29301495253763,[(319, 49974675877256),(191, -23346436158968)],[447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨21,2926473489185,0,29264734891850,[(447, 36760361913),(383, 56221510361913),(255, -26264740678839)],[511,1023]⟩] (List.replicate 383 (default : Site)))) (HAppend.hAppend [⟨22,6246834484657,0,62468344846570,[(383, 26338261402665)],[895,1023]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(895, 62468344846570),(511, 29264734891850)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,895]⟩
def initial : Sparse.Cells := [(23, 130, 627789249357146),(22, 36, -1821110031544244),(21, 94, -2550846213409030),(20, 22, -630267270135668),(19, 36, -2769287442040184),(18, 11, -814446805192746),(17, 36, -230543937785928),(16, 11, -108731101844090),(15, 25, -1371539167523054),(14, 14, -558924156397222),(13, 3, -119842982808945),(12, 11, -589737357162679),(11, 11, -439424270299465),(10, 3, -119904250078800),(9, 8, -319744666876800),(8, 2, -127503176623624),(7, 3, -119953263894684),(6, 1, -63763841765783),(5, 3, -119953263894684),(4, 1, -63763841765783),(3, 2, -79993349504398),(2, 1, -40004843721513),(1, 1, -63772010735097),(0, 1, -63776095219754)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,56,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,46,[]⟩,⟨11,7,[]⟩,⟨13,17,[]⟩,⟨15,6,[]⟩,⟨23,6,[]⟩,⟨31,5,[]⟩]
def batchB010 : List Choice := [⟨63,6,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,2,[]⟩,⟨191,4,[]⟩,⟨255,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩,⟨511,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB010))⟩
end NOTTKernel.R06555

namespace NOTTKernel.R06555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06555

namespace NOTTKernel.R06555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06555

namespace NOTTKernel.R06555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06555

namespace NOTTKernel.R06555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06555

namespace NOTTKernel.R06555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06555

namespace NOTTKernel.R06555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06555

namespace NOTTKernel.R06555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB010))
end NOTTKernel.R06555

namespace NOTTKernel.R06555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,63,383],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06555
