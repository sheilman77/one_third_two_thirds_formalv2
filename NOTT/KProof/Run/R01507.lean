import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,11,395],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052510739100,[],[[278019557816000000,4,6,7],[1092543929873000000000,5,3,7],[30149363965120000,7,7,8],[17902904211410000000,1,9],[1229897049281000000000,5,8,9],[97387698943000,13,5,7,8],[52510739100000000,1,0],[52510739100000000,1,1],[52510739100000000,1,2],[52510739100000000,1,3],[52510739100000000,1,4],[52510739100000000,1,5],[52510739100000000,1,6],[52510739100000000,1,7],[52510739100000000,1,8]]⟩
def wire : List Int := ((([10,5,-18419731290001,48,0,0,0,1837550086328,0,0,1,1,0,2924842942291,0,1,0,-1087292855963,2,1,0,1832299012418,0,1,0,5251073910,3,2,0,2919591868381,0,2,2,-2174585711926,1,10502147820,5,2,1,2919591868381,0,1,1,10502147820,7,3,1,2914340794471] ++ [0,2,5,15753221730,3,15753221730,9,2,1,734504008635,0,1,1,4380677867312,11,3,1,2910910663451,0,2,9,-6529219964448,3,26043614790,13,3,1,729252934725,0,2,9,15753221730,5,6571016800968,15,4,1,2905659589541,0,3,13,-8705626619264,11,21004295640,7,34724819720,23,4]) ++ ([1,3111487958652,0,1,7,-788588656724,31,5,1,3102806753722,0,2,23,43406024650,15,-985735820905,39,4,1,2811702021618,0,1,7,410555091412,47,5,1,2803020816688,0,2,39,43406024650,15,513193864265,55,5,1,3008849185799,0,2,39,-985735820905,23,513193864265,63,6,1,3000167980869] ++ ([0,3,55,52087229580,47,-1182882985086,31,615832637118,87,5,1,123643068492,0,1,23,14939224450800,95,6,1,114961863562,0,2,87,52087229580,31,17927069340960,119,6,1,21004295639,0,2,87,615832637118,55,17927069340960,127,7,1,12323090709,0,3,119,60768434510,95,718471409971,63,20914914231120] ++ [139,4,1,2909089720562,0,1,11,7283771556,143,5,1,2903838646652,0,2,139,26255369550,15,9104714445,159,6,1,3100985810833,0,2,143,-1182882985086,31,10925657334,175,6,1,2801199873799,0,2,143,615832637118,47,10925657334,191,7,1,2998347037980,0,3,175,-1380030149267,159,718471409971]))) ++ (([63,12746600223,223,7,1,113140920673,0,2,159,20914914231120,95,12746600223,255,8,1,10502147820,0,3,223,821110182824,191,23902759121280,127,14567543112,267,4,1,3460801887491,0,1,11,-2199564896160,271,5,1,3455550813581,0,2,267,26255369550,15,-2749456120200,287,6,1,3652697977762,0,2] ++ ([271,-1182882985086,31,-3299347344240,303,6,1,3352912040728,0,2,271,615832637118,47,-3299347344240,319,7,1,3550059204909,0,3,303,-1380030149267,287,718471409971,63,-3849238568280,351,7,1,664853087602,0,2,287,20914914231120,95,-3849238568280,383,8,1,562214314749,0,3,351,821110182824,319,23902759121280,127,-4399129792320] ++ [395,5,1,3458980944602,0,2,267,9104714445,139,-2749456120200,399,6,1,3453729870692,0,3,395,31506443460,271,10925657334,143,-3299347344240,415,7,1,3650877034873,0,3,399,-1380030149267,287,12746600223,159,-3849238568280,431,7,1,3351091097839,0,3,399,718471409971,303,12746600223,175,-3849238568280,447,8])) ++ ([1,3548238262020,0,4,431,-1577177313448,415,821110182824,319,14567543112,191,-4399129792320,479,8,1,663032144713,0,3,415,23902759121280,351,14567543112,223,-4399129792320,511,9,1,560393371860,0,4,479,923748955677,447,26890604011440,383,16388486001,255,-4949021016360,907,6,1,2898587572742,0,1,395,3362360231160,911,7] ++ ([1,2893336498832,0,2,907,36757517370,399,3922753603020,927,8,1,3090483663013,0,2,911,-1577177313448,415,4483146974880,943,8,1,2790697725979,0,2,911,821110182824,431,4483146974880,959,9,1,2987844890160,0,3,943,-1774324477629,927,923748955677,447,5043540346740,991,9,1,102638772853,0,2,927,26890604011440] ++ [479,5043540346740,1023,10,1,0,0,3,991,1026387728530,959,29878448901600,511,5603933718600]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,907,911,927,943,959,991,1023],48,1023,-18419731290001,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1837550086328,0,12932796789193,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,907,911,927,943,959,991,1023]⟩] [⟨1,2924842942291,0,14020089645156,[(0, -1087292855963)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,907,911,927,943,959,991,1023]⟩]) (HAppend.hAppend [⟨2,1832299012418,0,13337884620860,[(0, 5251073910)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,907,911,927,943,959,991,1023]⟩] (HAppend.hAppend [⟨3,2919591868381,0,15512470332786,[(2, -2174585711926),(1, 10502147820)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,907,911,927,943,959,991,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2919591868381,0,15512470332786,[(1, 10502147820)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2914340794471,0,15496717111056,[(5, 15753221730),(3, 15753221730)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,911,927,943,959,991,1023]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,734504008635,0,9639411777844,[(1, 4380677867312)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,907,911,927,943,959,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2910910663451,0,18350289471018,[(9, -6529219964448),(3, 26043614790)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,907,911,927,943,959,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,729252934725,0,9623658556114,[(9, 15753221730),(5, 6571016800968)],[13,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,911,927,943,959,991,1023]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2905659589541,0,18329285175378,[(13, -8705626619264),(11, 21004295640),(7, 34724819720)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,3111487958652,0,16285305767780,[(7, -788588656724)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3102806753722,0,19315020996283,[(23, 43406024650),(15, -985735820905)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,2811702021618,0,17671582199917,[(7, 410555091412)],[39,47,55,63,119,127,175,191,255,303,319,383,431,447,511,943,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2803020816688,0,20401511491386,[(39, 43406024650),(15, 513193864265)],[47,63,127,175,191,255,303,319,383,431,447,511,943,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3008849185799,0,18657318020822,[(39, -985735820905),(23, 513193864265)],[55,63,119,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3000167980869,0,21584394476472,[(55, 52087229580),(47, -1182882985086),(31, 615832637118)],[63,127,191,255,319,383,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,123643068492,0,1346081316980,[(23, 14939224450800)],[87,95,119,127,223,255,351,383,479,511,991,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,114961863562,0,1387951655323,[(87, 52087229580),(31, 17927069340960)],[95,127,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,21004295639,0,730248679862,[(87, 615832637118),(55, 17927069340960)],[119,127,255,383,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,12323090709,0,669480245352,[(119, 60768434510),(95, 718471409971),(63, 20914914231120)],[127,255,383,511,1023]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨20,2909089720562,0,21234309500648,[(11, 7283771556)],[139,143,159,175,191,223,255,395,399,415,431,447,479,511,907,911,927,943,959,991,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,2903838646652,0,21208054131098,[(139, 26255369550),(15, 9104714445)],[143,159,175,191,223,255,399,415,431,447,479,511,911,927,943,959,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3100985810833,0,22390937116184,[(143, -1182882985086),(31, 10925657334)],[159,191,223,255,415,447,479,511,927,959,991,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,2801199873799,0,23177641674253,[(143, 615832637118),(47, 10925657334)],[175,191,255,431,447,511,943,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,2998347037980,0,24557671823520,[(175, -1380030149267),(159, 718471409971),(63, 12746600223)],[191,255,447,511,959,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,113140920673,0,1476022885064,[(159, 20914914231120),(95, 12746600223)],[223,255,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨26,10502147820,0,654912702240,[(223, 821110182824),(191, 23902759121280),(127, 14567543112)],[255,511,1023]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨27,3460801887491,0,25842782233966,[(11, -2199564896160)],[267,271,287,303,319,351,383,395,399,415,431,447,479,511,907,911,927,943,959,991,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,3455550813581,0,25816526864416,[(267, 26255369550),(15, -2749456120200)],[271,287,303,319,351,383,399,415,431,447,479,511,911,927,943,959,991,1023]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨29,3652697977762,0,26999409849502,[(271, -1182882985086),(31, -3299347344240)],[287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,3352912040728,0,28143051176614,[(271, 615832637118),(47, -3299347344240)],[303,319,383,431,447,511,943,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,3550059204909,0,29523081325881,[(303, -1380030149267),(287, 718471409971),(63, -3849238568280)],[319,383,447,511,959,1023]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,664853087602,0,6084495618382,[(287, 20914914231120),(95, -3849238568280)],[351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,562214314749,0,5620322204601,[(351, 821110182824),(319, 23902759121280),(127, -4399129792320)],[383,511,1023]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨34,3458980944602,0,28624163490743,[(267, 9104714445),(139, -2749456120200)],[395,399,415,431,447,479,511,907,911,927,943,959,991,1023]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨35,3453729870692,0,28592657047283,[(395, 31506443460),(271, 10925657334),(143, -3299347344240)],[399,415,431,447,479,511,911,927,943,959,991,1023]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨36,3650877034873,0,29972687196550,[(399, -1380030149267),(287, 12746600223),(159, -3849238568280)],[415,447,479,511,927,959,991,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨37,3351091097839,0,30917360416592,[(399, 718471409971),(303, 12746600223),(175, -3849238568280)],[431,447,511,943,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨38,3548238262020,0,32494537730040,[(431, -1577177313448),(415, 821110182824),(319, 14567543112),(191, -4399129792320)],[447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨39,663032144713,0,6069928075270,[(415, 23902759121280),(351, 14567543112),(223, -4399129792320)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨40,560393371860,0,5603933718600,[(479, 923748955677),(447, 26890604011440),(383, 16388486001),(255, -4949021016360)],[511,1023]⟩] (HAppend.hAppend (List.replicate 395 (default : Site)) [⟨41,2898587572742,0,26376571943892,[(395, 3362360231160)],[907,911,927,943,959,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨42,2893336498832,0,26339814426522,[(907, 36757517370),(399, 3922753603020)],[911,927,943,959,991,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨43,3090483663013,0,27916991739970,[(911, -1577177313448),(415, 4483146974880)],[927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨44,2790697725979,0,28104124423971,[(911, 821110182824),(431, 4483146974880)],[943,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨45,2987844890160,0,29878448901600,[(943, -1774324477629),(927, 923748955677),(447, 5043540346740)],[959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨46,102638772853,0,1026387728530,[(927, 26890604011440),(479, 5043540346740)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨47,0,0,0,[(991, 1026387728530),(959, 29878448901600),(511, 5603933718600)],[1023]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,267,271,287,303,319,351,383,395,399,415,431,447,479,511,907,911,927,943,959,991]⟩
def initial : Sparse.Cells := [(47, 1500, 9402677830075820),(46, 250, 875326217971700),(45, 500, -9940065001801600),(44, 106, -1987797354378145),(43, 106, -2198846654050081),(42, 34, -666832274432942),(41, 6, -118001870083479),(40, 750, -931355057976780),(39, 144, -502500963121419),(38, 288, -7115799607907582),(37, 72, -1671669408352579),(36, 72, -1801176933151267),(35, 28, -658888050338243),(34, 6, -138176031470439),(33, 159, -494443883904965),(32, 36, -191824136893744),(31, 72, -1755583803584580),(30, 22, -506798884946946),(29, 22, -542173625516958),(28, 11, -256708725826453),(27, 3, -68287761628161),(26, 159, 88164164372059),(25, 36, -72654308837080),(24, 72, -1517244147471252),(23, 22, -441696849249324),(22, 22, -477071589819336),(21, 11, -228019693146145),(20, 3, -61667215625013),(19, 51, -73238947332145),(18, 9, -29294456003859),(17, 14, -55889284505506),(16, 3, -17082942876887),(15, 28, -584278320944324),(14, 6, -121621427084086),(13, 11, -220571497342151),(12, 3, -58303184984879),(11, 11, -236160366067919),(10, 3, -61900616229287),(9, 8, -166504081345342),(8, 2, -28036098254098),(7, 3, -61689066939681),(6, 1, -15126346278652),(5, 3, -59534850259115),(4, 1, -19496521998144),(3, 2, -40085587926161),(2, 1, -18414480216091),(1, 1, -19507024145964),(0, 1, -18419731290001)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,72,[]⟩]
def batchB001 : List Choice := [⟨7,70,[]⟩,⟨9,17,[]⟩]
def batchB003 : List Choice := [⟨11,8,[]⟩,⟨13,13,[]⟩,⟨15,7,[]⟩]
def batchB006 : List Choice := [⟨23,76,[]⟩,⟨31,13,[]⟩]
def batchB008 : List Choice := [⟨39,10,[]⟩,⟨47,0,[]⟩,⟨55,9,[]⟩,⟨63,0,[]⟩]
def batchB012 : List Choice := [⟨87,83,[]⟩]
def batchB013 : List Choice := [⟨95,19,[]⟩,⟨119,12,[]⟩,⟨127,3,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,3,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨395,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨907,0,[]⟩,⟨911,0,[]⟩,⟨927,0,[]⟩,⟨943,0,[]⟩,⟨959,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB006 batchB008) (HAppend.hAppend batchB012 batchB013)))⟩
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB003)) (Sparse.both (Sparse.both passB006 passB008) (Sparse.both passB012 passB013)))
end NOTTKernel.R01507

namespace NOTTKernel.R01507
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,11,395],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01507
