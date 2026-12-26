import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,11,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨2520000000000,25215150678117120,[1,1,1,2,1,3,2,5,2,7,3,8,15],[[824789869962156000000,0,4,5],[536375585813508000000,15],[1934740577725200000000,1,4],[6724098942397200000000,1,5],[25251130195200000000,1,0],[25251130195200000000,1,1],[25251130195200000000,1,2],[25251130195200000000,1,3],[1,33,5,0,16091267574405240000000000],[1,34,5,1,16091267574405240000000000],[1,33,7,0,16091267574405240000000000],[1,34,7,1,5363755858135080000000000],[1,33,15,0,16091267574405240000000000],[1,34,15,1,3218253514881048000000000],[1,33,31,0,16091267574405240000000000],[1,34,31,1,2298752510629320000000000],[1,33,39,0,16091267574405240000000000],[1,34,39,1,5363755858135080000000000],[1,33,47,0,32182535148810480000000000],[1,34,47,1,4022816893601310000000000],[1,33,63,0,48273802723215720000000000],[1,34,63,1,3218253514881048000000000]]⟩
def wire : List Int := ([6,7,-1436026904798,13,0,0,0,347612858766,0,0,1,1,0,346610829790,0,1,0,1002028976,2,1,0,346610829790,0,1,0,1002028976,3,2,1,345608800814,0,2,2,2004057952,1,2004057952,5,2,1,345608800814,-6385423640637,1,1,2004057952,7,3,1,344606771838] ++ ([-2128474546879,2,5,3006086928,3,3006086928,11,3,1,344606771838,0,1,3,3006086928,15,4,1,343604742862,-1277084728128,2,11,4008115904,7,4008115904,27,4,1,267831352087,0,1,11,307101679004,31,5,1,266829323111,-912203377234,2,27,5010144880,15,383877098755,39,4,1,77777448727,-2128474546879,1] ++ [7,4340292966897,47,5,1,76775419751,-1596355910160,2,39,5010144880,15,4607122290008,63,6,1,0,-1277084728128,2,47,460652518506,31,1600975938666]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,27,31,39,47,63],13,63,-1436026904798,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,347612858766,0,1919099936406,[],[0,1,2,3,5,7,11,15,27,31,39,47,63]⟩] [⟨1,346610829790,0,1918097907430,[(0, 1002028976)],[1,3,5,7,11,15,27,31,39,47,63]⟩]) (HAppend.hAppend [⟨2,346610829790,0,1918097907430,[(0, 1002028976)],[2,3,7,11,15,27,31,39,47,63]⟩] (HAppend.hAppend [⟨3,345608800814,0,1916093849478,[(2, 2004057952),(1, 2004057952)],[3,7,11,15,27,31,39,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,345608800814,-6385423640637,1991867240253,[(1, 2004057952)],[5,7,15,31,39,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,344606771838,-2128474546879,1988861153325,[(5, 3006086928),(3, 3006086928)],[7,15,31,39,47,63]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,344606771838,0,1913087762550,[(3, 3006086928)],[11,15,27,31,47,63]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,343604742862,-1277084728128,1984853037421,[(11, 4008115904),(7, 4008115904)],[15,31,47,63]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨8,267831352087,0,1605986083546,[(11, 307101679004)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,266829323111,-912203377234,1600975938666,[(27, 5010144880),(15, 383877098755)],[31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,77777448727,-2128474546879,465662663386,[(7, 4340292966897)],[39,47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,76775419751,-1596355910160,460652518506,[(39, 5010144880),(15, 4607122290008)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,0,-1277084728128,0,[(47, 460652518506),(31, 1600975938666)],[63]⟩])))))).toArray,[3,5,7,11,15,27,31,39,47]⟩
def initial : Sparse.Cells := [(12, 15, 12940770918614),(11, 8, 11880596236075),(10, 3, 2345411067228),(9, 7, -13831877036169),(8, 2, -2245826103876),(7, 5, -13515456715830),(6, 2, -2860029461884),(5, 3, -10675467833463),(4, 1, -7818444458507),(3, 2, -2866041635740),(2, 1, -1435024875822),(1, 1, -1435024875822),(0, 1, -1436026904798)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩]
def hB001P00000_1 : List Nat := (steps [(16,50,0,308020978785868467943980661269738185428368446171969634767121)])
def hB001P00000_2 : List Nat := (steps [(128,55,0,625314145659732803276419431975294628846001442506650743639325138607842588003481459787878102362711505796354742960865)])
def batchB001 : List Choice := [⟨5,187,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,7,[6]⟩,⟨11,2,[]⟩,⟨15,2,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09776

namespace NOTTKernel.R09776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09776

namespace NOTTKernel.R09776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09776

namespace NOTTKernel.R09776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09776

namespace NOTTKernel.R09776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09776

namespace NOTTKernel.R09776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 7, 19193423403026939046429133583955808980816510948185932046784135220187250666469184888729778162029829472605272564829003486096065504423540998630339063905197168988621724072898770394629395874287289116482593579970155773599903756)] 4 266350901253)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 121 [(2251799813685248, 2, 29357606527299057498060138810349621415608546165966869329168039219212)] 1 31),(Sparse.frame 123 [(1125899906842624, 6, 12932269608272591408746846187500198008977933451297446594516690010384434778826179090742303590013957130020063277101498840484307014238252945741601464563783193023976123872160667143531865687226606932832268)] 2 63503),(Sparse.frame 124 [(562949953421312, 6, 6863686016979654101358895447050687724723756655013841157321052141776352591260533503029544143662450460615901220803375467692336070718315659647330876740969222962046580763979332867715760457760074788876)] 2 63503),(Sparse.frame 125 [(562949953421312, 7, 1168907718075795600172233976500174165632126163591975273177754963725080775793580928869845875193667701722727170165554465610831633684235726292572279518029684481463014303982753909874508192545511135061689076534814188169953007958560780)] 2 63503),(Sparse.frame 126 [(281474976710656, 7, 149960727473385476133748558808422019149107059469423115108719835370150108654485507643835333448490816563190252409475647849746355372569320939726797195694749225977389552063774244198513106908431643974650859465535429197482089279500)] 3 130054151),(Sparse.frame 127 [(140737488355328, 7, 19193423403026939046429133583955808980816510948185932046784135220187250666469184888729778162029829472605272564829003486096065504423540998630339063905197168988621724072898770394629395874287289116482593579970155773599903756)] 3 130054151)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 187 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 [] 91 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09776

namespace NOTTKernel.R09776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09776

namespace NOTTKernel.R09776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09776

namespace NOTTKernel.R09776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09776

namespace NOTTKernel.R09776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,11,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09776
