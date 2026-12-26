import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020776622472,[],[[214285714285700000,2,6,7],[285714285714300000000,26,8,20,177],[23085136080000000,1,0],[23085136080000000,1,1],[23085136080000000,1,2],[23085136080000000,1,3],[23085136080000000,1,4],[23085136080000000,1,5],[23085136080000000,1,6],[23085136080000000,1,7],[23085136080000000,1,8]]⟩
def wire : List Int := ([9,1,-47855067900374,15,0,0,0,5735062336758,0,0,1,1,1,5732753823150,0,1,0,2308513608,2,1,1,5732753823150,0,1,0,2308513608,3,2,1,5730445309542,0,2,2,4617027216,1,4617027216,5,2,1,5730445309542,0,1,1,4617027216,7,3,1,5728136795934] ++ ([0,2,5,6925540824,3,6925540824,15,4,1,5725828282326,0,1,7,9234054432,31,5,1,5723519768718,0,1,15,11542568040,63,6,1,5721211255110,0,1,31,13851081648,95,6,1,1435496969396,0,1,31,25728136795932,127,7,1,1433188455788,0,2,95,16159595256,63,30016159595254] ++ [191,7,1,10004617027216,0,1,63,-29983840404742,255,8,1,5716594227894,0,2,191,34304182394576,127,-34267246176848,447,8,1,4288022799322,0,1,191,45732753823152,511,9,1,0,0,2,447,38592205193898,255,51449348051046]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,447,511],15,511,-47855067900374,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5735062336758,0,42961025969506,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,5732753823150,0,42958717455898,[(0, 2308513608)],[1,3,5,7,15,31,63,95,127,191,255,447,511]⟩] [⟨2,5732753823150,0,42958717455898,[(0, 2308513608)],[2,3,7,15,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend [⟨3,5730445309542,0,42954100428682,[(2, 4617027216),(1, 4617027216)],[3,7,15,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5730445309542,0,42954100428682,[(1, 4617027216)],[5,7,15,31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5728136795934,0,42947174887858,[(5, 6925540824),(3, 6925540824)],[7,15,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5725828282326,0,42937940833426,[(7, 9234054432)],[15,31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5723519768718,0,42926398265386,[(15, 11542568040)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5721211255110,0,47198261469452,[(31, 13851081648)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,1435496969396,0,17198261469454,[(31, 25728136795932)],[95,127,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,1433188455788,0,17182101874198,[(95, 16159595256),(63, 30016159595254)],[127,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,10004617027216,0,84324959017050,[(63, -29983840404742)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,5716594227894,0,51449348051046,[(191, 34304182394576),(127, -34267246176848)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨13,4288022799322,0,38592205193898,[(191, 45732753823152)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(447, 38592205193898),(255, 51449348051046)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(14, 12, 26985782543862),(13, 3, -96173027088588),(12, 9, -455661938408658),(11, 3, -233371288558044),(10, 6, -119599719973254),(9, 3, -66276910200966),(8, 3, -143419767343818),(7, 3, -143461320588762),(6, 3, -143495948292882),(5, 3, -143523650456178),(4, 1, -47848142359550),(3, 2, -95696284719100),(2, 1, -47852759386766),(1, 1, -47852759386766),(0, 1, -47855067900374)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,3,[]⟩,⟨31,2,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08001

namespace NOTTKernel.R08001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08001

namespace NOTTKernel.R08001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08001

namespace NOTTKernel.R08001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08001

namespace NOTTKernel.R08001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08001

namespace NOTTKernel.R08001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08001

namespace NOTTKernel.R08001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08001
