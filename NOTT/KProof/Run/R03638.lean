import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,5],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000242977623,[],[[44531061270900000,0,1,2],[49108020943100000,0,3,4],[431517726563800000,0,4,5],[443653761487900000,0,5,6],[28414963700000,4,1,2],[98559472600000,4,3,4],[7305812570000,7,4,5],[3092481227210000000,1,6],[68056009100000,4,5,6],[347110890000000,1,0],[347110890000000,1,1],[347110890000000,1,2],[347110890000000,1,3],[347110890000000,1,4],[347110890000000,1,5]]⟩
def wire : List Int := (([7,2,-5818245497732,29,0,0,0,309477075342,0,0,1,1,0,309534801644,0,1,0,-57726302,2,1,1,309368659270,0,1,0,108416072,3,2,1,309426385572,0,2,2,-115452604,1,216832144,5,2,1,309813098874,0,1,1,444754018249,7,3,1,309776434099] ++ ([0,2,5,109994325,3,-1050145581,9,2,1,308442744533,0,1,1,2184114222,11,3,1,308334328461,0,2,9,325248216,3,3276171333,13,3,1,308721041763,0,2,9,444475721019,5,3276171333,15,4,1,308684376988,0,3,13,146659100,11,-1400194108,7,4368228444,23,4] ++ [1,309743399212,0,1,7,491212348979,31,5,1,308651342101,0,2,23,5460285555,15,165174435,34,2,1,309334424573,0,1,2,4315245735032,35,3,1,309392150875,0,2,34,-173178906,3,4315279969729,39,4,1,309742199402,0,2,35,-1400194108,7,4315314204426,43,4,1,308300093764])) ++ (([0,2,35,4368228444,11,4315314204426,47,5,1,308650142291,0,3,43,-1750242635,39,5460285555,15,4315348439123,55,5,1,309709164515,0,2,39,491245383866,23,171173485,63,6,1,308617107404,0,3,55,6552342666,47,198209322,31,205408182,69,3,1,1195991470,0,1,5,5362388937091] ++ [71,4,1,1159326695,0,2,69,146659100,7,5671006044495,77,4,1,103934359,0,2,69,4368228444,13,5671006044495,79,5,1,67269584,0,3,77,183323875,71,5460285555,15,5979623151899,87,5,1,1126291808,0,2,71,491245383866,23,5979623151899,95,6,1,34234697,0,3]) ++ ([87,6552342666,79,198209322,31,6288240259303,103,5,1,1125091998,0,2,71,4315348439123,39,1543085537020,111,6,1,33034887,0,3,103,6552342666,79,4315382673820,47,1851702644424,119,6,1,1092057111,0,3,103,491278418753,87,205408182,55,1851702644424,127,7,1,0,0,4,119,7644399777] ++ [111,231244209,95,239642879,63,2160319751828])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127],29,127,-5818245497732,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,309477075342,0,2161741776473,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨1,309534801644,0,2161799502775,[(0, -57726302)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] [⟨2,309368659270,0,2162450859066,[(0, 108416072)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,309426385572,0,2162566311670,[(2, -115452604),(1, 216832144)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,309813098874,0,2164113164878,[(1, 444754018249)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,309776434099,0,2165058562889,[(5, 109994325),(3, -1050145581)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,308442744533,0,2159615388553,[(1, 2184114222)],[9,11,13,15,31,43,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,308334328461,0,2159290140337,[(9, 325248216),(3, 3276171333)],[11,15,31,43,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,308721041763,0,2160836993545,[(9, 444475721019),(5, 3276171333)],[13,15,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,308684376988,0,2160690334445,[(13, 146659100),(11, -1400194108),(7, 4368228444)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,309743399212,0,1859518217686,[(7, 491212348979)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,308651342101,0,2160525160010,[(23, 5460285555),(15, 165174435)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,309334424573,0,1548295750881,[(2, 4315245735032)],[34,35,39,43,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,309392150875,0,1548468929787,[(34, -173178906),(3, 4315279969729)],[35,39,43,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,309742199402,0,1549869123895,[(35, -1400194108),(7, 4315314204426)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,308300093764,0,1850183645998,[(35, 4368228444),(11, 4315314204426)],[43,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,308650142291,0,1851933888633,[(43, -1750242635),(39, 5460285555),(15, 4315348439123)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,309709164515,0,1859347044201,[(39, 491245383866),(23, 171173485)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,308617107404,0,2160319751828,[(55, 6552342666),(47, 198209322),(31, 205408182)],[63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,1195991470,0,4989404520,[(5, 5362388937091)],[69,71,77,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,1159326695,0,5898137756,[(69, 146659100),(7, 5671006044495)],[71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,103934359,0,621176076,[(69, 4368228444),(13, 5671006044495)],[77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,67269584,0,437852201,[(77, 183323875),(71, 5460285555),(15, 5979623151899)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1126291808,0,6791985545,[(71, 491245383866),(23, 5979623151899)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,34234697,0,239642879,[(87, 6552342666),(79, 198209322),(31, 6288240259303)],[95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1125091998,0,6783586875,[(71, 4315348439123),(39, 1543085537020)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,33034887,0,231244209,[(103, 6552342666),(79, 4315382673820),(47, 1851702644424)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1092057111,0,7644399777,[(103, 491278418753),(87, 205408182),(55, 1851702644424)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(119, 7644399777),(111, 231244209),(95, 239642879),(63, 2160319751828)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(28, 144, 110204353877819),(27, 26, 22697099244492),(26, 45, 94794511085716),(25, 10, 17931053163675),(24, 33, 16117129263421),(23, 7, 4355735704437),(22, 15, 3252628173750),(21, 3, 593303625495),(20, 4, -9873904885),(19, 1, -11160268694),(18, 40, -110034244387544),(17, 9, -21169235468240),(16, 20, -28219486674149),(15, 6, -8995376658704),(14, 6, -8578979910052),(13, 3, -4508843512230),(12, 1, -1502891346628),(11, 11, -60710717005591),(10, 3, -15538241381839),(9, 8, -45190177875897),(8, 2, -10741916423245),(7, 3, -17445580445084),(6, 1, -5816119109812),(5, 3, -17011878428776),(4, 1, -5373549205785),(3, 2, -11636338926154),(2, 1, -5818137081660),(1, 1, -5818303224034),(0, 1, -5818245497732)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [97,98,105,108,110,112,114,117,119,120,124,126]
def batchB000 : List Choice := [⟨2,134,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,81,[45,46,53,56,58,60,62,65,67,68,72,74]⟩]
def batchB002 : List Choice := [⟨5,93,[53,54,61,62,65,67,71,73,76,78,79,83,85,89,92]⟩]
def batchB003 : List Choice := [⟨7,46,[9,10,17,20,22,24,26,29,31,32,36,38,42,45]⟩]
def batchB004 : List Choice := [⟨9,72,[1,32,33,59,60,64,65,67,71]⟩,⟨11,22,[10,11,15,17,21]⟩]
def batchB006 : List Choice := [⟨13,27,[14,15,19,20,22,23,26]⟩,⟨15,17,[4,5,9,10,12,13,16]⟩]
def batchB008 : List Choice := [⟨23,82,(steps [(4,56,0,2222698547253106698767530685066709)])⟩]
def batchB009 : List Choice := [⟨31,15,[1,2,6,7,9,10,11,13,14]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,5,[1,2]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB006) (HAppend.hAppend batchB008 batchB009)))⟩
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 22, 112233873879539972500651403849171655839790998109314355763011738869764388475771776662004641851103630716606500418881134299987724157880248716870958561996558931492844302650814680461780637578274248494293749633931349528520638220925303114244982181808993613111493209476504119407208349410506473292107967200097849291379564206888887605871650218907074348556867608165418590670777139060289046075788345489441057899607962216292994223750298737242206357129976380109378280452199894099115402057172464870499234013381230754066272589061304304746079371161885250608246651372717939977944494871649173945746094789694173566923811478657080107566336809031340066125138631805964157639859415519551437359244463195579093213504846773671272281082243534297553549120938333476381894352924)] 14 702773047239878579841384362386490059158198274)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 22, 112233873879539972500651403849171655839790998109314355763011738869764388475771776662004641851103630716606500418881134299987724157880248716870958561996558931492844302650814680461780637578274248494293749633931349528520638220925303114244982181808993613111493209476504119407208349410506473292107967200097849291379564206888887605871650218907074348556867608165418590670777139060289046075788345489441057899607962216292994223750298737242206357129976380109378280452199894099115402057172464870499234013381230754066272589061304304746079371161885250608246651372717939977944494871649173945746094789694173566923811478657080107566336809031340066125138631805964157639859415519551437359244463195579093213504846773671272281082243534297553549120938333476381894352924)] 9 19505870453292400430494578711)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 134 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 38 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB006) (Sparse.both passB008 passB009)))
end NOTTKernel.R03638

namespace NOTTKernel.R03638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,5],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03638
