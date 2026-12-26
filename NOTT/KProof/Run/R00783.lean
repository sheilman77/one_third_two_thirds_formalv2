import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068799516577,[],[[132588732766900000,4,1,2],[34549023660420000,7,4,5],[2168528168083000000000,5,5,6],[882153970124000,12,3,5],[108426408404150000000,25,6,20,157],[98285023680000000,1,0],[98285023680000000,1,1],[98285023680000000,1,2],[98285023680000000,1,3],[98285023680000000,1,4],[98285023680000000,1,5],[98285023680000000,1,6]]⟩
def wire : List Int := (([7,4,-14521285925760,26,0,0,0,2333852282111,0,0,1,1,1,2420548377198,0,1,0,-86696095087,2,1,1,901611854620,0,1,0,1432240427491,3,2,1,988307949707,0,2,2,-173392190174,1,2864480854982,5,2,1,6667326756208,0,1,1,-8493556758020,7,3,1,5235086328717] ++ ([0,2,5,4296721282473,3,-12740335137030,9,2,1,1528565904706,0,1,1,1783964944984,11,3,1,96325477215,0,2,9,4296721282473,3,2675947417476,13,3,1,5775344283716,0,2,9,-12740335137030,5,2675947417476,15,4,1,4343103856225,0,3,13,5728961709964,11,-16987113516040,7,3567929889968,21,3] ++ [1,2343879904719,0,1,5,12970340554467,23,4,1,911639477228,0,2,21,5728961709964,7,17293787405956,29,4,1,1451897432227,0,2,21,3567929889968,13,17293787405956,31,5,1,19657004736,0,3,29,7161202137455,23,4459912362460,15,21617234257445,37,3,1,6657498253840,0,1,5,29485507104,39,4])) ++ ([1,5225257826349,0,2,37,5728961709964,7,39314009472,45,4,1,5765515781348,0,2,37,3567929889968,13,39314009472,47,5,1,4333275353857,0,3,45,7161202137455,39,4459912362460,15,49142511840,53,4,1,2334051402351,0,2,37,17293787405956,21,39314009472,55,5,1,901810974860,0,3,53,7161202137455] ++ ([39,21617234257445,23,49142511840,61,5,1,1442068929859,0,3,53,4459912362460,45,21617234257445,29,49142511840,63,6,1,9828502368,0,4,61,8593442564946,55,5351894834952,47,25940681108934,31,58971014208,103,5,1,5215429323981,0,1,39,49142511840,111,6,1,4323446851489,0,2,103,5351894834952,47,58971014208] ++ [119,6,1,891982472492,0,2,103,25940681108934,55,58971014208,127,7,1,0,0,3,119,6243877307444,111,30264127960423,63,68799516576])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,103,111,119,127],26,127,-14521285925760,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2333852282111,0,8692686926982,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2420548377198,0,10298319544647,[(0, -86696095087)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,103,111,119,127]⟩] [⟨2,901611854620,0,7260446499491,[(0, 1432240427491)],[2,3,7,11,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,988307949707,0,7433838689665,[(2, -173392190174),(1, 2864480854982)],[3,7,11,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6667326756208,0,23286985157675,[(1, -8493556758020)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5235086328717,0,21881470299200,[(5, 4296721282473),(3, -12740335137030)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1528565904706,0,9054612554662,[(1, 1783964944984)],[9,11,13,15,29,31,45,47,61,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,96325477215,0,4757891272189,[(9, 4296721282473),(3, 2675947417476)],[11,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5775344283716,0,24582760074195,[(9, -12740335137030),(5, 2675947417476)],[13,15,29,31,45,47,61,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4343103856225,0,21745004788229,[(13, 5728961709964),(11, -16987113516040),(7, 3567929889968)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,2343879904719,0,10316644603208,[(5, 12970340554467)],[21,23,29,31,53,55,61,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,911639477228,0,4587682893244,[(21, 5728961709964),(7, 17293787405956)],[23,31,55,63,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,1451897432227,0,7288972668239,[(21, 3567929889968),(13, 17293787405956)],[29,31,61,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,19657004736,0,127770530784,[(29, 7161202137455),(23, 4459912362460),(15, 21617234257445)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,6657498253840,0,29875683894939,[(5, 29485507104)],[37,39,45,47,53,55,61,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,5225257826349,0,27037928608973,[(37, 5728961709964),(7, 39314009472)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,5765515781348,0,30279476338967,[(37, 3567929889968),(13, 39314009472)],[45,47,61,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4333275353857,0,26009480625510,[(45, 7161202137455),(39, 4459912362460),(15, 49142511840)],[47,63,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,2334051402351,0,12581896488983,[(37, 17293787405956),(21, 39314009472)],[53,55,61,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,901810974860,0,5420694351528,[(53, 7161202137455),(39, 21617234257445),(23, 49142511840)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,1442068929859,0,8662242081522,[(53, 4459912362460),(45, 21617234257445),(29, 49142511840)],[61,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,9828502368,0,68799516576,[(61, 8593442564946),(55, 5351894834952),(47, 25940681108934),(31, 58971014208)],[63,127]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨22,5215429323981,0,32184558416378,[(39, 49142511840)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4323446851489,0,30264127960423,[(103, 5351894834952),(47, 58971014208)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,891982472492,0,6243877307444,[(103, 25940681108934),(55, 58971014208)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 6243877307444),(111, 30264127960423),(63, 68799516576)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,103,111,119]⟩
def initial : Sparse.Cells := [(25, 81, 491511366491755),(24, 14, -5178687341129),(23, 19, -348505818166292),(22, 4, -86320006110785),(21, 48, 179460781651275),(20, 8, -25332271081899),(19, 10, -23211115808160),(18, 2, -15870150080735),(17, 15, -284477956608435),(16, 3, -65415438937135),(15, 4, -86516576158145),(14, 1, -23072053271763),(13, 15, 220854433551),(12, 3, -17965637096804),(11, 4, -21812300921330),(10, 1, -10131198224400),(9, 8, -172262337470080),(8, 2, -45989943574284),(7, 3, -28181339812746),(6, 1, -12824017075863),(5, 3, -69291426624762),(4, 1, -23101538778867),(3, 2, -25005938854308),(2, 1, -13089045498269),(1, 1, -14607982020847),(0, 1, -14521285925760)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,8,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00783

namespace NOTTKernel.R00783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00783

namespace NOTTKernel.R00783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00783

namespace NOTTKernel.R00783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00783

namespace NOTTKernel.R00783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00783

namespace NOTTKernel.R00783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00783

namespace NOTTKernel.R00783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00783
