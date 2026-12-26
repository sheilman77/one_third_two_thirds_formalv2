import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,16],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10113295616542,[],[[23274938435270000,7,2,3],[33792496620600000,7,3,4],[17085074337870000000,1,5],[1689624831030000000000,5,4,5],[914006832353000,13,1,3,4],[188826027570000000,1,0],[188826027570000000,1,1],[188826027570000000,1,2],[188826027570000000,1,3],[188826027570000000,1,4]]⟩
def wire : List Int := (([6,3,-9133902435966,30,0,0,0,4332457782106,0,0,1,1,1,4892073774158,0,1,0,-559615992052,2,1,1,3399568346996,0,1,0,932889435110,3,2,1,3959184339048,0,2,2,-1119231984104,1,1865778870220,5,2,1,1967198733066,0,1,1,5849750082184,7,3,1,1034309297956] ++ ([0,2,5,2798668305330,3,8774625123276,9,2,1,3895529681716,0,1,1,1993088184884,11,3,1,2962640246606,0,2,9,2798668305330,3,2989632277326,13,3,1,970654640624,0,2,9,8774625123276,5,2989632277326,15,4,1,37765205514,0,3,13,3731557740440,11,11699500164368,7,3986176369768,16,1] ++ [1,4313575179349,0,1,0,18882602757,17,2,1,4873191171401,0,2,16,-1119231984104,1,37765205514,18,2,1,3380685744239,0,2,16,1865778870220,2,37765205514,19,3,1,3940301736291,0,3,18,-1678847976156,17,2798668305330,3,56647808271,21,3,1,1948316130309,0,2,17,8774625123276,5,56647808271])) ++ (([23,4,1,1015426695199,0,3,21,3731557740440,19,11699500164368,7,75530411028,25,3,1,3876647078959,0,2,17,2989632277326,9,56647808271,27,4,1,2943757643849,0,3,25,3731557740440,19,3986176369768,11,75530411028,29,4,1,951772037867,0,3,25,11699500164368,21,3986176369768,13,75530411028,31,5] ++ [1,18882602757,0,4,29,4664447175550,27,14624375205460,23,4982720462210,15,94413013785,48,2,1,4294692576592,0,1,16,37765205514,49,3,1,4854308568644,0,2,48,-1678847976156,17,56647808271,50,3,1,3361803141482,0,2,48,2798668305330,18,56647808271,51,4,1,3921419133534,0,3,50,-2238463968208]) ++ ([49,3731557740440,19,75530411028,53,4,1,1929433527552,0,2,49,11699500164368,21,75530411028,55,5,1,996544092442,0,3,53,4664447175550,51,14624375205460,23,94413013785,57,4,1,3857764476202,0,2,49,3986176369768,25,75530411028,59,5,1,2924875041092,0,3,57,4664447175550,51,4982720462210,27,94413013785] ++ [61,5,1,932889435110,0,3,57,14624375205460,53,4982720462210,29,94413013785,63,6,1,0,0,4,61,5597336610660,59,17549250246552,55,5979264554652,31,113295616542])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,48,49,50,51,53,55,57,59,61,63],30,63,-9133902435966,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4332457782106,0,12219032738225,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,48,49,50,51,53,55,57,59,61,63]⟩] (HAppend.hAppend [⟨1,4892073774158,0,12778648730277,[(0, -559615992052)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩] [⟨2,3399568346996,0,11849278139267,[(0, 932889435110)],[2,3,7,11,15,18,19,23,27,31,50,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,3959184339048,0,12968510123371,[(2, -1119231984104),(1, 1865778870220)],[3,7,11,15,19,23,27,31,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1967198733066,0,6928898648093,[(1, 5849750082184)],[5,7,13,15,21,23,29,31,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1034309297956,0,4193885000095,[(5, 2798668305330),(3, 8774625123276)],[7,15,23,31,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3895529681716,0,12713891494043,[(1, 1993088184884)],[9,11,13,15,25,27,29,31,57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2962640246606,0,11907208794695,[(9, 2798668305330),(3, 2989632277326)],[11,15,27,31,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,970654640624,0,3939266370767,[(9, 8774625123276),(5, 2989632277326)],[13,15,29,31,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,37765205514,0,207708630327,[(13, 3731557740440),(11, 11699500164368),(7, 3986176369768)],[15,31,63]⟩] (HAppend.hAppend [⟨10,4313575179349,0,16419312301032,[(0, 18882602757)],[16,17,18,19,21,23,25,27,29,31,48,49,50,51,53,55,57,59,61,63]⟩] [⟨11,4873191171401,0,17538544285136,[(16, -1119231984104),(1, 37765205514)],[17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨12,3380685744239,0,15116668266964,[(16, 1865778870220),(2, 37765205514)],[18,19,23,27,31,50,51,55,59,63]⟩] (HAppend.hAppend [⟨13,3940301736291,0,16795516243120,[(18, -1678847976156),(17, 2798668305330),(3, 56647808271)],[19,23,27,31,51,55,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨14,1948316130309,0,8763919161860,[(17, 8774625123276),(5, 56647808271)],[21,23,29,31,53,55,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1015426695199,0,5096016078752,[(21, 3731557740440),(19, 11699500164368),(7, 75530411028)],[23,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,3876647078959,0,16477242956460,[(17, 2989632277326),(9, 56647808271)],[25,27,29,31,57,59,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,2943757643849,0,14737670822002,[(25, 3731557740440),(19, 3986176369768),(11, 75530411028)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,951772037867,0,4777742792092,[(25, 11699500164368),(21, 3986176369768),(13, 75530411028)],[29,31,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,18882602757,0,113295616542,[(29, 4664447175550),(27, 14624375205460),(23, 4982720462210),(15, 94413013785)],[31,63]⟩] (List.replicate 16 (default : Site)))) (HAppend.hAppend [⟨20,4294692576592,0,20600709261082,[(16, 37765205514)],[48,49,50,51,53,55,57,59,61,63]⟩] (HAppend.hAppend [⟨21,4854308568644,0,22279557237238,[(48, -1678847976156),(17, 56647808271)],[49,51,53,55,57,59,61,63]⟩] [⟨22,3361803141482,0,18365175791904,[(48, 2798668305330),(18, 56647808271)],[50,51,55,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3921419133534,0,20603639760112,[(50, -2238463968208),(49, 3731557740440),(19, 75530411028)],[51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,1929433527552,0,10580057072870,[(49, 11699500164368),(21, 75530411028)],[53,55,61,63]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,996544092442,0,5979264554652,[(53, 4664447175550),(51, 14624375205460),(23, 94413013785)],[55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3857764476202,0,20221711816120,[(49, 3986176369768),(25, 75530411028)],[57,59,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,2924875041092,0,17549250246552,[(57, 4664447175550),(51, 4982720462210),(27, 94413013785)],[59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,932889435110,0,5597336610660,[(57, 14624375205460),(53, 4982720462210),(29, 94413013785)],[61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,0,0,0,[(61, 5597336610660),(59, 17549250246552),(55, 5979264554652),(31, 113295616542)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,48,49,50,51,53,55,57,59,61]⟩
def initial : Sparse.Cells := [(29, 120, 1252832343520590),(28, 20, 96905818865010),(27, 30, -100649823852900),(26, 6, -39902214604766),(25, 30, 130749889985100),(24, 6, -1335595631766),(23, 12, -97275669774432),(22, 3, -21577779464154),(21, 3, -30532812027126),(20, 1, -9077254627695),(19, 40, 303492457612380),(18, 8, 19745750985242),(17, 12, -52384224238942),(16, 3, -21554522920028),(15, 12, 24749013707058),(14, 3, -6127875330828),(13, 6, -50097542066016),(12, 2, -15412488758331),(11, 2, -19890005039817),(10, 1, -9115019833209),(9, 8, 38025887632302),(8, 2, 220058811634),(7, 3, -16070481925910),(6, 1, -7700430243134),(5, 3, -643834336710),(4, 1, -3843768345834),(3, 2, -17147984542758),(2, 1, -8201013000856),(1, 1, -9693518428018),(0, 1, -9133902435966)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨16,0,[]⟩,⟨17,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨48,0,[]⟩,⟨49,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨57,0,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00167

namespace NOTTKernel.R00167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00167

namespace NOTTKernel.R00167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00167

namespace NOTTKernel.R00167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00167

namespace NOTTKernel.R00167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00167

namespace NOTTKernel.R00167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00167

namespace NOTTKernel.R00167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,16],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00167
