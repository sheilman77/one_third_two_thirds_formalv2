import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨166320000000000,1663660728611038080,[1,1,1,2,1,3,2,5,1,4,9,3,8,7,24,2,7,16,15,55,55],[[40737460814964144000000,0,3,4],[34177208937700752000000,0,4,5],[48785246910438192000000,0,5,6],[13403584560482424000000,15],[241508876308761600000000,1,7],[575910763797600000000,1,0],[575910763797600000000,1,1],[575910763797600000000,1,2],[575910763797600000000,1,3],[575910763797600000000,1,4],[575910763797600000000,1,5],[575910763797600000000,1,6],[1,33,5,0,402107536814472720000000000],[1,34,5,1,402107536814472720000000000],[1,33,7,0,402107536814472720000000000],[1,34,7,1,134035845604824240000000000],[1,33,15,0,402107536814472720000000000],[1,34,15,1,80421507362894544000000000],[1,33,21,0,402107536814472720000000000],[1,34,21,1,402107536814472720000000000],[1,33,23,0,804215073628945440000000000],[1,34,23,1,201053768407236360000000000],[1,33,31,0,1206322610443418160000000000],[1,34,31,1,134035845604824240000000000],[1,33,39,0,402107536814472720000000000],[1,34,39,1,134035845604824240000000000],[1,33,47,0,804215073628945440000000000],[1,34,47,1,100526884203618180000000000],[1,33,55,0,1206322610443418160000000000],[1,34,55,1,172331801491916880000000000],[1,33,63,0,3216860294515781760000000000],[1,34,63,1,134035845604824240000000000],[1,33,79,0,402107536814472720000000000],[1,34,79,1,57443933830638960000000000],[1,33,95,0,1608430147257890880000000000],[1,34,95,1,100526884203618180000000000],[1,33,111,0,1206322610443418160000000000],[1,34,111,1,80421507362894544000000000],[1,33,127,0,6031613052217090800000000000],[1,34,127,1,109665691858492560000000000],[1,33,255,0,6031613052217090800000000000],[1,34,255,1,109665691858492560000000000]]⟩
def wire : List Int := (([8,7,-3049896478083,21,0,0,0,147631223939,0,0,1,1,0,147284957246,0,1,0,346266693,2,1,0,147284957246,0,1,0,346266693,3,2,1,146938690553,0,2,2,692533386,1,692533386,5,2,1,146938690553,-2417673982771,1,1,692533386,7,3,1,146592423860] ++ [-805891327591,2,5,1038800079,3,1038800079,11,3,1,146592423860,0,1,3,1038800079,15,4,1,146246157167,-483534796555,2,11,1385066772,7,1385066772,21,3,1,146592423860,-2417673982771,1,5,2450381080921,23,4,1,146246157167,-1208836991386,2,21,1385066772,7,2450727347614,31,5,1,145899890474,-805891327591,2]) ++ ([23,1731333465,15,1731333465,39,4,1,146246157167,-805891327591,1,7,2056291809058,47,5,1,145899890474,-604418495693,2,39,1731333465,15,2056638075751,55,5,1,145899890474,-1036145992617,2,39,2451073614307,23,1731333465,63,6,1,145553623781,-805891327591,3,55,2077600158,47,2077600158,31,2077600158,75,4,1,146246157167] ++ ([0,1,11,2934600970478,79,5,1,145899890474,-345381997539,2,75,1731333465,15,2934947237171,95,6,1,145553623781,-604418495693,2,79,2077600158,31,2935293503864,111,6,1,145553623781,-483534796555,2,79,2056984342444,47,2077600158,127,7,1,145207357088,-659365631665,3,111,2423866851,95,2423866851,63,2423866851,255,8] ++ [1,0,-659365631665,1,127,1161658856704])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,255],21,255,-3049896478083,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,147631223939,0,1171354324108,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,255]⟩] [⟨1,147284957246,0,1171008057415,[(0, 346266693)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,147284957246,0,1171008057415,[(0, 346266693)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] [⟨3,146938690553,0,1170315524029,[(2, 692533386),(1, 692533386)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,146938690553,-2417673982771,1170315524029,[(1, 692533386)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,146592423860,-805891327591,1169276723950,[(5, 1038800079),(3, 1038800079)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,146592423860,0,1169276723950,[(3, 1038800079)],[11,15,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,146246157167,-483534796555,1167891657178,[(11, 1385066772),(7, 1385066772)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,146592423860,-2417673982771,1169276723950,[(5, 2450381080921)],[21,23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,146246157167,-1208836991386,1167891657178,[(21, 1385066772),(7, 2450727347614)],[23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,145899890474,-805891327591,1166160323713,[(23, 1731333465),(15, 1731333465)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,146246157167,-805891327591,1167891657178,[(7, 2056291809058)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,145899890474,-604418495693,1166160323713,[(39, 1731333465),(15, 2056638075751)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,145899890474,-1036145992617,1166160323713,[(39, 2451073614307),(23, 1731333465)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,145553623781,-805891327591,1164082723555,[(55, 2077600158),(47, 2077600158),(31, 2077600158)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨15,146246157167,0,1167891657178,[(11, 2934600970478)],[75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,145899890474,-345381997539,1166160323713,[(75, 1731333465),(15, 2934947237171)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,145553623781,-604418495693,1164082723555,[(79, 2077600158),(31, 2935293503864)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,145553623781,-483534796555,1164082723555,[(79, 2056984342444),(47, 2077600158)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,145207357088,-659365631665,1161658856704,[(111, 2423866851),(95, 2423866851),(63, 2423866851)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,-659365631665,0,[(127, 1161658856704)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127]⟩
def initial : Sparse.Cells := [(20, 55, 18046747087104),(19, 55, -45844490031616),(18, 15, -1536282651043),(17, 16, -1623870388904),(16, 7, -3198080000647),(15, 2, -226435814894),(14, 24, -42817649668496),(13, 7, -5255823099383),(12, 8, -12753713848760),(11, 3, -5392255189374),(10, 9, -24857975124143),(9, 4, -7223714086788),(8, 1, -3016150579854),(7, 5, -17649843038540),(6, 2, -6095637755850),(5, 3, -11561130616548),(4, 1, -5466531660775),(3, 2, -6097715356008),(2, 1, -3049550211390),(1, 1, -3049550211390),(0, 1, -3049896478083)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,69,[]⟩]
def batchB001 : List Choice := [⟨5,110,[]⟩]
def batchB002 : List Choice := [⟨7,34,[]⟩,⟨11,29,[]⟩,⟨15,14,[]⟩]
def batchB005 : List Choice := [⟨21,18,[]⟩,⟨23,10,[]⟩,⟨31,6,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R08475

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08475

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08475

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08475

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08475

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 15, 28872309342115487187400402386122606050418192287722747069201723962433713493840960808193343715034529955810063646542596098236223712188466721158580001275769715211144737028121501151983448107636144769680717078459153878645486535965829507898298123145294136088948525889213223239982035971661596474696368664329361316493541213106728836764612499040312755272380665346505082081557016578847396900541632491291428344554444047786322412700840114656428518347252715323995748199054492102873155414473021223945392148)] 10 39948022688047399734879423838213)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 15, 28872309342115487187400402386122606050418192287722747069201723962433713493840960808193343715034529955810063646542596098236223712188466721158580001275769715211144737028121501151983448107636144769680717078459153878645486535965829507898298123145294136088948525889213223239982035971661596474696368664329361316493541213106728836764612499040312755272380665346505082081557016578847396900541632491291428344554444047786322412700840114656428518347252715323995748199054492102873155414473021223945392148)] 5 1108780364412959)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 110 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08475

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08475

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08475

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08475

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R08475

namespace NOTTKernel.R08475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08475
