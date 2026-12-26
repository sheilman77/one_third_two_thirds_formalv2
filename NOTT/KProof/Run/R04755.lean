import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,15,319],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061248143790,[],[[221912242248000000,4,6,7],[38904387887600000,7,7,8],[22252472368590000000,1,9],[1671316366280000000000,5,8,9],[61248143790000000,1,0],[61248143790000000,1,1],[61248143790000000,1,2],[61248143790000000,1,3],[61248143790000000,1,4],[61248143790000000,1,5],[61248143790000000,1,6],[61248143790000000,1,7],[61248143790000000,1,8]]⟩
def wire : List Int := ((([10,2,-23470276603256,40,0,0,0,2280370566267,0,0,1,1,0,2274245751888,0,1,0,6124814379,2,1,1,2274245751888,0,1,0,6124814379,3,2,1,2268120937509,0,2,2,12249628758,1,12249628758,5,2,1,2268120937509,0,1,1,12249628758,7,3,1,2261996123130] ++ [0,2,5,18374443137,3,18374443137,9,2,1,2268120937509,0,1,1,12249628758,11,3,1,2261996123130,0,2,9,18374443137,3,18374443137,13,3,1,2261996123130,0,2,9,18374443137,5,18374443137,15,4,1,4894156235978,0,3,13,-10528640451392,11,-10528640451392,7,-10528640451392,23,4]) ++ ([1,2417423421108,0,1,7,-621709191912,31,5,1,5211135646313,0,2,23,-13968561126025,15,-1584897051675,35,3,1,2261996123130,0,1,3,18374443137,39,4,1,2255871308751,0,2,35,24499257516,7,24499257516,43,4,1,2255871308751,0,2,35,24499257516,11,24499257516,47,5,1,4888031421599] ++ [0,3,43,-13160800564240,39,-13160800564240,15,30624071895,55,5,1,2411298606729,0,2,39,-777136489890,23,30624071895,63,6,1,5205010831934,0,3,55,-16762273351230,47,-1901876462010,31,36748886274,87,5,1,30624071893,0,1,23,11933996746075,95,6,1,2824336297098,0,2,87,-16762273351230,31,14320796095290])) ++ (([119,6,1,24499257514,0,2,87,36748886274,55,14320796095290,127,7,1,2818211482719,0,3,119,-19555985576435,95,42873700653,63,16707595444505,159,6,1,2405173792352,0,1,31,16835771123766,191,7,1,2399048977973,0,2,159,42873700653,63,19641732977727,223,7,1,18374443137,0,2,159,16707595444505] ++ [95,19641732977727,255,8,1,12249628758,0,3,223,48998515032,191,19094394793720,127,22447694831688,271,5,1,5435837477799,0,1,15,-2708406209105,287,6,1,5752816888134,0,2,271,-1901876462010,31,-3250087450926,303,6,1,5429712663420,0,2,271,36748886274,47,-3250087450926,319,7,1,5746692073755,0,3]) ++ ([303,-2218855872345,287,42873700653,63,-3791768692747,351,7,1,3366017538919,0,2,287,16707595444505,95,-3791768692747,383,8,1,3359892724540,0,3,351,48998515032,319,19094394793720,127,-4333449934568,415,7,1,2946855034173,0,2,287,19641732977727,159,-3791768692747,447,8,1,2940730219794,0,3,415,48998515032,319,22447694831688] ++ ([191,-4333449934568,479,8,1,560055684958,0,3,415,19094394793720,351,22447694831688,223,-4333449934568,511,9,1,553930870579,0,4,479,55123329411,447,21481194142935,383,25253656685649,255,-4875131176389,831,8,1,5192761203176,0,1,319,4431446964632,895,9,1,2805961853961,0,2,831,21481194142935,383,4985377835211,959,9] ++ [1,2386799349215,0,2,831,25253656685649,447,4985377835211,1023,10,1,0,0,3,959,23867993492150,895,28059618539610,511,5539308705790]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023],40,1023,-23470276603256,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2280370566267,0,14941672111365,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨1,2274245751888,0,14935547296986,[(0, 6124814379)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend [⟨2,2274245751888,0,14935547296986,[(0, 6124814379)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨3,2268120937509,0,14923297668228,[(2, 12249628758),(1, 12249628758)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2268120937509,0,14923297668228,[(1, 12249628758)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2261996123130,0,14904923225091,[(5, 18374443137),(3, 18374443137)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2268120937509,0,22161379552774,[(1, 12249628758)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2261996123130,0,22143005109637,[(9, 18374443137),(3, 18374443137)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2261996123130,0,22143005109637,[(9, 18374443137),(5, 18374443137)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4894156235978,0,32671645561029,[(13, -10528640451392),(11, -10528640451392),(7, -10528640451392)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2417423421108,0,15526632417003,[(7, -621709191912)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5211135646313,0,34256542612704,[(23, -13968561126025),(15, -1584897051675)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2261996123130,0,17124045647570,[(3, 18374443137)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2255871308751,0,17099546390054,[(35, 24499257516),(7, 24499257516)],[39,47,55,63,119,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2255871308751,0,24337628274598,[(35, 24499257516),(11, 24499257516)],[43,47,63,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4888031421599,0,37498428838838,[(43, -13160800564240),(39, -13160800564240),(15, 30624071895)],[47,63,127,191,255,303,319,383,447,511,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2411298606729,0,17876682879944,[(39, -777136489890),(23, 30624071895)],[55,63,119,127,191,255,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5205010831934,0,39400305300848,[(55, -16762273351230),(47, -1901876462010),(31, 36748886274)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,30624071893,0,3592635670928,[(23, 11933996746075)],[87,95,119,127,223,255,351,383,479,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2824336297098,0,20354909022160,[(87, -16762273351230),(31, 14320796095290)],[95,127,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,24499257514,0,3555886784654,[(87, 36748886274),(55, 14320796095290)],[119,127,255,383,511,895,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2818211482719,0,23111872361089,[(119, -19555985576435),(95, 42873700653),(63, 16707595444505)],[127,255,383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2405173792352,0,17420771488938,[(31, 16835771123766)],[159,191,223,255,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,2399048977973,0,19758572323121,[(159, 42873700653),(63, 19641732977727)],[191,255,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨24,18374443137,0,713176044433,[(159, 16707595444505),(95, 19641732977727)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,12249628758,0,664177529401,[(223, 48998515032),(191, 19094394793720),(127, 22447694831688)],[255,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨26,5435837477799,0,42428683344638,[(15, -2708406209105)],[271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5752816888134,0,44330559806648,[(271, -1901876462010),(31, -3250087450926)],[287,319,351,383,415,447,479,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5429712663420,0,47249341808068,[(271, 36748886274),(47, -3250087450926)],[303,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨29,5746692073755,0,49468197680413,[(303, -2218855872345),(287, 42873700653),(63, -3791768692747)],[319,383,447,511,831,895,959,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,3366017538919,0,28042126866889,[(287, 16707595444505),(95, -3791768692747)],[351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,3359892724540,0,30792965391439,[(351, 48998515032),(319, 19094394793720),(127, -4333449934568)],[383,511,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,2946855034173,0,24688826828921,[(287, 19641732977727),(159, -3791768692747)],[415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,2940730219794,0,27020502848725,[(415, 48998515032),(319, 22447694831688),(191, -4333449934568)],[447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,560055684958,0,5594432035201,[(415, 19094394793720),(351, 22447694831688),(223, -4333449934568)],[479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,553930870579,0,5539308705790,[(479, 55123329411),(447, 21481194142935),(383, 25253656685649),(255, -4875131176389)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 319 (default : Site)) (HAppend.hAppend [⟨36,5192761203176,0,49121650177799,[(319, 4431446964632)],[831,895,959,1023]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,2805961853961,0,28059618539610,[(831, 21481194142935),(383, 4985377835211)],[895,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨38,2386799349215,0,23867993492150,[(831, 25253656685649),(447, 4985377835211)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨39,0,0,0,[(959, 23867993492150),(895, 28059618539610),(511, 5539308705790)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959]⟩
def initial : Sparse.Cells := [(39, 1061, 7658655493254428),(38, 242, -3291511503681871),(37, 259, -4585590443851421),(36, 82, -2961824696005649),(35, 560, -609751061313970),(34, 88, -307324875633582),(33, 160, -3198147109533200),(32, 30, -624549447088374),(31, 177, -4267635544398789),(30, 33, -805988632153216),(29, 82, -3325203347105473),(28, 26, -988722821055200),(27, 19, -742778484541247),(26, 8, -293364595019832),(25, 135, -90239972153525),(24, 25, -82056321285096),(23, 48, -882569650129465),(22, 11, -213254433503723),(21, 62, -1435126993277980),(20, 11, -114691768325092),(19, 14, -327569699359106),(18, 3, -36363720488457),(17, 37, -1396530947508824),(16, 8, -193004663257777),(15, 18, -637150643008892),(14, 5, -117045142297330),(13, 5, -117045142297330),(12, 2, -46867055433964),(11, 11, -398447915865149),(10, 3, -72165710726682),(9, 8, -271697345346992),(8, 2, -46867055433964),(7, 3, -70300583150946),(6, 1, -23451902160119),(5, 3, -70300583150946),(4, 1, -23451902160119),(3, 2, -46903804320238),(2, 1, -23464151788877),(1, 1, -23464151788877),(0, 1, -23470276603256)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,61,[]⟩]
def batchB001 : List Choice := [⟨3,43,[]⟩,⟨5,37,[]⟩]
def batchB003 : List Choice := [⟨7,27,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩,⟨31,0,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩]
def batchB016 : List Choice := [⟨87,14,[]⟩,⟨95,4,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB016))⟩
end NOTTKernel.R04755

namespace NOTTKernel.R04755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04755

namespace NOTTKernel.R04755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04755

namespace NOTTKernel.R04755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04755

namespace NOTTKernel.R04755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04755

namespace NOTTKernel.R04755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04755

namespace NOTTKernel.R04755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04755

namespace NOTTKernel.R04755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04755

namespace NOTTKernel.R04755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB016))
end NOTTKernel.R04755

namespace NOTTKernel.R04755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,15,319],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04755
