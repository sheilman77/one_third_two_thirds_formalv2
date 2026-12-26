import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,7,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨13139280000000000,131777298693593395920,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,3,8,7,24,15,55,24,79],[[3257406846299850552000000,4,5,6],[341342424761772772800000000,1,7],[30335373373332091680000000000,5,6,7],[5183298078717528000000,19],[34241679081841271040000,28,4,6,5],[480623366975320800000000,1,0],[480623366975320800000000,1,1],[480623366975320800000000,1,2],[480623366975320800000000,1,3],[480623366975320800000000,1,4],[480623366975320800000000,1,5],[480623366975320800000000,1,6],[1,33,5,0,310997884723051680000000000],[1,34,5,1,310997884723051680000000000],[1,33,21,0,310997884723051680000000000],[1,34,21,1,310997884723051680000000000],[1,33,23,0,310997884723051680000000000],[1,34,23,1,77749471180762920000000000],[1,33,31,0,310997884723051680000000000],[1,34,31,1,34555320524783520000000000],[1,33,63,0,310997884723051680000000000],[1,34,63,1,19437367795190730000000000],[1,33,87,0,310997884723051680000000000],[1,34,87,1,44428269246150240000000000],[1,33,95,0,621995769446103360000000000],[1,34,95,1,25916490393587640000000000],[1,33,127,0,932993654169155040000000000],[1,34,127,1,16963520984893728000000000],[1,33,223,0,621995769446103360000000000],[1,34,223,1,25916490393587640000000000],[1,33,255,0,1554989423615258400000000000],[1,34,255,1,19683410425509600000000000]]⟩
def wire : List Int := (([8,7,-19956743456371,22,0,0,0,2635317747654,0,0,1,1,0,2631659835143,0,1,0,3657912511,2,1,0,2619825172790,0,1,0,15492574864,3,2,1,2616167260279,0,2,2,7315825022,1,30985149728,5,2,1,2628001922632,-23669324706,1,1,7315825022,7,3,1,5101745101740] ++ [0,2,5,-7421229537324,3,-7456733524383,11,3,1,2792990484034,0,1,3,-530469671265,15,4,1,5278568325495,0,2,11,-9942311365844,7,-707292895020,21,3,1,18289562553,-23669324706,1,5,7829137080237,23,4,1,2492032741661,-5917331177,2,21,-9894972716432,7,10438849440316,31,5,1,2668855965416,-2629924968,2]) ++ ([23,-884116118775,15,13048561800395,43,4,1,129714948099,0,1,11,10653102143740,47,5,1,2615292789560,0,2,43,-12427889207305,15,13316377679675,63,6,1,5580429481,-1479332795,2,47,15658274160474,31,15979653215610,71,4,1,5385287752279,0,1,7,-1134170602156,79,5,1,5562110976034,0,2,71,-884116118775] ++ ([15,-1417713252695,87,5,1,2775575392200,-3381332101,2,71,13048561800395,23,-1417713252695,95,6,1,2952398615955,-1972443726,3,87,-1060939342530,79,15658274160474,31,-1701255903234,111,6,1,2898835440099,0,2,79,15979653215610,47,-1701255903234,127,7,1,289123080020,-1291054075,3,111,18267986520553,95,18642928751545,63,-1984798553773,223,7] ++ [1,2663275535935,-1972443726,1,95,2023861560140,255,8,1,0,-1498058526,2,223,21306204287480,127,2312984640160])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,223,255],22,255,-19956743456371,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2635317747654,0,13368861284560,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,223,255]⟩] [⟨1,2631659835143,0,13365203372049,[(0, 3657912511)],[1,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2619825172790,0,13688519337053,[(0, 15492574864)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,2616167260279,0,13681203512031,[(2, 7315825022),(1, 30985149728)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2628001922632,-23669324706,13357887547027,[(1, 7315825022)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5101745101740,0,25862572623538,[(5, -7421229537324),(3, -7456733524383)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2792990484034,0,14211673183296,[(3, -530469671265)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5278568325495,0,29302837926536,[(11, -9942311365844),(7, -707292895020)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,18289562553,-23669324706,5528750466790,[(5, 7829137080237)],[21,23,31,63,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2492032741661,-5917331177,15423723183222,[(21, -9894972716432),(7, 10438849440316)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2668855965416,-2629924968,16307839301997,[(23, -884116118775),(15, 13048561800395)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,129714948099,0,3558571039556,[(11, 10653102143740)],[43,47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2615292789560,0,15986460246861,[(43, -12427889207305),(15, 13316377679675)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,5580429481,-1479332795,328186086387,[(47, 15658274160474),(31, 15979653215610)],[63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5385287752279,0,32943535849570,[(7, -1134170602156)],[71,79,87,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5562110976034,0,36560624376323,[(71, -884116118775),(15, -1417713252695)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2775575392200,-3381332101,19894974049175,[(71, 13048561800395),(23, -1417713252695)],[87,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2952398615955,-1972443726,20955913391705,[(87, -1060939342530),(79, 15658274160474),(31, -1701255903234)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,2898835440099,0,20580971160713,[(79, 15979653215610),(47, -1701255903234)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,289123080020,-1291054075,2312984640160,[(111, 18267986520553),(95, 18642928751545),(63, -1984798553773)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,2663275535935,-1972443726,21306204287480,[(95, 2023861560140)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,-1498058526,0,[(223, 21306204287480),(127, 2312984640160)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(21, 79, 265864509869631),(20, 24, -370367184785774),(19, 55, -2331363452910),(18, 15, -247356110232353),(17, 24, -418939862229134),(16, 7, -124919409285945),(15, 8, -240339906147253),(14, 3, -85539013562013),(13, 16, -25728701976449),(12, 7, -122944638487342),(11, 2, -19610770505667),(10, 9, -156208861552907),(9, 4, -72855228114338),(8, 1, -12140301963307),(7, 5, -145059977965440),(6, 2, -40916974793147),(5, 3, -82136501755545),(4, 1, -19969439043544),(3, 2, -39856035450617),(2, 1, -19941250881507),(1, 1, -19953085543860),(0, 1, -19956743456371)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨11,4,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08585

namespace NOTTKernel.R08585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08585

namespace NOTTKernel.R08585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08585

namespace NOTTKernel.R08585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08585

namespace NOTTKernel.R08585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08585

namespace NOTTKernel.R08585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08585

namespace NOTTKernel.R08585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,7,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08585
