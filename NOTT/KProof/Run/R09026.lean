import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,69],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057774226536,[],[[43747660673180000,7,5,6],[12568872238680000000,1,7],[34544476923060000000,1,8],[926737733516000000000,5,6,8],[64193585040000000,1,0],[64193585040000000,1,1],[64193585040000000,1,2],[64193585040000000,1,3],[64193585040000000,1,4],[64193585040000000,1,5],[64193585040000000,1,6]]⟩
def wire : List Int := ((([9,7,-46335943533496,38,0,0,0,4756270425701,0,0,1,1,0,4749851067197,0,1,0,6419358504,2,1,0,4749851067197,0,1,0,6419358504,3,2,1,4743431708693,0,2,2,12838717008,1,12838717008,5,2,1,6757517548241,0,1,1,-4015332962088,7,3,1,6751098189737] ++ [0,2,5,19258075512,3,-6022999443132,11,3,1,4737012350189,0,1,3,19258075512,15,4,1,6744678831233,0,2,11,-8030665924176,7,25677434016,21,3,1,6751098189737,0,1,5,19258075512,23,4,1,6744678831233,0,2,21,25677434016,7,25677434016,31,5,1,6738259472729,0,2]) ++ ([23,32096792520,15,32096792520,47,5,1,1276145299380,0,1,15,27342667659265,63,6,1,1269725940876,0,2,47,38516151024,31,32811201191118,69,3,1,9272388790023,0,1,5,-7544613725346,71,4,1,9265969431519,0,2,69,25677434016,7,-10059484967128,79,5,1,9259550073015,0,2,71,32096792520] ++ [15,-12574356208910,85,4,1,9265969431519,0,2,69,25677434016,21,-10059484967128,87,5,1,9259550073015,0,3,85,32096792520,71,32096792520,23,-12574356208910,95,6,1,9253130714511,0,3,87,38516151024,79,38516151024,31,-15089227450692,111,6,1,3791016541162,0,2,79,32811201191118,47,-15089227450692,127,7])) ++ (([1,3784597182658,0,3,111,44935509528,95,38279734722971,63,-17604098692474,151,5,1,5487791607365,0,1,23,6284436119340,159,6,1,5481372248861,0,2,151,38516151024,31,7541323343208,191,7,1,12838717008,0,2,159,38279734722971,63,8798210567076,215,6,1,8002662849147,0,2,151,-15089227450692,87,7541323343208] ++ [223,7,1,7996243490643,0,3,215,44935509528,159,-17604098692474,95,8798210567076,255,8,1,2527709958790,0,3,223,43748268254824,191,-20118969934256,127,10055097790944,325,4,1,6744678831233,0,1,69,10110839835160,327,5,1,6738259472729,0,2,325,32096792520,71,12638549793950,335,6,1,6731840114225,0,2]) ++ ([327,38516151024,79,15166259752740,341,5,1,6738259472729,0,2,325,32096792520,85,12638549793950,343,6,1,6731840114225,0,3,341,38516151024,327,38516151024,87,15166259752740,351,7,1,6725420755721,0,3,343,44935509528,335,44935509528,95,17693969711530,367,7,1,1263306582372,0,2,335,38279734722971,111,17693969711530] ++ [383,8,1,1256887223868,0,3,367,51354868032,351,43748268254824,127,20221679670320,471,7,1,5474952890357,0,2,343,8798210567076,215,17693969711530,479,8,1,5468533531853,0,3,471,51354868032,351,10055097790944,223,20221679670320,511,9,1,0,0,3,479,49216801786677,383,11311985014812,255,22749389629110])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,325,327,335,341,343,351,367,383,471,479,511],38,511,-46335943533496,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4756270425701,0,30817664299067,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,325,327,335,341,343,351,367,383,471,479,511]⟩] [⟨1,4749851067197,0,30811244940563,[(0, 6419358504)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,325,327,335,341,343,351,367,383,471,479,511]⟩]) (HAppend.hAppend [⟨2,4749851067197,0,30811244940563,[(0, 6419358504)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479,511]⟩] [⟨3,4743431708693,0,30798406223555,[(2, 12838717008),(1, 12838717008)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6757517548241,0,38854749581747,[(1, -4015332962088)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,325,327,335,341,343,351,367,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6751098189737,0,38835491506235,[(5, 19258075512),(3, -6022999443132)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4737012350189,0,30779148148043,[(3, 19258075512)],[11,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6744678831233,0,38809814072219,[(11, -8030665924176),(7, 25677434016)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6751098189737,0,44297605679584,[(5, 19258075512)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,341,343,351,383,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,6744678831233,0,44271928245568,[(21, 25677434016),(7, 25677434016)],[23,31,63,87,95,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6738259472729,0,44239831453048,[(23, 32096792520),(15, 32096792520)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1276145299380,0,11467146412954,[(15, 27342667659265)],[47,63,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1269725940876,0,11428630261930,[(47, 38516151024),(31, 32811201191118)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,9272388790023,0,59824527384519,[(5, -7544613725346)],[69,71,79,85,87,95,111,127,215,223,255,325,327,335,341,343,351,367,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,9265969431519,0,61900607578012,[(69, 25677434016),(7, -10059484967128)],[71,79,87,95,111,127,215,223,255,327,335,343,351,367,383,471,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,9259550073015,0,61868510785492,[(71, 32096792520),(15, -12574356208910)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,9265969431519,0,67782254724138,[(69, 25677434016),(21, -10059484967128)],[85,87,95,127,215,223,255,341,343,351,383,471,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,9259550073015,0,69851915559127,[(85, 32096792520),(71, 32096792520),(23, -12574356208910)],[87,95,127,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,9253130714511,0,69813399408103,[(87, 38516151024),(79, 38516151024),(31, -15089227450692)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3791016541162,0,29057309594374,[(79, 32811201191118),(47, -15089227450692)],[111,127,255,367,383,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3784597182658,0,31533664685132,[(111, 44935509528),(95, 38279734722971),(63, -17604098692474)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,5487791607365,0,40948670568849,[(23, 6284436119340)],[151,159,191,215,223,255,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5481372248861,0,40910154417825,[(151, 38516151024),(31, 7541323343208)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,12838717008,0,2630419694854,[(159, 38279734722971),(63, 8798210567076)],[191,255,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,8002662849147,0,66542593393462,[(151, -15089227450692),(87, 7541323343208)],[215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,7996243490643,0,66497657883934,[(215, 44935509528),(159, -17604098692474),(95, 8798210567076)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,2527709958790,0,22749389629110,[(223, 43748268254824),(191, -20118969934256),(127, 10055097790944)],[255,511]⟩] (List.replicate 69 (default : Site))) (HAppend.hAppend [⟨27,6744678831233,0,49713687549359,[(69, 10110839835160)],[325,327,335,341,343,351,367,383,471,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,6738259472729,0,49681590756839,[(325, 32096792520),(71, 12638549793950)],[327,335,343,351,367,383,471,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,6731840114225,0,49643074605815,[(327, 38516151024),(79, 15166259752740)],[335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨30,6738259472729,0,55143704930188,[(325, 32096792520),(85, 12638549793950)],[341,343,351,383,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨31,6731840114225,0,55105188779164,[(341, 38516151024),(327, 38516151024),(87, 15166259752740)],[343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨32,6725420755721,0,55060253269636,[(343, 44935509528),(335, 44935509528),(95, 17693969711530)],[351,383,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,1263306582372,0,11363339882844,[(335, 38279734722971),(111, 17693969711530)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨34,1256887223868,0,11311985014812,[(367, 51354868032),(351, 43748268254824),(127, 20221679670320)],[383,511]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,5474952890357,0,49268156654709,[(343, 8798210567076),(215, 17693969711530)],[471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨36,5468533531853,0,49216801786677,[(471, 51354868032),(351, 10055097790944),(223, 20221679670320)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨37,0,0,0,[(479, 49216801786677),(383, 11311985014812),(255, 22749389629110)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,325,327,335,341,343,351,367,383,471,479]⟩
def initial : Sparse.Cells := [(37, 429, 2688819359688866),(36, 147, -5449045653962694),(35, 32, -1221195155375792),(34, 144, -1158091297458057),(33, 28, -365684351538091),(32, 60, -2811270095861640),(31, 18, -845615934541424),(30, 3, -140718312103952),(29, 14, -672925367965872),(28, 5, -240239552252540),(27, 1, -47778631027266),(26, 138, -2707255162482010),(25, 55, -3133722007826526),(24, 14, -781662587003156),(23, 27, -259676253548174),(22, 13, -580587249250648),(21, 4, -180090113711944),(20, 56, -1739884943190582),(19, 14, -476390845655233),(18, 28, -1789597881582080),(17, 10, -616628796920524),(16, 2, -118248877457106),(15, 9, -569374734243112),(14, 4, -243047217193594),(13, 1, -57889470862426),(12, 14, -299900503635213),(11, 5, -126870784878723),(10, 9, -468523110231672),(9, 4, -205227858189304),(8, 1, -50325599061568),(7, 5, -263584123175048),(6, 2, -92594854764944),(5, 3, -155004968863800),(4, 1, -50344857137080),(3, 2, -92633370915968),(2, 1, -46329524174992),(1, 1, -46329524174992),(0, 1, -46335943533496)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,29,[]⟩,⟨5,18,[]⟩,⟨7,19,[]⟩,⟨11,22,[]⟩]
def batchB004 : List Choice := [⟨15,18,[]⟩,⟨21,9,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,15,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨325,0,[]⟩,⟨327,0,[]⟩,⟨335,0,[]⟩,⟨341,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨367,1,[]⟩]
def batchB031 : List Choice := [⟨383,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB031))⟩
end NOTTKernel.R09026

namespace NOTTKernel.R09026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09026

namespace NOTTKernel.R09026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09026

namespace NOTTKernel.R09026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09026

namespace NOTTKernel.R09026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09026

namespace NOTTKernel.R09026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09026

namespace NOTTKernel.R09026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB031 : batchB031.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09026

namespace NOTTKernel.R09026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB031))
end NOTTKernel.R09026

namespace NOTTKernel.R09026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,69],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09026
