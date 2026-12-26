import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,23,151],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036498573720,[],[[136190402983700000,3,3,4,3],[86700224818000000,4,5,6],[38855468609910000,7,6,7],[28934442253410000000,1,8],[996158032731000000000,5,7,8],[40553970800000000,1,0],[40553970800000000,1,1],[40553970800000000,1,2],[40553970800000000,1,3],[40553970800000000,1,4],[40553970800000000,1,5],[40553970800000000,1,6],[40553970800000000,1,7]]⟩
def wire : List Int := ((([9,5,-27933135269048,36,0,0,0,2925887401977,0,0,1,1,0,3048489079672,0,1,0,-122601677695,2,1,0,2921832004897,0,1,0,4055397080,3,2,0,3044433682592,0,2,2,-245203355390,1,8110794160,5,2,1,3044433682592,0,1,1,8110794160,7,3,1,3103496049180] ++ [0,2,5,-177187099764,3,-177187099764,9,2,1,1555872577981,0,1,1,2985233003382,11,3,1,1551817180901,0,2,9,12166191240,3,4477849505073,13,3,1,1551817180901,0,2,9,12166191240,5,4477849505073,15,4,1,1610879547489,0,3,13,-236249466352,11,-236249466352,7,5970466006764,23,4]) ++ ([1,6486373150636,0,1,7,-13531508405824,31,5,1,4993756648945,0,2,23,7463082508455,15,-16914385507280,39,4,1,2169320640253,0,1,7,3736701635708,47,5,1,676704138562,0,2,39,7463082508455,15,4670877044635,55,5,1,5552197741709,0,2,39,-16914385507280,23,4670877044635,63,6,1,4059581240018] ++ [0,3,55,8955699010146,47,-20297262608736,31,5605052453562,87,5,1,2434902704779,0,1,23,20257352229285,95,6,1,942286203088,0,2,87,8955699010146,31,24308822675142,119,6,1,1500727295852,0,2,87,5605052453562,55,24308822675142,127,7,1,8110794161,0,3,119,10448315511837,95,6539227862489,63,28360293120999])) ++ (([151,5,1,8375548549085,0,1,23,-9445876992245,159,6,1,6882932047394,0,2,151,8955699010146,31,-11335052390694,183,6,1,7441373140158,0,2,151,5605052453562,55,-11335052390694,191,7,1,5948756638467,0,3,183,10448315511837,159,6539227862489,63,-13224227789143,215,6,1,4324078103228,0,2,151,24308822675142] ++ [87,-11335052390694,223,7,1,2831461601537,0,3,215,10448315511837,159,28360293120999,95,-13224227789143,247,7,1,3389902694301,0,3,215,6539227862489,183,28360293120999,119,-13224227789143,255,8,1,1897286192610,0,4,247,11940932013528,223,7473403271416,191,32411763566856,127,-15113403187592,407,6,1,6478262356475,0,1,151,11383717155660]) ++ ([415,7,1,4985645854784,0,2,407,10448315511837,159,13281003348270,439,7,1,5544086947548,0,2,407,6539227862489,183,13281003348270,447,8,1,4051470445857,0,3,439,11940932013528,415,7473403271416,191,15178289540880,471,7,1,2426791910618,0,2,407,28360293120999,215,13281003348270,479,8,1,934175408927,0,3] ++ [471,11940932013528,415,32411763566856,223,15178289540880,503,8,1,1492616501691,0,3,471,7473403271416,439,32411763566856,247,15178289540880,511,9,1,0,0,4,503,13433548515219,479,8407578680343,447,36463234012713,255,17075575733490])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,407,415,439,447,471,479,503,511],36,511,-27933135269048,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2925887401977,0,17334628153371,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,407,415,439,447,471,479,503,511]⟩] [⟨1,3048489079672,0,17457229831066,[(0, -122601677695)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,407,415,439,447,471,479,503,511]⟩]) (HAppend.hAppend [⟨2,2921832004897,0,18692476786127,[(0, 4055397080)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,407,415,439,447,471,479,503,511]⟩] [⟨3,3044433682592,0,18937680141517,[(2, -245203355390),(1, 8110794160)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,407,415,439,447,471,479,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3044433682592,0,18937680141517,[(1, 8110794160)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,407,415,439,447,471,479,503,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3103496049180,0,20666546109560,[(5, -177187099764),(3, -177187099764)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,407,415,439,447,471,479,503,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1555872577981,0,14471996827684,[(1, 2985233003382)],[9,11,13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1551817180901,0,14459830636444,[(9, 12166191240),(3, 4477849505073)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1551817180901,0,14459830636444,[(9, 12166191240),(5, 4477849505073)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1610879547489,0,14696080102796,[(13, -236249466352),(11, -236249466352),(7, 5970466006764)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6486373150636,0,37714451647818,[(7, -13531508405824)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255,407,415,439,447,471,479,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4993756648945,0,32810223083529,[(23, 7463082508455),(15, -16914385507280)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2169320640253,0,17488285566616,[(7, 3736701635708)],[39,47,55,63,119,127,183,191,247,255,439,447,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,676704138562,0,10025203058161,[(39, 7463082508455),(15, 4670877044635)],[47,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5552197741709,0,36719310732877,[(39, -16914385507280),(23, 4670877044635)],[55,63,119,127,183,191,247,255,439,447,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4059581240018,0,30322465666897,[(55, 8955699010146),(47, -20297262608736),(31, 5605052453562)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2434902704779,0,17457099418533,[(23, 20257352229285)],[87,95,119,127,215,223,247,255,471,479,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,942286203088,0,8501400408387,[(87, 8955699010146),(31, 24308822675142)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,1500727295852,0,12410488057735,[(87, 5605052453562),(55, 24308822675142)],[119,127,247,255,503,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,8110794161,0,1962172545898,[(119, 10448315511837),(95, 6539227862489),(63, 28360293120999)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,8375548549085,0,57938336717283,[(23, -9445876992245)],[151,159,183,191,215,223,247,255,407,415,439,447,471,479,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6882932047394,0,51946161342222,[(151, 8955699010146),(31, -11335052390694)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,7441373140158,0,56972131177098,[(151, 5605052453562),(55, -11335052390694)],[183,191,247,255,439,447,503,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,5948756638467,0,49487339300346,[(183, 10448315511837),(159, 6539227862489),(63, -13224227789143)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,4324078103228,0,33629514042141,[(151, 24308822675142),(87, -11335052390694)],[215,223,247,255,471,479,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2831461601537,0,23585868221223,[(215, 10448315511837),(159, 28360293120999),(95, -13224227789143)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨26,3389902694301,0,28611838056099,[(215, 6539227862489),(183, 28360293120999),(119, -13224227789143)],[247,255,503,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,1897286192610,0,17075575733490,[(247, 11940932013528),(223, 7473403271416),(191, 32411763566856),(127, -15113403187592)],[255,511]⟩] (List.replicate 151 (default : Site))) (HAppend.hAppend [⟨28,6478262356475,0,48708803814870,[(151, 11383717155660)],[407,415,439,447,471,479,503,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,4985645854784,0,40819342247199,[(407, 10448315511837),(159, 13281003348270)],[415,447,479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨30,5544086947548,0,45845312082075,[(407, 6539227862489),(183, 13281003348270)],[439,447,503,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,4051470445857,0,36463234012713,[(439, 11940932013528),(415, 7473403271416),(191, 15178289540880)],[447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨32,2426791910618,0,20348510693871,[(407, 28360293120999),(215, 13281003348270)],[471,479,503,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,934175408927,0,8407578680343,[(471, 11940932013528),(415, 32411763566856),(223, 15178289540880)],[479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨34,1492616501691,0,13433548515219,[(471, 7473403271416),(439, 32411763566856),(247, 15178289540880)],[503,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨35,0,0,0,[(503, 13433548515219),(479, 8407578680343),(447, 36463234012713),(255, 17075575733490)],[511]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,407,415,439,447,471,479,503]⟩
def initial : Sparse.Cells := [(35, 345, 1334337717876312),(34, 45, -317144618678664),(33, 60, -322362389689025),(32, 9, -134250709640538),(31, 80, -2235886396823518),(30, 12, -421080937208562),(29, 17, -581199907687965),(28, 3, -119582101559043),(27, 160, -2548384119313356),(26, 24, -582293713055700),(25, 34, -781441985508746),(24, 6, -179435507534112),(23, 51, -2278037358288279),(22, 9, -440645549371416),(21, 14, -678896799540213),(20, 3, -153733253026023),(19, 51, -329505521355911),(18, 9, -137672611311810),(17, 14, -197704486151427),(16, 3, -64623565361433),(15, 28, -973800660962025),(14, 6, -235717139361915),(13, 11, -202858336707078),(12, 3, -73590991924692),(11, 11, -427345067246994),(10, 3, -125395622049288),(9, 8, -189023608664831),(8, 2, -48628114399631),(7, 3, -72324548121916),(6, 1, -25070503943361),(5, 3, -84801096831816),(4, 1, -28047626152583),(3, 2, -56221909379941),(2, 1, -27929079871968),(1, 1, -28055736946743),(0, 1, -27933135269048)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,31,[]⟩,⟨7,20,[]⟩]
def batchB002 : List Choice := [⟨9,58,[]⟩,⟨11,25,[]⟩]
def batchB004 : List Choice := [⟨13,25,[]⟩,⟨15,17,[]⟩,⟨23,10,[]⟩,⟨31,6,[]⟩,⟨39,6,[]⟩,⟨47,6,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,10,[]⟩]
def batchB013 : List Choice := [⟨95,4,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩,⟨503,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB013))⟩
end NOTTKernel.R01733

namespace NOTTKernel.R01733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01733

namespace NOTTKernel.R01733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01733

namespace NOTTKernel.R01733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01733

namespace NOTTKernel.R01733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01733

namespace NOTTKernel.R01733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01733

namespace NOTTKernel.R01733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01733

namespace NOTTKernel.R01733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01733

namespace NOTTKernel.R01733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB013))
end NOTTKernel.R01733

namespace NOTTKernel.R01733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,23,151],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01733
