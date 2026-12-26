import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045844557615,[],[[31701310075420000,7,4,5],[312984823438800000,4,5,6],[400108184454000000000,5,3,6],[27354706196360000000,1,7],[570172523681000000000,5,6,7],[57305697020000000,1,0],[57305697020000000,1,1],[57305697020000000,1,2],[57305697020000000,1,3],[57305697020000000,1,4],[57305697020000000,1,5],[57305697020000000,1,6]]⟩
def wire : List Int := (([8,2,-23545688861542,29,0,0,0,2775584607547,0,0,1,1,0,3169962222299,0,1,0,-394377614752,2,1,1,3785643051234,0,1,0,-1010058443687,3,2,1,4180020665986,0,2,2,-788755229504,1,-2020116887374,5,2,1,3164231652597,0,1,1,11461139404,7,3,1,4174290096284] ++ ([0,2,5,-3030175331061,3,17191709106,9,2,1,2364015283689,0,1,1,1611893877220,11,3,1,4172099202521,0,2,9,-5424251756496,3,23764390395,13,3,1,2358284713987,0,2,9,17191709106,5,2417840815830,15,4,1,4166368632819,0,3,13,-7232335675328,11,22922278808,7,31685853860,23,4] ++ [1,210492457116,0,1,7,15855190556672,31,5,1,202570993651,0,2,23,39607317325,15,19818988195840,34,2,1,3592342303223,0,1,2,386601496022,35,3,1,3986719917975,0,2,34,-1183132844256,3,579902244033,39,4,1,3980989348273,0,2,35,22922278808,7,773202992044,43,4,1,3978798454510])) ++ ([0,2,35,31685853860,11,773202992044,47,5,1,3973067884808,0,3,43,28652848510,39,39607317325,15,966503740055,55,5,1,17191709105,0,2,39,19818988195840,23,966503740055,63,6,1,9270245640,0,3,55,47528780790,47,23782785835008,31,1159804488066,75,4,1,6328127052836,0,1,11,-8624111401260] ++ ([79,5,1,6322396483134,0,2,75,28652848510,15,-10780139251575,95,6,1,2358598843966,0,2,79,23782785835008,31,-12936167101890,107,5,1,6134826304825,0,2,75,966503740055,43,-10780139251575,111,6,1,6129095735123,0,3,107,34383418212,79,1159804488066,47,-12936167101890,127,7,1,2165298095955,0,3] ++ [111,27746583474176,95,1353105236077,63,-15092194952205,207,6,1,4157098387179,0,1,79,12991788575730,223,7,1,193300748011,0,2,207,27746583474176,95,15157086671685,239,7,1,3963797639168,0,2,207,1353105236077,111,15157086671685,255,8,1,0,0,3,239,31710381113344,223,1546405984088,127,17322384767640])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255],29,255,-23545688861542,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2775584607547,0,15686321086543,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3169962222299,0,16080698701295,[(0, -394377614752)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩] [⟨2,3785643051234,0,18327849372554,[(0, -1010058443687)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4180020665986,0,19116604602058,[(2, -788755229504),(1, -2020116887374)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3164231652597,0,16069237561891,[(1, 11461139404)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4174290096284,0,19099412892952,[(5, -3030175331061),(3, 17191709106)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2364015283689,0,15993838533119,[(1, 1611893877220)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4172099202521,0,23231904778149,[(9, -5424251756496),(3, 23764390395)],[11,15,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2358284713987,0,15976646824013,[(9, 17191709106),(5, 2417840815830)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4166368632819,0,23208982499341,[(13, -7232335675328),(11, 22922278808),(7, 31685853860)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,210492457116,0,3244222336280,[(7, 15855190556672)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,202570993651,0,3389994303501,[(23, 39607317325),(15, 19818988195840)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,3592342303223,0,20936496226617,[(2, 386601496022)],[34,35,39,43,47,55,63,107,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,3986719917975,0,22119629070873,[(34, -1183132844256),(3, 579902244033)],[35,39,43,47,55,63,107,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,3980989348273,0,22096706792065,[(35, 22922278808),(7, 773202992044)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3978798454510,0,26041628498953,[(35, 31685853860),(11, 773202992044)],[43,47,63,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3973067884808,0,26012975650443,[(43, 28652848510),(39, 39607317325),(15, 966503740055)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,17191709105,0,2277718596225,[(39, 19818988195840),(23, 966503740055)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,9270245640,0,2230189815435,[(55, 47528780790),(47, 23782785835008),(31, 1159804488066)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,6328127052836,0,40514931339291,[(11, -8624111401260)],[75,79,95,107,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6322396483134,0,40486278490781,[(75, 28652848510),(15, -10780139251575)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,2358598843966,0,16703492655773,[(79, 23782785835008),(31, -12936167101890)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨22,6134826304825,0,45103351660028,[(75, 966503740055),(43, -10780139251575)],[107,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6129095735123,0,45068968241816,[(107, 34383418212),(79, 1159804488066),(47, -12936167101890)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,2165298095955,0,17322384767640,[(111, 27746583474176),(95, 1353105236077),(63, -15092194952205)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4157098387179,0,29292989458264,[(79, 12991788575730)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,193300748011,0,1546405984088,[(207, 27746583474176),(95, 15157086671685)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,3963797639168,0,31710381113344,[(207, 1353105236077),(111, 15157086671685)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 31710381113344),(223, 1546405984088),(127, 17322384767640)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(28, 186, 822798602739426),(27, 51, -1123780322799666),(26, 33, 740108187840),(25, 11, -263488653796002),(24, 102, -1489305263203476),(23, 40, -1481459293467911),(22, 9, -318755314965513),(21, 22, -374439563009164),(20, 11, -406398328129032),(19, 3, -104881915676961),(18, 40, -169350262798935),(17, 9, -60187938482301),(16, 20, -510649608468200),(15, 6, -152092074999267),(14, 6, -151337867399382),(13, 3, -75497160063798),(12, 1, -24169145809207),(11, 11, -87354040944430),(10, 3, -30663511478124),(9, 8, -215361256985001),(8, 2, -43821745411028),(7, 3, -79009581473181),(6, 1, -22328172599074),(5, 3, -78229083148140),(4, 1, -23928605336890),(3, 2, -51304685898401),(2, 1, -24555747305229),(1, 1, -23940066476294),(0, 1, -23545688861542)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,27,[]⟩,⟨3,25,[]⟩,⟨5,26,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,21,[]⟩,⟨31,4,[]⟩,⟨34,6,[]⟩,⟨35,5,[]⟩]
def batchB012 : List Choice := [⟨39,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB012))⟩
end NOTTKernel.R03683

namespace NOTTKernel.R03683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03683

namespace NOTTKernel.R03683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03683

namespace NOTTKernel.R03683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03683

namespace NOTTKernel.R03683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03683

namespace NOTTKernel.R03683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03683

namespace NOTTKernel.R03683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03683

namespace NOTTKernel.R03683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB012))
end NOTTKernel.R03683

namespace NOTTKernel.R03683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03683
