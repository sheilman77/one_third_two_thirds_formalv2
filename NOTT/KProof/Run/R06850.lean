import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027290694655,[],[[247907776738700000,4,3,4],[37604611163060000,7,4,5],[1281383348919000000000,5,5,7],[123953888369350000000,25,7,20,173],[34113368320000000,1,0],[34113368320000000,1,1],[34113368320000000,1,2],[34113368320000000,1,3],[34113368320000000,1,4],[34113368320000000,1,5],[34113368320000000,1,6],[34113368320000000,1,7]]⟩
def wire : List Int := (([8,1,-19387035203975,28,0,0,0,2506368462041,0,0,1,1,1,2502957125209,0,1,0,3411336832,2,1,1,2502957125209,0,1,0,3411336832,3,2,1,2680022649843,0,2,2,-354131049268,1,-354131049268,5,2,1,4896068609220,0,1,1,-4786222968022,7,3,1,5073134133854] ++ ([0,2,5,-531196573902,3,-7179334452033,11,3,1,17056684159,0,1,3,7988897897052,15,4,1,2410168168170,0,2,11,-9572445936044,7,10651863862736,21,3,1,2496134451546,0,1,5,7199802473022,23,4,1,2673199976180,0,2,21,-708262098536,7,9599736630696,31,5,1,10234010496,0,2] ++ [23,13314829828420,15,11999670788370,37,3,1,6090351690856,0,1,5,-3582849244908,39,4,1,6267417215490,0,2,37,-708262098536,7,-4777132326544,47,5,1,3604451249806,0,2,39,13314829828420,15,-5971415408180,53,4,1,3690417533182,0,2,37,9599736630696,21,-4777132326544,55,5,1,3867483057816,0,3])) ++ ([53,-885327623170,39,11999670788370,23,-5971415408180,63,6,1,1204517092132,0,3,55,15977795794104,47,14399604946044,31,-7165698489816,75,4,1,13645347327,0,1,11,13645347328,79,5,1,2406756831338,0,2,75,-11965557420055,15,17056684160,95,6,1,6822673664,0,2,79,14399604946044,31,20468020992,111,6] ++ ([1,3601039912974,0,2,79,-7165698489816,47,20468020992,127,7,1,1201105755300,0,3,111,16799539103718,95,-8359981571452,63,23879357824,167,5,1,5066311460190,0,1,39,6005528776500,175,6,1,2403345494506,0,2,167,15977795794104,47,7206634531800,183,6,1,2666377302516,0,2,167,14399604946044,55,7206634531800] ++ [191,7,1,3411336832,0,3,183,18640761759788,175,16799539103718,63,8407740287100,239,7,1,2399934157674,0,2,175,23879357824,111,8407740287100,255,8,1,0,0,3,239,19199473261392,191,27290694656,127,9608846042400])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,167,175,183,191,239,255],28,255,-19387035203975,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2506368462041,0,11334735528881,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,2502957125209,0,11331324192049,[(0, 3411336832)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,2502957125209,0,11331324192049,[(0, 3411336832)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,2680022649843,0,11685455241317,[(2, -354131049268),(1, -354131049268)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4896068609220,0,21075702694846,[(1, -4786222968022)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5073134133854,0,23920867143046,[(5, -531196573902),(3, -7179334452033)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,17056684159,0,3696557344265,[(3, 7988897897052)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2410168168170,0,13269003280310,[(11, -9572445936044),(7, 10651863862736)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2496134451546,0,13875900221824,[(5, 7199802473022)],[21,23,31,53,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2673199976180,0,14584162320360,[(21, -708262098536),(7, 9599736630696)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,10234010496,0,1269332491940,[(23, 13314829828420),(15, 11999670788370)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6090351690856,0,33127235783386,[(5, -3582849244908)],[37,39,47,53,55,63,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,6267417215490,0,36149465756220,[(37, -708262098536),(7, -4777132326544)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3604451249806,0,22834635927800,[(39, 13314829828420),(15, -5971415408180)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,3690417533182,0,23527499152690,[(37, 9599736630696),(21, -4777132326544)],[53,55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,3867483057816,0,24412826775860,[(53, -885327623170),(39, 11999670788370),(23, -5971415408180)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,1204517092132,0,8435030981756,[(55, 15977795794104),(47, 14399604946044),(31, -7165698489816)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,13645347327,0,3682911996937,[(11, 13645347328)],[75,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,2406756831338,0,15648469416992,[(75, -11965557420055),(15, 17056684160)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6822673664,0,1248864470948,[(79, 14399604946044),(31, 20468020992)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3601039912974,0,26408385146118,[(79, -7165698489816),(47, 20468020992)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1201105755300,0,9608846042400,[(111, 16799539103718),(95, -8359981571452),(63, 23879357824)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨22,5066311460190,0,32804625592478,[(39, 6005528776500)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2403345494506,0,16826829798374,[(167, 15977795794104),(47, 7206634531800)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2666377302516,0,18668052454444,[(167, 14399604946044),(55, 7206634531800)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3411336832,0,27290694656,[(183, 18640761759788),(175, 16799539103718),(63, 8407740287100)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,2399934157674,0,19199473261392,[(175, 23879357824),(111, 8407740287100)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 19199473261392),(191, 27290694656),(127, 9608846042400)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(27, 144, 384683639868472),(26, 29, -394509603461915),(25, 55, 173215895047379),(24, 14, -173940362978406),(23, 13, -155682139735549),(22, 4, -97305462198196),(21, 60, -528839127047440),(20, 16, -373661739971678),(19, 16, -78935926348258),(18, 7, -136538491231925),(17, 2, -23470423344062),(16, 28, -211943003262832),(15, 10, -206299665882386),(14, 2, -39900136138064),(13, 9, -187147571499969),(12, 4, -121327577304196),(11, 1, -27752696080073),(10, 9, -43378881927569),(9, 4, -67414318714546),(8, 1, -16970044362143),(7, 5, -89222236468553),(6, 2, -23497714038718),(5, 3, -78535222145955),(4, 1, -24169846835165),(3, 2, -39475509832822),(2, 1, -19383623867143),(1, 1, -19383623867143),(0, 1, -19387035203975)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[]⟩,⟨2,44,[]⟩]
def batchB002 : List Choice := [⟨3,30,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨11,27,[]⟩,⟨15,10,[]⟩]
def batchB007 : List Choice := [⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,8,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R06850

namespace NOTTKernel.R06850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06850

namespace NOTTKernel.R06850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06850

namespace NOTTKernel.R06850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06850

namespace NOTTKernel.R06850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06850

namespace NOTTKernel.R06850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06850

namespace NOTTKernel.R06850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06850

namespace NOTTKernel.R06850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R06850

namespace NOTTKernel.R06850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06850
