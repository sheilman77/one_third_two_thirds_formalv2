import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,11,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055223878545,[],[[18009933773510000,7,4,5],[175521590986900000,4,5,6],[32218953563900000,7,6,7],[17613518963740000000,1,8],[1466679446521000000000,5,7,8],[61359865050000000,1,0],[61359865050000000,1,1],[61359865050000000,1,2],[61359865050000000,1,3],[61359865050000000,1,4],[61359865050000000,1,5],[61359865050000000,1,6],[61359865050000000,1,7]]⟩
def wire : List Int := ((([9,7,-16179281854851,38,0,0,0,1810439788411,0,0,1,1,0,1804303801906,0,1,0,6135986505,2,1,0,1804303801906,0,1,0,6135986505,3,2,1,1798167815401,0,2,2,12271973010,1,12271973010,5,2,1,2373584437581,0,1,1,-1138561271350,7,3,1,2367448451076] ++ [0,2,5,18407959515,3,-1707841907025,11,3,1,4059513366248,0,1,3,-6784036652541,15,4,1,4756573720162,0,2,11,-2788241415656,7,-9556501076344,21,3,1,118818169785,0,1,5,6764298803388,23,4,1,112682183280,0,2,21,24543946020,7,9019065071184,31,5,1,2501807452366,0,2]) ++ ([23,-11945626345430,15,11273831338980,37,3,1,2285446200320,0,1,5,264414711783,39,4,1,2279310213815,0,2,37,24543946020,7,352552949044,47,5,1,4668435482901,0,2,39,-11945626345430,15,440691186305,53,4,1,30679932524,0,2,37,9019065071184,21,352552949044,55,5,1,24543946019,0,3] ++ [53,30679932525,39,11273831338980,23,440691186305,63,6,1,2413669215105,0,3,55,-14334751614516,47,13528597606776,31,528829423566,79,5,1,2355176478067,0,1,15,12006986210475,95,6,1,100410210271,0,2,79,13528597606776,31,14408383452570,111,6,1,2267038240806,0,2,79,528829423566,47,14408383452570,127,7])) ++ (([1,12271973010,0,3,111,15783363874572,95,616967660827,63,16809780694665,139,4,1,4341913843091,0,1,11,-1129601907372,143,5,1,5038974197005,0,2,139,-3485301769570,15,-1412002384215,159,6,1,2784207929209,0,2,143,13528597606776,31,-1694402861058,175,6,1,4950835959744,0,2,143,528829423566,47,-1694402861058] ++ [191,7,1,2696069691948,0,3,175,15783363874572,159,616967660827,63,-1976803337901,207,6,1,2637576954910,0,2,143,14408383452570,79,-1694402861058,223,7,1,382810687114,0,3,207,15783363874572,159,16809780694665,95,-1976803337901,239,7,1,2549438717649,0,3,207,616967660827,175,16809780694665,111,-1976803337901,255,8]) ++ ([1,294672449853,0,4,239,18038130142368,223,705105898088,191,19211177936760,127,-2259203814744,399,6,1,4744301747152,0,1,143,1768034699118,415,7,1,2489535479356,0,2,399,15783363874572,159,2062707148971,431,7,1,4656163509891,0,2,399,616967660827,175,2062707148971,447,8,1,2401397242095,0,3,431,18038130142368] ++ ([415,705105898088,191,2357379598824,463,7,1,2342904505057,0,2,399,16809780694665,207,2062707148971,479,8,1,88138237261,0,3,463,18038130142368,415,19211177936760,223,2357379598824,495,8,1,2254766267796,0,3,463,705105898088,431,19211177936760,239,2357379598824,511,9,1,0,0,4,495,20292896410164,479,793244135349] ++ [447,21612575178855,255,2652052048677]))))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511],38,511,-16179281854851,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1810439788411,0,8882983714194,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] [⟨1,1804303801906,0,8876847727689,[(0, 6135986505)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩]) (HAppend.hAppend [⟨2,1804303801906,0,10632063637556,[(0, 6135986505)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] [⟨3,1798167815401,0,10619791664546,[(2, 12271973010),(1, 12271973010)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2373584437581,0,10015408999039,[(1, -1138561271350)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2367448451076,0,12327633571571,[(5, 18407959515),(3, -1707841907025)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4059513366248,0,23757158296355,[(3, -6784036652541)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4756573720162,0,26545399712011,[(11, -2788241415656),(7, -9556501076344)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,118818169785,0,3251110195651,[(5, 6764298803388)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,112682183280,0,3308568500387,[(21, 24543946020),(7, 9019065071184)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2501807452366,0,15418199347330,[(23, -11945626345430),(15, 11273831338980)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2285446200320,0,11917622317791,[(5, 264414711783)],[37,39,47,53,55,63,111,127,175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2279310213815,0,14141708653062,[(37, 24543946020),(7, 352552949044)],[39,47,55,63,111,127,175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4668435482901,0,30584595561075,[(39, -11945626345430),(15, 440691186305)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,30679932524,0,2898557246607,[(37, 9019065071184),(21, 352552949044)],[53,55,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,24543946019,0,2867877314082,[(53, 30679932525),(39, 11273831338980),(23, 440691186305)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2413669215105,0,17202628928598,[(55, -14334751614516),(47, 13528597606776),(31, 528829423566)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2355176478067,0,14538413501536,[(15, 12006986210475)],[79,95,111,127,207,223,239,255,463,479,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,100410210271,0,1009815894760,[(79, 13528597606776),(31, 14408383452570)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2267038240806,0,16176212108505,[(79, 528829423566),(47, 14408383452570)],[111,127,239,255,495,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,12271973010,0,392848233933,[(111, 15783363874572),(95, 616967660827),(63, 16809780694665)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,4341913843091,0,29857069291745,[(11, -1129601907372)],[139,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5038974197005,0,33342371061315,[(139, -3485301769570),(15, -1412002384215)],[143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,2784207929209,0,19960404428838,[(143, 13528597606776),(31, -1694402861058)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4950835959744,0,37499962885710,[(143, 528829423566),(47, -1694402861058)],[175,191,239,255,431,447,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,2696069691948,0,21863229985437,[(175, 15783363874572),(159, 616967660827),(63, -1976803337901)],[191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,2637576954910,0,18933987608745,[(143, 14408383452570),(79, -1694402861058)],[207,223,239,255,463,479,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,382810687114,0,3150623734173,[(207, 15783363874572),(159, 16809780694665),(95, -1976803337901)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2549438717649,0,20690182191045,[(207, 616967660827),(175, 16809780694665),(111, -1976803337901)],[239,255,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,294672449853,0,2652052048677,[(239, 18038130142368),(223, 705105898088),(191, 19211177936760),(127, -2259203814744)],[255,511]⟩]) (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨30,4744301747152,0,35641154972382,[(143, 1768034699118)],[399,415,431,447,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,2489535479356,0,20004422072109,[(399, 15783363874572),(159, 2062707148971)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨32,4656163509891,0,39504074346924,[(399, 616967660827),(175, 2062707148971)],[431,447,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,2401397242095,0,21612575178855,[(431, 18038130142368),(415, 705105898088),(191, 2357379598824)],[447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨34,2342904505057,0,18831374277717,[(399, 16809780694665),(207, 2062707148971)],[463,479,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,88138237261,0,793244135349,[(463, 18038130142368),(415, 19211177936760),(223, 2357379598824)],[479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨36,2254766267796,0,20292896410164,[(463, 705105898088),(431, 19211177936760),(239, 2357379598824)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨37,0,0,0,[(495, 20292896410164),(479, 793244135349),(447, 21612575178855),(255, 2652052048677)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495]⟩
def initial : Sparse.Cells := [(37, 474, 2808252521360634),(36, 84, -833254387100508),(35, 84, 291225560747157),(34, 19, -216640100105221),(33, 106, -1371197752408131),(32, 23, -600283253315697),(31, 23, -316454981315612),(30, 7, -182969935417888),(29, 200, 128899915604994),(28, 42, -570595081439350),(27, 42, -59270866233090),(26, 12, -176091115337640),(25, 60, -1026996722636750),(24, 16, -454635405907134),(23, 16, -276971907403264),(22, 7, -195346178311714),(21, 2, -48149024910498),(20, 56, -27608590364904),(19, 14, -188553416508526),(18, 14, -36889454371076),(17, 5, -73131606888626),(16, 28, -502444220431508),(15, 10, -76795853159106),(14, 2, -18223082743993),(13, 9, -247741407810860),(12, 4, -68995820419664),(11, 1, -17047292427913),(10, 9, -161076286589460),(9, 4, -36496399961639),(8, 1, -10547408336308),(7, 5, -133166537941001),(6, 2, -45889821095754),(5, 3, -53030730784903),(4, 1, -17311707139696),(3, 2, -32321747790672),(2, 1, -16173145868346),(1, 1, -16173145868346),(0, 1, -16179281854851)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,20,[]⟩,⟨5,60,[]⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,41,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,12,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩]
def batchB011 : List Choice := [⟨53,6,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨463,0,[]⟩,⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB011))⟩
end NOTTKernel.R08197

namespace NOTTKernel.R08197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08197

namespace NOTTKernel.R08197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08197

namespace NOTTKernel.R08197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08197

namespace NOTTKernel.R08197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08197

namespace NOTTKernel.R08197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08197

namespace NOTTKernel.R08197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08197

namespace NOTTKernel.R08197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB011))
end NOTTKernel.R08197

namespace NOTTKernel.R08197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,11,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08197
