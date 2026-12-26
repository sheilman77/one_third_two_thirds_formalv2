import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,1,2],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009393385068,[],[[460365091547600000,0,3,4],[515776004957700000,0,4,5],[2401545991250000000,1,5],[15655641780000000,1,0],[15655641780000000,1,1],[15655641780000000,1,2],[15655641780000000,1,3],[15655641780000000,1,4]]⟩
def wire : List Int := (([6,3,-5059049997688,19,0,0,0,247982420015,0,0,1,1,1,246416855837,0,1,0,1565564178,2,1,1,246416855837,0,1,0,1565564178,3,2,1,244851291659,0,2,2,3131128356,1,3131128356,5,2,1,244851291659,0,1,1,3131128356,7,3,1,243285727481] ++ [0,2,5,4696692534,3,4696692534,15,4,1,241720163303,0,1,7,6262256712,17,2,1,244851291659,0,1,1,4606782043832,19,3,1,243285727481,0,2,17,4696692534,3,4608347608010,21,3,1,243285727481,0,2,17,4696692534,5,4608347608010,23,4,1,241720163303,0,3]) ++ ([21,6262256712,19,6262256712,7,4609913172188,31,5,1,240154599125,0,2,23,7827820890,15,7827820890,34,2,1,6262256712,0,1,2,5638069247827,35,3,1,4696692534,0,2,34,4696692534,3,5878223846952,39,4,1,3131128356,0,2,35,6262256712,7,6118378446077,47,5,1,1565564178] ++ [0,2,39,7827820890,15,6358533045202,51,4,1,3131128356,0,2,35,4609913172188,19,960618396500,55,5,1,1565564178,0,3,51,7827820890,39,4611478736366,23,1200772995625,63,6,1,0,0,3,55,9393385068,47,9393385068,31,1440927594750]))
def view : Image := ⟨[0,1,2,3,5,7,15,17,19,21,23,31,34,35,39,47,51,55,63],19,63,-5059049997688,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,247982420015,0,1464411057420,[],[0,1,2,3,5,7,15,17,19,21,23,31,34,35,39,47,51,55,63]⟩] [⟨1,246416855837,0,1462845493242,[(0, 1565564178)],[1,3,5,7,15,17,19,21,23,31,35,39,47,51,55,63]⟩]) (HAppend.hAppend [⟨2,246416855837,0,1462845493242,[(0, 1565564178)],[2,3,7,15,19,23,31,34,35,39,47,51,55,63]⟩] [⟨3,244851291659,0,1459714364886,[(2, 3131128356),(1, 3131128356)],[3,7,15,19,23,31,35,39,47,51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,244851291659,0,1459714364886,[(1, 3131128356)],[5,7,15,21,23,31,39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,243285727481,0,1455017672352,[(5, 4696692534),(3, 4696692534)],[7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,241720163303,0,1448755415640,[(7, 6262256712)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,244851291659,0,982536294992,[(1, 4606782043832)],[17,19,21,23,31,51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,243285727481,0,977839602458,[(17, 4696692534),(3, 4608347608010)],[19,23,31,51,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,243285727481,0,1216428637405,[(17, 4696692534),(5, 4608347608010)],[21,23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,241720163303,0,1210166380693,[(21, 6262256712),(19, 6262256712),(7, 4609913172188)],[23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,240154599125,0,1440927594750,[(23, 7827820890),(15, 7827820890)],[31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6262256712,0,28180155204,[(2, 5638069247827)],[34,35,39,47,51,55,63]⟩]) (HAppend.hAppend [⟨13,4696692534,0,23483462670,[(34, 4696692534),(3, 5878223846952)],[35,39,47,51,55,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3131128356,0,17221205958,[(35, 6262256712),(7, 6118378446077)],[39,47,55,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1565564178,0,9393385068,[(39, 7827820890),(15, 6358533045202)],[47,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,3131128356,0,17221205958,[(35, 4609913172188),(19, 960618396500)],[51,55,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨17,1565564178,0,9393385068,[(51, 7827820890),(39, 4611478736366),(23, 1200772995625)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,0,0,0,[(55, 9393385068),(47, 9393385068),(31, 1440927594750)],[63]⟩]))))))).toArray,[1,2,3,5,7,15,17,19,21,23,31,34,35,39,47,51,55]⟩
def initial : Sparse.Cells := [(18, 40, 63879595853121),(17, 20, 56868650851113),(16, 6, 17606600205079),(15, 9, 9450357854176),(14, 6, 5457974860954),(13, 3, 2233022590447),(12, 1, 580584814317),(11, 11, -18562024561390),(10, 8, -3517947523456),(9, 2, -892011394288),(8, 3, -1338017091432),(7, 1, -450702389678),(6, 3, -15130183067724),(5, 3, -15148969837860),(4, 1, -5054353305154),(3, 2, -10108706610308),(2, 1, -5057484433510),(1, 1, -5057484433510),(0, 1, -5059049997688)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,33,34,38,46,47,51,59,60,69,70,71,77,78,86,87,96]
def hB000P00000_2 : List Nat := [97,98,105,115,116,117,124,128,129,130,134,136,139,140,141,142,146,147,149,150,152,153,155]
def batchB000 : List Choice := [⟨1,156,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def hB001P00000_1 : List Nat := [1,2,31,32,37,50,51,56,60,61,67,68,69,73,75,78,79,89,90]
def hB001P00000_2 : List Nat := [100,101,102,106,108,111,115,116,117,121,123,125,129,130,131,132,136,137,139,140,142,143,145,146]
def batchB001 : List Choice := [⟨2,150,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,69,[1,2,10,11,20,21,22,26,28,31,35,36,37,41,43,45,49,50,51,52,56,57,59,60,62,63,65]⟩]
def batchB003 : List Choice := [⟨5,60,[1,11,12,13,17,19,22,26,27,28,32,34,36,40,41,42,43,47,48,50,51,53,54,56]⟩]
def batchB004 : List Choice := [⟨7,40,[1,5,6,7,11,13,15,19,20,21,22,26,27,29,30,31,33,34,36,37]⟩,⟨15,30,[1,2,3,4,8,9,10,11,13,14,15,16,18,19,20,21,23,24,25,27,28,29]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB004)))⟩
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 36395188150122908460072248069127500549865163062734512358764079677464732585481562520828741292263939915729201736569226429634239743215175097094788703288625412888304525549411816654761470264190188863541349259368593734839071145256707452673780051166057647484708389400586817995761867398302898688084617699252038292815924376053020705117825235698388163092937076912297912141495711953288028069437138378370477289113334094466992859243936407624705107336478929232587896867445534322492396155036499253838443781245911417471505891026822019758366317731858)] 5 263942941186049)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 4, 125496585551507944587117953213811091623335326862999904988232804318960239795438499839391056536156503780239264367514695051171320887078748178)] 2 63503),(Sparse.frame 127 [(1125899906842624, 16, 36395188150122908460072248069127500549865163062734512358764079677464732585481562520828741292263939915729201736569226429634239743215175097094788703288625412888304525549411816654761470264190188863541349259368593734839071145256707452673780051166057647484708389400586817995761867398302898688084617699252038292815924376053020705117825235698388163092937076912297912141495711953288028069437138378370477289113334094466992859243936407624705107336478929232587896867445534322492396155036499253838443781245911417471505891026822019758366317731858)] 3 62928901)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 156 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 60 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 5399890229674473839524469286251850134278931334665339296372612435736200310718911780500943786180737811276553260331343450368625197539196012032935516140271452269472091848154618236575851870159928313117395820974648927382507418799745334939609818433475338612076770104907738199241103084151661647564432071977681481166359363163242092766602413747454232191383086286816544290949585962843344657140671443785501281732728373503741778170807523034827315967129913194691208423555675742226)] 7 2288225261851833800706)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 8, 8618374720097833283792902499283611431220009113322518135980521234995483212451138940730323952693593301603331980886478468303041264904936888361107314827983084892796744295084872434051733742793198319058602584526660994321523940472803661480859353438628203900218879126651222635298834)] 1 15),(Sparse.frame 126 [(4503599627370496, 12, 160451355458381963702970610543693166891150987446423691818227655327902649662425185382508001131497418145477054351708277039766323503721942783749477522441471655915163415190881707912230341259235760971165438890637786098144683587512922108814928953290342697089826703214849596814516768657081912634403243102738625827588621832653610127363387556423117613336208686663060384015262083738564488093910716101971689412056328473722898)] 1 15),(Sparse.frame 127 [(1125899906842624, 14, 5399890229674473839524469286251850134278931334665339296372612435736200310718911780500943786180737811276553260331343450368625197539196012032935516140271452269472091848154618236575851870159928313117395820974648927382507418799745334939609818433475338612076770104907738199241103084151661647564432071977681481166359363163242092766602413747454232191383086286816544290949585962843344657140671443785501281732728373503741778170807523034827315967129913194691208423555675742226)] 5 545555415595015)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 150 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 54 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004)))
end NOTTKernel.R07538

namespace NOTTKernel.R07538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,1,2],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07538
