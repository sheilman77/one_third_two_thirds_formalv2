import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006626289339,[],[[300251736346800000,0,7,8],[50550756467600000,4,5,6],[19937044628890000,7,6,7],[205061560889500000,4,7,8],[122382750003600000000,26,8,20,177],[7362543710000000,1,0],[7362543710000000,1,1],[7362543710000000,1,2],[7362543710000000,1,3],[7362543710000000,1,4],[7362543710000000,1,5],[7362543710000000,1,6],[7362543710000000,1,7],[7362543710000000,1,8]]⟩
def wire : List Int := (([9,4,-21047551061016,32,0,0,0,2454281289407,0,0,1,1,1,2453545035036,0,1,0,736254371,2,1,1,2453545035036,0,1,0,736254371,3,2,1,2452808780665,0,2,2,1472508742,1,1472508742,5,2,1,2452808780665,0,1,1,1472508742,7,3,1,2488873477003] ++ ([0,2,5,-108194089014,3,-108194089014,9,2,1,2452808780665,0,1,1,1472508742,11,3,1,2452072526294,0,2,9,2208763113,3,2208763113,13,3,1,2452072526294,0,2,9,2208763113,5,2208763113,15,4,1,2488137222632,0,3,13,-144258785352,11,-144258785352,7,2945017484,23,4] ++ [1,3132957283211,0,1,7,-2576335224832,31,5,1,3318306795877,0,2,23,-926747563330,15,-4150847866225,39,4,1,1945828707248,0,1,7,2172179079020,47,5,1,1945092452877,0,2,39,3681271855,15,2715223848775,55,5,1,2589912513456,0,2,39,-3220419031040,23,2715223848775,63,6,1,2775262026122])) ++ (([0,3,55,-1112097075996,47,-4981017439470,31,3258268618530,95,6,1,1297037448334,0,1,31,12127616085258,127,7,1,753992678579,0,2,95,3801313388285,63,14148885432801,151,5,1,2926025066507,0,1,23,1034661083520,159,6,1,3111374579173,0,2,151,-1112097075996,31,1241593300224,183,6,1,2382980296752] ++ [0,2,151,3258268618530,55,1241593300224,191,7,1,2568329809418,0,3,183,-1297446588662,159,3801313388285,63,1448525516928,223,7,1,1090105231630,0,2,159,14148885432801,95,1448525516928,255,8,1,547060461875,0,3,223,4344358158040,191,16170154780344,127,1655457733632,287,6,1,2771246334002,0,1,31,6284880134718]) ++ ([319,7,1,2228201564247,0,2,287,3801313388285,63,6831940596593,351,7,1,749976986459,0,2,287,14148885432801,95,6831940596593,383,8,1,206932216704,0,3,351,4344358158040,319,16170154780344,127,7379001058468,415,7,1,2564314117298,0,2,287,1448525516928,159,3829423233125,447,8,1,2021269347543,0,3] ++ [415,4344358158040,319,1655457733632,191,4376483695000,479,8,1,543044769755,0,3,415,16170154780344,351,1655457733632,223,4376483695000,511,9,1,0,0,4,479,4887402927795,447,18191424127887,383,1862389950336,255,4923544156875])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511],32,511,-21047551061016,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2454281289407,0,17816744908812,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2453545035036,0,17816008654441,[(0, 736254371)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨2,2453545035036,0,17816008654441,[(0, 736254371)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2452808780665,0,17814536145699,[(2, 1472508742),(1, 1472508742)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2452808780665,0,17814536145699,[(1, 1472508742)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2488873477003,0,17922730234713,[(5, -108194089014),(3, -108194089014)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2452808780665,0,18215033475586,[(1, 1472508742)],[9,11,13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2452072526294,0,18212824712473,[(9, 2208763113),(3, 2208763113)],[11,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2452072526294,0,18212824712473,[(9, 2208763113),(5, 2208763113)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2488137222632,0,18357083497825,[(13, -144258785352),(11, -144258785352),(7, 2945017484)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3132957283211,0,21581183800720,[(7, -2576335224832)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3318306795877,0,22507931364050,[(23, -926747563330),(15, -4150847866225)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1945828707248,0,15750551155693,[(7, 2172179079020)],[39,47,55,63,127,183,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1945092452877,0,15746869883838,[(39, 3681271855),(15, 2715223848775)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2589912513456,0,19615790247312,[(39, -3220419031040),(23, 2715223848775)],[55,63,127,183,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2775262026122,0,20727887323308,[(55, -1112097075996),(47, -4981017439470),(31, 3258268618530)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1297037448334,0,10380315278792,[(31, 12127616085258)],[95,127,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,753992678579,0,6579001890507,[(95, 3801313388285),(63, 14148885432801)],[127,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,2926025066507,0,22300674979600,[(23, 1034661083520)],[151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,3111374579173,0,23412772055596,[(151, -1112097075996),(31, 1241593300224)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2382980296752,0,19796252348557,[(151, 3258268618530),(55, 1241593300224)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,2568329809418,0,21093698937219,[(183, -1297446588662),(159, 3801313388285),(63, 1448525516928)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1090105231630,0,9263886622795,[(159, 14148885432801),(95, 1448525516928)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,547060461875,0,4923544156875,[(223, 4344358158040),(191, 16170154780344),(127, 1655457733632)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,2771246334002,0,20355633541177,[(31, 6284880134718)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2228201564247,0,18032544730680,[(287, 3801313388285),(63, 6831940596593)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,749976986459,0,6206748108376,[(287, 14148885432801),(95, 6831940596593)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,206932216704,0,1862389950336,[(351, 4344358158040),(319, 16170154780344),(127, 7379001058468)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2564314117298,0,21057557708139,[(287, 1448525516928),(159, 3829423233125)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,2021269347543,0,18191424127887,[(415, 4344358158040),(319, 1655457733632),(191, 4376483695000)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,543044769755,0,4887402927795,[(415, 16170154780344),(351, 1655457733632),(223, 4376483695000)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 4887402927795),(447, 18191424127887),(383, 1862389950336),(255, 4923544156875)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(31, 402, 400560549295596),(30, 72, -305407132123008),(29, 115, -1755781308366995),(28, 25, -472215761406447),(27, 100, -58187402903588),(26, 22, -119804207585022),(25, 39, -610760351689439),(24, 11, -207431694682148),(23, 115, -676416965893283),(22, 25, -263473195155043),(21, 51, -1069177669278757),(20, 9, -180510538233486),(19, 14, -334329772674257),(18, 3, -68085631584687),(17, 39, -341615800819675),(16, 11, -143161599226208),(15, 28, -636437440983030),(14, 6, -129649272305733),(13, 11, -204599973026935),(12, 3, -56944071923691),(11, 11, -276565376164046),(10, 3, -71189614835247),(9, 8, -169388735709009),(8, 2, -42086267069580),(7, 3, -63129400604370),(6, 1, -21045342297903),(5, 3, -63460609160751),(4, 1, -21045342297903),(3, 2, -42090684595806),(2, 1, -21046814806645),(1, 1, -21046814806645),(0, 1, -21047551061016)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩]
def batchB011 : List Choice := [⟨39,5,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,5,[4]⟩,⟨127,3,[2]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB011)⟩
end NOTTKernel.R01183

namespace NOTTKernel.R01183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01183

namespace NOTTKernel.R01183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01183

namespace NOTTKernel.R01183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01183

namespace NOTTKernel.R01183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01183

namespace NOTTKernel.R01183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01183

namespace NOTTKernel.R01183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB011)
end NOTTKernel.R01183

namespace NOTTKernel.R01183
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01183
