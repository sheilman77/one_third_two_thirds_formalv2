import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002065904693,[],[[405387372833300000,0,6,7],[27800215297220000,7,7,8],[15830523709720000000,32,8,200,1849,9245,3],[2295449660000000,1,0],[2295449660000000,1,1],[2295449660000000,1,2],[2295449660000000,1,3],[2295449660000000,1,4],[2295449660000000,1,5],[2295449660000000,1,6],[2295449660000000,1,7],[2295449660000000,1,8]]⟩
def wire : List Int := (([9,7,-29131312509005,19,0,0,0,3168170646637,0,0,1,1,0,3167941101671,0,1,0,229544966,2,1,0,3167941101671,0,1,0,229544966,3,2,1,3167711556705,0,2,2,459089932,1,459089932,5,2,1,3167711556705,0,1,1,459089932,7,3,1,3167482011739] ++ [0,2,5,688634898,3,688634898,15,4,1,3167252466773,0,1,7,918179864,31,5,1,3857997273020,0,1,15,-3453724031235,63,6,1,3857767728054,0,1,31,1377269796,95,6,1,3857767728054,0,1,31,1377269796,127,7,1,3857538183088,0,2,95,1606814762,63,1606814762]) ++ ([191,7,1,386542302154,0,1,63,28352451709633,255,8,1,386312757188,0,2,191,1836359728,127,27769803407200,287,6,1,3471684515832,0,1,31,2317876543128,319,7,1,3471454970866,0,2,287,1606814762,63,2704189300316,351,7,1,3471454970866,0,2,287,1606814762,95,2704189300316,383,8] ++ [1,3471225425900,0,3,351,1836359728,319,1836359728,127,3090502057504,447,8,1,229544966,0,2,319,31823677135533,191,3090502057504,511,9,1,0,0,3,447,2065904694,383,31241028833100,255,3476814814692]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,287,319,351,383,447,511],19,511,-29131312509005,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3168170646637,0,27798173724875,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨1,3167941101671,0,27797944179909,[(0, 229544966)],[1,3,5,7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,3167941101671,0,27797944179909,[(0, 229544966)],[2,3,7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨3,3167711556705,0,27797485089977,[(2, 459089932),(1, 459089932)],[3,7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3167711556705,0,27797485089977,[(1, 459089932)],[5,7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3167482011739,0,27796796455079,[(5, 688634898),(3, 688634898)],[7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3167252466773,0,27795878275215,[(7, 918179864)],[15,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,3857997273020,0,31249602306450,[(15, -3453724031235)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,3857767728054,0,31248225036654,[(31, 1377269796)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨9,3857767728054,0,31248225036654,[(31, 1377269796)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3857538183088,0,31246618221892,[(95, 1606814762),(63, 1606814762)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,386542302154,0,3092567962198,[(63, 28352451709633)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,386312757188,0,3476814814692,[(191, 1836359728),(127, 27769803407200)],[255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,3471684515832,0,31244472007590,[(31, 2317876543128)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3471454970866,0,31242865192828,[(287, 1606814762),(63, 2704189300316)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,3471454970866,0,31242865192828,[(287, 1606814762),(95, 2704189300316)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,3471225425900,0,31241028833100,[(351, 1836359728),(319, 1836359728),(127, 3090502057504)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,229544966,0,2065904694,[(319, 31823677135533),(191, 3090502057504)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 2065904694),(383, 31241028833100),(255, 3476814814692)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(18, 36, 21456945622536),(17, 9, 7105535892783),(16, 18, -537756086893320),(15, 6, -180421296759474),(14, 6, -180421296759474),(13, 3, -90794593642356),(12, 9, -41540948847201),(11, 3, -12686736333453),(10, 6, -195478542036132),(9, 3, -97744091462352),(8, 3, -97744091462352),(7, 3, -97748223271740),(6, 3, -87387051178035),(5, 3, -87389805717627),(4, 1, -29130623874107),(3, 2, -58261247748214),(2, 1, -29131082964039),(1, 1, -29131082964039),(0, 1, -29131312509005)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,5,[1,4]⟩,⟨255,2,[1]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10743

namespace NOTTKernel.R10743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10743

namespace NOTTKernel.R10743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10743

namespace NOTTKernel.R10743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10743

namespace NOTTKernel.R10743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10743

namespace NOTTKernel.R10743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10743

namespace NOTTKernel.R10743
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10743
