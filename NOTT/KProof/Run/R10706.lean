import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014399109046,[],[[33861147314570000,8,5,6],[330694263427200000,3,6,7,6],[1653471317136000000000,5,7,8],[8267356585680000000,32,8,200,1849,9245,3],[15999010050000000,1,0],[15999010050000000,1,1],[15999010050000000,1,2],[15999010050000000,1,3],[15999010050000000,1,4],[15999010050000000,1,5],[15999010050000000,1,6],[15999010050000000,1,7],[15999010050000000,1,8]]⟩
def wire : List Int := ([9,7,-9979523370484,16,0,0,0,1667870426180,0,0,1,1,0,1666270525175,0,1,0,1599901005,2,1,0,1666270525175,0,1,0,1599901005,3,2,1,1664670624170,0,2,2,3199802010,1,3199802010,5,2,1,1664670624170,0,1,1,3199802010,7,3,1,1663070723165] ++ ([0,2,5,4799703015,3,4799703015,15,4,1,1969016487148,0,1,7,-1223783055932,31,5,1,1967416586143,0,1,15,7999505025,63,6,1,233173270817,0,1,31,10405459891956,79,5,1,1739043018341,0,1,15,1149867344035,95,6,1,1737443117336,0,2,79,9599406030,31,1379840812842] ++ [127,7,1,3199802010,0,2,95,12139703207282,63,1609814281649,191,7,1,231573369812,0,1,63,11199307035,255,8,1,1599901005,0,2,191,1839787750456,127,12799208040,447,8,1,229973468807,0,1,191,12799208040,511,9,1,0,0,2,447,2069761219263,255,14399109045]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,191,255,447,511],16,511,-9979523370484,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1667870426180,0,10836288345813,[],[0,1,2,3,5,7,15,31,63,79,95,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,1666270525175,0,10834688444808,[(0, 1599901005)],[1,3,5,7,15,31,63,79,95,127,191,255,447,511]⟩] [⟨2,1666270525175,0,10834688444808,[(0, 1599901005)],[2,3,7,15,31,63,79,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1664670624170,0,10831488642798,[(2, 3199802010),(1, 3199802010)],[3,7,15,31,63,79,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1664670624170,0,10831488642798,[(1, 3199802010)],[5,7,15,31,63,79,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1663070723165,0,10826688939783,[(5, 4799703015),(3, 4799703015)],[7,15,31,63,79,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1969016487148,0,12050471995715,[(7, -1223783055932)],[15,31,63,79,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1967416586143,0,12042472490690,[(15, 7999505025)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,233173270817,0,1637012598734,[(31, 10405459891956)],[63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1739043018341,0,12176500930397,[(15, 1149867344035)],[79,95,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1737443117336,0,12166901524367,[(79, 9599406030),(31, 1379840812842)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,3199802010,0,27198317085,[(95, 12139703207282),(63, 1609814281649)],[127,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,231573369812,0,1854186859501,[(63, 11199307035)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,1599901005,0,14399109045,[(191, 1839787750456),(127, 12799208040)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨14,229973468807,0,2069761219263,[(191, 12799208040)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(447, 2069761219263),(255, 14399109045)],[511]⟩])))))).toArray,[3,5,7,15,31,63,79,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(15, 15, 23247335115861),(14, 3, -2268747324990),(13, 12, 19134009474522),(12, 3, -2307144949110),(11, 9, 15806598299904),(10, 6, -59520320918520),(9, 3, -30131519029053),(8, 3, -2340742870215),(7, 3, -33557122546083),(6, 3, -33581121061158),(5, 3, -29909771893362),(4, 1, -9974723667469),(3, 2, -19949447334938),(2, 1, -9977923469479),(1, 1, -9977923469479),(0, 1, -9979523370484)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10706

namespace NOTTKernel.R10706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10706

namespace NOTTKernel.R10706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10706

namespace NOTTKernel.R10706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10706

namespace NOTTKernel.R10706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10706

namespace NOTTKernel.R10706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10706

namespace NOTTKernel.R10706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10706
