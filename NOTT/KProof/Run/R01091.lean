import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005208583128,[],[[345036900153200000,0,6,7],[32748154992340000,7,4,5],[163740774961700000000,25,7,20,173],[6510728910000000,1,0],[6510728910000000,1,1],[6510728910000000,1,2],[6510728910000000,1,3],[6510728910000000,1,4],[6510728910000000,1,5],[6510728910000000,1,6],[6510728910000000,1,7]]⟩
def wire : List Int := (([8,4,-28418059727751,24,0,0,0,3280024082361,0,0,1,1,1,3279373009470,0,1,0,651072891,2,1,1,3279373009470,0,1,0,651072891,3,2,1,3278721936579,0,2,2,1302145782,1,1302145782,5,2,1,3278721936579,0,1,1,1302145782,7,3,1,4092026256023] ++ [0,2,5,-2439912958332,3,-2439912958332,9,2,1,3278721936579,0,1,1,1302145782,11,3,1,3278070863688,0,2,9,1953218673,3,1953218673,13,3,1,3278070863688,0,2,9,1953218673,5,1953218673,15,4,1,4091375183132,0,3,13,-3253217277776,11,-3253217277776,7,2604291564,23,4]) ++ ([1,2604291564,0,1,7,16357687857836,31,5,1,1953218673,0,2,23,3255364455,15,20447109822295,39,4,1,7366190682366,0,1,7,-13096657705372,47,5,1,7365539609475,0,2,39,3255364455,15,-16370822131715,55,5,1,3276768717907,0,2,39,20447109822295,23,-16370822131715,63,6,1,3276117645016] ++ ([0,3,55,3906437346,47,24536531786754,31,-19644986558058,79,5,1,4090724110241,0,1,15,3255364455,95,6,1,1302145782,0,2,79,24536531786754,31,3906437346,111,6,1,7364888536584,0,2,79,-19644986558058,47,3906437346,127,7,1,3275466572125,0,3,111,28625953751213,95,-22919150984401,63,4557510237] ++ [175,6,1,4090073037350,0,1,47,23103168434282,191,7,1,651072891,0,2,175,28625953751213,63,26378635006407,239,7,1,4089421964459,0,2,175,4557510237,111,22928266004875,255,8,1,0,0,3,239,32715375715672,191,5208583128,127,26203732577000])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255],24,255,-28418059727751,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3280024082361,0,17211471512577,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] [⟨1,3279373009470,0,17210820439686,[(0, 651072891)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3279373009470,0,17210820439686,[(0, 651072891)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,3278721936579,0,17209518293904,[(2, 1302145782),(1, 1302145782)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3278721936579,0,17209518293904,[(1, 1302145782)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4092026256023,0,19649431252236,[(5, -2439912958332),(3, -2439912958332)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3278721936579,0,20484333793137,[(1, 1302145782)],[9,11,13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3278070863688,0,20482380574464,[(9, 1953218673),(3, 1953218673)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3278070863688,0,20482380574464,[(9, 1953218673),(5, 1953218673)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4091375183132,0,23735597852240,[(13, -3253217277776),(11, -3253217277776),(7, 2604291564)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2604291564,0,3291743394400,[(7, 16357687857836)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,1953218673,0,3288488029945,[(23, 3255364455),(15, 20447109822295)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,7366190682366,0,46659306346878,[(7, -13096657705372)],[39,47,55,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,7365539609475,0,50744821873991,[(39, 3255364455),(15, -16370822131715)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3276768717907,0,26212196524583,[(39, 20447109822295),(23, -16370822131715)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3276117645016,0,26208290087237,[(55, 3906437346),(47, 24536531786754),(31, -19644986558058)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4090724110241,0,27821113379353,[(15, 3255364455)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1302145782,0,3284581592599,[(79, 24536531786754),(31, 3906437346)],[95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,7364888536584,0,54829686328213,[(79, -19644986558058),(47, 3906437346)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3275466572125,0,26203732577000,[(111, 28625953751213),(95, -22919150984401),(63, 4557510237)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,4090073037350,0,28631162334341,[(47, 23103168434282)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,651072891,0,5208583128,[(175, 28625953751213),(63, 26378635006407)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨22,4089421964459,0,32715375715672,[(175, 4557510237),(111, 22928266004875)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 32715375715672),(191, 5208583128),(127, 26203732577000)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(23, 135, 253324553361128),(22, 30, -745589819318415),(21, 39, 40099066864517),(20, 11, -259577088070042),(19, 66, -1752295450479126),(18, 19, -921699917953605),(17, 19, -185341278873405),(16, 8, -250871055452803),(15, 28, -753811116508180),(14, 6, -163124163275328),(13, 11, -513711940847144),(12, 3, -131858031518346),(11, 11, -130805448525440),(10, 3, -43494994828722),(9, 8, -250897098368443),(8, 2, -56828306580810),(7, 3, -85242459871215),(6, 1, -28416106509078),(5, 3, -92568058402230),(4, 1, -28416106509078),(3, 2, -56832213018156),(2, 1, -28417408654860),(1, 1, -28417408654860),(0, 1, -28418059727751)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,123,[]⟩]
def batchB001 : List Choice := [⟨2,83,[]⟩]
def batchB002 : List Choice := [⟨3,63,[]⟩]
def batchB003 : List Choice := [⟨5,61,[]⟩]
def batchB004 : List Choice := [⟨7,36,[]⟩,⟨9,26,[]⟩,⟨11,16,[]⟩]
def batchB007 : List Choice := [⟨13,16,[]⟩,⟨15,10,[]⟩,⟨23,16,[]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 22, 3065914429311240349764301624199267785688077964486492559802811333197676815638193672416236008587785841153501968371417411191300567097335396574995499800783406177439830212267544328280292420564324255210123872478303203086371055699513481838390690740302285895627135747367157794593094967455688393466570392685061295390266912330691188288314588084757882505863698454448067682739235195960544712303213115595221252692557614157271192421787658334345201683758433380896358051274623044663722392840458933041289814547153782615536884807935116607346170509209770705602009631493206966974258828516576033905832579826499319832512076515125439369468874902211127582623062605279268253756708208357692236358369657989824956880517148942474715402042185523083288638736526504698883972357134340644083181833289782587899688857250226033653788695)] 12 252655886717794805156372422954969995265)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 22, 3065914429311240349764301624199267785688077964486492559802811333197676815638193672416236008587785841153501968371417411191300567097335396574995499800783406177439830212267544328280292420564324255210123872478303203086371055699513481838390690740302285895627135747367157794593094967455688393466570392685061295390266912330691188288314588084757882505863698454448067682739235195960544712303213115595221252692557614157271192421787658334345201683758433380896358051274623044663722392840458933041289814547153782615536884807935116607346170509209770705602009631493206966974258828516576033905832579826499319832512076515125439369468874902211127582623062605279268253756708208357692236358369657989824956880517148942474715402042185523083288638736526504698883972357134340644083181833289782587899688857250226033653788695)] 6 3424125765883557901)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 123 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 27 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB007)))
end NOTTKernel.R01091

namespace NOTTKernel.R01091
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01091
