import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030703836841,[],[[123653941434000000,4,3,4],[43449895645430000,7,4,5],[773194361800000000,1,6],[23389971047960000000,1,7],[2009830439352000000000,5,5,7],[38379796050000000,1,0],[38379796050000000,1,1],[38379796050000000,1,2],[38379796050000000,1,3],[38379796050000000,1,4],[38379796050000000,1,5]]⟩
def wire : List Int := (([8,2,-20722895431004,32,0,0,0,2439344418604,0,0,1,1,0,2525526508363,0,1,0,-86182089759,2,1,1,2435506438999,0,1,0,3837979605,3,2,1,5611466124378,0,2,2,-6351919370758,1,-6171879232030,5,2,1,2521688528758,0,1,1,7675959210,7,3,1,5697648214137] ++ ([0,2,5,-9527879056137,3,-258546269277,9,2,1,1195129045055,0,1,1,2660794926616,11,3,1,4281068661070,0,2,9,-9257818848045,3,3991192389924,13,3,1,1191291065450,0,2,9,11513938815,5,3991192389924,15,4,1,4367250750829,0,3,13,-12703838741516,11,-344728359036,7,5321589853232,23,4] ++ [1,1415392858698,0,1,7,17129021421756,31,5,1,84995395390,0,2,23,6651987316540,15,21411276777195,35,3,1,5932956830612,0,1,3,-964472118702,39,4,1,6019138920371,0,2,35,-344728359036,7,-1285962824936,43,4,1,4602559367304,0,2,35,5321589853232,11,-1285962824936,47,5,1,4688741457063])) ++ (([0,3,43,-430910448795,39,6651987316540,15,-1607453531170,55,5,1,1736883564932,0,2,39,21411276777195,23,-1607453531170,63,6,1,406486101624,0,3,55,7982384779848,47,25693532132634,31,-1928944237404,69,3,1,2444369092578,0,1,5,231958308540,71,4,1,5620328777957,0,2,69,-12703838741516,7,309277744720] ++ [77,4,1,1113971629270,0,2,69,5321589853232,13,309277744720,79,5,1,4289931314649,0,3,77,-15879798426895,71,6651987316540,15,386597180900,87,5,1,1338073422518,0,2,71,21411276777195,23,386597180900,95,6,1,7675959210,0,3,87,7982384779848,79,25693532132634,31,463916617080,103,5,1,5941819484191]) ++ ([0,2,71,-1607453531170,39,386597180900,111,6,1,4611422020883,0,3,103,7982384779848,79,-1928944237404,47,463916617080,119,6,1,1659564128752,0,3,103,25693532132634,87,-1928944237404,55,463916617080,127,7,1,329166665444,0,4,119,9312782243156,111,29975787488073,95,-2250434943638,63,541236053260,183,6,1,1407716899488] ++ [0,1,55,1974999992664,191,7,1,77319436180,0,2,183,9312782243156,63,2304166658108,247,7,1,1330397463308,0,2,183,541236053260,119,2304166658108,255,8,1,0,0,3,247,10643179706464,191,618555489440,127,2633333323552])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,183,191,247,255],32,255,-20722895431004,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2439344418604,0,12140379808345,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2525526508363,0,12226561898104,[(0, -86182089759)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,183,191,247,255]⟩] [⟨2,2435506438999,0,18017358095255,[(0, 3837979605)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5611466124378,0,24369277466013,[(2, -6351919370758),(1, -6171879232030)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2521688528758,0,13545445422597,[(1, 7675959210)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5697648214137,0,24627823735290,[(5, -9527879056137),(3, -258546269277)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1195129045055,0,9565766971488,[(1, 2660794926616)],[9,11,13,15,31,43,47,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4281068661070,0,21913363415153,[(9, -9257818848045),(3, 3991192389924)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1191291065450,0,9554253032673,[(9, 11513938815),(5, 3991192389924)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4367250750829,0,22258091774189,[(13, -12703838741516),(11, -344728359036),(7, 5321589853232)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1415392858698,0,7498802313534,[(7, 17129021421756)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,84995395390,0,846814996994,[(23, 6651987316540),(15, 21411276777195)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5932956830612,0,31971655345555,[(3, -964472118702)],[35,39,43,47,55,63,103,111,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6019138920371,0,32316383704591,[(35, -344728359036),(7, -1285962824936)],[39,47,55,63,103,111,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4602559367304,0,28185343831387,[(35, 5321589853232),(11, -1285962824936)],[43,47,63,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4688741457063,0,28616254280182,[(43, -430910448795),(39, 6651987316540),(15, -1607453531170)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1736883564932,0,10905106927396,[(39, 21411276777195),(23, -1607453531170)],[55,63,119,127,183,191,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,406486101624,0,2922722147548,[(55, 7982384779848),(47, 25693532132634),(31, -1928944237404)],[63,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,2444369092578,0,15518221938885,[(5, 231958308540)],[69,71,77,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,5620328777957,0,29776559936957,[(69, -12703838741516),(7, 309277744720)],[71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1113971629270,0,10196632085653,[(69, 5321589853232),(13, 309277744720)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4289931314649,0,26076430512548,[(77, -15879798426895),(71, 6651987316540),(15, 386597180900)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1338073422518,0,8365283159762,[(71, 21411276777195),(23, 386597180900)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,7675959210,0,382898379914,[(87, 7982384779848),(79, 25693532132634),(31, 463916617080)],[95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,5941819484191,0,37639647699342,[(71, -1607453531170),(39, 386597180900)],[103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4611422020883,0,32609120811625,[(103, 7982384779848),(79, -1928944237404),(47, 463916617080)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1659564128752,0,11946115566708,[(103, 25693532132634),(87, -1928944237404),(55, 463916617080)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,329166665444,0,2633333323552,[(119, 9312782243156),(111, 29975787488073),(95, -2250434943638),(63, 541236053260)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨28,1407716899488,0,9931337732596,[(55, 1974999992664)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,77319436180,0,618555489440,[(183, 9312782243156),(63, 2304166658108)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨30,1330397463308,0,10643179706464,[(183, 541236053260),(119, 2304166658108)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(247, 10643179706464),(191, 618555489440),(127, 2633333323552)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(31, 213, 626750758993713),(30, 32, -187644309943456),(29, 45, 27560064075943),(28, 8, -60903748968577),(27, 136, 60284925226506),(26, 24, -186370449195551),(25, 42, -1058116080736190),(24, 9, -267167113448171),(23, 33, -52187162756405),(22, 7, -63950099306009),(21, 15, -388556727592083),(20, 3, -49576275737302),(19, 4, -117243755491563),(18, 1, -20569443253013),(17, 37, -71292611250724),(16, 8, -76703748909889),(15, 18, -453650038260948),(14, 5, -122671236817992),(13, 5, -145426529736428),(12, 2, -55980877812354),(11, 11, -46063094094639),(10, 3, -33511242465926),(9, 8, -203798027795893),(8, 2, -34946977826961),(7, 3, -73475650237294),(6, 1, -18148282594147),(5, 3, -84898306731194),(4, 1, -20801401561553),(3, 2, -54051933574950),(2, 1, -20719057451399),(1, 1, -20809077520763),(0, 1, -20722895431004)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,16,[]⟩,⟨7,6,[]⟩,⟨9,15,[]⟩,⟨11,5,[]⟩,⟨13,11,[]⟩,⟨15,4,[]⟩,⟨23,15,[8]⟩,⟨31,11,[1,2]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩]
def batchB012 : List Choice := [⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,2,[]⟩,⟨71,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R04221

namespace NOTTKernel.R04221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04221

namespace NOTTKernel.R04221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04221

namespace NOTTKernel.R04221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04221

namespace NOTTKernel.R04221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04221

namespace NOTTKernel.R04221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04221

namespace NOTTKernel.R04221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R04221

namespace NOTTKernel.R04221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04221
