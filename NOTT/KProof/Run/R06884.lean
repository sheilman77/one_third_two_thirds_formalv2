import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028811903456,[],[[340988952020100000,4,3,4],[54862136126600000,3,5,6,5],[29665445249470000,7,6,7],[153747229679300000000,25,7,20,173],[36014879320000000,1,0],[36014879320000000,1,1],[36014879320000000,1,2],[36014879320000000,1,3],[36014879320000000,1,4],[36014879320000000,1,5],[36014879320000000,1,6],[36014879320000000,1,7]]⟩
def wire : List Int := (([8,1,-23592495738227,31,0,0,0,3103756497038,0,0,1,1,1,3100155009106,0,1,0,3601487932,2,1,1,3100155009106,0,1,0,3601487932,3,2,1,4082128119921,0,2,2,-1963946221630,1,-1963946221630,5,2,1,3395815264843,0,1,1,-591320511474,7,3,1,4377788375658] ++ ([0,2,5,-2945919332445,3,-886980767211,11,3,1,420397154718,0,1,3,10985192895609,15,4,1,716057410455,0,2,11,-1182641022948,7,14646923860812,21,3,1,6553863340042,0,1,5,-9474144225597,23,4,1,7535836450857,0,2,21,-3927892443260,7,-12632192300796,31,5,1,3874105485654,0,2] ++ [23,18308654826015,15,-15790240375995,37,3,1,2792570629048,0,1,5,1809733907385,39,4,1,3774543739863,0,2,37,-3927892443260,7,2412978543180,47,5,1,112812774660,0,2,39,18308654826015,15,3016223178975,53,4,1,5950618704247,0,2,37,-12632192300796,21,2412978543180,55,5,1,6932591815062,0,3])) ++ (([53,-4909865554075,39,-15790240375995,23,3016223178975,63,6,1,3270860849859,0,3,55,21970385791218,47,-18948288451194,31,3619467814770,95,6,1,715246192366,0,1,31,18953155759728,127,7,1,112001556571,0,2,95,4222712450565,63,22112015053016,131,3,1,3970126563350,0,1,3,336004669713,135,4,1,4265786819087] ++ [0,2,131,-1182641022948,7,448006226284,139,4,1,308395598147,0,2,131,14646923860812,11,448006226284,143,5,1,604055853884,0,3,139,-1478301278685,135,18308654826015,15,560007782855,151,5,1,7423834894286,0,2,135,-15790240375995,23,560007782855,159,6,1,3762103929083,0,3,151,21970385791218,143,-18948288451194]) ++ ([31,672009339426,167,5,1,3662542183292,0,2,135,3016223178975,39,560007782855,175,6,1,811218089,0,3,167,21970385791218,143,3619467814770,47,672009339426,183,6,1,6820590258491,0,3,167,-18948288451194,151,3619467814770,55,672009339426,191,7,1,3158859293288,0,4,183,25632116756421,175,-22106336526393,159,4222712450565] ++ [63,784010895997,223,7,1,603244635795,0,2,159,22112015053016,95,784010895997,255,8,1,0,0,3,223,4825957086360,191,25270874346304,127,896012452568])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255],31,255,-23592495738227,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3103756497038,0,14694977477275,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,3100155009106,0,14691375989343,[(0, 3601487932)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] [⟨2,3100155009106,0,14691375989343,[(0, 3601487932)],[2,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4082128119921,0,16655322210973,[(2, -1963946221630),(1, -1963946221630)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3395815264843,0,18553774866679,[(1, -591320511474)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4377788375658,0,21499694199124,[(5, -2945919332445),(3, -886980767211)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,420397154718,0,5670129315364,[(3, 10985192895609)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,716057410455,0,6852770338312,[(11, -1182641022948),(7, 14646923860812)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6553863340042,0,38452643045616,[(5, -9474144225597)],[21,23,31,53,55,63,95,127,151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,7535836450857,0,42380535488876,[(21, -3927892443260),(7, -12632192300796)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3874105485654,0,24071880662861,[(23, 18308654826015),(15, -15790240375995)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,2792570629048,0,18217309542092,[(5, 1809733907385)],[37,39,47,53,55,63,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3774543739863,0,22145201985352,[(37, -3927892443260),(7, 2412978543180)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,112812774660,0,3836547159337,[(39, 18308654826015),(15, 3016223178975)],[47,63,127,175,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,5950618704247,0,40068547742727,[(37, -12632192300796),(21, 2412978543180)],[53,55,63,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,6932591815062,0,44978413296802,[(53, -4909865554075),(39, -15790240375995),(23, 3016223178975)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,3270860849859,0,23008027505584,[(55, 21970385791218),(47, -18948288451194),(31, 3619467814770)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,715246192366,0,5118724903133,[(31, 18953155759728)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,112001556571,0,896012452568,[(95, 4222712450565),(63, 22112015053016)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3970126563350,0,19952628216808,[(3, 336004669713)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,4265786819087,0,25092660460696,[(131, -1182641022948),(7, 448006226284)],[135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,308395598147,0,5305704355996,[(131, 14646923860812),(11, 448006226284)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,604055853884,0,6784005634681,[(139, -1478301278685),(135, 18308654826015),(15, 560007782855)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,7423834894286,0,48908357930594,[(135, -15790240375995),(23, 560007782855)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3762103929083,0,26937972139376,[(151, 21970385791218),(143, -18948288451194),(31, 672009339426)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3662542183292,0,25134923611129,[(135, 3016223178975),(39, 560007782855)],[167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,811218089,0,3164537819911,[(167, 21970385791218),(143, 3619467814770),(47, 672009339426)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6820590258491,0,50902991102725,[(167, -18948288451194),(151, 3619467814770),(55, 672009339426)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,3158859293288,0,25270874346304,[(183, 25632116756421),(175, -22106336526393),(159, 4222712450565),(63, 784010895997)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,603244635795,0,4825957086360,[(159, 22112015053016),(95, 784010895997)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(223, 4825957086360),(191, 25270874346304),(127, 896012452568)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(30, 198, 557570521090896),(29, 41, -157440819466664),(28, 120, -2540415716634240),(27, 28, -1089810230931500),(26, 32, -197041026791692),(25, 9, -213204778758249),(24, 32, -813893031394708),(23, 9, -363656487198009),(22, 14, -159975292385786),(21, 4, -49379106582864),(20, 5, -131460711543954),(19, 2, -50433671604424),(18, 37, -8094565650456),(17, 9, -58188367832441),(16, 28, -607047031357548),(15, 10, -381709672641686),(14, 2, -66244053599366),(13, 9, -78315061230233),(12, 4, -99065214240590),(11, 1, -22370480854384),(10, 9, -228766769669993),(9, 4, -155484604905500),(8, 1, -33654358987366),(7, 5, -67565582188578),(6, 2, -29135295152632),(5, 3, -80005776572486),(4, 1, -24180214761769),(3, 2, -51105680943850),(2, 1, -23588894250295),(1, 1, -23588894250295),(0, 1, -23592495738227)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,75,[]⟩]
def batchB001 : List Choice := [⟨2,79,[]⟩]
def batchB002 : List Choice := [⟨3,69,[]⟩,⟨5,24,[]⟩]
def batchB004 : List Choice := [⟨7,22,[]⟩]
def batchB005 : List Choice := [⟨11,83,[]⟩]
def batchB006 : List Choice := [⟨15,22,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,7,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨131,16,[]⟩,⟨135,6,[]⟩,⟨139,13,[]⟩,⟨143,4,[]⟩,⟨151,0,[]⟩]
def batchB023 : List Choice := [⟨159,0,[]⟩,⟨167,2,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB005) (HAppend.hAppend batchB006 batchB023)))⟩
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB006 passB023)))
end NOTTKernel.R06884

namespace NOTTKernel.R06884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06884
