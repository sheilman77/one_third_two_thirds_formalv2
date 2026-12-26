import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,95,383],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004607114559,[],[[526398858855200000,0,5,6],[367718013863000000,0,7,8],[1058831272817000000,27,10450],[4607114560000000,1,0],[4607114560000000,1,1],[4607114560000000,1,2],[4607114560000000,1,3],[4607114560000000,1,4],[4607114560000000,1,5],[4607114560000000,1,6],[4607114560000000,1,7],[4607114560000000,1,8],[4607114560000000,1,9]]⟩
def wire : List Int := (([10,6,-14080059621085,28,0,0,0,1063438387377,-6352987636902,0,1,1,0,1062977675921,-6352987636902,1,0,460711456,2,1,1,1062977675921,0,1,0,460711456,3,2,1,1062516964465,0,2,2,921422912,1,921422912,5,2,1,1062516964465,-6352987636902,1,1,921422912,7,3,1,1062056253009] ++ ([0,2,5,1382134368,3,1382134368,9,2,1,1062516964465,-6352987636902,1,1,921422912,11,3,1,1062056253009,0,2,9,1382134368,3,1382134368,13,3,1,1062056253009,-6352987636902,2,9,1382134368,5,1382134368,15,4,1,1061595541553,0,3,13,1842845824,11,1842845824,7,1842845824,23,4] ++ [1,1061595541553,0,1,7,1842845824,31,5,1,1061134830097,0,2,23,2303557280,15,2303557280,39,4,1,1061595541553,0,1,7,1842845824,47,5,1,1061134830097,0,2,39,2303557280,15,2303557280,55,5,1,1061134830097,0,2,39,2303557280,23,2303557280,63,6,1,1060674118641])) ++ ([0,3,55,2764268736,47,2764268736,31,2764268736,95,6,1,1060674118641,0,1,31,5266752857288,127,7,1,1060213407185,0,2,95,3224980192,63,3224980192,159,6,1,1060674118641,0,1,31,2764268736,191,7,1,1060213407185,0,2,159,3224980192,63,3224980192,223,7,1,1060213407185] ++ ([0,2,159,5267213568744,95,3224980192,255,8,1,1059752695729,0,3,223,3685691648,191,3685691648,127,3685691648,351,7,1,1060213407185,0,1,95,3680405118822,383,8,1,1059752695729,0,2,351,3685691648,127,3680865830278,479,8,1,1059752695729,0,2,351,3685691648,223,3685691648,511,9] ++ [1,1059291984273,0,3,479,4146403104,383,4146403104,255,4146403104,895,9,1,460711456,0,1,383,9533627858457,1023,10,1,0,0,2,895,4607114560,511,10592919842730])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,895,1023],28,1023,-14080059621085,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1063438387377,-6352987636902,10613651858250,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend [⟨1,1062977675921,-6352987636902,10613191146794,[(0, 460711456)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩] [⟨2,1062977675921,0,10613191146794,[(0, 460711456)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩])) (HAppend.hAppend [⟨3,1062516964465,0,10612269723882,[(2, 921422912),(1, 921422912)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1062516964465,-6352987636902,10612269723882,[(1, 921422912)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1062056253009,0,10610887589514,[(5, 1382134368),(3, 1382134368)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1062516964465,-6352987636902,10612269723882,[(1, 921422912)],[9,11,13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1062056253009,0,10610887589514,[(9, 1382134368),(3, 1382134368)],[11,15,31,47,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1062056253009,-6352987636902,10610887589514,[(9, 1382134368),(5, 1382134368)],[13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1061595541553,0,10609044743690,[(13, 1842845824),(11, 1842845824),(7, 1842845824)],[15,31,47,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1061595541553,0,10609044743690,[(7, 1842845824)],[23,31,55,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1061134830097,0,10606741186410,[(23, 2303557280),(15, 2303557280)],[31,63,95,127,159,191,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1061595541553,0,10609044743690,[(7, 1842845824)],[39,47,55,63,127,191,255,383,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1061134830097,0,10606741186410,[(39, 2303557280),(15, 2303557280)],[47,63,127,191,255,383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1061134830097,0,10606741186410,[(39, 2303557280),(23, 2303557280)],[55,63,127,191,255,383,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,1060674118641,0,10603976917674,[(55, 2764268736),(47, 2764268736),(31, 2764268736)],[63,127,191,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,1060674118641,0,10603976917674,[(31, 5266752857288)],[95,127,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,1060213407185,0,10600751937482,[(95, 3224980192),(63, 3224980192)],[127,255,383,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,1060674118641,0,10603976917674,[(31, 2764268736)],[159,191,223,255,479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1060213407185,0,10600751937482,[(159, 3224980192),(63, 3224980192)],[191,255,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,1060213407185,0,10600751937482,[(159, 5267213568744),(95, 3224980192)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1059752695729,0,10597066245834,[(223, 3685691648),(191, 3685691648),(127, 3685691648)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨22,1060213407185,0,9541920664665,[(95, 3680405118822)],[351,383,479,511,895,1023]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1059752695729,0,9538234973017,[(351, 3685691648),(127, 3680865830278)],[383,511,895,1023]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1059752695729,0,10597066245834,[(351, 3685691648),(223, 3685691648)],[479,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1059291984273,0,10592919842730,[(479, 4146403104),(383, 4146403104),(255, 4146403104)],[511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 383 (default : Site)) [⟨26,460711456,0,4607114560,[(383, 9533627858457)],[895,1023]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,0,0,0,[(895, 4607114560),(511, 10592919842730)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,895]⟩
def initial : Sparse.Cells := [(27, 233, 126591167747245),(26, 50, 73174448369044),(25, 183, -1885317967569389),(24, 33, -249934037338931),(23, 50, -403506944553806),(22, 11, -56385900704485),(21, 100, -1232635777444684),(20, 22, -193669764458830),(19, 39, -548619228312363),(18, 11, -154774231485599),(17, 39, -490715353838291),(16, 11, -96870357011527),(15, 28, -393970771054252),(14, 6, -84438893695470),(13, 11, -154804638441695),(12, 3, -42226357519575),(11, 11, -154804638441695),(10, 3, -42226357519575),(9, 8, -112603620052200),(8, 2, -40860565978502),(7, 3, -42231886057047),(6, 1, -20431665123619),(5, 3, -42231886057047),(4, 1, -20431665123619),(3, 2, -28157354973434),(2, 1, -14079598909629),(1, 1, -20432586546531),(0, 1, -20433047257987)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,87,[]⟩]
def batchB001 : List Choice := [⟨3,73,[]⟩]
def batchB002 : List Choice := [⟨5,133,[]⟩]
def batchB003 : List Choice := [⟨7,47,[]⟩]
def batchB004 : List Choice := [⟨9,88,[]⟩]
def batchB005 : List Choice := [⟨11,28,[]⟩,⟨13,33,[]⟩,⟨15,20,[]⟩]
def batchB008 : List Choice := [⟨23,20,[]⟩,⟨31,12,[]⟩,⟨39,28,[]⟩,⟨47,10,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,2,[]⟩,⟨127,2,[]⟩,⟨159,4,[]⟩]
def batchB017 : List Choice := [⟨191,2,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB005) (HAppend.hAppend batchB008 batchB017)))⟩
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 22, 2362322643754682282526478036304984731590393923014609762127597489379213851686817514429406687005696701523178349531814202876866316843051833956086187540171110952317806614264837817605338103948948811476481534039680852534596629263085597979197329511282777965618984836710621446276600138068423104480297021556705035223625356464930995196284378031810517946728341992072740409622535448905679981829882935299955643268463935778783143283332785831240429567186677821839267760658866249860233087927834730982796815176451894629254457230421971325389885603083919421906032261652706249249479745897178505009351336694250179446475676942187239941877703533100333708896724064126078403586571623515674774269310860944173706221370565421375131618961381439710952434390278643398530229888393400683403567680342204276772165921089045974933110811)] 16 11930947910974925225786989448537706422591392244054021)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 16, 5513645391412180020591341629270171171426965482410980199651815641316250794724614177418040094124128263179300121109177424277211877935779107811336638118425231596906250545150962236939787378469517264569497449609924996197145625793888575720693592873969183673660731361161186174437950328450645611320767112260555349999986859085597578503070717643551456661867007501908886187441186509922394147214804652899719875868410523328671698359422248950301997081372116072184745242756450786437626042302203998319967874003314726628179906516779065932279327612054505909921441913243033295699946718663123475025295909494811)] 1 191),(Sparse.frame 127 [(36028797018963968, 22, 2362322643754682282526478036304984731590393923014609762127597489379213851686817514429406687005696701523178349531814202876866316843051833956086187540171110952317806614264837817605338103948948811476481534039680852534596629263085597979197329511282777965618984836710621446276600138068423104480297021556705035223625356464930995196284378031810517946728341992072740409622535448905679981829882935299955643268463935778783143283332785831240429567186677821839267760658866249860233087927834730982796815176451894629254457230421971325389885603083919421906032261652706249249479745897178505009351336694250179446475676942187239941877703533100333708896724064126078403586571623515674774269310860944173706221370565421375131618961381439710952434390278643398530229888393400683403567680342204276772165921089045974933110811)] 11 331150326909194359808668846293858335)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 133 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 37 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB005) (Sparse.both passB008 passB017)))
end NOTTKernel.R06188

namespace NOTTKernel.R06188
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,95,383],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06188
