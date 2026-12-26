import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,15,207],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016420092749,[],[[10019690427660000,7,4,5],[185411723825100000,4,5,6],[370823447650300000,4,6,7],[18559416930010000000,1,8],[1581562004228000000000,5,7,8],[18244547500000000,1,0],[18244547500000000,1,1],[18244547500000000,1,2],[18244547500000000,1,3],[18244547500000000,1,4],[18244547500000000,1,5],[18244547500000000,1,6],[18244547500000000,1,7]]⟩
def wire : List Int := ((([9,7,-16816081819722,34,0,0,0,1870537330997,0,0,1,1,0,1868712876247,0,1,0,1824454750,2,1,0,1868712876247,0,1,0,1824454750,3,2,1,1866888421497,0,2,2,3648909500,1,3648909500,5,2,1,2250907562022,0,1,1,-764389371550,7,3,1,2249083107272] ++ [0,2,5,5473364250,3,-1146584057325,11,3,1,2270003171582,0,1,3,-1209344250255,15,4,1,4503719331475,0,2,11,-8934864639572,7,-9018544896812,21,3,1,998074658927,0,1,5,3758498709285,23,4,1,996250204177,0,2,21,7297819000,7,5011331612380,31,5,1,3250886428380,0,2]) ++ ([23,-11273181121015,15,6264164515475,37,3,1,1261955176843,0,1,5,2966857155537,39,4,1,1260130722093,0,2,37,7297819000,7,3955809540716,47,5,1,3514766946296,0,2,39,-11273181121015,15,4944761925895,53,4,1,9122273748,0,2,37,5011331612380,21,3955809540716,55,5,1,7297818998,0,3] ++ [53,9122273750,39,6264164515475,23,4944761925895,63,6,1,2261934043201,0,3,55,-13527817345218,47,7516997418570,31,5933714311074,75,4,1,9122273746,0,1,11,9043523591344,79,5,1,2242838433639,0,2,75,-11168580799465,15,11304404489180,95,6,1,990005530544,0,2,79,7516997418570,31,13565285387016,111,6])) ++ (([1,1253886048460,0,2,79,5933714311074,47,13565285387016,127,7,1,1053145365,0,3,111,8769830321665,95,6922666696253,63,15826166284852,143,5,1,4777045874883,0,1,15,-1366632717040,159,6,1,3524212971788,0,2,143,7516997418570,31,-1639959260448,175,6,1,3788093489704,0,2,143,5933714311074,47,-1639959260448] ++ [191,7,1,2535260586609,0,3,175,8769830321665,159,6922666696253,63,-1913285803856,207,6,1,2516164977047,0,2,143,13565285387016,79,-1639959260448,223,7,1,1263332073952,0,3,207,8769830321665,159,15826166284852,95,-1913285803856,239,7,1,1527212591868,0,3,207,6922666696253,175,15826166284852,111,-1913285803856,255,8]) ++ ([1,274379688773,0,4,239,10022663224760,223,7911619081432,191,18087047182688,127,-2186612347264,463,7,1,2241785288274,0,1,207,1920657821411,479,8,1,988952385179,0,2,463,10022663224760,223,2195037510184,495,8,1,1252832903095,0,2,463,7911619081432,239,2195037510184,511,9,1,0,0,3,495,11275496127855] ++ [479,8900571466611,255,2469417198957])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511],34,511,-16816081819722,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1870537330997,0,9542019398278,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] [⟨1,1868712876247,0,9540194943528,[(0, 1824454750)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend [⟨2,1868712876247,0,11391716417640,[(0, 1824454750)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] [⟨3,1866888421497,0,11388067508140,[(2, 3648909500),(1, 3648909500)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2250907562022,0,10304584315078,[(1, -764389371550)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2249083107272,0,12537247329602,[(5, 5473364250),(3, -1146584057325)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2270003171582,0,12597411758395,[(3, -1209344250255)],[11,15,31,47,63,75,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4503719331475,0,26026873455696,[(11, -8934864639572),(7, -9018544896812)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,998074658927,0,6546085605793,[(5, 3758498709285)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,996250204177,0,7525915717222,[(21, 7297819000),(7, 5011331612380)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3250886428380,0,20770756934962,[(23, -11273181121015),(15, 6264164515475)],[31,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1261955176843,0,7601607677457,[(5, 2966857155537)],[37,39,47,53,55,63,111,127,175,191,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1260130722093,0,8845318306802,[(37, 7297819000),(7, 3955809540716)],[39,47,55,63,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3514766946296,0,22617920560374,[(39, -11273181121015),(15, 4944761925895)],[47,63,111,127,175,191,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,9122273748,0,2590276065077,[(37, 5011331612380),(21, 3955809540716)],[53,55,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,7297818998,0,2581153791327,[(53, 9122273750),(39, 6264164515475),(23, 4944761925895)],[55,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2261934043201,0,16108971136545,[(55, -13527817345218),(47, 7516997418570),(31, 5933714311074)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,9122273746,0,3553888167051,[(11, 9043523591344)],[75,79,95,111,127,207,223,239,255,463,479,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2242838433639,0,14722468966516,[(75, -11168580799465),(15, 11304404489180)],[79,95,111,127,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,990005530544,0,7205471547946,[(79, 7516997418570),(31, 13565285387016)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1253886048460,0,9052635173358,[(79, 5933714311074),(47, 13565285387016)],[111,127,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1053145365,0,282804851693,[(111, 8769830321665),(95, 6922666696253),(63, 15826166284852)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4777045874883,0,32716151989070,[(15, -1366632717040)],[143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,3524212971788,0,26207202565241,[(143, 7516997418570),(31, -1639959260448)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3788093489704,0,28318246708569,[(143, 5933714311074),(47, -1639959260448)],[175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2535260586609,0,20556464381645,[(175, 8769830321665),(159, 6922666696253),(63, -1913285803856)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2516164977047,0,19150866602054,[(143, 13565285387016),(79, -1639959260448)],[207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1263332073952,0,10381036280389,[(207, 8769830321665),(159, 15826166284852),(95, -1913285803856)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1527212591868,0,12492080423717,[(207, 6922666696253),(175, 15826166284852),(111, -1913285803856)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,274379688773,0,2469417198957,[(239, 10022663224760),(223, 7911619081432),(191, 18087047182688),(127, -2186612347264)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 207 (default : Site)) [⟨30,2241785288274,0,18923234691371,[(207, 1920657821411)],[463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,988952385179,0,8900571466611,[(463, 10022663224760),(223, 2195037510184)],[479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,1252832903095,0,11275496127855,[(463, 7911619081432),(239, 2195037510184)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(495, 11275496127855),(479, 8900571466611),(255, 2469417198957)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495]⟩
def initial : Sparse.Cells := [(33, 308, 530014035133016),(32, 54, -425182593077764),(31, 54, -337574261129652),(30, 12, -180112210555920),(29, 200, -290620200552132),(28, 42, -432201386926756),(27, 42, -369925584698580),(26, 12, -203160104412852),(25, 56, -999113399610828),(24, 14, -337423417323950),(23, 14, -318951781069830),(22, 5, -141285991364100),(21, 60, -124297587570720),(20, 16, -165643620671222),(19, 16, -144005418202110),(18, 7, -118220825160696),(17, 2, -17952858228766),(16, 28, -508861156959932),(15, 10, -83101881448812),(14, 2, -19464796455126),(13, 9, -211046364171188),(12, 4, -56224621537703),(11, 1, -14611789580985),(10, 9, -200491143454548),(9, 4, -52266413768963),(8, 1, -13820148027237),(7, 5, -134452827778900),(6, 2, -36039905411454),(5, 3, -53487558397866),(4, 1, -17578646736522),(3, 2, -33621216910944),(2, 1, -16814257364972),(1, 1, -16814257364972),(0, 1, -16816081819722)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,24,[]⟩,⟨5,60,[]⟩]
def batchB002 : List Choice := [⟨7,12,[]⟩,⟨11,4,[]⟩,⟨15,0,[]⟩,⟨21,29,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨37,23,[]⟩]
def batchB009 : List Choice := [⟨39,8,[]⟩,⟨47,4,[]⟩,⟨53,15,[11,12]⟩,⟨55,9,[6]⟩,⟨63,2,[]⟩,⟨75,7,[]⟩,⟨79,4,[]⟩,⟨95,5,[2]⟩,⟨111,4,[]⟩,⟨127,5,[1,2]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨463,0,[]⟩,⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB009))⟩
end NOTTKernel.R08135

namespace NOTTKernel.R08135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08135

namespace NOTTKernel.R08135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08135

namespace NOTTKernel.R08135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08135

namespace NOTTKernel.R08135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08135

namespace NOTTKernel.R08135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08135

namespace NOTTKernel.R08135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08135

namespace NOTTKernel.R08135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB009))
end NOTTKernel.R08135

namespace NOTTKernel.R08135
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,15,207],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08135
