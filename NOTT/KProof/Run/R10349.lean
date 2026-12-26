import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,47,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006436379206,[],[[225853066912100000,0,3,4],[38707346654400000,7,3,4],[1935367332720000000000,5,4,6],[9676836663600000000,32,8,200,1849,9245,3],[7151532450000000,1,0],[7151532450000000,1,1],[7151532450000000,1,2],[7151532450000000,1,3],[7151532450000000,1,4],[7151532450000000,1,5],[7151532450000000,1,6],[7151532450000000,1,7],[7151532450000000,1,8]]⟩
def wire : List Int := (([9,7,-17397542803241,20,0,0,0,1941803711924,0,0,1,1,0,1941088558679,0,1,0,715153245,2,1,0,1941088558679,0,1,0,715153245,3,2,1,1940373405434,0,2,2,1430306490,1,1430306490,5,2,1,1940373405434,0,1,1,1430306490,7,3,1,4837096686005] ++ [0,2,5,-8690169841713,3,-8690169841713,15,4,1,3575766225,0,1,7,19334083679120,23,4,1,4836381532760,0,1,7,2261391282101,31,5,1,2860612980,0,2,23,24167604598900,15,3575766225,47,5,1,2860612980,0,1,15,3575766225,63,6,1,2145459735,0,2,47,4290919470]) ++ ([31,4290919470,87,5,1,6771033712235,0,1,23,-9673260897375,95,6,1,1937512792455,0,2,87,29001125518680,31,-11607913076850,127,7,1,1936797639210,0,2,95,5006072715,63,-13542565256325,175,6,1,2145459735,0,1,47,4290919470,191,7,1,1430306490,0,2,175,5006072715,63,5006072715] ++ [255,8,1,1936082485965,0,2,191,-15477217435800,127,5721225960,351,7,1,1430306490,0,1,95,13552577401755,383,8,1,715153245,0,2,351,5721225960,127,15488659887720,511,9,1,0,0,2,383,6436379205,255,17424742373685]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,351,383,511],20,511,-17397542803241,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1941803711924,0,12606456993437,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] [⟨1,1941088558679,0,12605741840192,[(0, 715153245)],[1,3,5,7,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,1941088558679,0,12605741840192,[(0, 715153245)],[2,3,7,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] [⟨3,1940373405434,0,12604311533702,[(2, 1430306490),(1, 1430306490)],[3,7,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1940373405434,0,12604311533702,[(1, 1430306490)],[5,7,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4837096686005,0,21294481375415,[(5, -8690169841713),(3, -8690169841713)],[7,15,23,31,47,63,87,95,127,175,191,255,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3575766225,0,1960397696295,[(7, 19334083679120)],[15,31,47,63,95,127,175,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,4836381532760,0,26124426528970,[(7, 2261391282101)],[23,31,63,87,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2860612980,0,1956821930070,[(23, 24167604598900),(15, 3575766225)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,2860612980,0,1956821930070,[(15, 3575766225)],[47,63,127,175,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,2145459735,0,1952531010600,[(47, 4290919470),(31, 4290919470)],[63,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨11,6771033712235,0,42565860525600,[(23, -9673260897375)],[87,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1937512792455,0,13564735006920,[(87, 29001125518680),(31, -11607913076850)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1936797639210,0,15495096266925,[(95, 5006072715),(63, -13542565256325)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨14,2145459735,0,1952531010600,[(47, 4290919470)],[175,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1430306490,0,1947524937885,[(175, 5006072715),(63, 5006072715)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,1936082485965,0,17424742373685,[(191, -15477217435800),(127, 5721225960)],[255,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1430306490,0,12157605165,[(95, 13552577401755)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,715153245,0,6436379205,[(351, 5721225960),(127, 15488659887720)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 6436379205),(255, 17424742373685)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,175,191,255,351,383]⟩
def initial : Sparse.Cells := [(19, 57, 48960974475099),(18, 27, 34864292021607),(17, 9, 19623347176980),(16, 30, -508819370995593),(15, 12, -59589319665300),(14, 3, -20230850461212),(13, 18, -263606424167973),(12, 9, -102349849438815),(11, 3, -100492310401479),(10, 9, -39418542076668),(9, 3, -20243723219622),(8, 6, -19213437132276),(7, 3, -71472527709354),(6, 3, -20254450518297),(5, 3, -78256701555657),(4, 1, -17395397343506),(3, 2, -34790794687012),(2, 1, -17396827649996),(1, 1, -17396827649996),(0, 1, -17397542803241)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,116,[]⟩]
def batchB001 : List Choice := [⟨5,116,[]⟩]
def batchB002 : List Choice := [⟨7,86,[]⟩]
def batchB003 : List Choice := [⟨15,84,[]⟩,⟨23,6,[]⟩]
def batchB005 : List Choice := [⟨31,13,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,4,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 16, 2315750604986772396940995595712462528941741325733176795374261418523443302369294964143975176967770238935440014054196197644944501122316363774946668169084260146055962237944971945742461102089941038712370572545200582738292310028592361340245517642749760510747845389170101050221643141060962235625520313299428039251474695033565314292429383308321776829502912813842846225607149202951713647813007037703304525562171018233912799906710896992034702635061514665893624755120358919870697609710907728162747627078337403690442260832536696871949134513007012221129718384917145441751059)] 9 59138086778454383729726994435)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 16, 2315750604986772396940995595712462528941741325733176795374261418523443302369294964143975176967770238935440014054196197644944501122316363774946668169084260146055962237944971945742461102089941038712370572545200582738292310028592361340245517642749760510747845389170101050221643141060962235625520313299428039251474695033565314292429383308321776829502912813842846225607149202951713647813007037703304525562171018233912799906710896992034702635061514665893624755120358919870697609710907728162747627078337403690442260832536696871949134513007012221129718384917145441751059)] 4 1641411639343)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 116 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 16, 1157875302493367468714608499492495926172498699048190264675091873056731498127522822320739591450511567806113472719750502459560775133156870762163894430547726341139182761318214988374685688141756914439018859826765020210003819114412942088600240596951806426976516693975461587615456241729325252976352325091599795107966655591147118426650085984839918542131459419286628744718718739016405947082281067237456828420509795068664623627559716823346148082728574181144059358941299141135627252343742757602913598205023333621702148181501710879838106469068890295711386729670903900807187)] 9 59138086778454383729726994437)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 16, 1157875302493367468714608499492495926172498699048190264675091873056731498127522822320739591450511567806113472719750502459560775133156870762163894430547726341139182761318214988374685688141756914439018859826765020210003819114412942088600240596951806426976516693975461587615456241729325252976352325091599795107966655591147118426650085984839918542131459419286628744718718739016405947082281067237456828420509795068664623627559716823346148082728574181144059358941299141135627252343742757602913598205023333621702148181501710879838106469068890295711386729670903900807187)] 4 1641411639343)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 116 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R10349

namespace NOTTKernel.R10349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,47,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10349
