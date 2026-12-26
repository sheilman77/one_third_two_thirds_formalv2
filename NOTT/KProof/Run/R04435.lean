import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,15,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029517350921,[],[[43818378828440000,7,4,5],[12400139031770000000,1,6],[35581502179710000000,1,7],[827377333739000000000,5,5,7],[36896688650000000,1,0],[36896688650000000,1,1],[36896688650000000,1,2],[36896688650000000,1,3],[36896688650000000,1,4],[36896688650000000,1,5]]⟩
def wire : List Int := (([8,2,-42318583734232,26,0,0,0,4820302134337,0,0,1,1,0,4816612465472,0,1,0,3689668865,2,1,1,4816612465472,0,1,0,3689668865,3,2,1,6729405936127,0,2,2,-3825586941310,1,-3825586941310,5,2,1,4812922796607,0,1,1,7379337730,7,3,1,6725716267262] ++ ([0,2,5,-5738380411965,3,11069006595,9,2,1,4812922796607,0,1,1,7379337730,11,3,1,6725716267262,0,2,9,-5738380411965,3,11069006595,13,3,1,4809233127742,0,2,9,11069006595,5,11069006595,15,4,1,6722026598397,0,3,13,-7651173882620,11,14758675460,7,14758675460,23,4] ++ [1,1251082909773,0,1,7,21898533429956,31,5,1,1247393240908,0,2,23,18448344325,15,27373166787445,35,3,1,9452799482628,0,1,3,-8170180639503,39,4,1,9449109813763,0,2,35,14758675460,7,-10893574186004,43,4,1,9449109813763,0,2,35,14758675460,11,-10893574186004,47,5,1,9445420144898])) ++ ([0,3,43,18448344325,39,18448344325,15,-13616967732505,55,5,1,3974476456274,0,2,39,27373166787445,23,-13616967732505,63,6,1,3970786787409,0,3,55,22138013190,47,32847800144934,31,-16340361279006,79,5,1,5482012695220,0,1,15,6200069515885,95,6,1,7379337731,0,2,79,32847800144934,31,7440083419062] ++ ([111,6,1,8205406241721,0,2,79,-16340361279006,47,7440083419062,127,7,1,2730772884232,0,3,111,38322433502423,95,-19063754825507,63,8680097322239,175,6,1,6714647260666,0,1,47,16384637305392,191,7,1,1240013903177,0,2,175,38322433502423,63,19115410189624,239,7,1,5474633357489,0,2,175,8680097322239] ++ [111,19115410189624,255,8,1,0,0,3,239,43797066859912,191,9920111225416,127,21846183073856])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239,255],26,255,-42318583734232,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4820302134337,0,26412182036322,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,4816612465472,0,26408492367457,[(0, 3689668865)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩] [⟨2,4816612465472,0,28324975506977,[(0, 3689668865)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,6729405936127,0,32150562448287,[(2, -3825586941310),(1, -3825586941310)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4812922796607,0,26401113029727,[(1, 7379337730)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6725716267262,0,32139493441692,[(5, -5738380411965),(3, 11069006595)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4812922796607,0,29955573578831,[(1, 7379337730)],[9,11,13,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6725716267262,0,37610437130316,[(9, -5738380411965),(3, 11069006595)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4809233127742,0,29944504572236,[(9, 11069006595),(5, 11069006595)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6722026598397,0,37595678454856,[(13, -7651173882620),(11, 14758675460),(7, 14758675460)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1251082909773,0,10240960011736,[(7, 21898533429956)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1247393240908,0,10222511667411,[(23, 18448344325),(15, 27373166787445)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,9452799482628,0,56445584891135,[(3, -8170180639503)],[35,39,43,47,55,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,9449109813763,0,56430826215675,[(35, 14758675460),(7, -10893574186004)],[39,47,55,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,9449109813763,0,61901769904299,[(35, 14758675460),(11, -10893574186004)],[43,47,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,9445420144898,0,61883321559974,[(43, 18448344325),(39, 18448344325),(15, -13616967732505)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3974476456274,0,29057659428230,[(39, 27373166787445),(23, -13616967732505)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3970786787409,0,29035521415040,[(55, 22138013190),(47, 32847800144934),(31, -16340361279006)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,5482012695220,0,35630228393283,[(15, 6200069515885)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7379337731,0,2782428248349,[(79, 32847800144934),(31, 7440083419062)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,8205406241721,0,60168616576279,[(79, -16340361279006),(47, 7440083419062)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,2730772884232,0,21846183073856,[(111, 38322433502423),(95, -19063754825507),(63, 8680097322239)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨22,6714647260666,0,48242544727839,[(47, 16384637305392)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1240013903177,0,9920111225416,[(175, 38322433502423),(63, 19115410189624)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨24,5474633357489,0,43797066859912,[(175, 8680097322239),(111, 19115410189624)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 43797066859912),(191, 9920111225416),(127, 21846183073856)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(25, 181, 499295999007401),(24, 44, -1484094828027010),(23, 55, -497108774757485),(22, 18, -757398407632266),(21, 82, -1783564469498304),(20, 26, -1379938837125270),(19, 19, -222176815489321),(18, 8, -330815569307016),(17, 37, -1136784347184921),(16, 8, -260171435749406),(15, 18, -1052321879129322),(14, 5, -281577247639218),(13, 5, -281577247639218),(12, 2, -108621323292360),(11, 11, -235984564951459),(10, 3, -74609118849898),(9, 8, -380416125434096),(8, 2, -84592891442084),(7, 3, -140304719139766),(6, 1, -42307514727637),(5, 3, -140304719139766),(4, 1, -42307514727637),(3, 2, -92280962013354),(2, 1, -42314894065367),(1, 1, -42314894065367),(0, 1, -42318583734232)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,18,[]⟩,⟨5,21,[]⟩,⟨7,16,[]⟩,⟨9,9,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R04435

namespace NOTTKernel.R04435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04435

namespace NOTTKernel.R04435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04435

namespace NOTTKernel.R04435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04435

namespace NOTTKernel.R04435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04435

namespace NOTTKernel.R04435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04435

namespace NOTTKernel.R04435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R04435

namespace NOTTKernel.R04435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,15,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04435
