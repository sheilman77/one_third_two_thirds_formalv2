import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,31,191],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005244922521,[],[[428550289741100000,0,5,6],[388322168154300000,0,6,7],[9156377105230000,7,4,5],[5528185556600000000,1,8],[363401924032000000000,5,5,8],[5827691690000000,1,0],[5827691690000000,1,1],[5827691690000000,1,2],[5827691690000000,1,3],[5827691690000000,1,4],[5827691690000000,1,5],[5827691690000000,1,6],[5827691690000000,1,7]]⟩
def wire : List Int := (([9,2,-8175379154022,30,0,0,0,557480709011,0,0,1,1,0,556897939842,0,1,0,582769169,2,1,1,1147881616825,0,1,0,-590400907814,3,2,1,1147298847656,0,2,2,1165538338,1,-1180801815628,5,2,1,556315170673,0,1,1,1165538338,7,3,1,1146716078487] ++ ([0,2,5,-1771202723442,3,1748307507,9,2,1,556315170673,0,1,1,1165538338,11,3,1,1146716078487,0,2,9,-1771202723442,3,1748307507,13,3,1,555732401504,0,2,9,1748307507,5,1748307507,15,4,1,1146133309318,0,3,13,-2361603631256,11,2331076676,7,2331076676,23,4] ++ [1,2913845845,0,1,7,4575208930568,31,5,1,2331076676,0,2,23,2913845845,15,5719011163210,34,2,1,1336132710115,0,1,2,-376502186580,35,3,1,1335549940946,0,2,34,1748307507,3,-564753279870,39,4,1,1334967171777,0,2,35,2331076676,7,-753004373160,43,4,1,1334967171777])) ++ (([0,2,35,2331076676,11,-753004373160,47,5,1,1334384402608,0,3,43,2913845845,39,2913845845,15,-941255466450,55,5,1,191164939135,0,2,39,5719011163210,23,-941255466450,63,6,1,190582169966,0,3,55,3496615014,47,6862813395852,31,-1129506559740,77,4,1,555149632335,0,1,13,4287833974087] ++ [79,5,1,1145550540149,0,2,77,-2952004539070,15,4288416743256,95,6,1,1748307507,0,2,79,6862813395852,31,4288999512425,111,6,1,1333801633439,0,2,79,-1129506559740,47,3496615014,127,7,1,189999400797,0,3,111,8006615628494,95,-1317757653030,63,4079384183,159,6,1,1748307507,0,1]) ++ ([31,3886718296557,191,7,1,189999400797,0,2,159,-1317757653030,63,3887301065726,223,7,1,1165538338,0,2,159,4289582281594,95,4079384183,255,8,1,189416631628,0,3,223,-1506008746320,191,4662153352,127,4662153352,447,8,1,582769169,0,1,191,1515333053024,511,9,1,0,0,2] ++ [447,5244922521,255,1704749684652])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,159,191,223,255,447,511],30,511,-8175379154022,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,557480709011,0,3392653022925,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,556897939842,0,3392070253756,[(0, 582769169)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,159,191,223,255,447,511]⟩] [⟨2,1147881616825,0,5165021284705,[(0, -590400907814)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,1147298847656,0,5163855746367,[(2, 1165538338),(1, -1180801815628)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,556315170673,0,3390904715418,[(1, 1165538338)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1146716078487,0,5162107438860,[(5, -1771202723442),(3, 1748307507)],[7,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,556315170673,0,3943140501908,[(1, 1165538338)],[9,11,13,15,31,43,47,63,77,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1146716078487,0,6305326902333,[(9, -1771202723442),(3, 1748307507)],[11,15,31,43,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,555732401504,0,3941392194401,[(9, 1748307507),(5, 1748307507)],[13,15,31,47,63,77,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1146133309318,0,6302995825657,[(13, -2361603631256),(11, 2331076676),(7, 2331076676)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2913845845,0,586898508292,[(7, 4575208930568)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2331076676,0,583984662447,[(23, 2913845845),(15, 5719011163210)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,1336132710115,0,7440078384594,[(2, -376502186580)],[34,35,39,43,47,55,63,111,127,191,255,447,511]⟩] [⟨13,1335549940946,0,7438330077087,[(34, 1748307507),(3, -564753279870)],[35,39,43,47,55,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1334967171777,0,7435999000411,[(35, 2331076676),(7, -753004373160)],[39,47,55,63,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1334967171777,0,8579218463884,[(35, 2331076676),(11, -753004373160)],[43,47,63,111,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,1334384402608,0,8576304618039,[(43, 2913845845),(39, 2913845845),(15, -941255466450)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,191164939135,0,1716987837201,[(39, 5719011163210),(23, -941255466450)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,190582169966,0,1713491222187,[(55, 3496615014),(47, 6862813395852),(31, -1129506559740)],[63,127,191,255,447,511]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,555149632335,0,4113629179297,[(13, 4287833974087)],[77,79,95,111,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,1145550540149,0,7065633718367,[(77, -2952004539070),(15, 4288416743256)],[79,95,111,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1748307507,0,202820322515,[(79, 6862813395852),(31, 4288999512425)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1333801633439,0,9716027466498,[(79, -1129506559740),(47, 3496615014)],[111,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,189999400797,0,1709411838004,[(111, 8006615628494),(95, -1317757653030),(63, 4079384183)],[127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1748307507,0,202820322515,[(31, 3886718296557)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,189999400797,0,1520577975545,[(159, -1317757653030),(63, 3887301065726)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1165538338,0,198740938332,[(159, 4289582281594),(95, 4079384183)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,189416631628,0,1704749684652,[(223, -1506008746320),(191, 4662153352),(127, 4662153352)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨28,582769169,0,5244922521,[(191, 1515333053024)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 5244922521),(255, 1704749684652)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(29, 225, 123243654222671),(28, 51, 50765152636359),(27, 174, -224415434591707),(26, 32, 57788889957811),(25, 51, -26516833067865),(24, 11, -2997276020192),(23, 91, -208157237375397),(22, 30, -269844799203150),(21, 21, 13515093812626),(20, 10, -56540857500250),(19, 2, -7768097129842),(18, 40, -164516265493383),(17, 9, -41549445100310),(16, 20, -202078808405780),(15, 6, -58703822793002),(14, 6, -58703822793002),(13, 3, -28390253224628),(12, 1, -9142282248416),(11, 11, -45751177282319),(10, 3, -14335922887218),(9, 8, -77176085238316),(8, 2, -16343765078016),(7, 3, -28061549678922),(6, 1, -8173630846515),(5, 3, -28061549678922),(4, 1, -8173630846515),(3, 2, -18120212723979),(2, 1, -8765780061836),(1, 1, -8174796384853),(0, 1, -8175379154022)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,91,[]⟩]
def batchB001 : List Choice := [⟨3,79,[]⟩]
def batchB002 : List Choice := [⟨5,104,[]⟩]
def batchB003 : List Choice := [⟨7,60,[]⟩]
def batchB004 : List Choice := [⟨9,47,[]⟩,⟨11,19,[]⟩,⟨13,24,[]⟩]
def batchB007 : List Choice := [⟨15,16,[]⟩]
def batchB008 : List Choice := [⟨23,85,[59,60,68,73,75,79]⟩]
def batchB009 : List Choice := [⟨31,18,[]⟩,⟨34,14,[]⟩,⟨35,13,[]⟩,⟨39,11,[]⟩,⟨43,7,[]⟩,⟨47,6,[]⟩,⟨55,17,[1,9,16]⟩]
def batchB016 : List Choice := [⟨63,6,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨159,1,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB007) (HAppend.hAppend batchB008 (HAppend.hAppend batchB009 batchB016))))⟩
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 21, 32863340272408536944152628650714251062842792441061215164628504852975133966049448439430567101988907705326385830175420343149832349518256150272751705934563082548043282779345149629578847505871567964797646646785907699358400132442056972566603764199513574323347954523795570096076365846899326962751809248002306598724377500383406682036237371911298197470183159932070490473950464541178856783740657250721684900931753035549527143914681188357383094551476126691738580620027466572013164173962569471743959560707083959713652950984026359152240074968553146381656388031717829575461802860516907691206613463986339270858916881651035700230529233137091553234677929908802077734438962937186008163707648382600927655197280386817845706907664883600467066909)] 10 39948022688047399734827875842053)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 7, 3858231346068467364166369238901228601354207909417780976980492843507777588821740108837482097267074382230414897920181664699343744315799009402412622769274113201013209618251938561895984489900864637420180032288502210095678556623884150114326856380445)] 3 532805687),(Sparse.frame 127 [(4503599627370496, 21, 32863340272408536944152628650714251062842792441061215164628504852975133966049448439430567101988907705326385830175420343149832349518256150272751705934563082548043282779345149629578847505871567964797646646785907699358400132442056972566603764199513574323347954523795570096076365846899326962751809248002306598724377500383406682036237371911298197470183159932070490473950464541178856783740657250721684900931753035549527143914681188357383094551476126691738580620027466572013164173962569471743959560707083959713652950984026359152240074968553146381656388031717829575461802860516907691206613463986339270858916881651035700230529233137091553234677929908802077734438962937186008163707648382600927655197280386817845706907664883600467066909)] 1 63)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 104 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB007) (Sparse.both passB008 (Sparse.both passB009 passB016))))
end NOTTKernel.R03720

namespace NOTTKernel.R03720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,31,191],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03720
