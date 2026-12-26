import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,15,45],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001608880374,[],[[397188921590600000,0,1,2],[289563100595700000,0,3,4],[290044474676400000,0,4,5],[77073341700000000,1,6],[2247299172950000000,1,7],[2011100470000000,1,0],[2011100470000000,1,1],[2011100470000000,1,2],[2011100470000000,1,3],[2011100470000000,1,4],[2011100470000000,1,5]]⟩
def wire : List Int := (([8,7,-5433339628546,23,0,0,0,233643911747,0,0,1,1,0,233442801700,0,1,0,201110047,2,1,0,233442801700,0,1,0,201110047,3,2,1,233241691653,0,2,2,402220094,1,402220094,5,2,1,233241691653,0,1,1,3972291436000,7,3,1,233040581606] ++ [0,2,5,603330141,3,603330141,13,3,1,233040581606,0,1,5,603330141,15,4,1,232839471559,0,2,13,804440188,7,804440188,19,3,1,233040581606,0,1,3,2896234336098,23,4,1,232839471559,0,2,19,804440188,7,2896435446145,31,5,1,232638361512,0,2]) ++ ([23,1005550235,15,1005550235,45,4,1,232839471559,0,1,13,2901249186952,47,5,1,232638361512,0,2,45,1005550235,15,2901450296999,63,6,1,232437251465,0,2,47,1206660282,31,1206660282,79,5,1,225132137389,0,1,15,38536670850,95,6,1,224931027342,0,2,79,1206660282] ++ ([31,46244005020,111,6,1,224931027342,0,2,79,2901651407046,47,46244005020,127,7,1,224729917295,0,3,111,1407770329,95,1407770329,63,53951339190,173,5,1,8109554264,0,1,45,1123649586475,175,6,1,7908444217,0,2,173,1206660282,47,1348379503770,191,7,1,7707334170,0,2] ++ [175,1407770329,63,1573109421065,239,7,1,201110047,0,2,175,53951339190,111,1573109421065,255,8,1,0,0,3,239,1608880376,191,61658673360,127,1797839338360])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,173,175,191,239,255],23,255,-5433339628546,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,233643911747,0,1638991405412,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,173,175,191,239,255]⟩] [⟨1,233442801700,0,1638790295365,[(0, 201110047)],[1,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,173,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,233442801700,0,1638790295365,[(0, 201110047)],[2,3,7,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,233241691653,0,1638388075271,[(2, 402220094),(1, 402220094)],[3,7,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,233241691653,0,1638388075271,[(1, 3972291436000)],[5,7,13,15,23,31,45,47,63,79,95,111,127,173,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,233040581606,0,1637784745130,[(5, 603330141),(3, 603330141)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,233040581606,0,1637784745130,[(5, 603330141)],[13,15,31,45,47,63,79,95,111,127,173,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,232839471559,0,1636980304942,[(13, 804440188),(7, 804440188)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,233040581606,0,1637784745130,[(3, 2896234336098)],[19,23,31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,232839471559,0,1636980304942,[(19, 804440188),(7, 2896435446145)],[23,31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,232638361512,0,1635974754707,[(23, 1005550235),(15, 1005550235)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨11,232839471559,0,1180416466323,[(13, 2901249186952)],[45,47,63,111,127,173,175,191,239,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,232638361512,0,1403939723336,[(45, 1005550235),(15, 2901450296999)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,232437251465,0,1634768094425,[(47, 1206660282),(31, 1206660282)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,225132137389,0,1800453768971,[(15, 38536670850)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,224931027342,0,1799247108689,[(79, 1206660282),(31, 46244005020)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,224931027342,0,1574718301441,[(79, 2901651407046),(47, 46244005020)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,224729917295,0,1797839338360,[(111, 1407770329),(95, 1407770329),(63, 53951339190)],[127,255]⟩] (List.replicate 45 (default : Site))) (HAppend.hAppend [⟨18,8109554264,0,56766879848,[(45, 1123649586475)],[173,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,7908444217,0,55560219566,[(173, 1206660282),(47, 1348379503770)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,7707334170,0,61658673360,[(175, 1407770329),(63, 1573109421065)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,201110047,0,1608880376,[(175, 53951339190),(111, 1573109421065)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 1608880376),(191, 61658673360),(127, 1797839338360)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,173,175,191,239]⟩
def initial : Sparse.Cells := [(22, 71, 33303702366005),(21, 15, 20532441665784),(20, 20, 7410099822633),(19, 6, 8574035692534),(18, 1, 2564655021069),(17, 36, -60618361976212),(16, 9, -2523286851475),(15, 13, -35685450433850),(14, 4, -13627388997092),(13, 14, -23195914386785),(12, 5, -733723507667),(11, 1, 1441005434594),(10, 9, -22479084123066),(9, 5, -8706598394689),(8, 2, -5073003924614),(7, 4, -13781535680492),(6, 1, -1460243752358),(5, 3, -12324509688886),(4, 1, -1460847082499),(3, 2, -10865472596810),(2, 1, -5433138518499),(1, 1, -5433138518499),(0, 1, -5433339628546)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,50,56,61]
def hB000P00000_2 : List Nat := [97,103,108,109]
def batchB000 : List Choice := [⟨3,120,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,28,[]⟩,⟨7,23,[]⟩,⟨13,16,[]⟩,⟨15,12,[]⟩,⟨19,5,[]⟩,⟨23,4,[]⟩]
def batchB007 : List Choice := [⟨31,6,[1]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨173,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R09842

namespace NOTTKernel.R09842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09842

namespace NOTTKernel.R09842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09842

namespace NOTTKernel.R09842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09842

namespace NOTTKernel.R09842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 78667190366021924080097968936112551117407177253677226963276112119296879210647513701492491785469849151033093403945901716645448002774733931920944815468209633558669204091572132171178723377237611731045004587986916908360709643964090087048792708772617500682329203045117607431438560901858068995500036661761605981178758061922386922318452250108334609091518360365453835455864818971414901611618867608386911210339024754245785691124495832983444653304592789889341253072605726499858161517396753418638032517910878122995505901925492190613727396691990)] 10 60237862350376717480075945064451)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 78667190366021924080097968936112551117407177253677226963276112119296879210647513701492491785469849151033093403945901716645448002774733931920944815468209633558669204091572132171178723377237611731045004587986916908360709643964090087048792708772617500682329203045117607431438560901858068995500036661761605981178758061922386922318452250108334609091518360365453835455864818971414901611618867608386911210339024754245785691124495832983444653304592789889341253072605726499858161517396753418638032517910878122995505901925492190613727396691990)] 7 7012610131685705562131)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 120 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 24 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09842

namespace NOTTKernel.R09842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09842

namespace NOTTKernel.R09842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09842

namespace NOTTKernel.R09842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09842

namespace NOTTKernel.R09842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R09842

namespace NOTTKernel.R09842
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,15,45],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09842
