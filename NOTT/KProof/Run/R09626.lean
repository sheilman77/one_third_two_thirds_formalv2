import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨143640000000000,1436569991615099880,[1,1,1,2,1,3,2,5,1,4,9,5,14,5,19,5,24],[[44146078953746112000000,0,3,4],[32700799224987012000000,0,4,5],[21379639945101480000000,15],[265632688113861600000000,1,7],[212489519054400000000,1,0],[212489519054400000000,1,1],[212489519054400000000,1,2],[212489519054400000000,1,3],[212489519054400000000,1,4],[212489519054400000000,1,5],[212489519054400000000,1,6],[1,33,5,0,641389198353044400000000000],[1,34,5,1,641389198353044400000000000],[1,33,7,0,641389198353044400000000000],[1,34,7,1,213796399451014800000000000],[1,33,15,0,641389198353044400000000000],[1,34,15,1,128277839670608880000000000],[1,33,21,0,641389198353044400000000000],[1,34,21,1,641389198353044400000000000],[1,33,23,0,1282778396706088800000000000],[1,34,23,1,320694599176522200000000000],[1,33,31,0,1924167595059133200000000000],[1,34,31,1,213796399451014800000000000],[1,33,47,0,641389198353044400000000000],[1,34,47,1,128277839670608880000000000],[1,33,63,0,2565556793412177600000000000],[1,34,63,1,183254056672298400000000000],[1,33,111,0,641389198353044400000000000],[1,34,111,1,128277839670608880000000000],[1,33,127,0,3206945991765222000000000000],[1,34,127,1,168786631145538000000000000],[1,33,239,0,641389198353044400000000000],[1,34,239,1,128277839670608880000000000],[1,33,255,0,3848335190118266400000000000],[1,34,255,1,160347299588261100000000000]]⟩
def wire : List Int := (([8,7,-2036629374108,17,0,0,0,185964992166,0,0,1,1,0,185817060170,0,1,0,147931996,2,1,0,185817060170,0,1,0,147931996,3,2,1,185669128174,0,2,2,295863992,1,295863992,5,2,1,185669128174,-4465254792210,1,1,295863992,7,3,1,185521196178] ++ [-1488418264070,2,5,443795988,3,443795988,11,3,1,185521196178,0,1,3,443795988,15,4,1,185373264182,-893050958442,2,11,591727984,7,591727984,21,3,1,185521196178,-4465254792210,1,5,3073827181796,23,4,1,185373264182,-2232627396105,2,21,591727984,7,3073975113792,31,5,1,185225332186,-1488418264070,2]) ++ ([23,739659980,15,739659980,47,5,1,185225332186,-893050958442,1,15,2277319945763,63,6,1,185077400190,-1275787083489,2,47,887591976,31,887591976,111,6,1,185077400190,-893050958442,1,47,887591976,127,7,1,184929468194,-1175067050582,2,111,1035523972,63,1035523972,239,7,1,147931996,-893050958442,1,111,1294506277358] ++ [255,8,1,0,-1116313698053,2,239,1183455968,127,1479435745552]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,239,255],17,255,-2036629374108,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,185964992166,0,1483577841440,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,239,255]⟩] (HAppend.hAppend [⟨1,185817060170,0,1483429909444,[(0, 147931996)],[1,3,5,7,11,15,21,23,31,47,63,111,127,239,255]⟩] [⟨2,185817060170,0,1483429909444,[(0, 147931996)],[2,3,7,11,15,23,31,47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,185669128174,0,1483134045452,[(2, 295863992),(1, 295863992)],[3,7,11,15,23,31,47,63,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,185669128174,-4465254792210,1483134045452,[(1, 295863992)],[5,7,15,21,23,31,47,63,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,185521196178,-1488418264070,1482690249464,[(5, 443795988),(3, 443795988)],[7,15,23,31,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,185521196178,0,1482690249464,[(3, 443795988)],[11,15,31,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,185373264182,-893050958442,1482098521480,[(11, 591727984),(7, 591727984)],[15,31,47,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,185521196178,-4465254792210,1482690249464,[(5, 3073827181796)],[21,23,31,63,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,185373264182,-2232627396105,1482098521480,[(21, 591727984),(7, 3073975113792)],[23,31,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,185225332186,-1488418264070,1481358861500,[(23, 739659980),(15, 739659980)],[31,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,185225332186,-893050958442,1296577325302,[(15, 2277319945763)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,185077400190,-1275787083489,1480471269524,[(47, 887591976),(31, 887591976)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,185077400190,-893050958442,1295689733326,[(47, 887591976)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,184929468194,-1175067050582,1479435745552,[(111, 1035523972),(63, 1035523972)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨15,147931996,-893050958442,1183455968,[(111, 1294506277358)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,-1116313698053,0,[(239, 1183455968),(127, 1479435745552)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,239]⟩
def initial : Sparse.Cells := [(16, 24, 5453564611683),(15, 5, 3222564012535),(14, 19, -25884195846176),(13, 5, -3249967374255),(12, 14, -22653903427387),(11, 5, -3254405334135),(10, 9, -19411924380910),(9, 4, -4777576257780),(8, 1, -3427613188534),(7, 5, -14641005062950),(6, 2, -4071483564264),(5, 3, -10572480138606),(4, 1, -6501440370330),(3, 2, -4072371156240),(2, 1, -2036481442112),(1, 1, -2036481442112),(0, 1, -2036629374108)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,17,[]⟩,⟨5,65,[]⟩,⟨7,8,[]⟩]
def batchB003 : List Choice := [⟨11,10,[]⟩,⟨15,6,[]⟩,⟨21,6,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R09626

namespace NOTTKernel.R09626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09626

namespace NOTTKernel.R09626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09626

namespace NOTTKernel.R09626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09626

namespace NOTTKernel.R09626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09626

namespace NOTTKernel.R09626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09626

namespace NOTTKernel.R09626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R09626

namespace NOTTKernel.R09626
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09626
