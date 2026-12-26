import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028873275336,[],[[49349227273920000,7,4,5],[1827421977251000000000,5,5,8],[6507727260800000,26,7,20000,163707],[155375037507050000000,26,8,20,177],[32081417040000000,1,0],[32081417040000000,1,1],[32081417040000000,1,2],[32081417040000000,1,3],[32081417040000000,1,4],[32081417040000000,1,5],[32081417040000000,1,6],[32081417040000000,1,7],[32081417040000000,1,8]]⟩
def wire : List Int := (([9,4,-27106306679967,29,0,0,0,3266528570692,0,0,1,1,1,3263320428988,0,1,0,3208141704,2,1,1,3263320428988,0,1,0,3208141704,3,2,1,6314109308429,0,2,2,-6101577758882,1,-6101577758882,5,2,1,3260112287284,0,1,1,6416283408,7,3,1,6310901166725] ++ ([0,2,5,-9152366638323,3,9624425112,9,2,1,3260112287284,0,1,1,6416283408,11,3,1,6310901166725,0,2,9,-9152366638323,3,9624425112,13,3,1,3256904145580,0,2,9,9624425112,5,9624425112,15,4,1,6307693025021,0,3,13,-12203155517764,11,12832566816,7,12832566816,23,4] ++ [1,146195253736,0,1,7,24658823651956,31,5,1,142987112032,0,2,23,16040708520,15,30823529564945,35,3,1,7590979939615,0,1,3,-3830611893558,39,4,1,7587771797911,0,2,35,12832566816,7,-5107482524744,43,4,1,7587771797911,0,2,35,12832566816,11,-5107482524744,47,5,1,7584563656207])) ++ ([0,3,43,16040708520,39,16040708520,15,-6384353155930,55,5,1,1423065884922,0,2,39,30823529564945,23,-6384353155930,63,6,1,1419857743218,0,3,55,19248850224,47,36988235477934,31,-7661223787116,95,6,1,139778970328,0,1,31,19248850224,127,7,1,1416649601514,0,2,95,-8938094418302,63,22456991928] ++ ([159,6,1,9624425112,0,1,31,800176121520,191,7,1,1286495056298,0,2,159,-8938094418302,63,933538808440,223,7,1,6416283408,0,2,159,22456991928,95,933538808440,255,8,1,1283286914594,0,3,223,-10214965049488,191,25665133632,127,1066901495360,303,6,1,6301276741613,0,1,47,7699721487564] ++ [319,7,1,136570828624,0,2,303,43152941390923,63,8983008402158,383,8,1,133362686920,0,2,319,25665133632,127,10266295316752,447,8,1,3208141704,0,2,319,1066901495360,191,10266295316752,511,9,1,0,0,3,447,28873275336,383,1200264182280,255,11549582231346])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,303,319,383,447,511],29,511,-27106306679967,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3266528570692,0,17689372442571,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend [⟨1,3263320428988,0,17686164300867,[(0, 3208141704)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩] [⟨2,3263320428988,0,20740161322012,[(0, 3208141704)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,6314109308429,0,26841739080894,[(2, -6101577758882),(1, -6101577758882)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3260112287284,0,17679748017459,[(1, 6416283408)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6310901166725,0,26832114655782,[(5, -9152366638323),(3, 9624425112)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3260112287284,0,20787248767599,[(1, 6416283408)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6310901166725,0,32993612427067,[(9, -9152366638323),(3, 9624425112)],[11,15,31,43,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3256904145580,0,20777624342487,[(9, 9624425112),(5, 9624425112)],[13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6307693025021,0,32980779860251,[(13, -12203155517764),(11, 12832566816),(7, 12832566816)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,146195253736,0,2173291003826,[(7, 24658823651956)],[23,31,55,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,142987112032,0,2157250295306,[(23, 16040708520),(15, 30823529564945)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,7590979939615,0,40934394154839,[(3, -3830611893558)],[35,39,43,47,55,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7587771797911,0,40921561588023,[(35, 12832566816),(7, -5107482524744)],[39,47,55,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7587771797911,0,47083059359308,[(35, 12832566816),(11, -5107482524744)],[43,47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7584563656207,0,47067018650788,[(43, 16040708520),(39, 16040708520),(15, -6384353155930)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1423065884922,0,10098032023078,[(39, 30823529564945),(23, -6384353155930)],[55,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1419857743218,0,10078783172854,[(55, 19248850224),(47, 36988235477934),(31, -7661223787116)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,139778970328,0,2268155990298,[(31, 19248850224)],[95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1416649601514,0,11466559499032,[(95, -8938094418302),(63, 22456991928)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,9624425112,0,1357074173786,[(31, 800176121520)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1286495056298,0,10295168592088,[(159, -8938094418302),(63, 933538808440)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,6416283408,0,1334617181858,[(159, 22456991928),(95, 933538808440)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1283286914594,0,11549582231346,[(223, -10214965049488),(191, 25665133632),(127, 1066901495360)],[255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨24,6301276741613,0,44248716161619,[(47, 7699721487564)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,136570828624,0,1095774770696,[(303, 43152941390923),(63, 8983008402158)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,133362686920,0,1200264182280,[(319, 25665133632),(127, 10266295316752)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,3208141704,0,28873275336,[(319, 1066901495360),(191, 10266295316752)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 28873275336),(383, 1200264182280),(255, 11549582231346)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(28, 324, 1009699182940386),(27, 103, 382581448951836),(26, 103, 283013221861596),(25, 55, 240456990751695),(24, 18, -580114190873194),(23, 118, -1145347349306322),(22, 22, -112086490716492),(21, 48, -409337299248755),(20, 11, -57006122268142),(19, 48, -451637526443955),(18, 11, -65596322252398),(17, 37, -288553074291571),(16, 8, -85704604783691),(15, 18, -718709177649346),(14, 5, -192006511459250),(13, 5, -192006511459250),(12, 2, -74070576381406),(11, 11, -65808059604862),(10, 3, -28662681681376),(9, 8, -283781736568606),(8, 2, -54174115659486),(7, 3, -102639152637244),(6, 1, -27096682254855),(5, 3, -102639152637244),(4, 1, -27096682254855),(3, 2, -66409352594290),(2, 1, -27103098538263),(1, 1, -27103098538263),(0, 1, -27106306679967)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,60,[]⟩]
def batchB001 : List Choice := [⟨2,49,[]⟩]
def batchB002 : List Choice := [⟨3,48,[]⟩]
def batchB003 : List Choice := [⟨5,64,[]⟩]
def batchB004 : List Choice := [⟨7,62,[]⟩,⟨9,16,[]⟩,⟨11,14,[]⟩]
def batchB007 : List Choice := [⟨13,22,[]⟩,⟨15,15,[]⟩]
def batchB009 : List Choice := [⟨23,63,[]⟩,⟨31,20,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩]
def batchB018 : List Choice := [⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB007) (HAppend.hAppend batchB009 batchB018)))⟩
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB007) (Sparse.both passB009 passB018)))
end NOTTKernel.R00954

namespace NOTTKernel.R00954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00954
