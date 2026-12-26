import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,11,203],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036014508586,[],[[18441023827030000,7,4,5],[191499781720200000,4,5,6],[31204499000480000,7,6,7],[19189994292670000000,1,8],[1205452082846000000000,5,7,8],[40016120650000000,1,0],[40016120650000000,1,1],[40016120650000000,1,2],[40016120650000000,1,3],[40016120650000000,1,4],[40016120650000000,1,5],[40016120650000000,1,6],[40016120650000000,1,7]]⟩
def wire : List Int := ((([9,7,-17669746426741,37,0,0,0,1951012325784,0,0,1,1,0,1947010713719,0,1,0,4001612065,2,1,0,1947010713719,0,1,0,4001612065,3,2,1,1943009101654,0,2,2,8003224130,1,8003224130,5,2,1,2540772589968,0,1,1,-1187523752498,7,3,1,2536770977903] ++ [0,2,5,12004836195,3,-1781285628747,11,3,1,4059459236185,0,1,3,-6349350403593,15,4,1,4653221112434,0,2,11,-2375047504996,7,-8465800538124,21,3,1,234316947980,0,1,5,6919366925964,23,4,1,230315335915,0,2,21,16006448260,7,9225822567952,31,5,1,2346765470446,0,2]) ++ ([23,-10582250672655,15,11532278209940,37,3,1,2326463702312,0,1,5,642926662968,39,4,1,2322462090247,0,2,37,16006448260,7,857235550624,47,5,1,4438912224778,0,2,39,-10582250672655,15,1071544438280,53,4,1,20008060324,0,2,37,9225822567952,21,857235550624,55,5,1,16006448259,0,3] ++ [53,20008060325,39,11532278209940,23,1071544438280,63,6,1,2132456582790,0,3,55,-12698700807186,47,13838733851928,31,1285853325936,75,4,1,1935005877525,0,1,11,8497813434640,79,5,1,2528767753774,0,2,75,-2968809381245,15,10622266793300,95,6,1,222312111786,0,2,79,13838733851928,31,12746720151960,111,6])) ++ (([1,2314458866118,0,2,79,1285853325936,47,12746720151960,127,7,1,8003224130,0,3,111,16145189493916,95,1500162213592,63,14871173510620,139,4,1,4765003358476,0,1,11,-2822176489164,143,5,1,5358765234725,0,2,139,-2968809381245,15,-3527720611455,159,6,1,3052309592737,0,2,143,13838733851928,31,-4233264733746] ++ [175,6,1,5144456347069,0,2,143,1285853325936,47,-4233264733746,191,7,1,2838000705081,0,3,175,16145189493916,159,1500162213592,63,-4938808856037,203,5,1,2640549999816,0,2,139,10622266793300,75,-3527720611455,207,6,1,3234311876065,0,3,203,-3562571257494,143,12746720151960,79,-4233264733746,223,7,1,927856234077]) ++ ([0,3,207,16145189493916,159,14871173510620,95,-4938808856037,239,7,1,3020002988409,0,3,207,1500162213592,175,14871173510620,111,-4938808856037,255,8,1,713547346421,0,4,239,18451645135904,223,1714471101248,191,16995626869280,127,-5644352978328,459,6,1,1927002653395,0,1,203,4281284078526,463,7,1,2520764529644,0,2] ++ [459,-4156333133743,207,4994831424947,479,8,1,214308887656,0,2,463,18451645135904,223,5708378771368,495,8,1,2306455641988,0,2,463,1714471101248,239,5708378771368,511,9,1,0,0,3,495,20758100777892,479,1928779988904,255,6421926117789])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,459,463,479,495,511],37,511,-17669746426741,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1951012325784,0,9563134239375,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,459,463,479,495,511]⟩] [⟨1,1947010713719,0,9559132627310,[(0, 4001612065)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,459,463,479,495,511]⟩]) (HAppend.hAppend [⟨2,1947010713719,0,11474130444510,[(0, 4001612065)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,459,463,479,495,511]⟩] [⟨3,1943009101654,0,11466127220380,[(2, 8003224130),(1, 8003224130)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,459,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2540772589968,0,10746656379808,[(1, -1187523752498)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2536770977903,0,13247412849127,[(5, 12004836195),(3, -1781285628747)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4059459236185,0,21645473258376,[(3, -6349350403593)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,459,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4653221112434,0,26556733714953,[(11, -2375047504996),(7, -8465800538124)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,234316947980,0,3827289453844,[(5, 6919366925964)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,230315335915,0,4021590281175,[(21, 16006448260),(7, 9225822567952)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2346765470446,0,15024455505013,[(23, -10582250672655),(15, 11532278209940)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,2326463702312,0,12195876471172,[(5, 642926662968)],[37,39,47,53,55,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2322462090247,0,14482324052835,[(37, 16006448260),(7, 857235550624)],[39,47,55,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4438912224778,0,29487480502009,[(39, -10582250672655),(15, 1071544438280)],[47,63,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,20008060324,0,2970053903220,[(37, 9225822567952),(21, 857235550624)],[53,55,63,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,16006448259,0,2950045842895,[(53, 20008060325),(39, 11532278209940),(23, 1071544438280)],[55,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2132456582790,0,15648746650081,[(55, -12698700807186),(47, 13838733851928),(31, 1285853325936)],[63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,1935005877525,0,13147659823736,[(11, 8497813434640)],[75,79,95,111,127,203,207,223,239,255,459,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,2528767753774,0,16116469204981,[(75, -2968809381245),(15, 10622266793300)],[79,95,111,127,207,223,239,255,463,479,495,511]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,222312111786,0,2277735353053,[(79, 13838733851928),(31, 12746720151960)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2314458866118,0,16922762633377,[(79, 1285853325936),(47, 12746720151960)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,8003224130,0,777573139461,[(111, 16145189493916),(95, 1500162213592),(63, 14871173510620)],[127,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨22,4765003358476,0,30842043789994,[(11, -2822176489164)],[139,143,159,175,191,203,207,223,239,255,459,463,479,495,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5358765234725,0,36347066122820,[(139, -2968809381245),(15, -3527720611455)],[143,159,175,191,207,223,239,255,463,479,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,3052309592737,0,22508332270892,[(143, 13838733851928),(31, -4233264733746)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,5144456347069,0,39562742480985,[(143, 1285853325936),(47, -4233264733746)],[175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨26,2838000705081,0,23417552987069,[(175, 16145189493916),(159, 1500162213592),(63, -4938808856037)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,2640549999816,0,20219776996694,[(139, 10622266793300),(75, -3527720611455)],[203,207,223,239,255,459,463,479,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,3234311876065,0,23782348254188,[(203, -3562571257494),(143, 12746720151960),(79, -4233264733746)],[207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,927856234077,0,7637158760272,[(207, 16145189493916),(159, 14871173510620),(95, -4938808856037)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,3020002988409,0,24873571253693,[(207, 1500162213592),(175, 14871173510620),(111, -4938808856037)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨31,713547346421,0,6421926117789,[(239, 18451645135904),(223, 1714471101248),(191, 16995626869280),(127, -5644352978328)],[255,511]⟩] (List.replicate 203 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,1927002653395,0,16224091991065,[(203, 4281284078526)],[459,463,479,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨33,2520764529644,0,20380425124808,[(459, -4156333133743),(207, 4994831424947)],[463,479,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,214308887656,0,1928779988904,[(463, 18451645135904),(223, 5708378771368)],[479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨35,2306455641988,0,20758100777892,[(463, 1714471101248),(239, 5708378771368)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨36,0,0,0,[(495, 20758100777892),(479, 1928779988904),(255, 6421926117789)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,459,463,479,495]⟩
def initial : Sparse.Cells := [(36, 364, 1432481074126480),(35, 72, -917601574809101),(34, 72, 57338812709611),(33, 22, -338066929383901),(32, 4, -53362865407810),(31, 220, -753535324896922),(30, 50, -902671948221056),(29, 50, -295949389464776),(28, 18, -357985697090165),(27, 4, -70488001721914),(26, 60, -1145697650238840),(25, 16, -488408393145806),(24, 16, -316852359290582),(23, 7, -213115757568578),(22, 2, -53658536966606),(21, 60, -98598582286970),(20, 16, -242198612303069),(19, 16, -70642578447845),(18, 7, -119725840697195),(17, 2, -31018557118998),(16, 28, -484475877153544),(15, 10, -84907571345608),(14, 2, -20061185426840),(13, 9, -246194226255066),(12, 4, -73341946973639),(11, 1, -18210341904206),(10, 9, -162508356081786),(9, 4, -41959745658659),(8, 1, -11933901641210),(7, 5, -135880998782207),(6, 2, -48014183988278),(5, 3, -57719318169565),(4, 1, -18853268567174),(3, 2, -35315483181092),(2, 1, -17665744814676),(1, 1, -17665744814676),(0, 1, -17669746426741)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,64,[]⟩]
def batchB002 : List Choice := [⟨7,16,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,60,[]⟩]
def batchB006 : List Choice := [⟨23,19,[]⟩,⟨31,6,[]⟩,⟨37,12,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,11,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨75,5,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨459,0,[]⟩]
def batchB030 : List Choice := [⟨463,0,[]⟩,⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB006 batchB030))⟩
end NOTTKernel.R08107

namespace NOTTKernel.R08107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08107

namespace NOTTKernel.R08107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08107

namespace NOTTKernel.R08107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08107

namespace NOTTKernel.R08107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08107

namespace NOTTKernel.R08107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08107

namespace NOTTKernel.R08107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08107

namespace NOTTKernel.R08107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB030 : batchB030.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08107

namespace NOTTKernel.R08107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB006 passB030))
end NOTTKernel.R08107

namespace NOTTKernel.R08107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,11,203],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08107
