import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003061136250,[],[[303240337467300000,0,6,7],[507970461612900000,0,7,8],[93843423376700000,4,1,2],[1102354166400000,4,7,8],[46921711688350000000,26,8,20,177],[3401262500000000,1,0],[3401262500000000,1,1],[3401262500000000,1,2],[3401262500000000,1,3],[3401262500000000,1,4],[3401262500000000,1,5],[3401262500000000,1,6],[3401262500000000,1,7],[3401262500000000,1,8]]⟩
def wire : List Int := (([9,4,-10662378113057,27,0,0,0,1009813382232,0,0,1,1,1,1077791268201,0,1,0,-67977885969,2,1,1,2721009997,0,1,0,1007092372235,3,2,1,70698895966,0,2,2,-135955771938,1,2014184744470,5,2,1,1947567363500,0,1,1,-1739552190598,7,3,1,940474991265] ++ ([0,2,5,3021277116705,3,-2609328285897,9,2,1,1077451141951,0,1,1,680252500,11,3,1,70358769716,0,2,9,3021277116705,3,1020378750,13,3,1,1947227237250,0,2,9,-2609328285897,5,1020378750,15,4,1,940134865015,0,3,13,4028369488940,11,-3479104381196,7,1360505000,23,4] ++ [1,940134865015,0,1,7,1360505000,31,5,1,940597252599,0,2,23,-2311937920,15,-2311937920,39,4,1,940134865015,0,1,7,1360505000,47,5,1,939794738765,0,2,39,1700631250,15,1700631250,55,5,1,940597252599,0,2,39,-2311937920,23,-2311937920,63,6,1,941059640183])) ++ ([0,3,55,-2774325504,47,-7589408508,31,-2774325504,95,6,1,940257126349,0,1,31,2040757500,127,7,1,940719513933,0,2,95,-3236713088,63,2380883750,159,6,1,928431070852,0,1,31,3105400465155,191,7,1,928893458436,0,2,159,-3236713088,63,3117566646902,223,7,1,928090944602] ++ ([0,2,159,2380883750,95,85163272229,255,8,1,928553332186,0,3,223,-3699100672,191,2721010000,127,97329453976,311,6,1,12043920413,0,1,55,10651024609245,319,7,1,12506307997,0,2,311,-3236713088,63,11579577941431,383,8,1,12166181747,0,2,319,2721010000,127,12508131273617,447,8] ++ [1,340126250,0,2,319,3129732828649,191,7428426657488,511,9,1,0,0,3,447,3061136250,383,109495635723,255,8356979989674])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,311,319,383,447,511],27,511,-10662378113057,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1009813382232,0,5831225578662,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩] (HAppend.hAppend [⟨1,1077791268201,0,6974273722835,[(0, -67977885969)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩] [⟨2,2721009997,0,4824133206427,[(0, 1007092372235)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,70698895966,0,4960088978365,[(2, -135955771938),(1, 2014184744470)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1947567363500,0,11460810602516,[(1, -1739552190598)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,940474991265,0,8439533485811,[(5, 3021277116705),(3, -2609328285897)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1077451141951,0,7980345716320,[(1, 680252500)],[9,11,13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,70358769716,0,4959068599615,[(9, 3021277116705),(3, 1020378750)],[11,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1947227237250,0,12466542469751,[(9, -2609328285897),(5, 1020378750)],[13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,940134865015,0,8438172980811,[(13, 4028369488940),(11, -3479104381196),(7, 1360505000)],[15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,940134865015,0,8438172980811,[(7, 1360505000)],[23,31,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,940597252599,0,8440484918731,[(23, -2311937920),(15, -2311937920)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,940134865015,0,8450801550142,[(7, 1360505000)],[39,47,55,63,127,191,255,311,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,939794738765,0,8449100918892,[(39, 1700631250),(15, 1700631250)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,940597252599,0,8453916001896,[(39, -2311937920),(23, -2311937920)],[55,63,127,191,255,311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,941059640183,0,8456690327400,[(55, -2774325504),(47, -7589408508),(31, -2774325504)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,940257126349,0,8438444161231,[(31, 2040757500)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,940719513933,0,8454309443650,[(95, -3236713088),(63, 2380883750)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,928431070852,0,7428251080650,[(31, 3105400465155)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,928893458436,0,7431487793738,[(159, -3236713088),(63, 3117566646902)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,928090944602,0,8353280889002,[(159, 2380883750),(95, 85163272229)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,928553332186,0,8356979989674,[(223, -3699100672),(191, 2721010000),(127, 97329453976)],[255,511]⟩])) (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨22,12043920413,0,108979932635,[(55, 10651024609245)],[311,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,12506307997,0,112216645723,[(311, -3236713088),(63, 11579577941431)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,12166181747,0,109495635723,[(319, 2721010000),(127, 12508131273617)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,340126250,0,3061136250,[(319, 3129732828649),(191, 7428426657488)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 3061136250),(383, 109495635723),(255, 8356979989674)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,311,319,383,447]⟩
def initial : Sparse.Cells := [(26, 246, 80877201259814),(25, 73, 102567258342695),(24, 73, 72995178385199),(23, 34, 13780370607928),(22, 6, -2448961766108),(21, 100, -938599878789509),(20, 22, -206392972354666),(19, 39, -307332668081331),(18, 11, -86609500643115),(17, 39, -428694826233792),(16, 11, -120746457427320),(15, 28, -307979429707504),(14, 6, -66355109421578),(13, 11, -120724767498950),(12, 3, -33170618897029),(11, 11, -120768905759820),(10, 3, -33170618897029),(9, 8, -87572855545671),(8, 2, -25807891843297),(7, 3, -26213770639637),(6, 1, -10729675746526),(5, 3, -33174700412029),(4, 1, -12469908189624),(3, 2, -18507412767316),(2, 1, -9655285740822),(1, 1, -10730355999026),(0, 1, -10662378113057)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,94,[]⟩]
def batchB001 : List Choice := [⟨2,105,[]⟩]
def batchB002 : List Choice := [⟨3,66,[]⟩,⟨5,12,[]⟩]
def batchB004 : List Choice := [⟨7,30,[]⟩,⟨9,22,[]⟩,⟨11,24,[]⟩,⟨13,7,[]⟩]
def batchB008 : List Choice := [⟨15,10,[]⟩,⟨23,10,[]⟩,⟨31,8,[]⟩,⟨39,7,[]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,4,[]⟩,⟨127,2,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨311,6,[1,2,3]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 22, 133838666481875131410792931672216976553215360052010832087347676101136185668834469337565559956686465241343977030162155190646320351554935089111122484309005183616096508997903922367882042651168370554543121136016583905039881305178612697155435141077262939893481391241710829046578526318100568929741272891682708544093320073120720804216652195698643248025303979107837852007149472184317433259163109810331423211288072608226157141208477516868246955446978150094720993692419945092872727801856658863952149347479203280568370718160927848715821374744957266619172773809956339561321639982128545683767988499894452026181400122898378920876975082999620515612170289272181237869563444669149189794165307931024166918943709371477940024743121407854242693388277974805719822717460376840535860385210401080773903421702170)] 17 24434581321676646862411754390605222753467171298642761730)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 22, 133838666481875131410792931672216976553215360052010832087347676101136185668834469337565559956686465241343977030162155190646320351554935089111122484309005183616096508997903922367882042651168370554543121136016583905039881305178612697155435141077262939893481391241710829046578526318100568929741272891682708544093320073120720804216652195698643248025303979107837852007149472184317433259163109810331423211288072608226157141208477516868246955446978150094720993692419945092872727801856658863952149347479203280568370718160927848715821374744957266619172773809956339561321639982128545683767988499894452026181400122898378920876975082999620515612170289272181237869563444669149189794165307931024166918943709371477940024743121407854242693388277974805719822717460376840535860385210401080773903421702170)] 9 78952390410708036377112590383)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 105 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 9 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R01209

namespace NOTTKernel.R01209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01209
