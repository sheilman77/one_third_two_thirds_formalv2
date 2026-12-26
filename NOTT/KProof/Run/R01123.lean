import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,139],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10079930430910,[],[[500000000000000000,4,6,7],[183750000000000000000,5,3,7],[240812500000000000000,26,8,20,177],[88811589900000000,1,0],[88811589900000000,1,1],[88811589900000000,1,2],[88811589900000000,1,3],[88811589900000000,1,4],[88811589900000000,1,5],[88811589900000000,1,6],[88811589900000000,1,7],[88811589900000000,1,8]]⟩
def wire : List Int := (([9,4,-41187670050668,34,0,0,0,4896180430910,0,0,1,1,1,5071049271920,0,1,0,-174868841010,2,1,1,4887299271920,0,1,0,8881158990,3,2,1,5062168112930,0,2,2,-349737682020,1,17762317980,5,2,1,5062168112930,0,1,1,17762317980,7,3,1,5053286953940] ++ ([0,2,5,26643476970,3,26643476970,9,2,1,4694668112930,0,1,1,752762317980,11,3,1,5049786953940,0,2,9,-1065356523030,3,37143476970,13,3,1,4685786953940,0,2,9,26643476970,5,1129143476970,15,4,1,5040905794950,0,3,13,-1420475364040,11,35524635960,7,49524635960,23,4] ++ [1,5408405794950,0,1,7,-1420475364040,31,5,1,5396024635960,0,2,23,61905794950,15,-1775594205050,39,4,1,5044405794950,0,1,7,35524635960,47,5,1,5032024635960,0,2,39,61905794950,15,44405794950,55,5,1,5399524635960,0,2,39,-1775594205050,23,44405794950,63,6,1,5387143476970])) ++ (([0,3,55,74286953940,47,-2130713046060,31,53286953940,87,5,1,35524635960,0,1,23,26864405794950,95,6,1,23143476970,0,2,87,74286953940,31,32237286953940,119,6,1,26643476970,0,2,87,53286953940,55,32237286953940,127,7,1,14262317980,0,3,119,86668112930,95,62168112930,63,37610168112930] ++ [139,4,1,9860655794950,0,1,11,-19243475364040,143,5,1,9851774635960,0,2,139,44405794950,15,-24054344205050,159,6,1,10206893476970,0,2,143,-2130713046060,31,-28865213046060,175,6,1,9842893476970,0,2,143,53286953940,47,-28865213046060,191,7,1,10198012317980,0,3,175,-2485831887070,159,62168112930]) ++ ([63,-33676081887070,223,7,1,4834012317980,0,2,159,37610168112930,95,-33676081887070,255,8,1,4825131158990,0,3,223,71049271920,191,42983049271920,127,-38486950728080,395,5,1,5035524635960,0,1,139,24125655794950,399,6,1,5026643476970,0,2,395,53286953940,143,28950786953940,415,7,1,5381762317980,0,2] ++ [399,-2485831887070,159,33775918112930,431,7,1,5017762317980,0,2,399,62168112930,175,33775918112930,447,8,1,5372881158990,0,3,431,-2840950728080,415,71049271920,191,38601049271920,479,8,1,8881158990,0,2,415,42983049271920,223,38601049271920,511,9,1,0,0,3,479,79930430910,447,48355930430910,255,43426180430910])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511],34,511,-41187670050668,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4896180430910,0,30205402154550,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] [⟨1,5071049271920,0,30564020995560,[(0, -174868841010)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,4887299271920,0,30196520995560,[(0, 8881158990)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] [⟨3,5062168112930,0,30546258677580,[(2, -349737682020),(1, 17762317980)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5062168112930,0,30546258677580,[(1, 17762317980)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5053286953940,0,30519615200610,[(5, 26643476970),(3, 26643476970)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4694668112930,0,34069258677580,[(1, 752762317980)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5049786953940,0,35498615200610,[(9, -1065356523030),(3, 37143476970)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4685786953940,0,34042615200610,[(9, 26643476970),(5, 1129143476970)],[13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5040905794950,0,35463090564650,[(13, -1420475364040),(11, 35524635960),(7, 49524635960)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5408405794950,0,31940090564650,[(7, -1420475364040)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5396024635960,0,37238684769700,[(23, 61905794950),(15, -1775594205050)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5044405794950,0,35487590564650,[(7, 35524635960)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5032024635960,0,40418684769700,[(39, 61905794950),(15, 44405794950)],[47,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5399524635960,0,37263184769700,[(39, -1775594205050),(23, 44405794950)],[55,63,119,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5387143476970,0,42549397815760,[(55, 74286953940),(47, -2130713046060),(31, 53286953940)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,35524635960,0,5075684769700,[(23, 26864405794950)],[87,95,119,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,23143476970,0,5001397815760,[(87, 74286953940),(31, 32237286953940)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,26643476970,0,5025897815760,[(87, 53286953940),(55, 32237286953940)],[119,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,14262317980,0,4939229702830,[(119, 86668112930),(95, 62168112930),(63, 37610168112930)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,9860655794950,0,64756090564650,[(11, -19243475364040)],[139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,9851774635960,0,69527934769700,[(139, 44405794950),(15, -24054344205050)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,10206893476970,0,76291147815760,[(143, -2130713046060),(31, -28865213046060)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,9842893476970,0,79290897815760,[(143, 53286953940),(47, -28865213046060)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,10198012317980,0,86409229702830,[(175, -2485831887070),(159, 62168112930),(63, -33676081887070)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4834012317980,0,38680979702830,[(159, 37610168112930),(95, -33676081887070)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,4825131158990,0,43426180430910,[(223, 71049271920),(191, 42983049271920),(127, -38486950728080)],[255,511]⟩]) (HAppend.hAppend (List.replicate 139 (default : Site)) [⟨27,5035524635960,0,40630434769700,[(139, 24125655794950)],[395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,5026643476970,0,40577147815760,[(395, 53286953940),(143, 28950786953940)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5381762317980,0,43062979702830,[(399, -2485831887070),(159, 33775918112930)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,5017762317980,0,45514979702830,[(399, 62168112930),(175, 33775918112930)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,5372881158990,0,48355930430910,[(431, -2840950728080),(415, 71049271920),(191, 38601049271920)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,8881158990,0,79930430910,[(415, 42983049271920),(223, 38601049271920)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 79930430910),(447, 48355930430910),(255, 43426180430910)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(33, 375, 3254531288955750),(32, 72, 292406470453984),(31, 144, -5071431059092032),(30, 36, -1232693163562128),(29, 36, -1311317163562128),(28, 14, -497712069966292),(27, 3, -109827607997454),(26, 159, -5840215783997452),(25, 36, -1333303913562128),(24, 72, -5206979827124256),(23, 22, -1478921645661316),(22, 22, -1521873645661316),(21, 11, -706502979323998),(20, 3, -182204575382304),(19, 51, -434434877546348),(18, 9, -111847491406902),(17, 14, -167388819966292),(16, 3, -47806357997454),(15, 28, -1209933639932584),(14, 6, -257624715994908),(13, 11, -455487479323998),(12, 3, -124031575382304),(11, 11, -474415479323998),(10, 3, -128399575382304),(9, 8, -331996867686144),(8, 2, -80798766193456),(7, 3, -124474149290184),(6, 1, -40609776573698),(5, 3, -124138149290184),(4, 1, -41344776573698),(3, 2, -82873303147396),(2, 1, -41178788891678),(1, 1, -41362538891678),(0, 1, -41187670050668)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,97,[]⟩]
def batchB001 : List Choice := [⟨2,78,[]⟩]
def batchB002 : List Choice := [⟨3,59,[]⟩]
def batchB003 : List Choice := [⟨5,53,[]⟩,⟨7,36,[]⟩]
def batchB005 : List Choice := [⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,24,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩]
def batchB015 : List Choice := [⟨87,20,[]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨395,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB015)))⟩
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(144115188075855872, 32, 6639076812402349871352338029822252474371677428190736817619333213352576668758878836244203796465743808771280835905411176833490680800107609296312412545233026596934575935223737842292843299276390583504303414944233801310809609225436802105362586688265121514468608829459423062966903109552951627254285118780454598727674585419077660253549095285713086247962757367209904319093360686779224809489024676318841689179707095647493330873286844419613821971587833398688579883225046838135016836990531519440463513818209271923581388351027956877248972379940159371266715468187766807714336760563693874895781842367539555211394790397584277146867632946583371219732435021315665881138668871654400775733039291567326323538866066385950354797216461327228169591445196916010803652320047425529987973759562245977301581590280266139217707035446509795686388846352563524249451096834732878747580513499160086936258935632006724661636050989317887136737235342686269442297447468041009787760367338478840201739835223406192486326355354797875722846066522577979645925200134242896096970014113996938323279166564004222207799992224386340696409780948803530633503392196212792233546203865834603967449977554656034270302195379171186429949629666285357206673094893601)] 15 2718539366128398296166956760515025635034884216833)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 4, 482246607126651984710319919800497444676594129656778468833028543130888951961611284078069208227805378481411918583212088419808748147479740837871649)] 1 127)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 97 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB015)))
end NOTTKernel.R01123

namespace NOTTKernel.R01123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,139],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01123
