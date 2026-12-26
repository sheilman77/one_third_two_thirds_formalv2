import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,31,191],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008133236172,[],[[41326778517910000,7,4,5],[90041230024300000,4,6,7],[28484675124830000000,1,8],[2066338925895000000000,5,5,8],[53007102496000000000,5,7,8],[9036929080000000,1,0],[9036929080000000,1,1],[9036929080000000,1,2],[9036929080000000,1,3],[9036929080000000,1,4],[9036929080000000,1,5],[9036929080000000,1,6],[9036929080000000,1,7]]⟩
def wire : List Int := (([9,2,-27825516592971,29,0,0,0,2855697055744,0,0,1,1,0,2854793362836,0,1,0,903692908,2,1,1,5948309368794,0,1,0,-3092612313050,3,2,1,5947405675886,0,2,2,1807385816,1,-6185224626100,5,2,1,2853889669928,0,1,1,1807385816,7,3,1,5946501982978] ++ ([0,2,5,-9277836939150,3,2711078724,9,2,1,2853889669928,0,1,1,1807385816,11,3,1,5946501982978,0,2,9,-9277836939150,3,2711078724,13,3,1,2852985977020,0,2,9,2711078724,5,2711078724,15,4,1,6011148305528,0,3,13,-12632649314032,11,-258585290200,7,-258585290200,23,4] ++ [1,785743358217,0,1,7,20643034499044,31,5,1,968946798721,0,2,23,-916017202520,15,25211007534035,34,2,1,5947405675887,0,1,2,1807385814,35,3,1,5946501982979,0,2,34,2711078724,3,2711078721,39,4,1,5945598290071,0,2,35,3614771632,7,3614771628,43,4,1,5945598290071])) ++ ([0,2,35,3614771632,11,3614771628,47,5,1,6010244612621,0,3,43,-323231612750,39,-323231612750,15,4518464535,55,5,1,784839665310,0,2,39,25803793123805,23,4518464535,63,6,1,968043105814,0,3,55,-1099220643024,47,30253209040842,31,5422157442,79,5,1,5044282296920,0,1,15,4834330043040] ++ ([95,6,1,2080790113,0,2,79,30253209040842,31,5801196051648,111,6,1,5043378604013,0,2,79,5422157442,47,5801196051648,127,7,1,1177097206,0,3,111,35295410547649,95,6325850349,63,6768062060256,159,6,1,1696891185607,0,1,31,-4367666321316,191,7,1,1695987492700,0,2,159,6325850349] ++ [63,-5095610708202,223,7,1,730025176999,0,2,159,6768062060256,95,-5095610708202,255,8,1,729121484092,0,3,223,7229543256,191,7734928068864,127,-5823555095088,447,8,1,966866008608,0,1,191,5832971872736,511,9,1,0,0,2,447,8701794077472,255,6562093356828])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,159,191,223,255,447,511],29,511,-27825516592971,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2855697055744,0,16997951599835,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,2854793362836,0,16997047906927,[(0, 903692908)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,159,191,223,255,447,511]⟩] [⟨2,5948309368794,0,26277595924801,[(0, -3092612313050)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,5947405675886,0,26275788538985,[(2, 1807385816),(1, -6185224626100)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2853889669928,0,16995240521111,[(1, 1807385816)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5946501982978,0,26273077460261,[(5, -9277836939150),(3, 2711078724)],[7,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2853889669928,0,19127129462464,[(1, 1807385816)],[9,11,13,15,31,43,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5946501982978,0,31498482407572,[(9, -9277836939150),(3, 2711078724)],[11,15,31,43,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2852985977020,0,19124418383740,[(9, 2711078724),(5, 2711078724)],[13,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6011148305528,0,31757067697772,[(13, -12632649314032),(11, -258585290200),(7, -258585290200)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,785743358217,0,5630042961217,[(7, 20643034499044)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,968946798721,0,6546060163737,[(23, -916017202520),(15, 25211007534035)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,5947405675887,0,32217498653133,[(2, 1807385814)],[34,35,39,43,47,55,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,5946501982979,0,32214787574409,[(34, 2711078724),(3, 2711078721)],[35,39,43,47,55,63,111,127,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,5945598290071,0,32211172802777,[(35, 3614771632),(7, 3614771628)],[39,47,55,63,111,127,191,255,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5945598290071,0,37436577750088,[(35, 3614771632),(11, 3614771628)],[43,47,63,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6010244612621,0,37759809362838,[(43, -323231612750),(39, -323231612750),(15, 4518464535)],[47,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,784839665310,0,6407379678972,[(39, 25803793123805),(23, 4518464535)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,968043105814,0,7506600321996,[(55, -1099220643024),(47, 30253209040842),(31, 5422157442)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,5044282296920,0,30998073152931,[(15, 4834330043040)],[79,95,111,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2080790113,0,744864112089,[(79, 30253209040842),(31, 5801196051648)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5043378604013,0,36033948809389,[(79, 5422157442),(47, 5801196051648)],[111,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1177097206,0,738538261740,[(111, 35295410547649),(95, 6325850349),(63, 6768062060256)],[127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1696891185607,0,13337384960340,[(31, -4367666321316)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,1695987492700,0,14297021425692,[(159, 6325850349),(63, -5095610708202)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,730025176999,0,6569322900084,[(159, 6768062060256),(95, -5095610708202)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,729121484092,0,6562093356828,[(223, 7229543256),(191, 7734928068864),(127, -5823555095088)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨27,966866008608,0,8701794077472,[(191, 5832971872736)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 8701794077472),(255, 6562093356828)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(28, 219, 172291300437137),(27, 51, -383491284847765),(26, 168, -990440596613274),(25, 30, -267702589224076),(24, 51, -680972850357301),(23, 11, -175696354639885),(22, 87, 70185918431015),(21, 28, -817768284935684),(20, 19, -69638313791169),(19, 8, -247825117580624),(18, 40, -301521651743175),(17, 9, -83089999751696),(16, 20, -686010465647556),(15, 6, -197834038042946),(14, 6, -197834038042946),(13, 3, -95834347330409),(12, 1, -30916321520207),(11, 11, -127652025105409),(10, 3, -40092275845185),(9, 8, -286499757924944),(8, 2, -55640188871046),(7, 3, -102021379342317),(6, 1, -27822805514247),(5, 3, -102021379342317),(4, 1, -27822805514247),(3, 2, -64926159046368),(2, 1, -30918128906021),(1, 1, -27824612900063),(0, 1, -27825516592971)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,24,[]⟩,⟨7,13,[]⟩,⟨9,9,[]⟩,⟨11,3,[]⟩,⟨13,13,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,49,[]⟩,⟨31,15,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨79,5,[]⟩,⟨95,5,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R03792

namespace NOTTKernel.R03792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03792

namespace NOTTKernel.R03792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03792

namespace NOTTKernel.R03792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03792

namespace NOTTKernel.R03792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03792

namespace NOTTKernel.R03792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03792

namespace NOTTKernel.R03792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R03792

namespace NOTTKernel.R03792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,31,191],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03792
