import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,1,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002575467908,[],[[145188571374300000,0,3,4],[491631844459500000,0,4,5],[333487463582300000,0,5,6],[2972891298250000000,1,6],[3679239870000000,1,0],[3679239870000000,1,1],[3679239870000000,1,2],[3679239870000000,1,3],[3679239870000000,1,4],[3679239870000000,1,5]]⟩
def wire : List Int := (([7,3,-5733983192413,24,0,0,0,299496673747,0,0,1,1,1,299128749760,0,1,0,367923987,2,1,1,299128749760,0,1,0,367923987,3,2,1,298760825773,0,2,2,735847974,1,735847974,5,2,1,298760825773,0,1,1,735847974,7,3,1,298392901786] ++ [0,2,5,1103771961,3,1103771961,11,3,1,298392901786,0,1,3,1103771961,15,4,1,298024977799,0,2,11,1471695948,7,1471695948,21,3,1,298392901786,0,1,5,1452989485704,23,4,1,298024977799,0,2,21,1471695948,7,1453357409691,31,5,1,297657053812,0,2]) ++ ([23,1839619935,15,1839619935,33,2,1,298760825773,0,1,1,4917054292569,35,3,1,298392901786,0,2,33,1103771961,3,4917422216556,37,3,1,298392901786,0,2,33,1103771961,5,4917422216556,39,4,1,298024977799,0,3,37,1471695948,35,1471695948,7,4917790140543,43,4,1,298024977799] ++ ([0,2,35,1471695948,11,4917790140543,47,5,1,297657053812,0,3,43,1839619935,39,1839619935,15,4918158064530,53,4,1,298024977799,0,2,37,1453357409691,21,1471695948,55,5,1,297657053812,0,3,53,1839619935,39,1453725333678,23,1839619935,63,6,1,297289129825,0,3,55,2207543922] ++ [47,2207543922,31,2207543922,87,5,1,735847974,0,1,23,4821320284948,95,6,1,367923987,0,2,87,2207543922,31,5118609414773,119,6,1,367923987,0,2,87,2207543922,55,1783734778950,127,7,1,0,0,3,119,2575467909,95,2575467909,63,2081023908775])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,87,95,119,127],24,127,-5733983192413,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,299496673747,0,2088750312502,[],[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,87,95,119,127]⟩] [⟨1,299128749760,0,2088382388515,[(0, 367923987)],[1,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,299128749760,0,2088382388515,[(0, 367923987)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨3,298760825773,0,2087646540541,[(2, 735847974),(1, 735847974)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,298760825773,0,2087646540541,[(1, 735847974)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,298392901786,0,2086542768580,[(5, 1103771961),(3, 1103771961)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,298392901786,0,2086542768580,[(3, 1103771961)],[11,15,31,43,47,63,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,298024977799,0,2085071072632,[(11, 1471695948),(7, 1471695948)],[15,31,47,63,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,298392901786,0,1789621562742,[(5, 1452989485704)],[21,23,31,53,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,298024977799,0,1788149866794,[(21, 1471695948),(7, 1453357409691)],[23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,297657053812,0,2083231452697,[(23, 1839619935),(15, 1839619935)],[31,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,298760825773,0,2087646540541,[(1, 4917054292569)],[33,35,37,39,43,47,53,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,298392901786,0,2086542768580,[(33, 1103771961),(3, 4917422216556)],[35,39,43,47,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,298392901786,0,2086542768580,[(33, 1103771961),(5, 4917422216556)],[37,39,47,53,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,298024977799,0,2085071072632,[(37, 1471695948),(35, 1471695948),(7, 4917790140543)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,298024977799,0,2085071072632,[(35, 1471695948),(11, 4917790140543)],[43,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,297657053812,0,2083231452697,[(43, 1839619935),(39, 1839619935),(15, 4918158064530)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,298024977799,0,1788149866794,[(37, 1453357409691),(21, 1471695948)],[53,55,63,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,297657053812,0,1786310246859,[(53, 1839619935),(39, 1453725333678),(23, 1839619935)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,297289129825,0,2081023908775,[(55, 2207543922),(47, 2207543922),(31, 2207543922)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,735847974,0,4783011831,[(23, 4821320284948)],[87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,367923987,0,2575467909,[(87, 2207543922),(31, 5118609414773)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨22,367923987,0,2575467909,[(87, 2207543922),(55, 1783734778950)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 2575467909),(95, 2575467909),(63, 2081023908775)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(23, 74, 28675631188845),(22, 19, 13950965207505),(21, 13, 2499286954737),(20, 4, 2171608184592),(19, 42, -75260040115035),(18, 15, -14985494837025),(17, 3, -3002617827210),(16, 18, -14618625984234),(15, 5, -4069927539740),(14, 8, -6511884063584),(13, 2, -1630914407792),(12, 3, -2446371611688),(11, 1, -816560975857),(10, 9, -45748636138500),(9, 4, -17113672955200),(8, 1, -4279889934748),(7, 5, -28651519762715),(6, 2, -11463551296982),(5, 3, -17195326945473),(4, 1, -5732879420452),(3, 2, -11465758840904),(2, 1, -5733615268426),(1, 1, -5733615268426),(0, 1, -5733983192413)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [114,119]
def batchB000 : List Choice := [⟨1,122,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,96,[88,93]⟩]
def batchB002 : List Choice := [⟨3,52,[44,49]⟩]
def batchB003 : List Choice := [⟨5,48,[40,45]⟩,⟨7,15,[9,12]⟩,⟨11,15,[13,14]⟩,⟨15,6,[4,5]⟩]
def batchB007 : List Choice := [⟨21,19,[1,12,17]⟩,⟨23,8,[1,6]⟩,⟨31,5,[1]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 22, 12587461048230780723024126971320485802077870472498597666967497178301190234749785955310100361378956953922438974169400503858567447257291425205166859405295268654255049033829794823358726278761740477052149772482647195103759645494320526616175430735459837154405314737022477982077252513844631942453506215823374733522793400447625374727813711578139443115412511250991167176971818039742557316831323589749289988580905358424583121066552838874546271527471202744524025536924792969103010950266255304795894384488288104975928228660873119726039098232140147454435048182325480254538943252806407565722523209233094172875706080680225552738544311099251971376899024772521165648092320695640291953008649236937562261802489904037531028794792179298849778202398629911)] 9 9597512516260216910429296641)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 8, 5469213212290681375724988456666936126364162043519031448972157145351932233209991242381093224846650269272697454117002318425361558193577825517526881125553618930575476057555726709197313349046450006718650172685110235898825765547206020052862538216400791601969624068120599)] 3 130054155),(Sparse.frame 127 [(1125899906842624, 22, 12587461048230780723024126971320485802077870472498597666967497178301190234749785955310100361378956953922438974169400503858567447257291425205166859405295268654255049033829794823358726278761740477052149772482647195103759645494320526616175430735459837154405314737022477982077252513844631942453506215823374733522793400447625374727813711578139443115412511250991167176971818039742557316831323589749289988580905358424583121066552838874546271527471202744524025536924792969103010950266255304795894384488288104975928228660873119726039098232140147454435048182325480254538943252806407565722523209233094172875706080680225552738544311099251971376899024772521165648092320695640291953008649236937562261802489904037531028794792179298849778202398629911)] 4 266384484367)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 122 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 26 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R06806

namespace NOTTKernel.R06806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,1,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06806
