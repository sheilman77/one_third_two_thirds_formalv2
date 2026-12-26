import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,255],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009100012904,[],[[66882199065300000,3,5,6,5],[46655890046730000,7,6,7],[30593389794650000000,1,8],[1607261137753000000000,5,7,8],[10111125450000000,1,0],[10111125450000000,1,1],[10111125450000000,1,2],[10111125450000000,1,3],[10111125450000000,1,4],[10111125450000000,1,5],[10111125450000000,1,6],[10111125450000000,1,7]]⟩
def wire : List Int := (([9,2,-29892460025397,27,0,0,0,3067427879823,0,0,1,1,0,3066416767278,0,1,0,1011112545,2,1,1,3066416767278,0,1,0,1011112545,3,2,1,3127606099864,0,2,2,-122378665172,1,-122378665172,5,2,1,3065405654733,0,1,1,2022225090,7,3,1,3126594987319] ++ ([0,2,5,-183567997758,3,3033337635,9,2,1,3065405654733,0,1,1,2022225090,11,3,1,3126594987319,0,2,9,-183567997758,3,3033337635,13,3,1,3064394542188,0,2,9,3033337635,5,3033337635,15,4,1,3125583874774,0,3,13,-244757330344,11,4044450180,7,4044450180,23,4] ++ [1,5892477159639,0,1,7,-11063528689280,31,5,1,5891466047094,0,2,23,5055562725,15,-13829410861600,35,3,1,2395572551536,0,1,3,2196100644984,39,4,1,2394561438991,0,2,35,4044450180,7,2928134193312,43,4,1,2394561438991,0,2,35,4044450180,11,2928134193312,47,5,1,2393550326446])) ++ ([0,3,43,5055562725,39,5055562725,15,3660167741640,55,5,1,5160443611311,0,2,39,-13829410861600,23,3660167741640,63,6,1,5159432498766,0,3,55,6066675270,47,-16595293033920,31,4392201289968,95,6,1,734055773418,0,1,31,30944461642056,127,7,1,2022225090,0,2,95,5124234838296,63,36101871915732] ++ ([151,5,1,7342532776261,0,1,23,-7250278083110,159,6,1,7341521663716,0,2,151,6066675270,31,-8700333699732,183,6,1,6610499227933,0,2,151,4392201289968,55,-8700333699732,191,7,1,6609488115388,0,3,183,7077787815,159,5124234838296,63,-10150389316354,223,7,1,2184111390040,0,2,159,36101871915732] ++ [95,-10150389316354,255,8,1,1452077841712,0,3,223,5856268386624,191,41259282189408,127,-11600444932976,511,9,1,0,0,1,255,13068700575408])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,511],27,511,-29892460025397,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3067427879823,0,23058667629506,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend [⟨1,3066416767278,0,23057656516961,[(0, 1011112545)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,511]⟩] [⟨2,3066416767278,0,23057656516961,[(0, 1011112545)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,3127606099864,0,23180035182133,[(2, -122378665172),(1, -122378665172)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3065405654733,0,23465817268475,[(1, 2022225090)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3126594987319,0,23711585711364,[(5, -183567997758),(3, 3033337635)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3065405654733,0,23465817268475,[(1, 2022225090)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3126594987319,0,23711585711364,[(9, -183567997758),(3, 3033337635)],[11,15,31,43,47,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3064394542188,0,23462783930840,[(9, 3033337635),(5, 3033337635)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3125583874774,0,23707541261184,[(13, -244757330344),(11, 4044450180),(7, 4044450180)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5892477159639,0,37542007685509,[(7, -11063528689280)],[23,31,55,63,95,127,151,159,183,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5891466047094,0,37536952122784,[(23, 5055562725),(15, -13829410861600)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2395572551536,0,20983934537149,[(3, 2196100644984)],[35,39,43,47,55,63,127,183,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,2394561438991,0,20979890086969,[(35, 4044450180),(7, 2928134193312)],[39,47,55,63,127,183,191,255,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2394561438991,0,20979890086969,[(35, 4044450180),(11, 2928134193312)],[43,47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2393550326446,0,20974834524244,[(43, 5055562725),(39, 5055562725),(15, 3660167741640)],[47,63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5160443611311,0,37576194233434,[(39, -13829410861600),(23, 3660167741640)],[55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5159432498766,0,37570127558164,[(55, 6066675270),(47, -16595293033920),(31, 4392201289968)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,734055773418,0,6592490480728,[(31, 30944461642056)],[95,127,223,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,2022225090,0,1468255642432,[(95, 5124234838296),(63, 36101871915732)],[127,255,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7342532776261,0,55032907553034,[(23, -7250278083110)],[151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,7341521663716,0,55026840877764,[(151, 6066675270),(31, -8700333699732)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨22,6610499227933,0,54335060552631,[(151, 4392201289968),(55, -8700333699732)],[183,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6609488115388,0,54327982764816,[(183, 7077787815),(159, 5124234838296),(63, -10150389316354)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,2184111390040,0,18924968962032,[(159, 36101871915732),(95, -10150389316354)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1452077841712,0,13068700575408,[(223, 5856268386624),(191, 41259282189408),(127, -11600444932976)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨26,0,0,0,[(255, 13068700575408)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255]⟩
def initial : Sparse.Cells := [(26, 135, 120160488745991),(25, 135, -1644114088934089),(24, 25, -455225452614182),(23, 62, -3066697238825165),(22, 11, -519851335080720),(21, 14, -715053964585931),(20, 3, -145036003483468),(19, 48, -269852246120790),(18, 11, -133943412368605),(17, 37, -1528044677855525),(16, 8, -318389265869300),(15, 18, -484970394536252),(14, 5, -136937545552082),(13, 5, -136937545552082),(12, 2, -55635453866080),(11, 11, -474332490431221),(10, 3, -123285169234138),(9, 8, -240427200992458),(8, 2, -59772786700254),(7, 3, -90094583166298),(6, 1, -29889426687762),(5, 3, -90094583166298),(4, 1, -29889426687762),(3, 2, -60027655156048),(2, 1, -29891448912852),(1, 1, -29891448912852),(0, 1, -29892460025397)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩,⟨9,12,[]⟩,⟨11,10,[]⟩]
def batchB006 : List Choice := [⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R05223

namespace NOTTKernel.R05223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05223

namespace NOTTKernel.R05223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05223

namespace NOTTKernel.R05223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05223

namespace NOTTKernel.R05223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05223

namespace NOTTKernel.R05223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05223

namespace NOTTKernel.R05223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R05223

namespace NOTTKernel.R05223
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,255],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05223
