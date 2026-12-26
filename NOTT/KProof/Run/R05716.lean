import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,151],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011822154912,[],[[95035030529400000,4,5,6],[140907351495200000,4,6,7],[1938568387300000000000,5,7,8],[3167605237751000,12,4,7],[2534402554703000000,27,9418],[13135727680000000,1,0],[13135727680000000,1,1],[13135727680000000,1,2],[13135727680000000,1,3],[13135727680000000,1,4],[13135727680000000,1,5],[13135727680000000,1,6],[13135727680000000,1,7],[13135727680000000,1,8]]⟩
def wire : List Int := (([9,6,-15882712159052,33,0,0,0,2546224709612,-15206415328218,0,1,1,0,2544911136844,-15206415328218,1,0,1313572768,2,1,1,2544911136844,0,1,0,1313572768,3,2,1,2543597564076,0,2,2,2627145536,1,2627145536,5,2,1,2543597564076,-15206415328218,1,1,2627145536,7,3,1,2611469493534] ++ ([0,2,5,-203615788374,3,-203615788374,9,2,1,2543597564076,-15206415328218,1,1,2627145536,11,3,1,2714050045422,0,2,9,-511357444038,3,-511357444038,13,3,1,2542283991308,-15206415328218,2,9,3940718304,5,3940718304,15,4,1,2781921974880,0,3,13,-958551934288,11,-271487717832,7,-681809925384,23,4] ++ [1,1483699622204,0,1,7,4511079485320,31,5,1,1654152103550,0,2,23,-852262406730,15,5638849356650,39,4,1,1590620113247,0,1,7,4083397521148,47,5,1,1761072594593,0,2,39,-852262406730,15,5104246901435,55,5,1,462850241917,0,2,39,5638849356650,23,5104246901435,63,6,1,633302723263])) ++ (([0,3,55,-1022714888076,47,6766619227980,31,6125096281722,75,4,1,2082247208883,0,1,11,2527211346156,79,5,1,2150119138341,0,2,75,-339359647290,15,3159014182695,95,6,1,1022349267011,0,2,79,6766619227980,31,3790817019234,111,6,1,1129269758054,0,2,79,6125096281722,47,3790817019234,127,7] ++ [1,1499886724,0,3,111,7894389099310,95,7145945662009,63,4422619855773,151,5,1,2079347475651,0,1,23,-2978239267235,159,6,1,2249799956997,0,2,151,-1022714888076,31,-3573887120682,183,6,1,1058498095364,0,2,151,6125096281722,55,-3573887120682,191,7,1,1228950576710,0,3,183,-1193167369422,159,7145945662009]) ++ ([63,-4169534974129,223,7,1,1617997120458,0,2,159,4422619855773,95,-4169534974129,255,8,1,597147740171,0,3,223,8166795042296,191,5054422692312,127,-4765182827576,407,6,1,1482199735480,0,1,151,3582886441026,415,7,1,1652652216826,0,2,407,-1193167369422,159,4180034181197,439,7,1,461350355193,0,2] ++ [407,7145945662009,183,4180034181197,447,8,1,631802836539,0,3,439,-1363619850768,415,8166795042296,191,4777181921368,479,8,1,1020849380287,0,2,415,5054422692312,223,4777181921368,511,9,1,0,0,3,479,9187644422583,447,5686225528851,255,5374329661539])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,407,415,439,447,479,511],33,511,-15882712159052,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2546224709612,-15206415328218,13424703118345,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (HAppend.hAppend [⟨1,2544911136844,-15206415328218,13423389545577,[(0, 1313572768)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] [⟨2,2544911136844,0,13423389545577,[(0, 1313572768)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2543597564076,0,13420762400041,[(2, 2627145536),(1, 2627145536)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2543597564076,-15206415328218,13420762400041,[(1, 2627145536)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2611469493534,0,13624378188415,[(5, -203615788374),(3, -203615788374)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2543597564076,-15206415328218,15841101112124,[(1, 2627145536)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2714050045422,0,16524224610276,[(9, -511357444038),(3, -511357444038)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2542283991308,-15206415328218,15837160393820,[(9, 3940718304),(5, 3940718304)],[13,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2781921974880,0,16795712328108,[(13, -958551934288),(11, -271487717832),(7, -681809925384)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1483699622204,0,9113298703095,[(7, 4511079485320)],[23,31,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,1654152103550,0,11156862971458,[(23, -852262406730),(15, 5638849356650)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,1590620113247,0,9647901158310,[(7, 4083397521148)],[39,47,55,63,111,127,183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1761072594593,0,11798385917716,[(39, -852262406730),(15, 5104246901435)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,462850241917,0,4009051801660,[(39, 5638849356650),(23, 5104246901435)],[55,63,127,183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,633302723263,0,5031766689736,[(55, -1022714888076),(47, 6766619227980),(31, 6125096281722)],[63,127,191,255,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨16,2082247208883,0,14182352076662,[(11, 2527211346156)],[75,79,95,111,127,223,255,479,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2150119138341,0,14521711723952,[(75, -339359647290),(15, 3159014182695)],[79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,1022349267011,0,7755092495972,[(79, 6766619227980),(31, 3790817019234)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1129269758054,0,8503535933273,[(79, 6125096281722),(47, 3790817019234)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1499886724,0,609146833963,[(111, 7894389099310),(95, 7145945662009),(63, 4422619855773)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,2079347475651,0,14627736141002,[(23, -2978239267235)],[151,159,183,191,223,255,407,415,439,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2249799956997,0,17574698015860,[(151, -1022714888076),(31, -3573887120682)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨23,1058498095364,0,8502639859280,[(151, 6125096281722),(55, -3573887120682)],[183,191,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1228950576710,0,10428752353851,[(183, -1193167369422),(159, 7145945662009),(63, -4169534974129)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1617997120458,0,13541124703835,[(159, 4422619855773),(95, -4169534974129)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,597147740171,0,5374329661539,[(223, 8166795042296),(191, 5054422692312),(127, -4765182827576)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 151 (default : Site)) [⟨27,1482199735480,0,11468551340092,[(151, 3582886441026)],[407,415,439,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1652652216826,0,13853020571147,[(407, -1193167369422),(159, 4180034181197)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨29,461350355193,0,4322605678083,[(407, 7145945662009),(183, 4180034181197)],[439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,631802836539,0,5686225528851,[(439, -1363619850768),(415, 8166795042296),(191, 4777181921368)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,1020849380287,0,9187644422583,[(415, 5054422692312),(223, 4777181921368)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 9187644422583),(447, 5686225528851),(255, 5374329661539)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,407,415,439,447,479]⟩
def initial : Sparse.Cells := [(32, 292, 371761076201640),(31, 53, -335386942354065),(30, 80, -368375754813347),(29, 12, -59040115586343),(28, 17, -190092671489614),(27, 3, -32899981710033),(26, 159, -720837839520628),(25, 36, -403198005803003),(24, 51, -485351323236974),(23, 9, -85198278493110),(22, 14, -212133666208073),(21, 3, -43648641033111),(20, 72, -40975525725747),(19, 22, -173867866087988),(18, 22, -161251248144914),(17, 11, -151278924681036),(16, 3, -41588752615890),(15, 28, -160577132203507),(14, 6, -38481603581073),(13, 11, -131663987717468),(12, 3, -35996969123922),(11, 11, -126104122183232),(10, 3, -34713923231406),(9, 8, -133944206584836),(8, 2, -62162492101324),(7, 3, -49170386654358),(6, 1, -31085186768966),(5, 3, -48247161687366),(4, 1, -31085186768966),(3, 2, -31757542881496),(2, 1, -15881398586284),(1, 1, -31087813914502),(0, 1, -31089127487270)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,28,[]⟩,⟨7,4,[]⟩,⟨9,11,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,8,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩]
def batchB021 : List Choice := [⟨183,2,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,1,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB021)⟩
end NOTTKernel.R05716

namespace NOTTKernel.R05716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05716

namespace NOTTKernel.R05716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05716

namespace NOTTKernel.R05716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05716

namespace NOTTKernel.R05716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05716

namespace NOTTKernel.R05716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05716

namespace NOTTKernel.R05716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB021)
end NOTTKernel.R05716

namespace NOTTKernel.R05716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,151],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05716
