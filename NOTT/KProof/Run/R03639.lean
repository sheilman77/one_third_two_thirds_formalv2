import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005050366158,[],[[55050985139800000,0,3,4],[336476768578300000,0,4,5],[443799234045400000,0,5,6],[1414099125700000,0,6,7],[5134223425270000,7,0,1],[691695493030000,7,4,5],[6442767260000000,4,5,6],[4721472241490000,7,6,7],[51342234252700000,6,7],[6312957700000000,1,0],[6312957700000000,1,1],[6312957700000000,1,2],[6312957700000000,1,3],[6312957700000000,1,4],[6312957700000000,1,5],[6312957700000000,1,6],[6312957700000000,1,7]]⟩
def wire : List Int := ((([8,2,-7537686066410,49,0,0,0,646083831919,0,0,1,1,0,4419070387,0,1,0,641664761532,2,1,1,1345857775139,0,1,0,-699773943220,3,2,1,704193013607,0,2,2,1283329523064,1,-1399547886440,5,2,1,3787774617,0,1,1,1262591540,7,3,1,708252052403] ++ ([0,2,5,-2113392833358,3,-12177116388,9,2,1,3787774617,0,1,1,1262591540,11,3,1,703561717837,0,2,9,-2099321829660,3,1893887310,13,3,1,3156478847,0,2,9,1893887310,5,1893887310,15,4,1,707620756633,0,3,13,-2817857111144,11,-16236155184,7,2525183080,23,4] ++ [1,621259115851,0,1,7,898481597606,31,5,1,620627820081,0,2,23,3156478850,15,434964682760,34,2,1,1345278021507,0,1,2,3365927193047,35,3,1,703613259975,0,2,34,1924994284596,3,3366506946679,39,4,1,707672298771,0,2,35,-16236155184,7,3367086700311,43,4,1,702981964205])) ++ ([0,2,35,2525183080,11,3367086700311,47,5,1,707041003001,0,3,43,-20295193980,39,3156478850,15,3367666453943,55,5,1,620679362219,0,2,39,985474534158,23,2898768160,63,6,1,620048066449,0,3,55,3787774620,47,521957619312,31,3478521792,71,4,1,177858677957,0,1,7,6559565838238] ++ ([79,5,1,177227382187,0,2,71,3156478850,15,7089959212684,87,5,1,90865741405,0,2,71,985474534158,23,7089959212684,95,6,1,90234445635,0,3,87,3787774620,79,521957619312,31,7620352587130,103,5,1,177278924325,0,2,71,3367666453943,39,2651966872230,111,6,1,176647628555,0,3] ++ [103,3787774620,79,3368246207575,47,3182360246676,119,6,1,90285987773,0,3,103,1072467470710,87,3478521792,55,3182360246676,127,7,1,89654692003,0,4,119,4419070390,111,608950555864,95,4058275424,63,3712753621122,130,2,1,1256203083136,0,1,2,193450375263,131,3,1,614538321604,0,2,130,1924994284596]))) ++ (([3,283105067266,135,4,1,618597360400,0,2,131,-16236155184,7,372759759269,139,4,1,613907025834,0,2,131,2525183080,11,372759759269,143,5,1,617966064630,0,3,139,-20295193980,135,3156478850,15,462414451272,151,5,1,531604423848,0,2,135,985474534158,23,462414451272,159,6,1,530973128078] ++ ([0,3,151,3787774620,143,521957619312,31,552069143275,162,3,1,1255623329504,0,2,130,3366506946679,34,283105067266,163,4,1,613958567972,0,3,162,2566659046128,131,3367086700311,35,372759759269,167,5,1,618017606768,0,3,163,-20295193980,135,3367666453943,39,462414451272,171,5,1,613327272202,0,3] ++ [163,3156478850,139,3367666453943,43,462414451272,175,6,1,617386310998,0,4,171,-24354232776,167,3787774620,143,3368246207575,47,552069143275,183,6,1,531024670216,0,3,167,1072467470710,151,3478521792,55,552069143275,191,7,1,530393374446,0,4,183,4419070390,175,608950555864,159,4058275424,63,641723835278,199,5])) ++ ([1,88203985954,0,2,135,7089959212684,71,448273460015,207,6,1,87572690184,0,3,199,3787774620,143,7620352587130,79,537928152018,215,6,1,1211049402,0,3,199,1072467470710,151,7620352587130,87,537928152018,223,7,1,579753632,0,4,215,4419070390,207,608950555864,159,8150745961576,95,627582844021,231,6] ++ ([1,87624232322,0,3,199,3368246207575,167,3182360246676,103,537928152018,239,7,1,86992936552,0,4,231,4419070390,207,3368825961207,175,3712753621122,111,627582844021,247,7,1,631295770,0,4,231,1159460407262,215,4058275424,183,3712753621122,119,627582844021,255,8,1,0,0,5,247,5050366160,239,695943492416] ++ [223,4638029056,191,4243146995568,127,717237536024]))))
def view : Image := ⟨([0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,130,131,135,139,143,151,159,162,163,167,171,175,183,191,199,207,215,223,231,239,247] ++ [255]),49,255,-7537686066410,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,646083831919,0,2695398490936,[],([0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,130,131,135,139,143,151,159,162,163,167,171,175,183,191,199,207,215,223,231,239,247] ++ [255])⟩] [⟨1,4419070387,0,2053733729404,[(0, 641664761532)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,131,135,139,143,151,159,163,167,171,175,183,191,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,1345857775139,0,5987526229299,[(0, -699773943220)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,130,131,135,139,143,151,159,162,163,167,171,175,183,191,199,207,215,223,231,239,247,255]⟩] (HAppend.hAppend [⟨3,704193013607,0,4704196706235,[(2, 1283329523064),(1, -1399547886440)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,131,135,139,143,151,159,163,167,171,175,183,191,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3787774617,0,2052471137864,[(1, 1262591540)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,135,143,151,159,167,175,183,191,199,207,215,223,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,708252052403,0,4716373822623,[(5, -2113392833358),(3, -12177116388)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,135,143,151,159,167,175,183,191,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3787774617,0,2052471137864,[(1, 1262591540)],[9,11,13,15,31,43,47,63,79,95,111,127,139,143,159,171,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,703561717837,0,4852198206514,[(9, -2099321829660),(3, 1893887310)],[11,15,31,43,47,63,79,95,111,127,139,143,159,171,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3156478847,0,2050577250554,[(9, 1893887310),(5, 1893887310)],[13,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,707620756633,0,4868434361698,[(13, -2817857111144),(11, -16236155184),(7, 2525183080)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,621259115851,0,3817892225017,[(7, 898481597606)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,620627820081,0,4433469678938,[(23, 3156478850),(15, 434964682760)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,1345278021507,0,5799015716466,[(2, 3365927193047)],[34,35,39,43,47,55,63,103,111,119,127,162,163,167,171,175,183,191,231,239,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,703613259975,0,3874021431870,[(34, 1924994284596),(3, 3366506946679)],[35,39,43,47,55,63,103,111,119,127,163,167,171,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,707672298771,0,3890257587054,[(35, -16236155184),(7, 3367086700311)],[39,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,702981964205,0,4485591389133,[(35, 2525183080),(11, 3367086700311)],[43,47,63,111,127,171,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,707041003001,0,4505886583113,[(43, -20295193980),(39, 3156478850),(15, 3367666453943)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,620679362219,0,3814993456857,[(39, 985474534158),(23, 2898768160)],[55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,620048066449,0,4429991157146,[(55, 3787774620),(47, 521957619312),(31, 3478521792)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,177858677957,0,1065649819555,[(7, 6559565838238)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,177227382187,0,1151516736938,[(71, 3156478850),(15, 7089959212684)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,90865741405,0,546985251464,[(71, 985474534158),(23, 7089959212684)],[87,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,90234445635,0,632220873077,[(87, 3787774620),(79, 521957619312),(31, 7620352587130)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,177278924325,0,1238290714824,[(71, 3367666453943),(39, 2651966872230)],[103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,176647628555,0,1323526336437,[(103, 3787774620),(79, 3368246207575),(47, 3182360246676)],[111,127,239,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,90285987773,0,632633210181,[(103, 1072467470710),(87, 3478521792),(55, 3182360246676)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨26,89654692003,0,717237536024,[(119, 4419070390),(111, 608950555864),(95, 4058275424),(63, 3712753621122)],[127,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨27,1256203083136,0,6615515172644,[(2, 193450375263)],[130,131,135,139,143,151,159,162,163,167,171,175,183,191,199,207,215,223,231,239,247,255]⟩] (HAppend.hAppend [⟨28,614538321604,0,4690520888048,[(130, 1924994284596),(3, 283105067266)],[131,135,139,143,151,159,163,167,171,175,183,191,199,207,215,223,231,239,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨29,618597360400,0,4706757043232,[(131, -16236155184),(7, 372759759269)],[135,143,151,159,167,175,183,191,199,207,215,223,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,613907025834,0,4748867696324,[(131, 2525183080),(11, 372759759269)],[139,143,159,171,175,191,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨31,617966064630,0,4769162890304,[(139, -20295193980),(135, 3156478850),(15, 462414451272)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨32,531604423848,0,3721282509074,[(135, 985474534158),(23, 462414451272)],[151,159,183,191,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,530973128078,0,4247205270992,[(151, 3787774620),(143, 521957619312),(31, 552069143275)],[159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨34,1255623329504,0,6429086661630,[(130, 3366506946679),(34, 283105067266)],[162,163,167,171,175,183,191,231,239,247,255]⟩] [⟨35,613958567972,0,3862427615502,[(162, 2566659046128),(131, 3367086700311),(35, 372759759269)],[163,167,171,175,183,191,231,239,247,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨36,618017606768,0,3882722809482,[(163, -20295193980),(135, 3367666453943),(39, 462414451272)],[167,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨37,613327272202,0,4384342880762,[(163, 3156478850),(139, 3367666453943),(43, 462414451272)],[171,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨38,617386310998,0,4408697113538,[(171, -24354232776),(167, 3787774620),(143, 3368246207575),(47, 552069143275)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨39,531024670216,0,3717803987282,[(167, 1072467470710),(151, 3478521792),(55, 552069143275)],[183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨40,530393374446,0,4243146995568,[(183, 4419070390),(175, 608950555864),(159, 4058275424),(63, 641723835278)],[191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨41,88203985954,0,617376359540,[(135, 7089959212684),(71, 448273460015)],[199,207,215,223,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨42,87572690184,0,613588584920,[(199, 3787774620),(143, 7620352587130),(79, 537928152018)],[207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨43,1211049402,0,9057099446,[(199, 1072467470710),(151, 7620352587130),(87, 537928152018)],[215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨44,579753632,0,4638029056,[(215, 4419070390),(207, 608950555864),(159, 8150745961576),(95, 627582844021)],[223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨45,87624232322,0,700362562806,[(199, 3368246207575),(167, 3182360246676),(103, 537928152018)],[231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨46,86992936552,0,695943492416,[(231, 4419070390),(207, 3368825961207),(175, 3712753621122),(111, 627582844021)],[239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨47,631295770,0,5050366160,[(231, 1159460407262),(215, 4058275424),(183, 3712753621122),(119, 627582844021)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨48,0,0,0,[(247, 5050366160),(239, 695943492416),(223, 4638029056),(191, 4243146995568),(127, 717237536024)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,130,131,135,139,143,151,159,162,163,167,171,175,183,191,199,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := ([(48, 784, 424803670604380),(47, 124, 79916391359236),(46, 198, 137854383008787),(45, 38, 17718420886312),(44, 132, 75498860251251),(43, 24, 16463100597299),(42, 40, -14554933362673),(41, 9, -4734071824717),(40, 198, -870596184482865),(39, 38, -145279322510700),(38, 80, -310511414687562),(37, 20, -71684088538495),(36, 20, -72068695972907),(35, 8, -25178802175645),(34, 2, -9265930437005),(33, 40, -280158228595775),(32, 9, -58301809643998),(31, 20, -152320073425440),(30, 6, -43916642512338),(29, 6, -44015139538224),(28, 3, -20802504893123),(27, 1, -8044009634367),(26, 132, -71723516147261),(25, 24, -9289327558947),(24, 40, -11842256400990),(23, 9, -4281585485921),(22, 28, -14317316407148),(21, 6, -1963967366654),(20, 11, -15859139498894),(19, 3, -4603507942642),(18, 40, -209362472260848),(17, 9, -41358095293598),(16, 20, -92433534604600),(15, 6, -25594381112602),(14, 6, -25692878138488),(13, 3, -11463224316513),(12, 1, -4871532816583),(11, 11, -86082348460182),(10, 3, -21586760664538),(9, 8, -67984774694274),(8, 2, -13785729652056),(7, 3, -24239992446262),(6, 1, -6894758713338),(5, 3, -24282205457356),(4, 1, -6894758713338),(3, 2, -15249699677884),(2, 1, -8237460009630),(1, 1, -6896021304878)] ++ [(0, 1, -7537686066410)])
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,78,[]⟩]
def batchB001 : List Choice := [⟨3,67,[]⟩]
def batchB002 : List Choice := [⟨5,72,[]⟩]
def batchB003 : List Choice := [⟨7,33,[]⟩]
def batchB004 : List Choice := [⟨9,63,[]⟩,⟨11,24,[]⟩]
def batchB006 : List Choice := [⟨13,19,[]⟩,⟨15,12,[]⟩,⟨23,12,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,2,[]⟩,⟨79,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def batchB025 : List Choice := [⟨130,29,[]⟩,⟨131,21,[]⟩,⟨135,8,[]⟩,⟨139,8,[]⟩,⟨143,4,[]⟩,⟨151,4,[]⟩,⟨159,2,[]⟩,⟨162,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩]
def batchB045 : List Choice := [⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB006) (HAppend.hAppend batchB025 batchB045)))⟩
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB025 : batchB025.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB045 : batchB045.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB006) (Sparse.both passB025 passB045)))
end NOTTKernel.R03639

namespace NOTTKernel.R03639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03639
