import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021566991800,[],[[34253996347000000,7,4,5],[328730018265000000,4,5,6],[120808281712000000000,5,3,6],[31691877749130000000,1,7],[26958739750000000,1,0],[26958739750000000,1,1],[26958739750000000,1,2],[26958739750000000,1,3],[26958739750000000,1,4],[26958739750000000,1,5],[26958739750000000,1,6]]⟩
def wire : List Int := (([8,2,-27345143845417,27,0,0,0,3188058892735,0,0,1,1,0,3306171300472,0,1,0,-118112407737,2,1,1,4276061551262,0,1,0,-1088002658527,3,2,1,4394173958999,0,2,2,-236224815474,1,-2176005317054,5,2,1,3303475426497,0,1,1,5391747950,7,3,1,4391478085024] ++ ([0,2,5,-3264007975581,3,8087621925,9,2,1,3061858863073,0,1,1,488624874798,11,3,1,4389176974897,0,2,9,-3981954335472,3,14990952306,13,3,1,3059162989098,0,2,9,8087621925,5,732937312197,15,4,1,4386481100922,0,3,13,-5309272447296,11,10783495900,7,19987936408,23,4] ++ [1,111999497145,0,1,7,17117914351516,31,5,1,107002513043,0,2,23,24984920510,15,21397392939395,34,2,1,4172149676041,0,1,2,207823750442,35,3,1,4290262083778,0,2,34,-354337223211,3,311735625663,39,4,1,4287566209803,0,2,35,10783495900,7,415647500884,43,4,1,4285265099676])) ++ ([0,2,35,19987936408,11,415647500884,47,5,1,4282569225701,0,3,43,13479369875,39,24984920510,15,519559376105,55,5,1,8087621924,0,2,39,21397392939395,23,519559376105,63,6,1,3090637822,0,3,55,29981904612,47,25676871527274,31,623471251326,75,4,1,7555274111988,0,1,11,-12664388548364] ++ ([79,5,1,7552578238013,0,2,75,13479369875,15,-15830485685455,95,6,1,3273099650134,0,2,79,25676871527274,31,-18996582822546,107,5,1,7451362236767,0,2,75,519559376105,43,-15830485685455,111,6,1,7448666362792,0,3,107,16175243850,79,623471251326,47,-18996582822546,127,7,1,3169187774913,0,3] ++ [111,29956350115153,95,727383126547,63,-22162679959637,223,7,1,103911875221,0,1,95,22184314424391,255,8,1,0,0,2,223,831295001768,127,25353502199304])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,223,255],27,255,-27345143845417,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3188058892735,0,17481549236532,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,223,255]⟩] (HAppend.hAppend [⟨1,3306171300472,0,17599661644269,[(0, -118112407737)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,223,255]⟩] [⟨2,4276061551262,0,20630140678351,[(0, -1088002658527)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,223,255]⟩])) (HAppend.hAppend [⟨3,4394173958999,0,20866365493825,[(2, -236224815474),(1, -2176005317054)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3303475426497,0,17594269896319,[(1, 5391747950)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4391478085024,0,20858277871900,[(5, -3264007975581),(3, 8087621925)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3061858863073,0,19910501605017,[(1, 488624874798)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4389176974897,0,25222469926288,[(9, -3981954335472),(3, 14990952306)],[11,15,31,43,47,63,75,79,95,107,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3059162989098,0,19902413983092,[(9, 8087621925),(5, 732937312197)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4386481100922,0,25211686430388,[(13, -5309272447296),(11, 10783495900),(7, 19987936408)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,111999497145,0,3740363520384,[(7, 17117914351516)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,107002513043,0,3814293490993,[(23, 24984920510),(15, 21397392939395)],[31,63,95,127,223,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨12,4172149676041,0,24274643356363,[(2, 207823750442)],[34,35,39,43,47,55,63,107,111,127,255]⟩] (HAppend.hAppend [⟨13,4290262083778,0,24628980579574,[(34, -354337223211),(3, 311735625663)],[35,39,43,47,55,63,107,111,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4287566209803,0,24618197083674,[(35, 10783495900),(7, 415647500884)],[39,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4285265099676,0,28881173136816,[(35, 19987936408),(11, 415647500884)],[43,47,63,107,111,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4282569225701,0,28867693766941,[(43, 13479369875),(39, 24984920510),(15, 519559376105)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,8087621924,0,3220804144279,[(39, 21397392939395),(23, 519559376105)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3090637822,0,3190822239667,[(55, 29981904612),(47, 25676871527274),(31, 623471251326)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨19,7555274111988,0,48705960323308,[(11, -12664388548364)],[75,79,95,107,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7552578238013,0,48692480953433,[(75, 13479369875),(15, -15830485685455)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,3273099650134,0,23015609426159,[(79, 25676871527274),(31, -18996582822546)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨22,7451362236767,0,55326027558307,[(75, 519559376105),(43, -15830485685455)],[107,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,7448666362792,0,55309852314457,[(107, 16175243850),(79, 623471251326),(47, -18996582822546)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3169187774913,0,25353502199304,[(111, 29956350115153),(95, 727383126547),(63, -22162679959637)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨25,103911875221,0,831295001768,[(95, 22184314424391)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 831295001768),(127, 25353502199304)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,223]⟩
def initial : Sparse.Cells := [(26, 124, 250225911260218),(25, 22, -43634782169680),(24, 102, -2310485020938006),(23, 40, -1850345822287030),(22, 9, -394845790330328),(21, 22, -531689699506282),(20, 11, -496299118090458),(19, 3, -127228402343934),(18, 40, -256198734149368),(17, 9, -81717410058550),(16, 20, -586273018374560),(15, 6, -174193152001979),(14, 6, -173999858751222),(13, 3, -86264821615013),(12, 1, -28225322753502),(11, 11, -108873757167832),(10, 3, -37660587072013),(9, 8, -242467268372509),(8, 2, -53691470949438),(7, 3, -89235236698842),(6, 1, -26974631378356),(5, 3, -89014330126561),(4, 1, -27457864505204),(3, 2, -58308632889626),(2, 1, -28433146503944),(1, 1, -27463256253154),(0, 1, -27345143845417)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,30,[]⟩,⟨3,28,[]⟩]
def batchB002 : List Choice := [⟨5,43,[]⟩,⟨7,24,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩]
def batchB006 : List Choice := [⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,60,[1,23,24,25,26,27,28,29,30,32,38,39,40,41,42,43,50,51,52,53,54,55,56,57,58,59]⟩,⟨31,12,[6,7,8,9,10,11]⟩]
def batchB010 : List Choice := [⟨34,9,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,11,[1,2,3,4,5,6,7,8,9,10]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB006 batchB010))⟩
end NOTTKernel.R03684

namespace NOTTKernel.R03684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03684

namespace NOTTKernel.R03684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03684

namespace NOTTKernel.R03684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03684

namespace NOTTKernel.R03684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03684

namespace NOTTKernel.R03684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03684

namespace NOTTKernel.R03684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03684

namespace NOTTKernel.R03684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03684

namespace NOTTKernel.R03684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB006 passB010))
end NOTTKernel.R03684

namespace NOTTKernel.R03684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03684
