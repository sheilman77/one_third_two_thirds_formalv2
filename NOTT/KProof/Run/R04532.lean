import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,13,175],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007632108117,[],[[852908391108400000,0,6,7],[14717641009290000000,1,8],[8480120130000000,1,0],[8480120130000000,1,1],[8480120130000000,1,2],[8480120130000000,1,3],[8480120130000000,1,4],[8480120130000000,1,5],[8480120130000000,1,6],[8480120130000000,1,7]]⟩
def wire : List Int := (([9,2,-18133386199931,32,0,0,0,1478548197033,0,0,1,1,0,1477700185020,0,1,0,848012013,2,1,1,1477700185020,0,1,0,848012013,3,2,1,1476852173007,0,2,2,1696024026,1,1696024026,5,2,1,1476852173007,0,1,1,1696024026,7,3,1,1476004160994] ++ ([0,2,5,2544036039,3,2544036039,9,2,1,1476852173007,0,1,1,1696024026,11,3,1,1476004160994,0,2,9,2544036039,3,2544036039,13,3,1,1476004160994,0,2,9,2544036039,5,2544036039,15,4,1,1475156148981,0,3,13,3392048052,11,3392048052,7,3392048052,23,4] ++ [1,1475156148981,0,1,7,3392048052,31,5,1,1474308136968,0,2,23,4240060065,15,4240060065,35,3,1,1476004160994,0,1,3,2544036039,39,4,1,1475156148981,0,2,35,3392048052,7,3392048052,43,4,1,1475156148981,0,2,35,3392048052,11,3392048052,47,5,1,1474308136968])) ++ (([0,3,43,4240060065,39,4240060065,15,4240060065,55,5,1,1474308136968,0,2,39,4240060065,23,4240060065,63,6,1,1473460124955,0,3,55,5088072078,47,5088072078,31,5088072078,87,5,1,1474308136968,0,1,23,4240060065,95,6,1,1473460124955,0,2,87,5088072078,31,5088072078] ++ [119,6,1,1473460124955,0,2,87,5088072078,55,5088072078,127,7,1,1472612112942,0,3,119,5936084091,95,5936084091,63,5936084091,141,4,1,1475156148981,0,1,13,8532475959136,143,5,1,1474308136968,0,2,141,4240060065,15,8533323971149,159,6,1,1473460124955,0,2,143,5088072078]) ++ ([31,8534171983162,175,6,1,1473460124955,0,2,143,5088072078,47,8534171983162,191,7,1,1472612112942,0,3,175,5936084091,159,5936084091,63,8535019995175,223,7,1,1472612112942,0,2,159,5936084091,95,5936084091,255,8,1,1471764100929,0,3,223,6784096104,191,6784096104,127,6784096104,431,7] ++ [1,1696024026,0,1,175,10302348706503,447,8,1,848012013,0,2,431,6784096104,191,11774112807432,511,9,1,0,0,2,447,7632108117,255,13245876908361])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,141,143,159,175,191,223,255,431,447,511],32,511,-18133386199931,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1478548197033,0,13276405340829,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,141,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,1477700185020,0,13275557328816,[(0, 848012013)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,141,143,159,175,191,223,255,431,447,511]⟩] [⟨2,1477700185020,0,13275557328816,[(0, 848012013)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1476852173007,0,13273861304790,[(2, 1696024026),(1, 1696024026)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1476852173007,0,13273861304790,[(1, 1696024026)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1476004160994,0,13271317268751,[(5, 2544036039),(3, 2544036039)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1476852173007,0,13273861304790,[(1, 1696024026)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1476004160994,0,13271317268751,[(9, 2544036039),(3, 2544036039)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1476004160994,0,13271317268751,[(9, 2544036039),(5, 2544036039)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1475156148981,0,13267925220699,[(13, 3392048052),(11, 3392048052),(7, 3392048052)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1475156148981,0,13267925220699,[(7, 3392048052)],[23,31,55,63,87,95,119,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1474308136968,0,13263685160634,[(23, 4240060065),(15, 4240060065)],[31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1476004160994,0,13271317268751,[(3, 2544036039)],[35,39,43,47,55,63,119,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1475156148981,0,13267925220699,[(35, 3392048052),(7, 3392048052)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1475156148981,0,13267925220699,[(35, 3392048052),(11, 3392048052)],[43,47,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1474308136968,0,13263685160634,[(43, 4240060065),(39, 4240060065),(15, 4240060065)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1474308136968,0,13263685160634,[(39, 4240060065),(23, 4240060065)],[55,63,119,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1473460124955,0,13258597088556,[(55, 5088072078),(47, 5088072078),(31, 5088072078)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1474308136968,0,13263685160634,[(23, 4240060065)],[87,95,119,127,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1473460124955,0,13258597088556,[(87, 5088072078),(31, 5088072078)],[95,127,223,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1473460124955,0,13258597088556,[(87, 5088072078),(55, 5088072078)],[119,127,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,1472612112942,0,13252661004465,[(119, 5936084091),(95, 5936084091),(63, 5936084091)],[127,255,511]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1475156148981,0,10326093042867,[(13, 8532475959136)],[141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨23,1474308136968,0,10321852982802,[(141, 4240060065),(15, 8533323971149)],[143,159,175,191,223,255,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1473460124955,0,11787680999640,[(143, 5088072078),(31, 8534171983162)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1473460124955,0,10316764910724,[(143, 5088072078),(47, 8534171983162)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1472612112942,0,11781744915549,[(175, 5936084091),(159, 5936084091),(63, 8535019995175)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,1472612112942,0,13252661004465,[(159, 5936084091),(95, 5936084091)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1471764100929,0,13245876908361,[(223, 6784096104),(191, 6784096104),(127, 6784096104)],[255,511]⟩]) (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨29,1696024026,0,14416204221,[(175, 10302348706503)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,848012013,0,7632108117,[(431, 6784096104),(191, 11774112807432)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 7632108117),(255, 13245876908361)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,141,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(31, 297, 233534144570198),(30, 114, 208879602974538),(29, 28, 20043930758012),(28, 183, -2400210992959741),(27, 35, -454726703092081),(26, 86, -823927983913538),(25, 28, -268421833024072),(24, 21, -201316374768054),(23, 10, -95915821086520),(22, 2, -19191644337434),(21, 62, -1122797795541154),(20, 11, -199271357424238),(19, 14, -253618091267212),(18, 3, -54361998059208),(17, 37, -670276384063346),(16, 8, -144965328157888),(15, 18, -326171988355248),(14, 5, -90624530399005),(13, 5, -90624530399005),(12, 2, -36256596255706),(11, 11, -199327326217096),(10, 3, -54374718239403),(9, 8, -144999248638408),(8, 2, -36256596255706),(7, 3, -54384894383559),(6, 1, -18130842163892),(5, 3, -54384894383559),(4, 1, -18130842163892),(3, 2, -36261684327784),(2, 1, -18132538187918),(1, 1, -18132538187918),(0, 1, -18133386199931)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,106,[]⟩]
def batchB001 : List Choice := [⟨3,88,[]⟩]
def batchB002 : List Choice := [⟨5,71,[]⟩]
def batchB003 : List Choice := [⟨7,48,[]⟩,⟨9,45,[]⟩]
def batchB005 : List Choice := [⟨11,26,[]⟩,⟨13,24,[]⟩,⟨15,16,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨35,26,[]⟩,⟨39,16,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,6,[]⟩,⟨95,2,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB010)))⟩
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 26, 101458165590706078325463617309323063140569189284244694823226276701826029751946596590323131664624597095538818216466991641641358779481645555708644333400026269280180516640117033502933274070528011900510985807044254990547876140209366275671511894134102660387424885386455812553849920917435404061392277235339481600753240491424312296712085741350999544231072745549267641407243486862763001511773400812601656985299831207718419160560195786156756432111423375814944106401674342436237085474574661679046576593972103685510590617412086385491472304812060124657761527664653272381037128637527821532647443095590164752997668245198130805415816710627596450534646422702155364195497457303538203993335286847652194813594908508488886370384368324151667185314884515757457473476619192026948701393763305423551753382073729636080439571777686555494314621113290859729684946076831379553245368399327519222861933214734347783097535415020952011273950183989080374224439812630240797249126431)] 17 12169750924244867371628973072062853013114299096558999554)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 26, 101458165590706078325463617309323063140569189284244694823226276701826029751946596590323131664624597095538818216466991641641358779481645555708644333400026269280180516640117033502933274070528011900510985807044254990547876140209366275671511894134102660387424885386455812553849920917435404061392277235339481600753240491424312296712085741350999544231072745549267641407243486862763001511773400812601656985299831207718419160560195786156756432111423375814944106401674342436237085474574661679046576593972103685510590617412086385491472304812060124657761527664653272381037128637527821532647443095590164752997668245198130805415816710627596450534646422702155364195497457303538203993335286847652194813594908508488886370384368324151667185314884515757457473476619192026948701393763305423551753382073729636080439571777686555494314621113290859729684946076831379553245368399327519222861933214734347783097535415020952011273950183989080374224439812630240797249126431)] 6 4577751507956529207)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 106 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 10 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB010)))
end NOTTKernel.R04532

namespace NOTTKernel.R04532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,13,175],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04532
