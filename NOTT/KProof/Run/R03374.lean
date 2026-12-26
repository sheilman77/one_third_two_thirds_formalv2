import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,61],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040511491040,[],[[333333333333300000,4,1,2],[30883333333330000,7,4,5],[33391206891960000000,1,6],[245000000000000,12,3,5],[57873558630000000,1,0],[57873558630000000,1,1],[57873558630000000,1,2],[57873558630000000,1,3],[57873558630000000,1,4],[57873558630000000,1,5]]⟩
def wire : List Int := (([7,6,-25424269685352,24,0,0,0,3616511491038,0,0,1,1,0,3853390801842,0,1,0,-236879310804,2,1,1,34724135176,0,1,0,3581787355862,3,2,1,271603445980,0,2,2,-473758621608,1,7163574711724,5,2,1,7705875362646,0,1,1,-7704969121608,7,3,1,4124088006784] ++ [0,2,5,10745362067586,3,-11557453682412,9,2,1,3602603445979,0,1,1,501574711726,11,3,1,20816090117,0,2,9,10745362067586,3,752362067589,13,3,1,7455088006783,0,2,9,-11557453682412,5,752362067589,15,4,1,3873300650921,0,3,13,14327149423448,11,-15409938243216,7,1003149423452,21,3]) ++ ([1,3844149423451,0,1,5,11585177817585,23,4,1,262362067589,0,2,21,14327149423448,7,15446903756780,29,4,1,3593362067588,0,2,21,1003149423452,13,15446903756780,31,5,1,11574711726,0,3,29,17908936779310,23,1253936779315,15,19308629695975,37,3,1,11033421340116,0,1,5,-9982637932410,39,4] ++ ([1,7451633984254,0,2,37,14327149423448,7,-13310183909880,45,4,1,10782633984253,0,2,37,1003149423452,13,-13310183909880,47,5,1,7200846628391,0,3,45,17908936779310,39,1253936779315,15,-16637729887350,53,4,1,7171695400921,0,2,37,15446903756780,21,-13310183909880,55,5,1,3589908045059,0,3,53,17908936779310] ++ [39,19308629695975,23,-16637729887350,61,5,1,6920908045058,0,3,53,1253936779315,45,19308629695975,29,-16637729887350,63,6,1,3339120689196,0,4,61,21490724135172,55,1504724135178,47,23170355635170,31,-19965275864820,125,6,1,3581787355862,0,1,61,20034724135176,127,7,1,0,0,2,125,25072511491034,63,23373844824372])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,125,127],24,127,-25424269685352,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3616511491038,0,11167651214154,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,125,127]⟩] [⟨1,3853390801842,0,15223197191624,[(0, -236879310804)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,125,127]⟩]) (HAppend.hAppend [⟨2,34724135176,0,7585863858292,[(0, 3581787355862)],[2,3,7,11,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend [⟨3,271603445980,0,8059622479900,[(2, -473758621608),(1, 7163574711724)],[3,7,11,15,23,31,39,47,55,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7705875362646,0,30574832979900,[(1, -7704969121608)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4124088006784,0,20109409495647,[(5, 10745362067586),(3, -11557453682412)],[7,15,23,31,39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3602603445979,0,18052622479897,[(1, 501574711726)],[9,11,13,15,29,31,45,47,61,63,125,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,20816090117,0,7307260412311,[(9, 10745362067586),(3, 752362067589)],[11,15,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,7455088006783,0,36764409495642,[(9, -11557453682412),(5, 752362067589)],[13,15,29,31,45,47,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3873300650921,0,22717198655527,[(13, 14327149423448),(11, -15409938243216),(7, 1003149423452)],[15,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,3844149423451,0,18989655162315,[(5, 11585177817585)],[21,23,29,31,53,55,61,63,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,262362067589,0,4662505738867,[(21, 14327149423448),(7, 15446903756780)],[23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3593362067588,0,21317505738862,[(21, 1003149423452),(13, 15446903756780)],[29,31,61,63,125,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,11574711726,0,3408568959552,[(29, 17908936779310),(23, 1253936779315),(15, 19308629695975)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,11033421340116,0,58234409495640,[(5, -9982637932410)],[37,39,45,47,53,55,61,63,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,7451633984254,0,44187198655525,[(37, 14327149423448),(7, -13310183909880)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,10782633984253,0,64173198655519,[(37, 1003149423452),(13, -13310183909880)],[45,47,61,63,125,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,7200846628391,0,46544200459542,[(45, 17908936779310),(39, 1253936779315),(15, -16637729887350)],[47,63,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,7171695400921,0,42787505738860,[(37, 15446903756780),(21, -13310183909880)],[53,55,61,63,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,3589908045059,0,24878568959550,[(53, 17908936779310),(39, 19308629695975),(23, -16637729887350)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6920908045058,0,44864568959544,[(53, 1253936779315),(45, 19308629695975),(29, -16637729887350)],[61,63,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨21,3339120689196,0,23373844824372,[(61, 21490724135172),(55, 1504724135178),(47, 23170355635170),(31, -19965275864820)],[63,127]⟩] (List.replicate 61 (default : Site)))) (HAppend.hAppend [⟨22,3581787355862,0,25072511491034,[(61, 20034724135176)],[125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,0,0,0,[(125, 25072511491034),(63, 23373844824372)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,125]⟩
def initial : Sparse.Cells := [(23, 56, 288065434946120),(22, 8, -89706136281223),(21, 48, -944753072270785),(20, 8, -249983929362631),(19, 10, -219655698974154),(18, 2, -62992976503453),(17, 15, -592327310711148),(16, 3, -138296758463499),(15, 4, -155501637006898),(14, 1, -43348756050174),(13, 15, -117835364211258),(12, 3, -59214767380184),(11, 4, -47662558256923),(10, 1, -21780940300179),(9, 8, -224169633597141),(8, 2, -69330784017017),(7, 3, -53723303317196),(6, 1, -25159574284430),(5, 3, -86549478650532),(4, 1, -33366118117764),(3, 2, -40813815235530),(2, 1, -21842482329490),(1, 1, -25661148996156),(0, 1, -25424269685352)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,78,[]⟩]
def batchB001 : List Choice := [⟨3,33,[]⟩,⟨5,10,[]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,8,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩]
def batchB011 : List Choice := [⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB011))⟩
end NOTTKernel.R03374

namespace NOTTKernel.R03374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03374

namespace NOTTKernel.R03374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03374

namespace NOTTKernel.R03374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03374

namespace NOTTKernel.R03374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03374

namespace NOTTKernel.R03374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03374

namespace NOTTKernel.R03374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03374

namespace NOTTKernel.R03374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB011))
end NOTTKernel.R03374

namespace NOTTKernel.R03374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,61],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03374
