import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10536
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025666266699,[],[[50000000000000000,7,4,5],[2377730319518000000000,5,5,8],[13111348402410000000,32,8,200,1849,9245,3],[28518074110000000,1,0],[28518074110000000,1,1],[28518074110000000,1,2],[28518074110000000,1,3],[28518074110000000,1,4],[28518074110000000,1,5],[28518074110000000,1,6],[28518074110000000,1,7],[28518074110000000,1,8]]⟩
def wire : List Int := (([9,7,-21698870662288,22,0,0,0,2647935947181,0,0,1,1,0,2645084139770,0,1,0,2851807411,2,1,0,2645084139770,0,1,0,2851807411,3,2,1,2642232332359,0,2,2,5703614822,1,5703614822,5,2,1,2642232332359,0,1,1,5703614822,7,3,1,6259860844466] ++ [0,2,5,-10852885536321,3,-10852885536321,15,4,1,6257009037055,0,1,7,11407229644,31,5,1,11407229644,0,1,15,31228009037055,39,4,1,6501548398019,0,1,7,-966750214212,47,5,1,6498696590608,0,2,39,14259037055,15,-1208437767765,63,6,1,253094783197,0,2,47,37473610844466]) ++ ([31,-1450125321318,95,6,1,8555422233,0,1,31,17110844466,127,7,1,250242975786,0,2,95,-1691812874871,63,19962651877,159,6,1,8555422233,0,1,31,17110844466,191,7,1,250242975786,0,2,159,-1691812874871,63,19962651877,223,7,1,5703614822,0,2,159,19962651877,95,19962651877] ++ ([255,8,1,247391168375,0,3,223,-1933500428424,191,22814459288,127,22814459288,303,6,1,6251305422233,0,1,47,1484347010250,319,7,1,5703614822,0,2,303,43719212651877,63,1731738178625,383,8,1,2851807411,0,2,319,22814459288,127,1979129347000,447,8,1,2851807411,0,2,319,22814459288] ++ [191,1979129347000,511,9,1,0,0,3,447,25666266699,383,25666266699,255,2226520515375])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,303,319,383,447,511],22,511,-21698870662288,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2647935947181,0,20725179735905,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] [⟨1,2645084139770,0,20722327928494,[(0, 2851807411)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,2645084139770,0,20722327928494,[(0, 2851807411)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,2642232332359,0,20716624313672,[(2, 5703614822),(1, 5703614822)],[3,7,15,31,39,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2642232332359,0,20716624313672,[(1, 5703614822)],[5,7,15,31,39,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6259860844466,0,31569509849993,[(5, -10852885536321),(3, -10852885536321)],[7,15,31,39,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6257009037055,0,31558102620349,[(7, 11407229644)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,11407229644,0,330093583294,[(15, 31228009037055)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6501548398019,0,39268088786133,[(7, -966750214212)],[39,47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6498696590608,0,39253829749078,[(39, 14259037055),(15, -1208437767765)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,253094783197,0,1780218904612,[(47, 37473610844466),(31, -1450125321318)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,8555422233,0,312982738828,[(31, 17110844466)],[95,127,223,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,250242975786,0,2004795613699,[(95, -1691812874871),(63, 19962651877)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨13,8555422233,0,312982738828,[(31, 17110844466)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,250242975786,0,2004795613699,[(159, -1691812874871),(63, 19962651877)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,5703614822,0,293020086951,[(159, 19962651877),(95, 19962651877)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,247391168375,0,2226520515375,[(223, -1933500428424),(191, 22814459288),(127, 22814459288)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,6251305422233,0,43767693377864,[(47, 1484347010250)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,5703614822,0,48480725987,[(303, 43719212651877),(63, 1731738178625)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2851807411,0,25666266699,[(319, 22814459288),(127, 1979129347000)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,2851807411,0,25666266699,[(319, 22814459288),(191, 1979129347000)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 25666266699),(383, 25666266699),(255, 2226520515375)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(21, 84, 322119685499508),(20, 27, 130179536615706),(19, 27, 130179536615706),(18, 15, 99971397546018),(17, 6, -192801687742590),(16, 30, -6420981594900),(15, 6, -7600266080004),(14, 12, 6116370016368),(13, 3, -3860020995633),(12, 12, 6116370016368),(11, 3, -3860020995633),(10, 9, 14872165769721),(9, 6, -201707769804090),(8, 3, -100529852971764),(7, 3, -3911353529031),(6, 3, -97595380640196),(5, 3, -97629602329128),(4, 1, -21690315240055),(3, 2, -43380630480110),(2, 1, -21696018854877),(1, 1, -21696018854877),(0, 1, -21698870662288)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,20,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10536

namespace NOTTKernel.R10536
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10536

namespace NOTTKernel.R10536
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10536

namespace NOTTKernel.R10536
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10536

namespace NOTTKernel.R10536
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10536

namespace NOTTKernel.R10536
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10536

namespace NOTTKernel.R10536
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10536
