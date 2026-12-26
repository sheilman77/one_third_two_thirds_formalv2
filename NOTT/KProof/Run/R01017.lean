import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005025801424,[],[[221123871756500000,0,4,5],[462793665036800000,0,5,6],[39137945924400000,4,1,2],[3893052107310000,7,4,5],[36288703461100000,4,5,6],[9921600178330000,7,6,7],[102509290964800000,6,7],[6282251780000000,1,0],[6282251780000000,1,1],[6282251780000000,1,2],[6282251780000000,1,3],[6282251780000000,1,4],[6282251780000000,1,5],[6282251780000000,1,6],[6282251780000000,1,7]]⟩
def wire : List Int := ((([8,3,-11518729229611,44,0,0,0,1058611135701,0,0,1,1,1,1428410348186,0,1,0,-369799212485,2,1,1,638111026647,0,1,0,420500109054,3,2,1,1007910239132,0,2,2,-739598424970,1,841000218108,5,2,1,1790669157620,0,1,1,-724517618868,7,3,1,1493349034813] ++ [0,2,5,891960368421,3,-1456316387043,9,2,1,1454200299128,0,1,1,-51579901884,11,3,1,1033700190074,0,2,9,1261500327162,3,-77369852826,13,3,1,1816459108562,0,2,9,-1086776428302,5,-77369852826,15,4,1,1519138985755,0,3,13,1189280491228,11,-1941755182724,7,-103159803768,23,4]) ++ ([1,1006653788777,0,1,7,1946780984144,31,5,1,1032443739719,0,2,23,-128949754710,15,2433476230180,39,4,1,1492720809636,0,1,7,2213751618273,47,5,1,1518510760578,0,2,39,-128949754710,15,2214379843450,55,5,1,1006025563600,0,2,39,2433476230180,23,3141125885,63,6,1,1031815514542] ++ ([0,3,55,-154739705652,47,2920171476216,31,3769351062,73,3,1,551279542176,0,1,9,7336698921224,75,4,1,130779433122,0,2,73,1682000436216,11,8239619678176,77,4,1,913538351610,0,2,73,-1449035237736,13,8239619678176,79,5,1,616218228803,0,3,77,1486600614035,75,-2427193978405,15,9142540435128] ++ [95,6,1,129522982767,0,2,79,2920171476216,31,10045461192080,111,6,1,615590003626,0,2,79,2215008068627,47,5417524541712,127,7,1,128894757590,0,3,111,3406866722252,95,4397576239,63,6320445298664,129,2,1,1299515590596,0,1,1,257789515180,131,3,1,879015481542,0,2,129,1261500327162]))) ++ (([3,386684272770,133,3,1,1661774400030,0,2,129,-1086776428302,5,386684272770,135,4,1,1364454277223,0,3,133,1189280491228,131,-1941755182724,7,515579030360,137,3,1,1325305541538,0,2,129,-77369852826,9,386684272770,139,4,1,904805432484,0,3,137,1682000436216,131,-103159803768,11,515579030360,141,4] ++ [1,1687564350972,0,3,137,-1449035237736,133,-103159803768,13,515579030360,143,5,1,1390244228165,0,4,141,1486600614035,139,-2427193978405,135,-128949754710,15,644473787950,151,5,1,877759031187,0,2,135,2433476230180,23,644473787950,159,6,1,903548982129,0,3,151,-154739705652,143,2920171476216,31,773368545540,167,5]) ++ ([1,1363826052046,0,2,135,2214379843450,39,644473787950,175,6,1,1389616002988,0,3,167,-154739705652,143,2215008068627,47,773368545540,183,6,1,877130806010,0,3,167,2920171476216,151,3769351062,55,773368545540,191,7,1,902920756952,0,4,183,-180529656594,175,3406866722252,159,4397576239,63,902263303130,201,4] ++ ([1,422384784586,0,2,137,8239619678176,73,515579030360,203,5,1,1884675532,0,3,201,2102500545270,139,9142540435128,75,644473787950,205,5,1,784643594020,0,3,201,-1811294047170,141,9142540435128,77,644473787950,207,6,1,487323471213,0,4,205,1783920736842,203,-2912632774086,143,10045461192080,79,773368545540,223,7] ++ [1,628225177,0,3,207,3406866722252,159,10948381949032,95,902263303130,239,7,1,486695246036,0,3,207,2215636293804,175,6320445298664,111,902263303130,255,8,1,0,0,4,239,3893561968288,223,5025801416,191,7223366055616,127,1031158060720]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,129,131,133,135,137,139,141,143,151,159,167,175,183,191,201,203,205,207,223,239,255],44,255,-11518729229611,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1058611135701,0,7371371060802,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,129,131,133,135,137,139,141,143,151,159,167,175,183,191,201,203,205,207,223,239,255]⟩] [⟨1,1428410348186,0,8531469594826,[(0, -369799212485)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,129,131,133,135,137,139,141,143,151,159,167,175,183,191,201,203,205,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,638111026647,0,6950870951748,[(0, 420500109054)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] (HAppend.hAppend [⟨3,1007910239132,0,7690469376718,[(2, -739598424970),(1, 841000218108)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1790669157620,0,10038746132182,[(1, -724517618868)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,133,135,141,143,151,159,167,175,183,191,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1493349034813,0,9146785763761,[(5, 891960368421),(3, -1456316387043)],[7,15,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1454200299128,0,9108594085064,[(1, -51579901884)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,137,139,141,143,159,175,191,201,203,205,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1033700190074,0,7847093757902,[(9, 1261500327162),(3, -77369852826)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1816459108562,0,10978129431854,[(9, -1086776428302),(5, -77369852826)],[13,15,31,47,63,77,79,95,111,127,141,143,159,175,191,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1519138985755,0,9788848940626,[(13, 1189280491228),(11, -1941755182724),(7, -103159803768)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1006653788777,0,7200004779617,[(7, 1946780984144)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1032443739719,0,7355372710446,[(23, -128949754710),(15, 2433476230180)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1492720809636,0,9630339883912,[(7, 2213751618273)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1518510760578,0,9855549324684,[(39, -128949754710),(15, 2214379843450)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1006025563600,0,7196863653732,[(39, 2433476230180),(23, 3141125885)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1031815514542,0,7351603359384,[(55, -154739705652),(47, 2920171476216),(31, 3769351062)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,551279542176,0,2825733973748,[(9, 7336698921224)],[73,75,77,79,95,111,127,201,203,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,130779433122,0,1143733537532,[(73, 1682000436216),(11, 8239619678176)],[75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,913538351610,0,5314061194797,[(73, -1449035237736),(13, 8239619678176)],[77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,616218228803,0,3827460580762,[(77, 1486600614035),(75, -2427193978405),(15, 9142540435128)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,129522982767,0,907289104546,[(79, 2920171476216),(31, 10045461192080)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,615590003626,0,4438024782972,[(79, 2215008068627),(47, 5417524541712)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,128894757590,0,1031158060720,[(111, 3406866722252),(95, 4397576239),(63, 6320445298664)],[127,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,1299515590596,0,8799827124702,[(1, 257789515180)],[129,131,133,135,137,139,141,143,151,159,167,175,183,191,201,203,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨24,879015481542,0,7538326797540,[(129, 1261500327162),(3, 386684272770)],[131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1661774400030,0,10669362471492,[(129, -1086776428302),(5, 386684272770)],[133,135,141,143,151,159,167,175,183,191,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨26,1364454277223,0,9480081980264,[(133, 1189280491228),(131, -1941755182724),(7, 515579030360)],[135,143,151,159,167,175,183,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,1325305541538,0,9402741565882,[(129, -77369852826),(9, 386684272770)],[137,139,141,143,159,175,191,201,203,205,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,904805432484,0,7720741129666,[(137, 1682000436216),(131, -103159803768),(11, 515579030360)],[139,143,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨29,1687564350972,0,11634535722106,[(137, -1449035237736),(133, -103159803768),(13, 515579030360)],[141,143,159,175,191,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨30,1390244228165,0,10147935108071,[(141, 1486600614035),(139, -2427193978405),(135, -128949754710),(15, 644473787950)],[143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,877759031187,0,7046605750084,[(135, 2433476230180),(23, 644473787950)],[151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨32,903548982129,0,7227763631855,[(151, -154739705652),(143, 2920171476216),(31, 773368545540)],[159,191,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,1363826052046,0,9963007875238,[(135, 2214379843450),(39, 644473787950)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,1389616002988,0,10214007266952,[(167, -154739705652),(143, 2215008068627),(47, 773368545540)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨35,877130806010,0,7042836399022,[(167, 2920171476216),(151, 3769351062),(55, 773368545540)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨36,902920756952,0,7223366055616,[(183, -180529656594),(175, 3406866722252),(159, 4397576239),(63, 902263303130)],[191,255]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨37,422384784586,0,2601760294852,[(137, 8239619678176),(73, 515579030360)],[201,203,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨38,1884675532,0,499259749582,[(201, 2102500545270),(139, 9142540435128),(75, 644473787950)],[203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨39,784643594020,0,5195813260510,[(201, -1811294047170),(141, 9142540435128),(77, 644473787950)],[205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨40,487323471213,0,3411892523668,[(205, 1783920736842),(203, -2912632774086),(143, 10045461192080),(79, 773368545540)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨41,628225177,0,5025801416,[(207, 3406866722252),(159, 10948381949032),(95, 902263303130)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨42,486695246036,0,3893561968288,[(207, 2215636293804),(175, 6320445298664),(111, 902263303130)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨43,0,0,0,[(239, 3893561968288),(223, 5025801416),(191, 7223366055616),(127, 1031158060720)],[255]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,129,131,133,135,137,139,141,143,151,159,167,175,183,191,201,203,205,207,223,239]⟩
def initial : Sparse.Cells := [(43, 540, 267702382204677),(42, 150, -294254117280374),(41, 150, 117662413456930),(40, 72, -210562711926682),(39, 12, -50801790746824),(38, 15, -25625860676817),(37, 3, -10870123886996),(36, 160, -1292296186215418),(35, 28, -233638286927683),(34, 52, -513864546202728),(33, 11, -108073503947796),(32, 52, -490805925592152),(31, 11, -107121644756343),(30, 30, -364785309263434),(29, 6, -75995942702724),(28, 8, -84860203614458),(27, 2, -23261532850952),(26, 8, -96844144677921),(25, 2, -24943877143412),(24, 3, -32481225823729),(23, 1, -11630738926916),(22, 80, -86429106968221),(21, 26, -81474673716760),(20, 26, -19038060257424),(19, 15, -60031672415921),(18, 3, -15290505990212),(17, 4, -11921253443997),(16, 1, -4603409422756),(15, 28, -251581713117395),(14, 6, -55246698596842),(13, 11, -114260892289076),(12, 3, -30877819381325),(11, 11, -113309033097623),(10, 3, -31678731283712),(9, 8, -100711262391221),(8, 2, -25717300686072),(7, 3, -33718703491985),(6, 1, -11940108343980),(5, 3, -37519074236144),(4, 1, -12613046060964),(3, 2, -22885355769515),(2, 1, -11098229120557),(1, 1, -11888528442096),(0, 1, -11518729229611)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩,⟨2,48,[]⟩]
def batchB002 : List Choice := [⟨3,26,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,22,[]⟩,⟨11,12,[]⟩]
def batchB007 : List Choice := [⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,10,[]⟩,⟨31,6,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,6,[3]⟩,⟨63,2,[]⟩,⟨73,12,[]⟩,⟨75,4,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨129,14,[]⟩]
def batchB023 : List Choice := [⟨131,9,[]⟩,⟨133,8,[]⟩,⟨135,6,[]⟩,⟨137,7,[]⟩,⟨139,4,[]⟩,⟨141,3,[]⟩,⟨143,2,[]⟩,⟨151,4,[]⟩,⟨159,2,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,2,[]⟩,⟨191,0,[]⟩,⟨201,4,[]⟩,⟨203,1,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB007 batchB023))⟩
end NOTTKernel.R01017

namespace NOTTKernel.R01017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01017

namespace NOTTKernel.R01017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01017

namespace NOTTKernel.R01017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01017

namespace NOTTKernel.R01017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01017

namespace NOTTKernel.R01017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01017

namespace NOTTKernel.R01017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01017

namespace NOTTKernel.R01017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01017

namespace NOTTKernel.R01017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB007 passB023))
end NOTTKernel.R01017

namespace NOTTKernel.R01017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01017
