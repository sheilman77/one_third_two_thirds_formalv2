import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,23,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003781633816,[],[[795233106179700000,0,3,4],[9929425353430000,7,6,7],[52736320143000000000,25,7,20,173],[4727042270000000,1,0],[4727042270000000,1,1],[4727042270000000,1,2],[4727042270000000,1,3],[4727042270000000,1,4],[4727042270000000,1,5],[4727042270000000,1,6],[4727042270000000,1,7]]⟩
def wire : List Int := (([8,1,-11261607908465,28,0,0,0,1058508036675,0,0,1,1,1,1058035332448,0,1,0,472704227,2,1,1,1058035332448,0,1,0,472704227,3,2,1,1057562628221,0,2,2,945408454,1,945408454,5,2,1,1304358495381,0,1,1,-492646325866,7,3,1,1303885791154] ++ ([0,2,5,1418112681,3,-738969488799,11,3,1,1057089923994,0,1,3,1418112681,15,4,1,1303413086927,0,2,11,-985292651732,7,1890816908,21,3,1,1303885791154,0,1,5,7953749174478,23,4,1,1303413086927,0,2,21,1890816908,7,7954221878705,31,5,1,1302940382700,0,2] ++ [23,2363521135,15,2363521135,43,4,1,1056617219767,0,1,11,1890816908,47,5,1,1302940382700,0,2,43,-1231615814665,15,2363521135,63,6,1,1302467678473,0,2,47,2836225362,31,2836225362,87,5,1,63201980198,0,1,23,6201055533645,95,6,1,62729275971,0,2,87,2836225362])) ++ ([31,7441266640374,127,7,1,62256571744,0,2,95,3308929589,63,8681477747103,133,3,1,1242101923637,0,1,5,186769715232,135,4,1,1241629219410,0,2,133,1890816908,7,249026286976,143,5,1,1241156515183,0,2,135,2363521135,15,311282858720,149,4,1,1241629219410,0,2,133,7954221878705] ++ ([21,249026286976,151,5,1,1241156515183,0,3,149,2363521135,135,7954694582932,23,311282858720,159,6,1,1240683810956,0,3,151,2836225362,143,2836225362,31,373539430464,175,6,1,1240683810956,0,2,143,2836225362,47,373539430464,191,7,1,1240211106729,0,3,175,3308929589,159,3308929589,63,435796002208] ++ [215,6,1,945408454,0,2,151,7441266640374,87,373539430464,223,7,1,472704227,0,3,215,3308929589,159,8681477747103,95,435796002208,255,8,1,0,0,3,223,3781633816,191,9921688853832,127,498052573952])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223,255],28,255,-11261607908465,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1058508036675,0,6900751371163,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223,255]⟩] (HAppend.hAppend [⟨1,1058035332448,0,6900278666936,[(0, 472704227)],[1,3,5,7,11,15,21,23,31,43,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223,255]⟩] [⟨2,1058035332448,0,6900278666936,[(0, 472704227)],[2,3,7,11,15,23,31,43,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩])) (HAppend.hAppend [⟨3,1057562628221,0,6899333258482,[(2, 945408454),(1, 945408454)],[3,7,11,15,23,31,43,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1304358495381,0,7886516727122,[(1, -492646325866)],[5,7,15,21,23,31,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1303885791154,0,7885098614441,[(5, 1418112681),(3, -738969488799)],[7,15,23,31,47,63,87,95,127,135,143,151,159,175,191,215,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1057089923994,0,6897915145801,[(3, 1418112681)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1303413086927,0,7883207797533,[(11, -985292651732),(7, 1890816908)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1303885791154,0,6583576344422,[(5, 7953749174478)],[21,23,31,63,87,95,127,149,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1303413086927,0,6581685527514,[(21, 1890816908),(7, 7954221878705)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1302940382700,0,7880844276398,[(23, 2363521135),(15, 2363521135)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1056617219767,0,7950750731752,[(11, 1890816908)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1302940382700,0,9182366546417,[(43, -1231615814665),(15, 2363521135)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1302467678473,0,9179530321055,[(47, 2836225362),(31, 2836225362)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,63201980198,0,380629993869,[(23, 6201055533645)],[87,95,127,215,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,62729275971,0,439577636024,[(87, 2836225362),(31, 7441266640374)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,62256571744,0,498052573952,[(95, 3308929589),(63, 8681477747103)],[127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨17,1242101923637,0,8692349944324,[(5, 186769715232)],[133,135,143,149,151,159,175,191,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,1241629219410,0,8690459127416,[(133, 1890816908),(7, 249026286976)],[135,143,151,159,175,191,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1241156515183,0,8688095606281,[(135, 2363521135),(15, 311282858720)],[143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨20,1241629219410,0,7450720724914,[(133, 7954221878705),(21, 249026286976)],[149,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1241156515183,0,7448357203779,[(149, 2363521135),(135, 7954694582932),(23, 311282858720)],[151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1240683810956,0,8685259380919,[(151, 2836225362),(143, 2836225362),(31, 373539430464)],[159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1240683810956,0,9924997783421,[(143, 2836225362),(47, 373539430464)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1240211106729,0,9921688853832,[(175, 3308929589),(159, 3308929589),(63, 435796002208)],[191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,945408454,0,7090563405,[(151, 7441266640374),(87, 373539430464)],[215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,472704227,0,3781633816,[(215, 3308929589),(159, 8681477747103),(95, 435796002208)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 3781633816),(191, 9921688853832),(127, 498052573952)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,133,135,143,149,151,159,175,191,215,223]⟩
def initial : Sparse.Cells := [(27, 144, 115858744637237),(26, 55, 83602365221518),(25, 14, 48674847162228),(24, 60, -555794952102384),(23, 16, -187794005871094),(22, 28, -214068316408234),(21, 10, -36350041208756),(20, 2, -7163796004817),(19, 9, -105235993951020),(18, 4, -46568724123625),(17, 1, -11567011814872),(16, 29, -21901514216305),(15, 13, 202784505690),(14, 4, 9118064245388),(13, 16, -161050958760300),(12, 7, -85198313961580),(11, 2, -22513761732390),(10, 9, -75898024404512),(9, 4, -15686157889192),(8, 1, -3800032355626),(7, 5, -60233138205535),(6, 2, -22517543366206),(5, 3, -35750681986589),(4, 1, -11753781530104),(3, 2, -22520379591568),(2, 1, -11261135204238),(1, 1, -11261135204238),(0, 1, -11261607908465)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,24,[]⟩,⟨2,21,[]⟩,⟨3,14,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩]
def batchB005 : List Choice := [⟨11,45,[1,7,8,9,10,13,17,18,19,26,27,28,29,32,33,35,36,37,39,40,41,42]⟩,⟨15,9,[6]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,9,[4,5,6,7]⟩,⟨47,7,[3,4,5]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,4,[1,2,3]⟩,⟨133,4,[]⟩,⟨135,3,[]⟩]
def batchB018 : List Choice := [⟨143,2,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB018))⟩
end NOTTKernel.R07033

namespace NOTTKernel.R07033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07033

namespace NOTTKernel.R07033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07033

namespace NOTTKernel.R07033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07033

namespace NOTTKernel.R07033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07033

namespace NOTTKernel.R07033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07033

namespace NOTTKernel.R07033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07033

namespace NOTTKernel.R07033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB018))
end NOTTKernel.R07033

namespace NOTTKernel.R07033
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,23,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07033
