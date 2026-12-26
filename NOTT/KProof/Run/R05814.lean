import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,9,141],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027789808591,[],[[222950532085400000,4,6,7],[592778476918000000000,5,3,7],[38994651232160000000,1,8],[1021688312753000000000,5,7,8],[2259650522770000,12,5,7],[30877565100000000,1,0],[30877565100000000,1,1],[30877565100000000,1,2],[30877565100000000,1,3],[30877565100000000,1,4],[30877565100000000,1,5],[30877565100000000,1,6],[30877565100000000,1,7]]⟩
def wire : List Int := ((([9,6,-36592638989083,36,0,0,0,3924167175294,0,0,1,1,0,4513857895702,0,1,0,-589690720408,2,1,1,3921079418784,0,1,0,3087756510,3,2,1,4510770139192,0,2,2,-1179381440816,1,6175513020,5,2,1,4510770139192,0,1,1,6175513020,7,3,1,4507682382682] ++ [0,2,5,9263269530,3,9263269530,9,2,1,4509209485468,0,1,1,9296820468,11,3,1,4506121728958,0,2,9,9263269530,3,13945230702,13,3,1,4506121728958,0,2,9,9263269530,5,13945230702,15,4,1,4503033972448,0,3,13,12351026040,11,12351026040,7,18593640936,23,4]) ++ ([1,4666902613531,0,1,7,-636880923396,31,5,1,4662254203297,0,2,23,23242051170,15,-796101154245,39,4,1,2244944103402,0,1,7,9050953117120,47,5,1,2240295693168,0,2,39,23242051170,15,11313691396400,55,5,1,2404164334251,0,2,39,-796101154245,23,11313691396400,63,6,1,2399515924017] ++ [0,3,55,27890461404,47,-955321385094,31,13576429675680,87,5,1,2272001548809,0,1,23,11974505323610,95,6,1,2267353138575,0,2,87,27890461404,31,14369406388332,119,6,1,9263269529,0,2,87,13576429675680,55,14369406388332,127,7,1,4614859295,0,3,119,32538871638,95,15839167954960,63,16764307453054])) ++ (([137,3,1,7382371436636,0,1,9,-8619485853504,139,4,1,7379283680126,0,2,137,12351026040,11,-11492647804672,141,4,1,7379283680126,0,2,137,12351026040,13,-11492647804672,143,5,1,7376195923616,0,3,141,15438782550,139,15438782550,15,-14365809755840,159,6,1,7535416154465,0,2,143,-955321385094] ++ [31,-17238971707008,175,6,1,5113457644336,0,2,143,13576429675680,47,-17238971707008,191,7,1,5272677875185,0,3,175,-1114541615943,159,15839167954960,63,-20112133658176,223,7,1,5140515089743,0,2,159,16764307453054,95,-20112133658176,255,8,1,2877776810463,0,3,223,18101906234240,191,19159208517776,127,-22985295609344,397,5]) ++ ([1,4501506869663,0,1,141,14388884052315,399,6,1,4498419113153,0,2,397,18526539060,143,17266660862778,415,7,1,4657639344002,0,2,399,-1114541615943,159,20144437673241,431,7,1,2235680833873,0,2,399,15839167954960,175,20144437673241,447,8,1,2394901064722,0,3,431,-1273761846792,415,18101906234240,191,23022214483704] ++ [479,8,1,2262738279280,0,2,415,19159208517776,223,23022214483704,511,9,1,0,0,3,479,20364644513520,447,21554109582498,255,25899991294167])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,397,399,415,431,447,479,511],36,511,-36592638989083,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3924167175294,0,24404462492892,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩] [⟨1,4513857895702,0,25586931690218,[(0, -589690720408)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,3921079418784,0,24401374736382,[(0, 3087756510)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨3,4510770139192,0,25580756177198,[(2, -1179381440816),(1, 6175513020)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4510770139192,0,25580756177198,[(1, 6175513020)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4507682382682,0,25571492907668,[(5, 9263269530),(3, 9263269530)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4509209485468,0,30058987444753,[(1, 9296820468)],[9,11,13,15,31,47,63,95,127,137,139,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4506121728958,0,30049724175223,[(9, 9263269530),(3, 13945230702)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4506121728958,0,30049724175223,[(9, 9263269530),(5, 13945230702)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4503033972448,0,30037373149183,[(13, 12351026040),(11, 12351026040),(7, 18593640936)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4666902613531,0,28498169555751,[(7, -636880923396)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4662254203297,0,33123270028115,[(23, 23242051170),(15, -796101154245)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2244944103402,0,16520539790548,[(7, 9050953117120)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,2240295693168,0,18723681752783,[(39, 23242051170),(15, 11313691396400)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2404164334251,0,17316640944793,[(39, -796101154245),(23, 11313691396400)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2399515924017,0,19679003137877,[(55, 27890461404),(47, -955321385094),(31, 13576429675680)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2272001548809,0,16523664232141,[(23, 11974505323610)],[87,95,119,127,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,2267353138575,0,18753863639783,[(87, 27890461404),(31, 14369406388332)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,9263269529,0,2947234556461,[(87, 13576429675680),(55, 14369406388332)],[119,127,255,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4614859295,0,2914695684823,[(119, 32538871638),(95, 15839167954960),(63, 16764307453054)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨20,7382371436636,0,50539277308081,[(9, -8619485853504)],[137,139,141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,7379283680126,0,53401615335994,[(137, 12351026040),(11, -11492647804672)],[139,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,7379283680126,0,50526926282041,[(137, 12351026040),(13, -11492647804672)],[141,143,159,175,191,223,255,397,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,7376195923616,0,53386176553444,[(141, 15438782550),(139, 15438782550),(15, -14365809755840)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,7535416154465,0,59668290704537,[(143, -955321385094),(31, -17238971707008)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5113457644336,0,40424785408947,[(143, 13576429675680),(47, -17238971707008)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨26,5272677875185,0,44576324066202,[(175, -1114541615943),(159, 15839167954960),(63, -20112133658176)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,5140515089743,0,43386858997224,[(159, 16764307453054),(95, -20112133658176)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨28,2877776810463,0,25899991294167,[(223, 18101906234240),(191, 19159208517776),(127, -22985295609344)],[255,511]⟩] (List.replicate 141 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,4501506869663,0,36138042229726,[(141, 14388884052315)],[397,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨30,4498419113153,0,36119515690666,[(397, 18526539060),(143, 17266660862778)],[399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,4657639344002,0,39523853031296,[(399, -1114541615943),(159, 20144437673241)],[415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨32,2235680833873,0,20280347735706,[(399, 15839167954960),(175, 20144437673241)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,2394901064722,0,21554109582498,[(431, -1273761846792),(415, 18101906234240),(191, 23022214483704)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,2262738279280,0,20364644513520,[(415, 19159208517776),(223, 23022214483704)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,0,0,0,[(479, 20364644513520),(447, 21554109582498),(255, 25899991294167)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,397,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(35, 423, 1214897050553143),(34, 84, -1248783712739039),(33, 168, -3001623801499927),(32, 44, -807998903455973),(31, 44, -1457083784170545),(30, 18, -589501082651657),(29, 3, -99924789754148),(28, 171, -4295314495505792),(27, 40, -1555593682698798),(26, 80, -3318756625617441),(25, 26, -1027358223497862),(24, 26, -1371276331936180),(23, 15, -748631785456359),(22, 3, -143091441911093),(21, 4, -192339077158452),(20, 1, -45792518742527),(19, 51, -505527041904689),(18, 9, -118526765907912),(17, 14, -338619473327558),(16, 3, -78080578057099),(15, 28, -739822612568913),(14, 6, -167391915207845),(13, 11, -292744194399615),(12, 3, -84940591906381),(11, 11, -418686036926323),(10, 3, -114004094027929),(9, 8, -298382859817944),(8, 2, -74325978585262),(7, 3, -112080966027949),(6, 1, -37173032889023),(5, 3, -112093451257741),(4, 1, -37176154196471),(3, 2, -74945086869860),(2, 1, -36589551232573),(1, 1, -37182329709491),(0, 1, -36592638989083)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,85,[]⟩]
def batchB001 : List Choice := [⟨3,74,[]⟩]
def batchB002 : List Choice := [⟨5,81,[]⟩]
def batchB003 : List Choice := [⟨7,63,[]⟩,⟨9,14,[]⟩,⟨11,12,[]⟩]
def batchB006 : List Choice := [⟨13,12,[]⟩,⟨15,11,[]⟩,⟨23,34,[]⟩,⟨31,6,[]⟩,⟨39,27,[]⟩]
def batchB011 : List Choice := [⟨47,8,[]⟩,⟨55,14,[]⟩,⟨63,4,[]⟩,⟨87,14,[]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨137,0,[]⟩,⟨139,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨397,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB011)))⟩
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB011)))
end NOTTKernel.R05814

namespace NOTTKernel.R05814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,9,141],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05814
