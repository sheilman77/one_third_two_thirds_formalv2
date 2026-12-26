import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,15,7],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001516342249,[],[[518626037225600000,0,4,5],[324491532128900000,0,5,6],[6155933494500000,3,5,6,5],[5481193874930000,7,6,7],[4806990720520000,7,7,8],[47844651196600000,6,8],[1684824720000000,1,0],[1684824720000000,1,1],[1684824720000000,1,2],[1684824720000000,1,3],[1684824720000000,1,4],[1684824720000000,1,5],[1684824720000000,1,6],[1684824720000000,1,7],[1684824720000000,1,8]]⟩
def wire : List Int := ((([9,2,-7677062199776,43,0,0,0,479962854210,0,0,1,1,0,479794371738,0,1,0,168482472,2,1,1,485519389888,0,1,0,-5556535678,3,2,1,485350907416,0,2,2,336964944,1,-11113071356,5,2,1,479625889266,0,1,1,336964944,7,3,1,649155704916] ++ [0,2,5,-508589446950,3,-491414392500,9,2,1,479625889266,0,1,1,336964944,11,3,1,485182424944,0,2,9,-16669607034,3,505447416,13,3,1,479457406794,0,2,9,505447416,5,505447416,15,4,1,785222296206,0,3,13,-1223059557648,11,-1200159485048,7,-544266365160,23,4]) ++ ([1,648987222444,0,1,7,673929888,31,5,1,785053813734,0,2,23,-680332956450,15,842412360,34,2,1,418066554322,0,1,2,5321166043388,35,3,1,417898071850,0,2,34,505447416,3,5388618878954,39,4,1,581702869350,0,2,35,-655219190000,7,5456071714520,43,4,1,417729589378] ++ ([0,2,35,673929888,11,5456071714520,47,5,1,717769460640,0,3,43,-1500199356310,39,-680332956450,15,5523524550086,55,5,1,581534386878,0,2,39,842412360,23,337264177830,63,6,1,717600978168,0,3,55,-816399547740,47,1010894832,31,404717013396,95,6,1,162090204953,0,1,31,6982696973975] ++ [127,7,1,94637369387,0,2,95,472169848962,63,4360745261467,143,5,1,732996374817,0,1,15,261129606945,159,6,1,732827892345,0,2,143,1010894832,31,313355528334,175,6,1,665543539251,0,2,143,5590977385652,47,313355528334,191,7,1,665375056779,0,3,175,1179377304,159,472169848962]))) ++ (([63,365581449723,223,7,1,109864283564,0,2,159,7605660582756,95,365581449723,255,8,1,42411447998,0,3,223,539622684528,191,4983708870248,127,417807371112,263,4,1,606744256918,0,1,7,169645791992,271,5,1,742810848208,0,2,263,-680332956450,15,212057239990,279,5,1,606575774446,0,2] ++ [263,842412360,23,212057239990,287,6,1,742642365736,0,3,279,-816399547740,271,1010894832,31,254468687988,295,5,1,539291421352,0,2,263,5523524550086,39,212057239990,303,6,1,675358012642,0,3,295,-816399547740,271,5590977385652,47,254468687988,311,6,1,539122938880,0,3,295,1010894832,279,404717013396]) ++ ([55,254468687988,319,7,1,675189530170,0,4,311,-952466139030,303,1179377304,287,472169848962,63,296880135986,351,7,1,119678756955,0,2,287,7605660582756,95,296880135986,383,8,1,52225921389,0,3,351,539622684528,319,4983708870248,127,339291583984,399,6,1,690584926819,0,2,271,313355528334,143,254468687988] ++ ([415,7,1,690416444347,0,3,399,1179377304,287,365581449723,159,296880135986,431,7,1,623132091253,0,3,399,5658430221218,303,365581449723,175,296880135986,447,8,1,622963608781,0,4,431,1347859776,415,539622684528,319,417807371112,191,339291583984,479,8,1,67452835566,0,3,415,8228624191537,351,417807371112] ++ [223,339291583984,511,9,1,0,0,4,479,607075520094,447,5606672479029,383,470033292501,255,381703031982]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,263,271,279,287,295,303,311,319,351,383,399,415,431,447,479,511],43,511,-7677062199776,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,479962854210,0,4173710225005,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,263,271,279,287,295,303,311,319,351,383,399,415,431,447,479,511]⟩] [⟨1,479794371738,0,4173541742533,[(0, 168482472)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,263,271,279,287,295,303,311,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,485519389888,0,4190716796983,[(0, -5556535678)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,263,271,279,287,295,303,311,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨3,485350907416,0,4190379832039,[(2, 336964944),(1, -11113071356)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,263,271,279,287,295,303,311,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,479625889266,0,4173204777589,[(1, 336964944)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,263,271,279,287,295,303,311,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,649155704916,0,4681794224539,[(5, -508589446950),(3, -491414392500)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,263,271,279,287,295,303,311,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,479625889266,0,4343260980085,[(1, 336964944)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,485182424944,0,4365655605269,[(9, -16669607034),(3, 505447416)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,479457406794,0,4342755532669,[(9, 505447416),(5, 505447416)],[13,15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,785222296206,0,5565815090317,[(13, -1223059557648),(11, -1200159485048),(7, -544266365160)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,648987222444,0,4681120294651,[(7, 673929888)],[23,31,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,785053813734,0,5564972677957,[(23, -680332956450),(15, 842412360)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,418066554322,0,3662246580387,[(2, 5321166043388)],[34,35,39,43,47,55,63,127,175,191,255,295,303,311,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨13,417898071850,0,3661741132971,[(34, 505447416),(3, 5388618878954)],[35,39,43,47,55,63,127,175,191,255,295,303,311,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,581702869350,0,4344698529181,[(35, -655219190000),(7, 5456071714520)],[39,47,55,63,127,175,191,255,295,303,311,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,417729589378,0,3661067203083,[(35, 673929888),(11, 5456071714520)],[43,47,63,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,717769460640,0,5161266559393,[(43, -1500199356310),(39, -680332956450),(15, 5523524550086)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,581534386878,0,4343856116821,[(39, 842412360),(23, 337264177830)],[55,63,127,191,255,311,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,717600978168,0,5160255664561,[(55, -816399547740),(47, 1010894832),(31, 404717013396)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,162090204953,0,1271680252056,[(31, 6982696973975)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,94637369387,0,799510403094,[(95, 472169848962),(63, 4360745261467)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,732996374817,0,5838592646024,[(15, 261129606945)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,732827892345,0,5837581751192,[(143, 1010894832),(31, 313355528334)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,665543539251,0,5366591279534,[(143, 5590977385652),(47, 313355528334)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,665375056779,0,5365411902230,[(175, 1179377304),(159, 472169848962),(63, 365581449723)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,109864283564,0,921325716510,[(159, 7605660582756),(95, 365581449723)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨26,42411447998,0,381703031982,[(223, 539622684528),(191, 4983708870248),(127, 417807371112)],[255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,606744256918,0,4906835449475,[(7, 169645791992)],[263,271,279,287,295,303,311,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨28,742810848208,0,5926922906543,[(263, -680332956450),(15, 212057239990)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,606575774446,0,4905993037115,[(263, 842412360),(23, 212057239990)],[279,287,311,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,742642365736,0,5925912011711,[(279, -816399547740),(271, 1010894832),(31, 254468687988)],[287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨31,539291421352,0,4502286918551,[(263, 5523524550086),(39, 212057239990)],[295,303,311,319,383,431,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,675358012642,0,5454921540053,[(295, -816399547740),(271, 5590977385652),(47, 254468687988)],[303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,539122938880,0,4501276023719,[(295, 1010894832),(279, 404717013396),(55, 254468687988)],[311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,675189530170,0,5453742162749,[(311, -952466139030),(303, 1179377304),(287, 472169848962),(63, 296880135986)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,119678756955,0,1009655977029,[(287, 7605660582756),(95, 296880135986)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨36,52225921389,0,470033292501,[(351, 539622684528),(319, 4983708870248),(127, 339291583984)],[383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨37,690584926819,0,6147474540861,[(271, 313355528334),(143, 254468687988)],[399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨38,690416444347,0,6146295163557,[(399, 1179377304),(287, 365581449723),(159, 296880135986)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨39,623132091253,0,5608020338805,[(399, 5658430221218),(303, 365581449723),(175, 296880135986)],[431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨40,622963608781,0,5606672479029,[(431, 1347859776),(415, 539622684528),(319, 417807371112),(191, 339291583984)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨41,67452835566,0,607075520094,[(415, 8228624191537),(351, 417807371112),(223, 339291583984)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨42,0,0,0,[(479, 607075520094),(447, 5606672479029),(383, 470033292501),(255, 381703031982)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,263,271,279,287,295,303,311,319,351,383,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(42, 897, 341310257895516),(41, 135, -57667725030355),(40, 372, -1795719563382960),(39, 87, -244735112890838),(38, 66, -546682185438468),(37, 19, -158066703631836),(36, 222, -89192053430296),(35, 39, -46392816607517),(34, 132, -687277949232860),(33, 24, -107084462493650),(32, 40, -129302951451964),(31, 9, -23276113093138),(30, 28, -242223892966950),(29, 6, -47926868964270),(28, 11, -95006133959954),(27, 3, -24029326167504),(26, 168, -52221257980549),(25, 30, -34155154618700),(24, 87, -437425617593546),(23, 28, -87811533806708),(22, 19, -162291000184436),(21, 8, -68543229987460),(20, 51, -51720013942431),(19, 11, -20393101453581),(18, 40, -210950591286112),(17, 9, -40609098761998),(16, 20, -70263233471144),(15, 6, -13646265136420),(14, 6, -17089704015832),(13, 3, -6953998045912),(12, 1, -2361452692066),(11, 11, -97202768167306),(10, 3, -24536241753816),(9, 8, -70632266843020),(8, 2, -15352102609888),(7, 3, -23062504023732),(6, 1, -7676556752360),(5, 3, -24538263543480),(4, 1, -7676556752360),(3, 2, -15370288559170),(2, 1, -7682618735454),(1, 1, -7676893717304),(0, 1, -7677062199776)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,84,[]⟩]
def batchB001 : List Choice := [⟨3,68,[]⟩]
def batchB002 : List Choice := [⟨5,69,[]⟩]
def batchB003 : List Choice := [⟨7,40,[]⟩,⟨9,49,[]⟩]
def batchB005 : List Choice := [⟨11,27,[]⟩,⟨13,27,[]⟩,⟨15,17,[]⟩,⟨23,15,[]⟩]
def batchB009 : List Choice := [⟨31,7,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,8,[]⟩,⟨127,1,[]⟩,⟨143,4,[]⟩,⟨159,2,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨263,10,[]⟩,⟨271,4,[]⟩,⟨279,4,[]⟩,⟨287,2,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,1,[]⟩,⟨383,0,[]⟩,⟨399,2,[]⟩,⟨415,1,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB009)))⟩
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB009)))
end NOTTKernel.R03999

namespace NOTTKernel.R03999
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,15,7],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03999
