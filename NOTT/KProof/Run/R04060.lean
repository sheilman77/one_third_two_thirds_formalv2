import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,31,447],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038009697960,[],[[35786666666670000,7,6,7],[333333333333300000,4,7,8],[26472326567550000000,1,9],[444568313041000000000,5,8,9],[38009697960000000,1,0],[38009697960000000,1,1],[38009697960000000,1,2],[38009697960000000,1,3],[38009697960000000,1,4],[38009697960000000,1,5],[38009697960000000,1,6],[38009697960000000,1,7],[38009697960000000,1,8]]⟩
def wire : List Int := ((([10,2,-27801564368565,37,0,0,0,2681441384917,0,0,1,1,0,2677640415121,0,1,0,3800969796,2,1,1,2677640415121,0,1,0,3800969796,3,2,1,2673839445325,0,2,2,7601939592,1,7601939592,5,2,1,2673839445325,0,1,1,7601939592,7,3,1,2670038475529] ++ [0,2,5,11402909388,3,11402909388,9,2,1,2673839445325,0,1,1,7601939592,11,3,1,2670038475529,0,2,9,11402909388,3,11402909388,13,3,1,2670038475529,0,2,9,11402909388,5,11402909388,15,4,1,2666237505733,0,3,13,15203879184,11,15203879184,7,15203879184,23,4]) ++ ([1,3798381772400,0,1,7,-4513373187484,31,5,1,4481815782312,0,2,23,-3417170049560,15,-9077891382895,34,2,1,2673839445325,0,1,2,7601939592,35,3,1,2670038475529,0,2,34,11402909388,3,11402909388,39,4,1,2666237505733,0,2,35,15203879184,7,15203879184,43,4,1,2666237505733] ++ [0,2,35,15203879184,11,15203879184,47,5,1,2662436535937,0,3,43,19004848980,39,19004848980,15,19004848980,55,5,1,3794580802604,0,2,39,-5641716484355,23,19004848980,63,6,1,4478014812516,0,3,55,-4100604059472,47,-10893469659474,31,22805818776,95,6,1,9870545849,0,1,31,26831671418778])) ++ (([127,7,1,6069576053,0,2,95,26606788572,63,31303616655241,151,5,1,3797247469272,0,1,23,5671515640,159,6,1,4480681479184,0,2,151,-4100604059472,31,6805818768,183,6,1,3793446499476,0,2,151,22805818776,55,6805818768,191,7,1,4476880509388,0,3,183,-4784038069384,159,26606788572] ++ [63,7940121896,223,7,1,8736242721,0,2,159,31303616655241,95,7940121896,255,8,1,4935272925,0,3,223,30407758368,191,35775561891704,127,9074425024,287,6,1,6679544853101,0,1,31,-13186374424734,319,7,1,6675743883305,0,2,287,26606788572,63,-15384103495523,351,7,1,2207599616638,0,2]) ++ ([287,31303616655241,95,-15384103495523,383,8,1,2203798646842,0,3,351,30407758368,319,35775561891704,127,-17581832566312,415,7,1,6678410549973,0,2,287,7940121896,159,-15384103495523,447,8,1,6674609580177,0,3,415,30407758368,319,9074425024,191,-17581832566312,479,8,1,2206465313510,0,3,415,35775561891704,351,9074425024] ++ [223,-17581832566312,511,9,1,2202664343714,0,4,479,34208728164,447,40247507128167,383,10208728152,255,-19779561637101,959,9,1,4471945236463,0,1,447,19823979093426,1023,10,1,0,0,2,959,44719452364630,511,22026643437140])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,959,1023],37,1023,-27801564368565,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2681441384917,0,20074552747478,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] [⟨1,2677640415121,0,20070751777682,[(0, 3800969796)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend [⟨2,2677640415121,0,20070751777682,[(0, 3800969796)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] [⟨3,2673839445325,0,20063149838090,[(2, 7601939592),(1, 7601939592)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2673839445325,0,20063149838090,[(1, 7601939592)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2670038475529,0,20051746928702,[(5, 11402909388),(3, 11402909388)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2673839445325,0,20063149838090,[(1, 7601939592)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2670038475529,0,20051746928702,[(9, 11402909388),(3, 11402909388)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2670038475529,0,20051746928702,[(9, 11402909388),(5, 11402909388)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2666237505733,0,20036543049518,[(13, 15203879184),(11, 15203879184),(7, 15203879184)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3798381772400,0,25697264382853,[(7, -4513373187484)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4481815782312,0,29114434432413,[(23, -3417170049560),(15, -9077891382895)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2673839445325,0,22711914858382,[(2, 7601939592)],[34,35,39,43,47,55,63,127,183,191,255,319,383,447,511,959,1023]⟩] [⟨13,2670038475529,0,22700511948994,[(34, 11402909388),(3, 11402909388)],[35,39,43,47,55,63,127,183,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2666237505733,0,22685308069810,[(35, 15203879184),(7, 15203879184)],[39,47,55,63,127,183,191,255,319,383,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2666237505733,0,22685308069810,[(35, 15203879184),(11, 15203879184)],[43,47,63,127,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2662436535937,0,22666303220830,[(43, 19004848980),(39, 19004848980),(15, 19004848980)],[47,63,127,191,255,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3794580802604,0,29459168820832,[(39, -5641716484355),(23, 19004848980)],[55,63,127,183,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,4478014812516,0,33559772880304,[(55, -4100604059472),(47, -10893469659474),(31, 22805818776)],[63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,9870545849,0,2282763013635,[(31, 26831671418778)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,6069576053,0,2256156225063,[(95, 26606788572),(63, 31303616655241)],[127,255,383,511,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,3797247469272,0,29480502154176,[(23, 5671515640)],[151,159,183,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,4480681479184,0,33581106213648,[(151, -4100604059472),(31, 6805818768)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3793446499476,0,33238605622359,[(151, 22805818776),(55, 6805818768)],[183,191,255,447,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,4476880509388,0,38022643691743,[(183, -4784038069384),(159, 26606788572),(63, 7940121896)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,8736242721,0,2277489558407,[(159, 31303616655241),(95, 7940121896)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨26,4935272925,0,2247081800039,[(223, 30407758368),(191, 35775561891704),(127, 9074425024)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,6679544853101,0,53370876578901,[(31, -13186374424734)],[287,319,351,383,415,447,479,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,6675743883305,0,57812414056996,[(287, 26606788572),(63, -15384103495523)],[319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,2207599616638,0,22067259923660,[(287, 31303616655241),(95, -15384103495523)],[351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,2203798646842,0,22036852165292,[(351, 30407758368),(319, 35775561891704),(127, -17581832566312)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨31,6678410549973,0,57836414057008,[(287, 7940121896),(159, -15384103495523)],[415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,6674609580177,0,62274150565307,[(415, 30407758368),(319, 9074425024),(191, -17581832566312)],[447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,2206465313510,0,22060852165304,[(415, 35775561891704),(351, 9074425024),(223, -17581832566312)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,2202664343714,0,22026643437140,[(479, 34208728164),(447, 40247507128167),(383, 10208728152),(255, -19779561637101)],[511,1023]⟩] (List.replicate 447 (default : Site))) (HAppend.hAppend [⟨35,4471945236463,0,44719452364630,[(447, 19823979093426)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨36,0,0,0,[(959, 44719452364630),(511, 22026643437140)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,959]⟩
def initial : Sparse.Cells := [(36, 622, 2793064217069014),(35, 142, -4757995253808366),(34, 480, -9371891614727280),(33, 72, -1475927584375770),(32, 142, -7573000285074858),(31, 25, -1273145502682405),(30, 124, -2583262561579398),(29, 22, -478506035885616),(28, 51, -2670506501141031),(27, 11, -546909592460573),(26, 142, -649878354147282),(25, 25, -179318916293077),(24, 66, -2470170321510254),(23, 12, -393980718434298),(22, 14, -510945802625366),(21, 3, -96859380664899),(20, 51, -362799190831839),(19, 11, -106711088181941),(18, 40, -1508525443533830),(17, 9, -297251007594639),(16, 20, -554890996432500),(15, 6, -166581328023630),(14, 6, -166581328023630),(13, 3, -83336275649367),(12, 1, -27790161459177),(11, 11, -401859473788499),(10, 3, -96876395211819),(9, 8, -222108437364840),(8, 2, -55557517099578),(7, 3, -83336275649367),(6, 1, -27790161459177),(5, 3, -83336275649367),(4, 1, -27790161459177),(3, 2, -55580322918354),(2, 1, -27797763398769),(1, 1, -27797763398769),(0, 1, -27801564368565)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,117,[]⟩]
def batchB001 : List Choice := [⟨3,96,[]⟩]
def batchB002 : List Choice := [⟨5,94,[]⟩]
def batchB003 : List Choice := [⟨7,59,[]⟩]
def batchB004 : List Choice := [⟨9,91,[]⟩]
def batchB005 : List Choice := [⟨11,57,[]⟩]
def batchB006 : List Choice := [⟨13,56,[]⟩]
def batchB007 : List Choice := [⟨15,40,[]⟩,⟨23,25,[]⟩,⟨31,24,[]⟩]
def batchB010 : List Choice := [⟨34,10,[]⟩,⟨35,9,[]⟩,⟨39,7,[]⟩,⟨43,8,[]⟩,⟨47,7,[]⟩,⟨55,5,[]⟩,⟨63,6,[]⟩,⟨95,20,[]⟩,⟨127,4,[]⟩,⟨151,5,[]⟩]
def batchB020 : List Choice := [⟨159,6,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB004))) (HAppend.hAppend (HAppend.hAppend batchB005 batchB006) (HAppend.hAppend batchB007 (HAppend.hAppend batchB010 batchB020))))⟩
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(144115188075855872, 32, 4595414180371244805942344458686310508604781590526237581533095410880140515823020196237185835673372535687218100660322757502189459291049919012742481899640985358941434760780953693775861079786311989184880736616897704893586676278620022510313637664078447073056881169196998267919476526861886026809761171421808663882650710320892316812476338405957753324493677978033525391793866515774992777710089881000307916948653892696988994135316409064798787755832571164995881872938515035936897312457023407767474439632424005492545060885470631765876554900886825652696367200759312929622098826335029597821272624702829078223615714562315277608213910108849534853864668144514726306214166310753861385145419928036564934576307023623300494614794128900565414515494266211912507616320765068567276380754847223095607685570373975101330684218461633110171264118500038836042433315690761887112022555564534120757387071058147778444807634669246159353168447485605373525815150888854525232112796923023148267540857582339065580925130977380378999517955647107836182396277630537034274725534693446748913527097345509664194820467192950755479561926494515063667695957494759282351409285070375542612436319013731812604183784684375644272719045881132930846654270521380)] 19 89617999785554790126714546242094010510377645694834917635004418)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(144115188075855872, 32, 4595414180371244805942344458686310508604781590526237581533095410880140515823020196237185835673372535687218100660322757502189459291049919012742481899640985358941434760780953693775861079786311989184880736616897704893586676278620022510313637664078447073056881169196998267919476526861886026809761171421808663882650710320892316812476338405957753324493677978033525391793866515774992777710089881000307916948653892696988994135316409064798787755832571164995881872938515035936897312457023407767474439632424005492545060885470631765876554900886825652696367200759312929622098826335029597821272624702829078223615714562315277608213910108849534853864668144514726306214166310753861385145419928036564934576307023623300494614794128900565414515494266211912507616320765068567276380754847223095607685570373975101330684218461633110171264118500038836042433315690761887112022555564534120757387071058147778444807634669246159353168447485605373525815150888854525232112796923023148267540857582339065580925130977380378999517955647107836182396277630537034274725534693446748913527097345509664194820467192950755479561926494515063667695957494759282351409285070375542612436319013731812604183784684375644272719045881132930846654270521380)] 5 3924423921104991)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 117 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 21 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004))) (Sparse.both (Sparse.both passB005 passB006) (Sparse.both passB007 (Sparse.both passB010 passB020))))
end NOTTKernel.R04060

namespace NOTTKernel.R04060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,31,447],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04060
