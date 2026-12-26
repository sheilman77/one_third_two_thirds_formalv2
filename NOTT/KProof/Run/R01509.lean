import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,11,415],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049775343770,[],[[298536291334800000,4,6,7],[994059798865000000000,5,3,7],[30102886438930000,7,7,8],[19962806488610000000,1,9],[1018985529410000000000,5,8,9],[49775343770000000,1,0],[49775343770000000,1,1],[49775343770000000,1,2],[49775343770000000,1,3],[49775343770000000,1,4],[49775343770000000,1,5],[49775343770000000,1,6],[49775343770000000,1,7],[49775343770000000,1,8]]⟩
def wire : List Int := ((([10,5,-20798776950137,45,0,0,0,2041078458252,0,0,1,1,0,3030160722740,0,1,0,-989082264488,2,1,0,2036100923875,0,1,0,4977534377,3,2,0,3025183188363,0,2,2,-1978164528976,1,9955068754,5,2,1,3025183188363,0,1,1,9955068754,7,3,1,3020205653986] ++ [0,2,5,14932603131,3,14932603131,9,2,1,1037063590633,0,1,1,3986194264214,11,3,1,3016613248198,0,2,9,-5938648972695,3,25709820495,13,3,1,1032086056256,0,2,9,14932603131,5,5979291396321,15,4,1,3011635713821,0,3,13,-7918198630260,11,19910137508,7,34279760660,23,4]) ++ ([1,3232562539701,0,1,7,-849427542860,31,5,1,3223992599536,0,2,23,42849700825,15,-1061784428575,39,4,1,3015228119609,0,1,7,19910137508,47,5,1,3006658179444,0,2,39,42849700825,15,24887671885,55,5,1,3227585005324,0,2,39,-1061784428575,23,24887671885,63,6,1,3219015065159] ++ ([0,3,55,51419640990,47,-1274141314290,31,29865206262,87,5,1,24887671885,0,1,23,16038374339080,95,6,1,16317731720,0,2,87,51419640990,31,19246049206896,119,6,1,19910137508,0,2,87,29865206262,55,19246049206896,127,7,1,11340197343,0,3,119,59989581155,95,34842740639,63,22453724074712] ++ [139,4,1,3015228119610,0,1,11,5540514352,143,5,1,3010250585233,0,2,139,24887671885,15,6925642940,159,6,1,3222607470948,0,2,143,-1274141314290,31,8310771528,175,6,1,3005273050856,0,2,143,29865206262,47,8310771528,191,7,1,3217629936571,0,3,175,-1486498200005,159,34842740639]))) ++ (([63,9695900116,223,7,1,14932603132,0,2,159,22453724074712,95,9695900116,255,8,1,9955068755,0,3,223,39820275016,191,25661398942528,127,11081028704,267,4,1,3983953298894,0,1,11,-3869360202784,271,5,1,3978975764517,0,2,267,24887671885,15,-4836700253480,287,6,1,4191332650232,0,2] ++ [271,-1274141314290,31,-5804040304176,303,6,1,3973998230140,0,2,271,29865206262,47,-5804040304176,319,7,1,4186355115855,0,3,303,-1486498200005,287,34842740639,63,-6771380354872,351,7,1,983657782416,0,2,287,22453724074712,95,-6771380354872,383,8,1,978680248039,0,3,351,39820275016,319,25661398942528,127,-7738720405568]) ++ ([395,5,1,3982568170306,0,2,267,6925642940,139,-4836700253480,399,6,1,3977590635929,0,3,395,29865206262,271,8310771528,143,-5804040304176,415,7,1,4189947521644,0,3,399,-1486498200005,287,9695900116,159,-6771380354872,431,7,1,3972613101552,0,3,399,34842740639,303,9695900116,175,-6771380354872,447,8] ++ ([1,4184969987267,0,4,431,-1698855085720,415,39820275016,319,11081028704,191,-7738720405568,479,8,1,982272653828,0,3,415,25661398942528,351,11081028704,223,-7738720405568,511,9,1,977295119451,0,4,479,44797809393,447,28869073810344,383,12466157292,255,-8706060456264,927,8,1,3212652402193,0,1,415,7818360955608,959,9] ++ [1,3207674867816,0,2,927,44797809393,447,8795656075059,991,9,1,4977534377,0,2,927,28869073810344,479,8795656075059,1023,10,1,0,0,3,991,49775343770,959,32076748678160,511,9772951194510]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,927,959,991,1023],45,1023,-20798776950137,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2041078458252,0,14390925258507,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,927,959,991,1023]⟩] [⟨1,3030160722740,0,15380007522995,[(0, -989082264488)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend [⟨2,2036100923875,0,14389949018954,[(0, 4977534377)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend [⟨3,3025183188363,0,16368113547930,[(2, -1978164528976),(1, 9955068754)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3025183188363,0,16368113547930,[(1, 9955068754)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3020205653986,0,16353180944799,[(5, 14932603131),(3, 14932603131)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1037063590633,0,11393813258781,[(1, 3986194264214)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,927,959,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3016613248198,0,19316989423418,[(9, -5938648972695),(3, 25709820495)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1032086056256,0,11378880655650,[(9, 14932603131),(5, 5979291396321)],[13,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3011635713821,0,19297079285910,[(13, -7918198630260),(11, 19910137508),(7, 34279760660)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3232562539701,0,17202608487659,[(7, -849427542860)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,3223992599536,0,20358863714485,[(23, 42849700825),(15, -1061784428575)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3015228119609,0,19322226126426,[(7, 19910137508)],[39,47,55,63,119,127,175,191,255,303,319,383,431,447,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3006658179444,0,22257554527372,[(39, 42849700825),(15, 24887671885)],[47,63,127,175,191,255,303,319,383,431,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3227585005324,0,20384010555001,[(39, -1061784428575),(23, 24887671885)],[55,63,119,127,191,255,319,383,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,3219015065159,0,23531695841662,[(55, 51419640990),(47, -1274141314290),(31, 29865206262)],[63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨16,24887671885,0,1164234148579,[(23, 16038374339080)],[87,95,119,127,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,16317731720,0,1112814507589,[(87, 51419640990),(31, 19246049206896)],[95,127,223,255,351,383,479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,19910137508,0,1137961348105,[(87, 29865206262),(55, 19246049206896)],[119,127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,11340197343,0,1077971766950,[(119, 59989581155),(95, 34842740639),(63, 22453724074712)],[127,255,383,511,1023]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨20,3015228119610,0,22311181445568,[(11, 5540514352)],[139,143,159,175,191,223,255,395,399,415,431,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,3010250585233,0,22286293773683,[(139, 24887671885),(15, 6925642940)],[143,159,175,191,223,255,399,415,431,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3222607470948,0,23560435087973,[(143, -1274141314290),(31, 8310771528)],[159,191,223,255,415,447,479,511,927,959,991,1023]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3005273050856,0,25241791480769,[(143, 29865206262),(47, 8310771528)],[175,191,255,431,447,511,959,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,3217629936571,0,26728289680774,[(175, -1486498200005),(159, 34842740639),(63, 9695900116)],[191,255,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,14932603132,0,1106711013261,[(159, 22453724074712),(95, 9695900116)],[223,255,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,9955068755,0,1066890738246,[(223, 39820275016),(191, 25661398942528),(127, 11081028704)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨27,3983953298894,0,30060982879840,[(11, -3869360202784)],[267,271,287,303,319,351,383,395,399,415,431,447,479,511,927,959,991,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨28,3978975764517,0,30036095207955,[(267, 24887671885),(15, -4836700253480)],[271,287,303,319,351,383,399,415,431,447,479,511,927,959,991,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨29,4191332650232,0,31310236522245,[(271, -1274141314290),(31, -5804040304176)],[287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,3973998230140,0,33960318094325,[(271, 29865206262),(47, -5804040304176)],[303,319,383,431,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨31,4186355115855,0,35446816294330,[(303, -1486498200005),(287, 34842740639),(63, -6771380354872)],[319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨32,983657782416,0,8856512447533,[(287, 22453724074712),(95, -6771380354872)],[351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,978680248039,0,9785417351802,[(351, 39820275016),(319, 25661398942528),(127, -7738720405568)],[383,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨34,3982568170306,0,33050197367614,[(267, 6925642940),(139, -4836700253480)],[395,399,415,431,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨35,3977590635929,0,33020332161352,[(395, 29865206262),(271, 8310771528),(143, -5804040304176)],[399,415,431,447,479,511,927,959,991,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,4189947521644,0,34506830361357,[(399, -1486498200005),(287, 9695900116),(159, -6771380354872)],[415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨37,3972613101552,0,36943169919134,[(399, 34842740639),(303, 9695900116),(175, -6771380354872)],[431,447,511,959,1023]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨38,4184969987267,0,38642025004854,[(431, -1698855085720),(415, 39820275016),(319, 11081028704),(191, -7738720405568)],[447,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨39,982272653828,0,8845431418829,[(415, 25661398942528),(351, 11081028704),(223, -7738720405568)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨40,977295119451,0,9772951194510,[(479, 44797809393),(447, 28869073810344),(383, 12466157292),(255, -8706060456264)],[511,1023]⟩] (HAppend.hAppend (List.replicate 415 (default : Site)) [⟨41,3212652402193,0,28918849154114,[(415, 7818360955608)],[927,959,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨42,3207674867816,0,32076748678160,[(927, 44797809393),(447, 8795656075059)],[959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨43,4977534377,0,49775343770,[(927, 28869073810344),(479, 8795656075059)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨44,0,0,0,[(991, 49775343770),(959, 32076748678160),(511, 9772951194510)],[1023]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,927,959,991]⟩
def initial : Sparse.Cells := [(44, 1326, 7884965715642028),(43, 216, 786288883734742),(42, 360, -7760151418815714),(41, 72, -1575568426705430),(40, 750, -4029266143551420),(39, 144, -983290478713092),(38, 288, -8720957384003572),(37, 72, -2044601946029462),(36, 72, -2138490415509206),(35, 28, -780251814852978),(34, 6, -162558307642362),(33, 159, -1143227359276888),(32, 36, -311735204112071),(31, 72, -2140256879205348),(30, 22, -615439120532628),(29, 22, -641084582103484),(28, 11, -302246691455914),(27, 3, -79846842981075),(26, 159, -120253569952984),(25, 36, -102490565386727),(24, 72, -1721767601754660),(23, 22, -501129549377116),(22, 22, -526775010947972),(21, 11, -251872982133146),(20, 3, -68222140829667),(19, 51, -145614789038093),(18, 9, -43315434518559),(17, 14, -69833226684043),(16, 3, -20716134038425),(15, 28, -662198106526768),(14, 6, -138165191340296),(13, 11, -249676502999660),(12, 3, -66223244014561),(11, 11, -260977892844444),(10, 3, -68831257055665),(9, 8, -183780909462654),(8, 2, -33585345096830),(7, 3, -68238762372723),(6, 1, -17801664950411),(5, 3, -66282974427085),(4, 1, -21777904145871),(3, 2, -44549868090607),(2, 1, -20793799415760),(1, 1, -21787859214625),(0, 1, -20798776950137)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,83,[]⟩]
def batchB001 : List Choice := [⟨7,81,[]⟩]
def batchB002 : List Choice := [⟨9,20,[]⟩,⟨11,15,[]⟩,⟨13,16,[]⟩,⟨15,15,[]⟩]
def batchB006 : List Choice := [⟨23,87,[]⟩]
def batchB007 : List Choice := [⟨31,22,[]⟩,⟨39,10,[]⟩,⟨47,0,[]⟩,⟨55,14,[]⟩,⟨63,2,[]⟩]
def batchB012 : List Choice := [⟨87,87,[]⟩]
def batchB013 : List Choice := [⟨95,20,[]⟩,⟨119,13,[]⟩,⟨127,4,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨395,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨927,0,[]⟩,⟨959,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB006 batchB007) (HAppend.hAppend batchB012 batchB013)))⟩
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB006 passB007) (Sparse.both passB012 passB013)))
end NOTTKernel.R01509

namespace NOTTKernel.R01509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,11,415],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01509
