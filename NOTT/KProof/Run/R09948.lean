import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,7,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002651728618,[],[[447674651105100000,0,1,2],[210025332620900000,0,3,4],[233754261001500000,0,4,5],[67321884097200000,0,5,6],[96029961800000,7,4,5],[2259435321470000000,1,6],[1770710018000000,7,5,6],[3788183740000000,1,0],[3788183740000000,1,1],[3788183740000000,1,2],[3788183740000000,1,3],[3788183740000000,1,4],[3788183740000000,1,5]]⟩
def wire : List Int := (([7,7,-5037179781999,23,0,0,0,228216442389,0,0,1,1,0,227837624015,0,1,0,378818374,2,1,0,227837624015,0,1,0,378818374,3,2,1,271469803139,0,2,2,-87264358248,1,-87264358248,5,2,1,227458805641,0,1,1,4477504147799,7,3,1,273477809466] ++ [0,2,5,-138057011475,3,-6024018981,13,3,1,227079987267,0,1,5,1136455122,15,4,1,273098991092,0,2,13,-184076015300,7,1515273496,23,4,1,261109170212,0,1,7,2149727883225,31,5,1,260730351838,0,2,23,1894091870,15,61843196270,39,4,1,61619987975,0,1]) ++ ([7,3184973895979,47,5,1,61241169601,0,2,39,1894091870,15,3396831717470,55,5,1,49251348721,0,2,39,2162096522479,23,1059289107455,63,6,1,48872530347,0,3,55,2272910244,47,74211835524,31,1271146928946,67,3,1,222597272792,0,1,3,819836432013,71,4,1,224605279119,0,2] ++ ([67,-8032025308,7,868708962360,79,5,1,224226460745,0,2,71,1894091870,15,917581492707,87,5,1,212236639865,0,2,71,2162096522479,23,917581492707,95,6,1,211857821491,0,3,87,2272910244,79,74211835524,31,966454023054,103,5,1,12747457628,0,2,71,3396831717470,39,244362651735,111,6] ++ [1,12368639254,0,3,103,2272910244,79,3608689538961,47,293235182082,119,6,1,378818374,0,3,103,2174465161733,87,1271146928946,55,293235182082,127,7,1,0,0,4,119,2651728618,111,86580474778,95,1483004750437,63,342107712429])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,39,47,55,63,67,71,79,87,95,103,111,119,127],23,127,-5037179781999,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,228216442389,0,1583703552286,[],[0,1,2,3,5,7,13,15,23,31,39,47,55,63,67,71,79,87,95,103,111,119,127]⟩] [⟨1,227837624015,0,1583324733912,[(0, 378818374)],[1,3,5,7,13,15,23,31,39,47,55,63,67,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,227837624015,0,1583324733912,[(0, 378818374)],[2,3,7,15,23,31,39,47,55,63,67,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,271469803139,0,1670589092160,[(2, -87264358248),(1, -87264358248)],[3,7,15,23,31,39,47,55,63,67,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,227458805641,0,1492158277467,[(1, 4477504147799)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,273477809466,0,1676613111141,[(5, -138057011475),(3, -6024018981)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,227079987267,0,1491021822345,[(5, 1136455122)],[13,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,273098991092,0,1675097837645,[(13, -184076015300),(7, 1515273496)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,261109170212,0,1355176018155,[(7, 2149727883225)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,260730351838,0,1613254641375,[(23, 1894091870),(15, 61843196270)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,61619987975,0,333216036757,[(7, 3184973895979)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,61241169601,0,379815656860,[(39, 1894091870),(15, 3396831717470)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,49251348721,0,295886910700,[(39, 2162096522479),(23, 1059289107455)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,48872530347,0,342107712429,[(55, 2272910244),(47, 74211835524),(31, 1271146928946)],[63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,222597272792,0,1551078652523,[(3, 819836432013)],[67,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,224605279119,0,1559110677831,[(67, -8032025308),(7, 868708962360)],[71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,224226460745,0,1557216585961,[(71, 1894091870),(15, 917581492707)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,212236639865,0,1273798657564,[(71, 2162096522479),(23, 917581492707)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,211857821491,0,1483004750437,[(87, 2272910244),(79, 74211835524),(31, 966454023054)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,12747457628,0,88853385022,[(71, 3396831717470),(39, 244362651735)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,12368639254,0,86580474778,[(103, 2272910244),(79, 3608689538961),(47, 293235182082)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,378818374,0,2651728618,[(103, 2174465161733),(87, 1271146928946),(55, 293235182082)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 2651728618),(111, 86580474778),(95, 1483004750437),(63, 342107712429)],[127]⟩]))))))).toArray,[3,5,7,13,15,23,31,39,47,55,63,67,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(22, 90, 34774618819521),(21, 22, 24495164075455),(20, 24, 9391564849674),(19, 8, -661291730782),(18, 24, -41411652207818),(17, 8, -7921049221083),(16, 9, -24991354086612),(15, 5, -16975927452265),(14, 2, -8608457779720),(13, 20, -2270995581126),(12, 6, 3753197209396),(11, 7, 495175259893),(10, 3, -1402610821072),(9, 7, -15950516863169),(8, 3, -4508348859334),(7, 4, -11695223064525),(6, 1, -558160360704),(5, 3, -10957532509009),(4, 1, -559296815826),(3, 2, -10248130643746),(2, 1, -5036800963625),(1, 1, -5036800963625),(0, 1, -5037179781999)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,37,41,46,48,74,78,82,85,89]
def hB000P00000_2 : List Nat := [112,114,117]
def batchB000 : List Choice := [⟨3,119,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,12,[]⟩,⟨7,18,[]⟩,⟨13,7,[]⟩,⟨15,5,[2]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,25,[19,21,24]⟩,⟨71,8,[4]⟩,⟨79,3,[2]⟩]
def batchB014 : List Choice := [⟨87,0,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB014))⟩
end NOTTKernel.R09948

namespace NOTTKernel.R09948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09948

namespace NOTTKernel.R09948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09948

namespace NOTTKernel.R09948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09948

namespace NOTTKernel.R09948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 18, 14401767297290930158239228560304740923533933466876188088860254051631636255613738141934562190661407265309607127335058728623735113145815092538979954127950305081897070775833686710711257914999994877360081710287957264255994961489693823062816674608892396857535199571101744869443188929095343456342616282176972657499535121087286546545920528454926629967366734999799479015362711570378433933077596554839735643068453509722327186884761487196988229124109835979290971705038673389524050704575283155359676285249388250378988533562065351190156320966917479894082033141159727603252201335807702377478548245938198)] 12 273944339349344031840009239468640843779)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 9, 64649591488817494902550309514062994306720658906844148223715779421313431365289111371402047330601326986995439229981284730008858837437747822066504624942352011608705360258480979169078830910502318690620118662469118143898846657563025889485205405683043541343317698856826214011538474949427207610990614)] 5 1672005330024515),(Sparse.frame 127 [(562949953421312, 18, 14401767297290930158239228560304740923533933466876188088860254051631636255613738141934562190661407265309607127335058728623735113145815092538979954127950305081897070775833686710711257914999994877360081710287957264255994961489693823062816674608892396857535199571101744869443188929095343456342616282176972657499535121087286546545920528454926629967366734999799479015362711570378433933077596554839735643068453509722327186884761487196988229124109835979290971705038673389524050704575283155359676285249388250378988533562065351190156320966917479894082033141159727603252201335807702377478548245938198)] 5 1812811571427399)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 119 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 23 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09948

namespace NOTTKernel.R09948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09948

namespace NOTTKernel.R09948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09948

namespace NOTTKernel.R09948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09948

namespace NOTTKernel.R09948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB014))
end NOTTKernel.R09948

namespace NOTTKernel.R09948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,7,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09948
