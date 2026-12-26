import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,11,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001879953102,[],[[646377243314300000,0,0,1],[51327267317700000,0,2,3],[273001427269600000,0,4,5],[2932539465010000000,1,5],[3133255170000000,1,0],[3133255170000000,1,1],[3133255170000000,1,2],[3133255170000000,1,3],[3133255170000000,1,4]]⟩
def wire : List Int := ([6,1,-5404425267298,13,0,0,0,294820574086,0,0,1,1,1,294507248569,0,1,0,313325517,2,1,1,294507248569,0,1,0,6464085758660,3,2,1,294193923052,0,2,2,626651034,1,626651034,5,2,1,294193923052,0,1,1,626651034,7,3,1,293880597535] ++ ([0,2,5,939976551,3,939976551,11,3,1,293880597535,0,1,3,514212649728,15,4,1,293567272018,0,2,11,1253302068,7,1253302068,27,4,1,293567272018,0,1,11,1253302068,31,5,1,293253946501,0,2,27,1566627585,15,1566627585,39,4,1,626651034,0,1] ++ [7,3903030058700,47,5,1,313325517,0,2,39,1566627585,15,4196284005201,63,6,1,0,0,2,47,1879953102,31,1759523679006]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,27,31,39,47,63],13,63,-5404425267298,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,294820574086,0,1764223561761,[],[0,1,2,3,5,7,11,15,27,31,39,47,63]⟩] [⟨1,294507248569,0,1763910236244,[(0, 313325517)],[1,3,5,7,11,15,27,31,39,47,63]⟩]) (HAppend.hAppend [⟨2,294507248569,0,1763910236244,[(0, 6464085758660)],[2,3,7,11,15,27,31,39,47,63]⟩] (HAppend.hAppend [⟨3,294193923052,0,1763283585210,[(2, 626651034),(1, 626651034)],[3,7,11,15,27,31,39,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,294193923052,0,1763283585210,[(1, 626651034)],[5,7,15,31,39,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,293880597535,0,1762343608659,[(5, 939976551),(3, 939976551)],[7,15,31,39,47,63]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,293880597535,0,1762343608659,[(3, 514212649728)],[11,15,27,31,47,63]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,293567272018,0,1761090306591,[(11, 1253302068),(7, 1253302068)],[15,31,47,63]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨8,293567272018,0,1761090306591,[(11, 1253302068)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,293253946501,0,1759523679006,[(27, 1566627585),(15, 1566627585)],[31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,626651034,0,3446580687,[(7, 3903030058700)],[39,47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,313325517,0,1879953102,[(39, 1566627585),(15, 4196284005201)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,0,0,0,[(47, 1879953102),(31, 1759523679006)],[63]⟩])))))).toArray,[1,2,3,5,7,11,15,27,31,39,47]⟩
def initial : Sparse.Cells := [(12, 15, 5877012405609),(11, 8, 9898976727415),(10, 3, 1965226666655),(9, 7, -16353669699664),(8, 2, -3312266244759),(7, 5, -13052369848000),(6, 2, -3314772848895),(5, 3, -9743863509445),(4, 1, -5403485290747),(3, 2, -4343198148351),(2, 1, 1059660491362),(1, 1, -5404111941781),(0, 1, -5404425267298)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,3,31,34,43,54,62,65,67,79,82,84,85,96]
def hB000P00000_2 : List Nat := [98,101,104,105,107,113,123,126,127,129,141,144,146,147,148,159,161,167,172,173,175,181,182,187,188,190]
def hB000P00000_3 : List Nat := [196,197,207,210,211]
def batchB000 : List Choice := [⟨1,212,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨2,3,[]⟩,⟨3,6,[]⟩,⟨5,64,[1,2,3,14,15,17,23,24,29,30,32,38,39,44,45,47,48,51,56,57,62,63]⟩,⟨7,7,[6]⟩,⟨11,4,[]⟩,⟨15,3,[2]⟩,⟨27,2,[]⟩]
def batchB008 : List Choice := [⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB008))⟩
end NOTTKernel.R07390

namespace NOTTKernel.R07390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07390

namespace NOTTKernel.R07390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07390

namespace NOTTKernel.R07390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07390

namespace NOTTKernel.R07390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 11, 74521639740973057119925238277052956121477533031037042857850360465197694799145098843198759290307543766374767878992898777145663640708662888292202394065101522212263030399373962954022855473651824831261121425667402740490719118918369548672251307268725419470138991904760817458088571201664152862404102332384049240569437672442871293751532401057585323699010355212)] 8 4686580339992178165028865)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(1125899906842624, 2, 5494091863550394097610076312505884793407721364857223708201539268620)] 1 31),(Sparse.frame 125 [(1125899906842624, 7, 19149314722968034807942637106061442231083677626510921721870757228113472321640931297841447279906980498568345522087105059861628502489351852995508701857258592444319097054262335622373711978342337616800615016690969057558689070606566547468)] 3 130054151),(Sparse.frame 126 [(562949953421312, 11, 147275358896821036455913925363510789714773670469259835823723073701334121224095965274330619262339755177792712692373993990777908340671545097878676133164198604306819510660102226898159812661623264947241013694571369949718124160125008813726705463110563090024540982333259127444049748361612164155523888880641706543263622774027283858026807423149372781223257884828200972)] 5 545589758547975),(Sparse.frame 127 [(281474976710656, 11, 74521639740973057119925238277052956121477533031037042857850360465197694799145098843198759290307543766374767878992898777145663640708662888292202394065101522212263030399373962954022855473651824831261121425667402740490719118918369548672251307268725419470138991904760817458088571201664152862404102332384049240569437672442871293751532401057585323699010355212)] 7 2288369306636805744643)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 125 [(281474976710656, 6, 304865528715882915487938471923872644454737972378088633210354924975396495036252254065194815831471855288978834844938167854591327405723663458113973582277636975953666962077750499375551600026103820)] 2 63503),(Sparse.frame 126 [(281474976710656, 6, 3318125736596079227322123450504932063066743517706408973441179748701527014048288153259099176733980586824147501323125337524080454202660249254833808661825135543896459011811051038214889712347119628)] 2 63503),(Sparse.frame 127 [(281474976710656, 11, 74521639740973057119925238277052956121477533031037042857850360465197694799145098843198759290307543766374767878992898777145663640708662888292202394065101522212263030399373962954022855473651824831261121425667402740490719118918369548672251307268725419470138991904760817458088571201664152862404102332384049240569437672442871293751532401057585323699010355212)] 4 266401249291)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 212 :=
  Sparse.segment view sB000P00000_2 192 hB000P00000_3 [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07390

namespace NOTTKernel.R07390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R07390

namespace NOTTKernel.R07390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07390

namespace NOTTKernel.R07390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07390

namespace NOTTKernel.R07390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB008))
end NOTTKernel.R07390

namespace NOTTKernel.R07390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,11,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07390
