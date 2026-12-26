import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010013789232,[],[[178931055501600000,4,3,4],[41053447224920000,7,4,5],[1365840757172000000000,5,5,7],[136975198266000000000,25,7,20,173],[12517236540000000,1,0],[12517236540000000,1,1],[12517236540000000,1,2],[12517236540000000,1,3],[12517236540000000,1,4],[12517236540000000,1,5],[12517236540000000,1,6],[12517236540000000,1,7]]⟩
def wire : List Int := (([8,1,-21691831645784,24,0,0,0,2749517754549,0,0,1,1,1,2748266030895,0,1,0,1251723654,2,1,1,2748266030895,0,1,0,1251723654,3,2,1,2877276115647,0,2,2,-258020169504,1,-258020169504,5,2,1,5263500303595,0,1,1,-5030468545400,7,3,1,5392510388347] ++ [0,2,5,-387030254256,3,-7545702818100,11,3,1,956452028572,0,1,3,5762472261225,15,4,1,3471686301272,0,2,11,-10060937090800,7,7683296348300,21,3,1,1795569173285,0,1,5,10403793390930,23,4,1,1924579258037,0,2,21,-516040339008,7,13871724521240,31,5,1,3755170962,0,2]) ++ ([23,9604120435375,15,17339655651550,37,3,1,6635911788089,0,1,5,-4117234453482,39,4,1,6764921872841,0,2,37,-516040339008,7,-5489645937976,47,5,1,4844097785766,0,2,39,9604120435375,15,-6862057422470,53,4,1,3167980657779,0,2,37,13871724521240,21,-5489645937976,55,5,1,3296990742531,0,3] ++ ([53,-645050423760,39,17339655651550,23,-6862057422470,63,6,1,1376166655456,0,3,55,11524944522450,47,20807586781860,31,-8234468906964,75,4,1,955200304918,0,1,11,5006894616,79,5,1,3470434577618,0,2,75,-12576171363500,15,6258618270,95,6,1,2503447308,0,2,79,20807586781860,31,7510341924,111,6] ++ [1,4842846062112,0,2,79,-8234468906964,47,7510341924,127,7,1,1374914931802,0,3,111,24275517912170,95,-9606880391458,63,8762065578,191,7,1,1251723654,0,1,63,9624404522614,255,8,1,0,0,2,191,10013789232,127,10999319454416])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,191,255],24,255,-21691831645784,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2749517754549,0,14184371781007,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,191,255]⟩] [⟨1,2748266030895,0,14183120057353,[(0, 1251723654)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,2748266030895,0,14183120057353,[(0, 1251723654)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,2877276115647,0,14441140226857,[(2, -258020169504),(1, -258020169504)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5263500303595,0,20891822892179,[(1, -5030468545400)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5392510388347,0,24875794361497,[(5, -387030254256),(3, -7545702818100)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,956452028572,0,8678667965632,[(3, 5762472261225)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3471686301272,0,18739605056432,[(11, -10060937090800),(7, 7683296348300)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1795569173285,0,10488029501249,[(5, 10403793390930)],[21,23,31,53,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1924579258037,0,11004069840257,[(21, -516040339008),(7, 13871724521240)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3755170962,0,1399949404882,[(23, 9604120435375),(15, 17339655651550)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,6635911788089,0,34386036931776,[(5, -4117234453482)],[37,39,47,53,55,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,6764921872841,0,38499018485846,[(37, -516040339008),(7, -5489645937976)],[39,47,55,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4844097785766,0,30442005093706,[(39, 9604120435375),(15, -6862057422470)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,3167980657779,0,20514312410536,[(37, 13871724521240),(21, -5489645937976)],[53,55,63,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3296990742531,0,21159362834296,[(53, -645050423760),(39, 17339655651550),(23, -6862057422470)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1376166655456,0,9634418311846,[(55, 11524944522450),(47, 20807586781860),(31, -8234468906964)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,955200304918,0,9623854481318,[(11, 5006894616)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3470434577618,0,22200025844818,[(75, -12576171363500),(15, 6258618270)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2503447308,0,1392439062958,[(79, 20807586781860),(31, 7510341924)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4842846062112,0,35274837366586,[(79, -8234468906964),(47, 7510341924)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,1374914931802,0,10999319454416,[(111, 24275517912170),(95, -9606880391458),(63, 8762065578)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,1251723654,0,10013789232,[(63, 9624404522614)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 10013789232),(127, 10999319454416)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(23, 88, 85517225067992),(22, 28, 7407265320376),(21, 60, -582129593615840),(20, 16, -475952582442264),(19, 16, -79044488028336),(18, 7, -173024216846008),(17, 2, -32362241871586),(16, 28, -262076061312816),(15, 10, -193387919353892),(14, 2, -38773459414348),(13, 9, -245354676324824),(12, 4, -133919945615202),(11, 1, -30838282921012),(10, 9, -51740971732664),(9, 4, -61314806393142),(8, 1, -16317255076600),(7, 5, -115540925338772),(6, 2, -32372255660818),(5, 3, -86096684541254),(4, 1, -26721048467530),(3, 2, -43897200183268),(2, 1, -21690579922130),(1, 1, -21690579922130),(0, 1, -21691831645784)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[]⟩,⟨2,24,[]⟩,⟨3,19,[]⟩,⟨5,17,[]⟩]
def batchB004 : List Choice := [⟨7,11,[]⟩,⟨11,16,[]⟩,⟨15,6,[]⟩,⟨21,17,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06854

namespace NOTTKernel.R06854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06854

namespace NOTTKernel.R06854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06854

namespace NOTTKernel.R06854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06854

namespace NOTTKernel.R06854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06854

namespace NOTTKernel.R06854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06854

namespace NOTTKernel.R06854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06854

namespace NOTTKernel.R06854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06854
