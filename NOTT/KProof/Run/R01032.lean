import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,73],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063140462024,[],[[15667598383200000,4,5,6],[761005362309000000000,5,3,6],[1510495039807000000000,5,6,7],[4088076496265000,12,4,6],[174187355889350000000,25,7,20,173],[78925577530000000,1,0],[78925577530000000,1,1],[78925577530000000,1,2],[78925577530000000,1,3],[78925577530000000,1,4],[78925577530000000,1,5],[78925577530000000,1,6],[78925577530000000,1,7]]⟩
def wire : List Int := (([8,4,-24864895209466,30,0,0,0,3546887579809,0,0,1,1,1,4300000384365,0,1,0,-753112804556,2,1,1,3538995022056,0,1,0,7892557753,3,2,1,4292107826612,0,2,2,-1506225609112,1,15785115506,5,2,1,4292107826612,0,1,1,15785115506,7,3,1,4295621280482] ++ ([0,2,5,-10540361610,3,-10540361610,9,2,1,4291998153424,0,1,1,16004461882,11,3,1,4284105595671,0,2,9,23677673259,3,24006692823,13,3,1,4284105595671,0,2,9,23677673259,5,24006692823,15,4,1,4287619049541,0,3,13,-14053815480,11,-14053815480,7,32008923764,23,4] ++ [1,199652226464,0,1,7,16383876216072,31,5,1,191649995523,0,2,23,40011154705,15,20479845270090,39,4,1,4119646727275,0,1,7,703898212828,47,5,1,4111644496334,0,2,39,40011154705,15,879872766035,55,5,1,23677673257,0,2,39,20479845270090,23,879872766035,63,6,1,15675442316])) ++ (([0,3,55,48013385646,47,24575814324108,31,1055847319242,73,3,1,6257467346841,0,1,9,-5896407580251,75,4,1,6249574789088,0,2,73,31570231012,11,-7861876773668,77,4,1,6249574789088,0,2,73,31570231012,13,-7861876773668,79,5,1,6253088242958,0,3,77,-17567269350,75,-17567269350,15,-9827345967085] ++ [95,6,1,2157119188940,0,2,79,24575814324108,31,-11792815160502,111,6,1,6077113689751,0,2,79,1055847319242,47,-11792815160502,127,7,1,1981144635733,0,3,111,28671783378126,95,1231821872449,63,-13758284353919,201,4,1,4276322711108,0,1,73,7924578542932,203,5,1,4268430153355,0,2,201,39462788765]) ++ ([75,9905723178665,205,5,1,4268430153355,0,2,201,39462788765,77,9905723178665,207,6,1,4271943607225,0,3,205,-21080723220,203,-21080723220,79,11886867814398,223,7,1,175974553207,0,2,207,28671783378126,95,13868012450131,239,7,1,4095969054018,0,2,207,1231821872449,111,13868012450131,255,8,1,0] ++ [0,3,239,32767752432144,223,1407796425656,127,15849157085864])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,201,203,205,207,223,239,255],30,255,-24864895209466,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3546887579809,0,17893761686729,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,201,203,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,4300000384365,0,19407879853594,[(0, -753112804556)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,201,203,205,207,223,239,255]⟩] [⟨2,3538995022056,0,17885869128976,[(0, 7892557753)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4292107826612,0,19392094738088,[(2, -1506225609112),(1, 15785115506)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4292107826612,0,19392094738088,[(1, 15785115506)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4295621280482,0,19402635099698,[(5, -10540361610),(3, -10540361610)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4291998153424,0,23636189179056,[(1, 16004461882)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,201,203,205,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4284105595671,0,23612511505797,[(9, 23677673259),(3, 24006692823)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4284105595671,0,23612511505797,[(9, 23677673259),(5, 24006692823)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4287619049541,0,23626565321277,[(13, -14053815480),(11, -14053815480),(7, 32008923764)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,199652226464,0,3018758883626,[(7, 16383876216072)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,191649995523,0,3146720051187,[(23, 40011154705),(15, 20479845270090)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4119646727275,0,22618731387681,[(7, 703898212828)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4111644496334,0,26666687056053,[(39, 40011154705),(15, 879872766035)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,23677673257,0,2138886117591,[(39, 20479845270090),(23, 879872766035)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,15675442316,0,2090872731945,[(55, 48013385646),(47, 24575814324108),(31, 1055847319242)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,6257467346841,0,38022540412259,[(9, -5896407580251)],[73,75,77,79,95,111,127,201,203,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6249574789088,0,39834055930545,[(73, 31570231012),(11, -7861876773668)],[75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,6249574789088,0,39834055930545,[(73, 31570231012),(13, -7861876773668)],[77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6253088242958,0,39851623199895,[(77, -17567269350),(75, -17567269350),(15, -9827345967085)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2157119188940,0,15275808875787,[(79, 24575814324108),(31, -11792815160502)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6077113689751,0,44520940463990,[(79, 1055847319242),(47, -11792815160502)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1981144635733,0,15849157085864,[(111, 28671783378126),(95, 1231821872449),(63, -13758284353919)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 73 (default : Site)) (HAppend.hAppend [⟨23,4276322711108,0,30097961869327,[(73, 7924578542932)],[201,203,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4268430153355,0,30058499080562,[(201, 39462788765),(75, 9905723178665)],[203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,4268430153355,0,30058499080562,[(201, 39462788765),(77, 9905723178665)],[205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4271943607225,0,30079579803782,[(205, -21080723220),(203, -21080723220),(79, 11886867814398)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,175974553207,0,1407796425656,[(207, 28671783378126),(95, 13868012450131)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4095969054018,0,32767752432144,[(207, 1231821872449),(111, 13868012450131)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 32767752432144),(223, 1407796425656),(127, 15849157085864)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,201,203,205,207,223,239]⟩
def initial : Sparse.Cells := [(29, 180, 1108234523661867),(28, 50, -1060542300917100),(27, 50, 154655994334310),(26, 24, -546373711268314),(25, 4, -92164336797988),(24, 5, -116459711960993),(23, 1, -23573832589459),(22, 80, -962589179514463),(21, 26, -904300638290968),(20, 26, -347661419175806),(19, 15, -515862953216323),(18, 3, -98347136533289),(17, 4, -132548234874959),(16, 1, -31498411132391),(15, 28, -102888896652907),(14, 6, -39856112890299),(13, 11, -274554428097753),(12, 3, -75487600504203),(11, 11, -70714714055581),(10, 3, -28447666494471),(9, 8, -206225843185945),(8, 2, -51156542084574),(7, 3, -77495763652576),(6, 1, -25602003552140),(5, 3, -77599295142687),(4, 1, -25602222898516),(3, 2, -51965451159341),(2, 1, -24857002651713),(1, 1, -25618008014022),(0, 1, -24864895209466)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,26,[]⟩,⟨2,25,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,24,[]⟩,⟨7,22,[]⟩,⟨9,5,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,20,[]⟩]
def batchB010 : List Choice := [⟨31,4,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨201,0,[]⟩,⟨203,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R01032

namespace NOTTKernel.R01032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01032

namespace NOTTKernel.R01032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01032

namespace NOTTKernel.R01032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01032

namespace NOTTKernel.R01032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01032

namespace NOTTKernel.R01032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01032

namespace NOTTKernel.R01032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01032

namespace NOTTKernel.R01032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R01032

namespace NOTTKernel.R01032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,73],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01032
