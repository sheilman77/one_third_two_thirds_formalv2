import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,11,399],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052286623060,[],[[278002528860400000,4,6,7],[1093113048066000000000,5,3,7],[30149402541620000,7,7,8],[17891220578510000000,1,9],[1231046858617000000000,5,8,9],[96981155006000,13,5,7,8],[52286623060000000,1,0],[52286623060000000,1,1],[52286623060000000,1,2],[52286623060000000,1,3],[52286623060000000,1,4],[52286623060000000,1,5],[52286623060000000,1,6],[52286623060000000,1,7],[52286623060000000,1,8]]⟩
def wire : List Int := ((([10,5,-18405795553102,47,0,0,0,1836180018603,0,0,1,1,0,2924064404363,0,1,0,-1087884385760,2,1,0,1830951356297,0,1,0,5228662306,3,2,0,2918835742057,0,2,2,-2175768771520,1,10457324612,5,2,1,2918835742057,0,1,1,10457324612,7,3,1,2913607079751] ++ [0,2,5,15685986918,3,15685986918,9,2,1,732609645925,0,1,1,4382909516876,11,3,1,2910177083419,0,2,9,-6532702312482,3,25975975914,13,3,1,727380983619,0,2,9,15685986918,5,6574364275314,15,4,1,2904948421113,0,3,13,-8710269749976,11,20914649224,7,34634634552,23,4]) ++ ([1,3110764258456,0,1,7,-788628714820,31,5,1,3102105599818,0,2,23,43293293190,15,-985785893525,39,4,1,2811397262439,0,1,7,408839269248,47,5,1,2802738603801,0,2,39,43293293190,15,511049086560,55,5,1,3008554441144,0,2,39,-985785893525,23,511049086560,63,6,1,2999895782506] ++ ([0,3,55,51951951828,47,-1182943072230,31,613258903872,87,5,1,123124466536,0,1,23,14938198959600,95,6,1,114465807898,0,2,87,51951951828,31,17925838751520,119,6,1,20914649224,0,2,87,613258903872,55,17925838751520,127,7,1,12255990586,0,3,119,60610610466,95,715468721184,63,20913478543440] ++ [139,4,1,2908378417445,0,1,11,7194663896,143,5,1,2903149755139,0,2,139,26143311530,15,8993329870,159,6,1,3100306933844,0,2,143,-1182943072230,31,10791995844,175,6,1,2800939937827,0,2,143,613258903872,47,10791995844,191,7,1,2998097116532,0,3,175,-1380100250935,159,715468721184]))) ++ (([63,12590661818,223,7,1,112667141924,0,2,159,20913478543440,95,12590661818,255,8,1,10457324612,0,3,223,817678538496,191,23901118335360,127,14389327792,267,4,1,3457794958041,0,1,11,-2190471498488,271,5,1,3452566295735,0,2,267,26143311530,15,-2738089373110,287,6,1,3649723474440,0,2] ++ ([271,-1182943072230,31,-3285707247732,303,6,1,3350356478423,0,2,271,613258903872,47,-3285707247732,319,7,1,3547513657128,0,3,303,-1380100250935,287,715468721184,63,-3833325122354,351,7,1,662083682520,0,2,287,20913478543440,95,-3833325122354,383,8,1,559873865208,0,3,351,817678538496,319,23901118335360,127,-4380942996976] ++ [395,5,1,3455996292067,0,2,267,8993329870,139,-2738089373110,399,6,1,3450767629761,0,3,395,31371973836,271,10791995844,143,-3285707247732,415,7,1,3647924808466,0,3,399,-1380100250935,287,12590661818,159,-3833325122354,431,7,1,3348557812449,0,3,399,715468721184,303,12590661818,175,-3833325122354,447,8])) ++ ([1,3545714991154,0,4,431,-1577257429640,415,817678538496,319,14389327792,191,-4380942996976,479,8,1,660285016546,0,3,415,23901118335360,351,14389327792,223,-4380942996976,511,9,1,558075199234,0,4,479,919888355808,447,26888758127280,383,16187993766,255,-4928560871598,911,7,1,2892692430527,0,1,399,3906526394638,927,8] ++ ([1,3089849609232,0,2,911,-1577257429640,415,4464601593872,943,8,1,2790482613215,0,2,911,817678538496,431,4464601593872,959,9,1,2987639791920,0,3,943,-1774414608345,927,919888355808,447,5022676793106,991,9,1,102209817312,0,2,927,26888758127280,479,5022676793106,1023,10,1,0,0,3,991,1022098173120] ++ [959,29876397919200,511,5580751992340]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,911,927,943,959,991,1023],47,1023,-18405795553102,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1836180018603,0,12922543395771,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] [⟨1,2924064404363,0,14010427781531,[(0, -1087884385760)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,911,927,943,959,991,1023]⟩]) (HAppend.hAppend [⟨2,1830951356297,0,13329937423050,[(0, 5228662306)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (HAppend.hAppend [⟨3,2918835742057,0,15505706194570,[(2, -2175768771520),(1, 10457324612)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2918835742057,0,15505706194570,[(1, 10457324612)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2913607079751,0,15490020207652,[(5, 15685986918),(3, 15685986918)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,911,927,943,959,991,1023]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,732609645925,0,9627518264655,[(1, 4382909516876)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2910177083419,0,18343016676937,[(9, -6532702312482),(3, 25975975914)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,727380983619,0,9611832277737,[(9, 15685986918),(5, 6574364275314)],[13,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2904948421113,0,18322102027713,[(13, -8710269749976),(11, 20914649224),(7, 34634634552)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,911,927,943,959,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3110764258456,0,16278648922472,[(7, -788628714820)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,3102105599818,0,19307887921238,[(23, 43293293190),(15, -985785893525)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2811397262439,0,17667243916995,[(7, 408839269248)],[39,47,55,63,119,127,175,191,255,303,319,383,431,447,511,943,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2802738603801,0,20397115919744,[(39, 43293293190),(15, 511049086560)],[47,63,127,175,191,255,303,319,383,431,447,511,943,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3008554441144,0,18653029810520,[(39, -985785893525),(23, 511049086560)],[55,63,119,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2999895782506,0,21580058991974,[(55, 51951951828),(47, -1182943072230),(31, 613258903872)],[63,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,123124466536,0,1340449962872,[(23, 14938198959600)],[87,95,119,127,223,255,351,383,479,511,991,1023]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,114465807898,0,1382049169718,[(87, 51951951828),(31, 17925838751520)],[95,127,223,255,351,383,479,511,991,1023]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,20914649224,0,727191059000,[(87, 613258903872),(55, 17925838751520)],[119,127,255,383,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,12255990586,0,666580448534,[(119, 60610610466),(95, 715468721184),(63, 20913478543440)],[127,255,383,511,1023]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨20,2908378417445,0,21226548441978,[(11, 7194663896)],[139,143,159,175,191,223,255,395,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,2903149755139,0,21200405130448,[(139, 26143311530),(15, 8993329870)],[143,159,175,191,223,255,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3100306933844,0,22383348202678,[(143, -1182943072230),(31, 10791995844)],[159,191,223,255,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,2800939937827,0,23173209205167,[(143, 613258903872),(47, 10791995844)],[175,191,255,431,447,511,943,959,1023]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,2998097116532,0,24553309456102,[(175, -1380100250935),(159, 715468721184),(63, 12590661818)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,112667141924,0,1469869659238,[(159, 20913478543440),(95, 12590661818)],[223,255,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,10457324612,0,652191120742,[(223, 817678538496),(191, 23901118335360),(127, 14389327792)],[255,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨27,3457794958041,0,25815843076758,[(11, -2190471498488)],[267,271,287,303,319,351,383,395,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨28,3452566295735,0,25789699765228,[(267, 26143311530),(15, -2738089373110)],[271,287,303,319,351,383,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3649723474440,0,26972642837458,[(271, -1182943072230),(31, -3285707247732)],[287,319,351,383,415,447,479,511,927,959,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,3350356478423,0,28117958070531,[(271, 613258903872),(47, -3285707247732)],[303,319,383,431,447,511,943,959,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨31,3547513657128,0,29498058321466,[(303, -1380100250935),(287, 715468721184),(63, -3833325122354)],[319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨32,662083682520,0,6059164294018,[(287, 20913478543440),(95, -3833325122354)],[351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,559873865208,0,5596939986106,[(351, 817678538496),(319, 23901118335360),(127, -4380942996976)],[383,511,1023]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨34,3455996292067,0,28597165024487,[(267, 8993329870),(139, -2738089373110)],[395,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨35,3450767629761,0,28565793050651,[(395, 31371973836),(271, 10791995844),(143, -3285707247732)],[399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨36,3647924808466,0,29945893301586,[(399, -1380100250935),(287, 12590661818),(159, -3833325122354)],[415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨37,3348557812449,0,30892252689980,[(399, 715468721184),(303, 12590661818),(175, -3833325122354)],[431,447,511,943,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨38,3545714991154,0,32469510119620,[(431, -1577257429640),(415, 817678538496),(319, 14389327792),(191, -4380942996976)],[447,511,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨39,660285016546,0,6044774966226,[(415, 23901118335360),(351, 14389327792),(223, -4380942996976)],[479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨40,558075199234,0,5580751992340,[(479, 919888355808),(447, 26888758127280),(383, 16187993766),(255, -4928560871598)],[511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 399 (default : Site)) (HAppend.hAppend [⟨41,2892692430527,0,26333598870760,[(399, 3906526394638)],[911,927,943,959,991,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨42,3089849609232,0,27910856300400,[(911, -1577257429640),(415, 4464601593872)],[927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨43,2790482613215,0,28101983310855,[(911, 817678538496),(431, 4464601593872)],[943,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨44,2987639791920,0,29876397919200,[(943, -1774414608345),(927, 919888355808),(447, 5022676793106)],[959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨45,102209817312,0,1022098173120,[(927, 26888758127280),(479, 5022676793106)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨46,0,0,0,[(991, 1022098173120),(959, 29876397919200),(511, 5580751992340)],[1023]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,911,927,943,959,991]⟩
def initial : Sparse.Cells := [(46, 1482, 9250321885154650),(45, 244, 842411662074996),(44, 488, -9693157433056742),(43, 100, -1874499225989496),(42, 100, -2070883975376648),(41, 28, -548829543552516),(40, 750, -913570476929484),(39, 144, -498845633483620),(38, 288, -7108852522851426),(37, 72, -1670015996273652),(36, 72, -1799342538552996),(35, 28, -658212282602380),(34, 6, -138039276751908),(33, 159, -490707581890759),(32, 36, -190930827877328),(31, 72, -1753880194609317),(30, 22, -506305915761480),(29, 22, -541631221291486),(28, 11, -256453415016856),(27, 3, -68222493554670),(26, 159, 89476284978617),(25, 36, -72256855108592),(24, 72, -1516532249071845),(23, 22, -441474763971152),(22, 22, -476800069501158),(21, 11, -227883754905864),(20, 3, -61629495067518),(19, 51, -72785414090114),(18, 9, -29207227592721),(17, 14, -55729582828566),(16, 3, -17047012195722),(15, 28, -583988060475917),(14, 6, -121555024617735),(13, 11, -220455568962164),(12, 3, -58269205122318),(11, 11, -236022652755048),(10, 3, -61861609074522),(9, 8, -166404636411896),(8, 2, -28003942774004),(7, 3, -61651079059206),(6, 1, -15110770421986),(5, 3, -59495722930062),(4, 1, -19483222614250),(3, 2, -40059558276566),(2, 1, -18400566890796),(1, 1, -19493679938862),(0, 1, -18405795553102)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,72,[]⟩]
def batchB001 : List Choice := [⟨7,72,[]⟩,⟨9,17,[]⟩]
def batchB003 : List Choice := [⟨11,8,[]⟩,⟨13,13,[]⟩,⟨15,7,[]⟩]
def batchB006 : List Choice := [⟨23,76,[]⟩,⟨31,13,[]⟩]
def batchB008 : List Choice := [⟨39,10,[]⟩,⟨47,0,[]⟩,⟨55,9,[]⟩,⟨63,0,[]⟩]
def batchB012 : List Choice := [⟨87,83,[]⟩]
def batchB013 : List Choice := [⟨95,19,[]⟩,⟨119,12,[]⟩,⟨127,3,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,3,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨395,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨911,0,[]⟩,⟨927,0,[]⟩,⟨943,0,[]⟩,⟨959,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB006 batchB008) (HAppend.hAppend batchB012 batchB013)))⟩
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB003)) (Sparse.both (Sparse.both passB006 passB008) (Sparse.both passB012 passB013)))
end NOTTKernel.R01508

namespace NOTTKernel.R01508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,11,399],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01508
