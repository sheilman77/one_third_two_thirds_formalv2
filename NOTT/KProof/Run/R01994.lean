import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,5,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031525265951,[],[[104297229141200000,4,4,5],[38702500920340000,7,5,6],[22634404741750000000,1,7],[1610750276103000000000,5,6,7],[1216527524519000,13,3,5,6],[39406582440000000,1,0],[39406582440000000,1,1],[39406582440000000,1,2],[39406582440000000,1,3],[39406582440000000,1,4],[39406582440000000,1,5],[39406582440000000,1,6]]⟩
def wire : List Int := (([8,2,-17978597143375,31,0,0,0,2291025081880,0,0,1,1,0,2287084423636,0,1,0,3940658244,2,1,1,2363012806451,0,1,0,-71987724571,3,2,1,2359072148207,0,2,2,7881316488,1,-143975449142,5,2,1,4855844701871,0,1,1,-5137520556470,7,3,1,5003760809257] ++ ([0,2,5,-443748322158,3,-7934065983150,9,2,1,1066616240873,0,1,1,2440936365526,11,3,1,1138603965444,0,2,9,-215963173713,3,3661404548289,13,3,1,3635376519108,0,2,9,-7706280834705,5,3661404548289,15,4,1,3783292626494,0,3,13,-591664429544,11,-10578754644200,7,4881872731052,18,2] ++ [1,1240171473981,0,1,2,2245682664940,19,3,1,1236230815737,0,2,18,11821974732,3,3368523997410,23,4,1,3880919476787,0,2,19,-10578754644200,7,4491365329880,27,4,1,15762632974,0,2,19,4881872731052,11,4491365329880,31,5,1,2660451294024,0,3,27,-13223443305250,23,6102340913815,15,5614206662350])) ++ (([39,4,1,2351190831721,0,1,7,10610279910144,47,5,1,1130722648958,0,2,39,6102340913815,15,13262849887680,55,5,1,1228349499251,0,2,39,5614206662350,23,13262849887680,63,6,1,7881316488,0,3,55,7322809096578,47,6737047994820,31,15915419865216,69,3,1,5500653583455,0,1,5,-1934426644752] ++ [71,4,1,5648569690841,0,2,69,-591664429544,7,-2579235526336,77,4,1,4280185400692,0,2,69,4881872731052,13,-2579235526336,79,5,1,4428101508078,0,3,77,-739580536930,71,6102340913815,15,-3224044407920,87,5,1,4525728358371,0,2,71,5614206662350,23,-3224044407920,95,6,1,3305260175608,0,3]) ++ ([87,7322809096578,79,6737047994820,31,-3868853289504,103,5,1,2995999713305,0,2,71,13262849887680,39,-3224044407920,111,6,1,1775531530542,0,3,103,7322809096578,79,15915419865216,47,-3868853289504,119,6,1,1873158380835,0,3,103,6737047994820,87,15915419865216,55,-3868853289504,127,7,1,652690198072,0,4,119,8543277279341] ++ [111,7859889327290,95,18567989842752,63,-4513662171088,223,7,1,2652569977536,0,1,95,4568831386504,255,8,1,0,0,2,223,21220559820288,127,5221521584576])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255],31,255,-17978597143375,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2291025081880,0,10120115153391,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,2287084423636,0,10116174495147,[(0, 3940658244)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] [⟨2,2363012806451,0,10539213344178,[(0, -71987724571)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2359072148207,0,11552605851623,[(2, 7881316488),(1, -143975449142)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4855844701871,0,23713779910109,[(1, -5137520556470)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5003760809257,0,24157528232267,[(5, -443748322158),(3, -7934065983150)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1066616240873,0,7675238129621,[(1, 2440936365526)],[9,11,13,15,27,31,47,63,77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1138603965444,0,7891201303334,[(9, -215963173713),(3, 3661404548289)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3635376519108,0,20116092866444,[(9, -7706280834705),(5, 3661404548289)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3783292626494,0,20707757295988,[(13, -591664429544),(11, -10578754644200),(7, 4881872731052)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1240171473981,0,8293530679238,[(2, 2245682664940)],[18,19,23,27,31,55,63,87,95,119,127,223,255]⟩] [⟨11,1236230815737,0,8281708704506,[(18, 11821974732),(3, 3368523997410)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3880919476787,0,21293518397746,[(19, -10578754644200),(7, 4491365329880)],[23,31,55,63,87,95,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,15762632974,0,3399835973454,[(19, 4881872731052),(11, 4491365329880)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2660451294024,0,16623279278704,[(27, -13223443305250),(23, 6102340913815),(15, 5614206662350)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2351190831721,0,13547248322123,[(7, 10610279910144)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1130722648958,0,7444907408308,[(39, 6102340913815),(15, 13262849887680)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1228349499251,0,8030668510066,[(39, 5614206662350),(23, 13262849887680)],[55,63,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7881316488,0,707859413488,[(55, 7322809096578),(47, 6737047994820),(31, 15915419865216)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,5500653583455,0,33075405466580,[(5, -1934426644752)],[69,71,77,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,5648569690841,0,33667069896124,[(69, -591664429544),(7, -2579235526336)],[71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4280185400692,0,28257250240152,[(69, 4881872731052),(13, -2579235526336)],[77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,4428101508078,0,28996830777082,[(77, -739580536930),(71, 6102340913815),(15, -3224044407920)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4525728358371,0,29680218729133,[(71, 5614206662350),(23, -3224044407920)],[87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3305260175608,0,23789511427328,[(87, 7322809096578),(79, 6737047994820),(31, -3868853289504)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2995999713305,0,20404220008444,[(71, 13262849887680),(39, -3224044407920)],[103,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1775531530542,0,13081410911866,[(103, 7322809096578),(79, 15915419865216),(47, -3868853289504)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1873158380835,0,13764798863917,[(103, 6737047994820),(87, 15915419865216),(55, -3868853289504)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,652690198072,0,5221521584576,[(119, 8543277279341),(111, 7859889327290),(95, 18567989842752),(63, -4513662171088)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨29,2652569977536,0,21220559820288,[(95, 4568831386504)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(223, 21220559820288),(127, 5221521584576)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(30, 189, 568565659386605),(29, 45, -683827108316685),(28, 144, -454431532388614),(27, 26, -269156297295642),(26, 33, -324101587315834),(25, 7, -109336654269093),(24, 45, -889424520709365),(23, 10, -244913735786750),(22, 15, -361715426729595),(21, 3, -68013975455595),(20, 4, -108961367510695),(19, 1, -25046603686353),(18, 40, -108263740211529),(17, 9, -86399762250163),(16, 11, -100483081786888),(15, 3, -43754553085358),(14, 20, -379702103291020),(13, 6, -61685863218860),(12, 6, -139064928477935),(11, 3, -45217367719185),(10, 1, -15804902203006),(9, 8, -181138350544415),(8, 2, -42690773447622),(7, 3, -44588209682471),(6, 1, -15533720119605),(5, 3, -75585392815790),(4, 1, -23112177041601),(3, 2, -36161335485731),(2, 1, -18050584867946),(1, 1, -17974656485131),(0, 1, -17978597143375)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,31,[]⟩,⟨3,20,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,13,[]⟩,⟨11,8,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨18,15,[]⟩,⟨19,8,[]⟩,⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R01994

namespace NOTTKernel.R01994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01994

namespace NOTTKernel.R01994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01994

namespace NOTTKernel.R01994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01994

namespace NOTTKernel.R01994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01994

namespace NOTTKernel.R01994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01994

namespace NOTTKernel.R01994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R01994

namespace NOTTKernel.R01994
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,5,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01994
