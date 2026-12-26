import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,9,73],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039528831849,[],[[466216890926900000,3,5,6,6],[556486812576000000000,5,3,6],[41106232006740000000,1,7],[675662181463000000000,5,6,7],[49411039810000000,1,0],[49411039810000000,1,1],[49411039810000000,1,2],[49411039810000000,1,3],[49411039810000000,1,4],[49411039810000000,1,5],[49411039810000000,1,6]]⟩
def wire : List Int := (([8,6,-36602009599383,26,0,0,0,4145210928540,0,0,1,1,0,4696756637135,0,1,0,-551545708595,2,1,1,4140269824559,0,1,0,4941103981,3,2,1,4691815533154,0,2,2,-1103091417190,1,9882207962,5,2,1,4691815533154,0,1,1,9882207962,7,3,1,4686874429173] ++ ([0,2,5,14823311943,3,14823311943,9,2,1,4688085798028,0,1,1,17341678214,11,3,1,4683144694047,0,2,9,14823311943,3,26012517321,13,3,1,4683144694047,0,2,9,14823311943,5,26012517321,15,4,1,4678203590066,0,3,13,19764415924,11,19764415924,7,34683356428,23,4] ++ [1,4681933325192,0,1,7,19764415924,31,5,1,4673262486085,0,2,23,43354195535,15,24705519905,55,5,1,14823311942,0,1,23,23335550066250,63,6,1,6152472835,0,2,55,52025034642,31,28002660079500,73,3,1,8116894344404,0,1,9,-10286425639128,75,4,1,8111953240423,0,2])) ++ ([73,19764415924,11,-13715234185504,77,4,1,8111953240423,0,2,73,19764415924,13,-13715234185504,79,5,1,8107012136442,0,3,77,24705519905,75,24705519905,15,-17144042731880,95,6,1,8102071032461,0,2,79,29646623886,31,-20572851278256,127,7,1,3434961019211,0,2,95,32669770092750,63,-24001659824632,201,4] ++ ([1,4681933325193,0,1,73,13739844076844,203,5,1,4676992221212,0,2,201,24705519905,75,17174805096055,205,5,1,4676992221212,0,2,201,24705519905,77,17174805096055,207,6,1,4672051117231,0,3,205,29646623886,203,29646623886,79,20609766115266,223,7,1,4667110013250,0,2,207,34587727867,95,24044727134477] ++ [255,8,1,0,0,2,223,37336880106000,127,27479688153688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,201,203,205,207,223,255],26,255,-36602009599383,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4145210928540,0,25802040844606,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,201,203,205,207,223,255]⟩] (HAppend.hAppend [⟨1,4696756637135,0,26910073365777,[(0, -551545708595)],[1,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,201,203,205,207,223,255]⟩] [⟨2,4140269824559,0,25797099740625,[(0, 4941103981)],[2,3,7,11,15,23,31,55,63,75,79,95,127,203,207,223,255]⟩])) (HAppend.hAppend [⟨3,4691815533154,0,26900191157815,[(2, -1103091417190),(1, 9882207962)],[3,7,11,15,23,31,55,63,75,79,95,127,203,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4691815533154,0,26900191157815,[(1, 9882207962)],[5,7,13,15,23,31,55,63,77,79,95,127,205,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4686874429173,0,26885367845872,[(5, 14823311943),(3, 14823311943)],[7,15,23,31,55,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4688085798028,0,31539981656328,[(1, 17341678214)],[9,11,13,15,31,63,73,75,77,79,95,127,201,203,205,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4683144694047,0,31525158344385,[(9, 14823311943),(3, 26012517321)],[11,15,31,63,75,79,95,127,203,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4683144694047,0,31525158344385,[(9, 14823311943),(5, 26012517321)],[13,15,31,63,77,79,95,127,205,207,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4678203590066,0,31505393928461,[(13, 19764415924),(11, 19764415924),(7, 34683356428)],[15,31,63,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4681933325192,0,26865603429948,[(7, 19764415924)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4673262486085,0,31480688408556,[(23, 43354195535),(15, 24705519905)],[31,63,95,127,223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨12,14823311942,0,3530053363698,[(23, 23335550066250)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6152472835,0,3478028329056,[(55, 52025034642),(31, 28002660079500)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨14,8116894344404,0,51165664054502,[(9, -10286425639128)],[73,75,77,79,95,127,201,203,205,207,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,8111953240423,0,54575919553808,[(73, 19764415924),(11, -13715234185504)],[75,79,95,127,203,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,8111953240423,0,54575919553808,[(73, 19764415924),(13, -13715234185504)],[77,79,95,127,205,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,8107012136442,0,57981233949133,[(77, 24705519905),(75, 24705519905),(15, -17144042731880)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,8102071032461,0,60149458246438,[(79, 29646623886),(31, -20572851278256)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,3434961019211,0,27479688153688,[(95, 32669770092750),(63, -24001659824632)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 73 (default : Site)) (HAppend.hAppend [⟨20,4681933325193,0,37425819977658,[(73, 13739844076844)],[201,203,205,207,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,4676992221212,0,37401114457753,[(201, 24705519905),(75, 17174805096055)],[203,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,4676992221212,0,37401114457753,[(201, 24705519905),(77, 17174805096055)],[205,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,4672051117231,0,37371467833867,[(205, 29646623886),(203, 29646623886),(79, 20609766115266)],[207,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,4667110013250,0,37336880106000,[(207, 34587727867),(95, 24044727134477)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 37336880106000),(127, 27479688153688)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,201,203,205,207,223]⟩
def initial : Sparse.Cells := [(25, 90, 351233531933697),(24, 50, -1565337477841700),(23, 24, -771619388427354),(22, 4, -131206068508470),(21, 5, -165420644993190),(20, 1, -33682795192048),(19, 40, -1049460521672123),(18, 26, -1419711100379556),(17, 15, -784405986269658),(16, 3, -149072394124492),(15, 4, -200461775705267),(14, 1, -47422639268892),(13, 14, -143140206159219),(12, 3, -41877092730273),(11, 11, -409448449407372),(10, 3, -111883742929023),(9, 8, -297892413224194),(8, 2, -74239050900516),(7, 3, -111913198295787),(6, 1, -37136213629764),(5, 3, -111943036176795),(4, 1, -37143673100016),(3, 2, -74843833012608),(2, 1, -36597068495402),(1, 1, -37153555307978),(0, 1, -36602009599383)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,33,[]⟩,⟨3,25,[]⟩,⟨5,25,[]⟩]
def batchB003 : List Choice := [⟨7,17,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,10,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨201,0,[]⟩,⟨203,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R06369

namespace NOTTKernel.R06369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06369

namespace NOTTKernel.R06369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06369

namespace NOTTKernel.R06369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06369

namespace NOTTKernel.R06369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06369

namespace NOTTKernel.R06369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06369

namespace NOTTKernel.R06369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R06369

namespace NOTTKernel.R06369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,9,73],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06369
