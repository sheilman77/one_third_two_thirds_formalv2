import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,215],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[950675178281000000000,5,1,3],[45246624108590000,7,5,6],[32603418209030000000,1,8],[1274421600057000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,7,-32743285346004,30,0,0,0,4291825079991,0,0,1,1,0,4281724069890,0,1,0,10101010101,2,1,0,2380373713328,0,1,0,1911451366663,3,2,1,2370272703227,0,2,2,20202020202,1,3822902733326,5,2,1,6670649502066,0,1,1,-4777850864352,7,3,1,4759198135403] ++ ([0,2,5,5734354099989,3,-7166776296528,11,3,1,3310846871407,0,1,3,-2821722504540,15,4,1,5699772303583,0,2,11,-9555701728704,7,-3762296672720,21,3,1,6660548491965,0,1,5,30303030303,23,4,1,4749097125302,0,2,21,7645805466652,7,40404040404,31,5,1,5689671293482,0,2] ++ [23,-4702870840900,15,50505050505,47,5,1,40404040404,0,1,15,28296841315895,63,6,1,30303030303,0,2,47,60606060606,31,33956209579074,69,3,1,8636367702710,0,1,5,-5897154601932,71,4,1,6724916336047,0,2,69,7645805466652,7,-7862872802576,79,5,1,7665490504227,0,2,71,-4702870840900])) ++ (([15,-9828591003220,85,4,1,8626266692609,0,2,69,40404040404,21,-7862872802576,87,5,1,6714815325946,0,3,85,9557256833315,71,50505050505,23,-9828591003220,95,6,1,7655389494126,0,3,87,-5643445009080,79,60606060606,31,-11794309203864,111,6,1,2006122241048,0,2,79,33956209579074,47,-11794309203864,127,7] ++ [1,1996021230947,0,3,111,70707070707,95,39615577842253,63,-13760027404508,151,5,1,4738996115201,0,1,23,50505050505,159,6,1,5679570283381,0,2,151,-5643445009080,31,60606060606,191,7,1,20202020202,0,2,159,39615577842253,63,70707070707,215,6,1,6704714315845,0,2,151,-11794309203864,87,60606060606]) ++ ([223,7,1,7645288484025,0,3,215,-6584019177260,159,-13760027404508,95,70707070707,255,8,1,1985920220846,0,3,223,45274946105432,191,-15725745605152,127,80808080808,471,7,1,4718794094999,0,1,215,13901441545922,479,8,1,5659368263179,0,2,471,-7524593345440,223,15887361766768,511,9,1,0,0,2] ++ [479,50934314368611,255,17873281987614])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,471,479,511],30,511,-32743285346004,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4291825079991,0,20129919983291,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩] (HAppend.hAppend [⟨1,4281724069890,0,22021169329752,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩] [⟨2,2380373713328,0,18218468616628,[(0, 1911451366663)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2370272703227,0,18198266596426,[(2, 20202020202),(1, 3822902733326)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6670649502066,0,32547748256939,[(1, -4777850864352)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4759198135403,0,26813394156950,[(5, 5734354099989),(3, -7166776296528)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,471,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3310846871407,0,21019989100966,[(3, -2821722504540)],[11,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5699772303583,0,30575690829670,[(11, -9555701728704),(7, -3762296672720)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6660548491965,0,39117387657995,[(5, 30303030303)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,471,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4749097125302,0,31471582191343,[(21, 7645805466652),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5689671293482,0,36174453032243,[(23, -4702870840900),(15, 50505050505)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,40404040404,0,2278849513775,[(15, 28296841315895)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,30303030303,0,2218243453169,[(47, 60606060606),(31, 33956209579074)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,8636367702710,0,54923941343955,[(5, -5897154601932)],[69,71,79,85,87,95,111,127,215,223,255,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,6724916336047,0,47278135877303,[(69, 7645805466652),(7, -7862872802576)],[71,79,87,95,111,127,215,223,255,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7665490504227,0,51981006718203,[(71, -4702870840900),(15, -9828591003220)],[79,95,111,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,8626266692609,0,61483479734910,[(69, 40404040404),(21, -7862872802576)],[85,87,95,127,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6714815325946,0,51926222901595,[(85, 9557256833315),(71, 50505050505),(23, -9828591003220)],[87,95,127,215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,7655389494126,0,57569667910675,[(87, -5643445009080),(79, 60606060606),(31, -11794309203864)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2006122241048,0,18024797139129,[(79, 33956209579074),(47, -11794309203864)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1996021230947,0,17954090068422,[(111, 70707070707),(95, 39615577842253),(63, -13760027404508)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,4738996115201,0,36119669215635,[(23, 50505050505)],[151,159,191,215,223,255,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5679570283381,0,41763114224715,[(151, -5643445009080),(31, 60606060606)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,20202020202,0,2147536382462,[(159, 39615577842253),(63, 70707070707)],[191,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6704714315845,0,56564208915786,[(151, -11794309203864),(87, 60606060606)],[215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,7645288484025,0,63148228093046,[(215, -6584019177260),(159, -13760027404508),(95, 70707070707)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1985920220846,0,17873281987614,[(223, 45274946105432),(191, -15725745605152),(127, 80808080808)],[255,511]⟩] (HAppend.hAppend (List.replicate 215 (default : Site)) [⟨27,4718794094999,0,43409721023171,[(215, 13901441545922)],[471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,5659368263179,0,50934314368611,[(471, -7524593345440),(223, 15887361766768)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 50934314368611),(255, 17873281987614)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,471,479]⟩
def initial : Sparse.Cells := [(29, 207, 2042512591022869),(28, 69, -2363685360297071),(27, 14, -396733068915562),(26, 138, -1574782654404951),(25, 55, -2735412881717589),(24, 14, -591353250558470),(23, 27, -106983670893222),(22, 13, -513072786375575),(21, 4, -135343841635106),(20, 56, -802438258779044),(19, 14, -248210640208984),(18, 28, -1361910018023096),(17, 10, -409438232713968),(16, 2, -88711390734311),(15, 9, -434733387679403),(14, 4, -165183149998301),(13, 1, -43408189802187),(12, 14, -109903295456834),(11, 5, -60111592721927),(10, 9, -355700619249603),(9, 4, -135545861837126),(8, 1, -37480732169952),(7, 5, -201595799301402),(6, 2, -65365358570796),(5, 3, -105832147255038),(4, 1, -37511035200255),(3, 2, -59721913561716),(2, 1, -30831833979341),(1, 1, -32733184335903),(0, 1, -32743285346004)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,47,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩]
def batchB003 : List Choice := [⟨11,25,[]⟩,⟨15,14,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R09037

namespace NOTTKernel.R09037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09037

namespace NOTTKernel.R09037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09037

namespace NOTTKernel.R09037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09037

namespace NOTTKernel.R09037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09037

namespace NOTTKernel.R09037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09037

namespace NOTTKernel.R09037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R09037

namespace NOTTKernel.R09037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,215],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09037
