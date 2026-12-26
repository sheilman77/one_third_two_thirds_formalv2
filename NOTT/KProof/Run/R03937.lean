import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,31,31,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010552179960,[],[[72320413621900000,3,3,4,3],[23676355520100000,4,5,6],[274731667952600000,4,6,7],[31463578145270000,7,7,8],[19579097766350000000,1,9],[1189503255888000000000,5,8,9],[10552179960000000,1,0],[10552179960000000,1,1],[10552179960000000,1,2],[10552179960000000,1,3],[10552179960000000,1,4],[10552179960000000,1,5],[10552179960000000,1,6],[10552179960000000,1,7],[10552179960000000,1,8]]⟩
def wire : List Int := ((([10,2,-19774170894926,36,0,0,0,1967406738595,0,0,1,1,0,2033609505268,0,1,0,-66202766673,2,1,1,1983587907418,0,1,0,-16181168823,3,2,1,2049790674091,0,2,2,-132405533346,1,-32362337646,5,2,1,2032554287272,0,1,1,2110435992,7,3,1,2048735456095] ++ [0,2,5,-48543506469,3,3165653988,9,2,1,1242092166385,0,1,1,1583034677766,11,3,1,1258273335208,0,2,9,-48543506469,3,2374552016649,13,3,1,1241036948389,0,2,9,3165653988,5,2374552016649,15,4,1,1257218117212,0,3,13,-64724675292,11,4220871984,7,3166069355532,23,4]) ++ ([1,2988125415407,0,1,7,-3757559837248,31,5,1,4368143221483,0,2,23,-6900089030380,15,-15554625521355,34,2,1,1728532747403,0,1,2,510110320030,35,3,1,1794735514076,0,2,34,-198608300019,3,765165480045,39,4,1,1793680296080,0,2,35,4220871984,7,1020220640060,43,4,1,1003218175193] ++ [0,2,35,3166069355532,11,1020220640060,47,5,1,1002162957197,0,3,43,5276089980,39,3957586694415,15,1275275800075,55,5,1,2733070255392,0,2,39,-4696949796560,23,1275275800075,63,6,1,4113088061468,0,3,55,-8280106836456,47,-18665550625626,31,1530330960090,87,5,1,259276031998,0,1,23,13644246917045])) ++ (([95,6,1,1639293838074,0,2,87,-8280106836456,31,16373096300454,119,6,1,4220871983,0,2,87,1530330960090,55,16373096300454,127,7,1,1384238678059,0,3,119,-9660124642532,95,1785386120105,63,19101945683863,159,6,1,2986014979416,0,1,31,8292769452402,191,7,1,2730959819401,0,2,159,1785386120105] ++ [63,9674897694469,223,7,1,257165596007,0,2,159,19101945683863,95,9674897694469,255,8,1,2110435992,0,3,223,2040441280120,191,21830795067272,127,11057025936536,287,6,1,5134439306238,0,1,31,-4597776508530,319,7,1,4879384146223,0,2,287,1785386120105,63,-5364072593285,351,7,1,2405589922829,0,2]) ++ ([287,19101945683863,95,-5364072593285,383,8,1,2150534762814,0,3,351,2040441280120,319,21830795067272,127,-6130368678040,415,7,1,3752311064171,0,2,287,9674897694469,159,-5364072593285,447,8,1,3497255904156,0,3,415,2040441280120,319,11057025936536,191,-6130368678040,479,8,1,1023461680762,0,3,415,21830795067272,351,11057025936536] ++ [223,-6130368678040,511,9,1,768406520747,0,4,479,2295496440135,447,24559644450681,383,12439154178603,255,-6896664762795,1023,10,1,0,0,1,511,7684065207470])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023],36,1023,-19774170894926,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1967406738595,0,13455898730385,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] [⟨1,2033609505268,0,13554886708089,[(0, -66202766673)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,1983587907418,0,13472079899208,[(0, -16181168823)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] [⟨3,2049790674091,0,13604485432554,[(2, -132405533346),(1, -32362337646)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2032554287272,0,13552776272097,[(1, 2110435992)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2048735456095,0,13601319778566,[(5, -48543506469),(3, 3165653988)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1242092166385,0,13257774663019,[(1, 1583034677766)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1258273335208,0,13306318169488,[(9, -48543506469),(3, 2374552016649)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1241036948389,0,13256485523071,[(9, 3165653988),(5, 2374552016649)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1257218117212,0,13321210198363,[(13, -64724675292),(11, 4220871984),(7, 3166069355532)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2988125415407,0,17358879615814,[(7, -3757559837248)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4368143221483,0,28875835719718,[(23, -6900089030380),(15, -15554625521355)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,1728532747403,0,13666060814538,[(2, 510110320030)],[34,35,39,43,47,55,63,119,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend [⟨13,1794735514076,0,13864669114557,[(34, -198608300019),(3, 765165480045)],[35,39,43,47,55,63,119,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1793680296080,0,13860448242573,[(35, 4220871984),(7, 1020220640060)],[39,47,55,63,119,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,1003218175193,0,12286097529428,[(35, 3166069355532),(11, 1020220640060)],[43,47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1002162957197,0,12280821439448,[(43, 5276089980),(39, 3957586694415),(15, 1275275800075)],[47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,2733070255392,0,18557398039133,[(39, -4696949796560),(23, 1275275800075)],[55,63,119,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4113088061468,0,30946372065074,[(55, -8280106836456),(47, -18665550625626),(31, 1530330960090)],[63,127,191,255,319,383,447,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,259276031998,0,3714632698769,[(23, 13644246917045)],[87,95,119,127,223,255,351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1639293838074,0,12502739419264,[(87, -8280106836456),(31, 16373096300454)],[95,127,223,255,351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,4220871983,0,2184301738679,[(87, 1530330960090),(55, 16373096300454)],[119,127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1384238678059,0,11844426381211,[(119, -9660124642532),(95, 1785386120105),(63, 19101945683863)],[127,255,383,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,2986014979416,0,21929787408658,[(31, 8292769452402)],[159,191,223,255,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,2730959819401,0,22618195511947,[(159, 1785386120105),(63, 9674897694469)],[191,255,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,257165596007,0,2827841724795,[(159, 19101945683863),(95, 9674897694469)],[223,255,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨26,2110435992,0,787400444675,[(223, 2040441280120),(191, 21830795067272),(127, 11057025936536)],[255,511,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,5134439306238,0,40138533268004,[(31, -4597776508530)],[287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨28,4879384146223,0,41954014453345,[(287, 1785386120105),(63, -5364072593285)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,2405589922829,0,21036587584141,[(287, 19101945683863),(95, -5364072593285)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,2150534762814,0,20123219386073,[(351, 2040441280120),(319, 21830795067272),(127, -6130368678040)],[383,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,3752311064171,0,31810356714877,[(287, 9674897694469),(159, -5364072593285)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,3497255904156,0,32243709658151,[(415, 2040441280120),(319, 11057025936536),(191, -6130368678040)],[447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,1023461680762,0,9979561647605,[(415, 21830795067272),(351, 11057025936536),(223, -6130368678040)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,768406520747,0,7684065207470,[(479, 2295496440135),(447, 24559644450681),(383, 12439154178603),(255, -6896664762795)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨35,0,0,0,[(511, 7684065207470)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(35, 480, 600917150806010),(34, 480, -3087434148779590),(33, 72, -669460882137414),(32, 124, -3413971903814416),(31, 22, -622837249653958),(30, 142, -2615885483343948),(29, 25, -501204572512324),(28, 51, -1915319349793403),(27, 11, -406026165668617),(26, 142, -385821032102712),(25, 25, -148862982913516),(24, 51, -1171964532712991),(23, 11, -264230160098365),(22, 66, -959138808721453),(21, 12, -87718225272308),(20, 14, -230202793060210),(19, 3, -30015907781049),(18, 40, -1314369527714541),(17, 9, -209651177075615),(16, 20, -318269393084505),(15, 6, -98537414746556),(14, 6, -114346657164296),(13, 3, -57744012679988),(12, 1, -19280241743719),(11, 11, -355450624074787),(10, 3, -70948648532184),(9, 8, -139364704280623),(8, 2, -35717884538803),(7, 3, -53352272053344),(6, 1, -18257338983833),(5, 3, -59675969020440),(4, 1, -19838263225607),(3, 2, -39795493596340),(2, 1, -19790352063749),(1, 1, -19840373661599),(0, 1, -19774170894926)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,78,[]⟩]
def batchB001 : List Choice := [⟨3,59,[]⟩]
def batchB002 : List Choice := [⟨5,50,[]⟩,⟨7,37,[]⟩]
def batchB004 : List Choice := [⟨9,26,[]⟩,⟨11,18,[]⟩,⟨13,13,[]⟩,⟨15,10,[]⟩,⟨23,18,[]⟩]
def batchB009 : List Choice := [⟨31,6,[]⟩,⟨34,28,[]⟩,⟨35,20,[]⟩,⟨39,11,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,6,[]⟩,⟨63,4,[]⟩]
def batchB017 : List Choice := [⟨87,27,[]⟩,⟨95,10,[]⟩,⟨119,8,[]⟩,⟨127,2,[]⟩,⟨159,6,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB009 batchB017)))⟩
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB009 passB017)))
end NOTTKernel.R03937

namespace NOTTKernel.R03937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,31,31,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03937
