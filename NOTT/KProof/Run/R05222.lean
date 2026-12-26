import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,223],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008550907785,[],[[68461873008300000,3,5,6,5],[46576906349590000,7,6,7],[29982714757880000000,1,8],[1660369260035000000000,5,7,8],[9501008650000000,1,0],[9501008650000000,1,1],[9501008650000000,1,2],[9501008650000000,1,3],[9501008650000000,1,4],[9501008650000000,1,5],[9501008650000000,1,6],[9501008650000000,1,7]]⟩
def wire : List Int := (([9,2,-29252595961483,28,0,0,0,3005872282706,0,0,1,1,0,3004922181841,0,1,0,950100865,2,1,1,3004922181841,0,1,0,950100865,3,2,1,3067641622874,0,2,2,-125438882066,1,-125438882066,5,2,1,3003972080976,0,1,1,1900201730,7,3,1,3066691522009] ++ ([0,2,5,-188158323099,3,2850302595,9,2,1,3003972080976,0,1,1,1900201730,11,3,1,3066691522009,0,2,9,-188158323099,3,2850302595,13,3,1,3003021980111,0,2,9,2850302595,5,2850302595,15,4,1,3065741421144,0,3,13,-250877764132,11,3800403460,7,3800403460,23,4] ++ [1,5883779688499,0,1,7,-11268352665960,31,5,1,5882829587634,0,2,23,4750504325,15,-14085440832450,35,3,1,2318403250029,0,1,3,2247715118535,39,4,1,2317453149164,0,2,35,3800403460,7,2996953491380,43,4,1,2317453149164,0,2,35,3800403460,11,2996953491380,47,5,1,2316503048299])) ++ ([0,3,43,4750504325,39,4750504325,15,3746191864225,55,5,1,5134541315654,0,2,39,-14085440832450,23,3746191864225,63,6,1,5133591214789,0,3,55,5700605190,47,-16902528998940,31,4495430237070,95,6,1,751138574574,0,1,31,30790146078360,127,7,1,1900201729,0,2,95,5244668609915,63,35921837091420] ++ ([151,5,1,7219781702523,0,1,23,-6680010070120,159,6,1,7218831601658,0,2,151,5700605190,31,-8016012084144,183,6,1,6470543329678,0,2,151,4495430237070,55,-8016012084144,191,7,1,6469593228813,0,3,183,6650706055,159,5244668609915,63,-9352014098168,223,7,1,2087140588598,0,2,159,35921837091420] ++ [95,-9352014098168,255,8,1,1337902215753,0,3,223,5993906982760,191,41053528104480,127,-10688016112192,479,8,1,749238372845,0,1,223,10703217726024,511,9,1,0,0,2,479,6743145355605,255,12041119941777])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479,511],28,511,-29252595961483,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3005872282706,0,22504189167184,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,3004922181841,0,22503239066319,[(0, 950100865)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] [⟨2,3004922181841,0,22503239066319,[(0, 950100865)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,3067641622874,0,22628677948385,[(2, -125438882066),(1, -125438882066)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3003972080976,0,23054450223873,[(1, 1900201730)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3066691522009,0,23306278088870,[(5, -188158323099),(3, 2850302595)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3003972080976,0,23054450223873,[(1, 1900201730)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3066691522009,0,23306278088870,[(9, -188158323099),(3, 2850302595)],[11,15,31,43,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3003021980111,0,23051599921278,[(9, 2850302595),(5, 2850302595)],[13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3065741421144,0,23302477685410,[(13, -250877764132),(11, 3800403460),(7, 3800403460)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5883779688499,0,37392669022185,[(7, -11268352665960)],[23,31,55,63,95,127,151,159,183,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5882829587634,0,37387918517860,[(23, 4750504325),(15, -14085440832450)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2318403250029,0,20380962829850,[(3, 2247715118535)],[35,39,43,47,55,63,127,183,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2317453149164,0,20377162426390,[(35, 3800403460),(7, 2996953491380)],[39,47,55,63,127,183,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2317453149164,0,20377162426390,[(35, 3800403460),(11, 2996953491380)],[43,47,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,2316503048299,0,20372411922065,[(43, 4750504325),(39, 4750504325),(15, 3746191864225)],[47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,5134541315654,0,37280641526195,[(39, -14085440832450),(23, 3746191864225)],[55,63,127,183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,5133591214789,0,37274940921005,[(55, 5700605190),(47, -16902528998940),(31, 4495430237070)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,751138574574,0,6597772439500,[(31, 30790146078360)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1900201729,0,1353103829585,[(95, 5244668609915),(63, 35921837091420)],[127,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,7219781702523,0,53373900778239,[(23, -6680010070120)],[151,159,183,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,7218831601658,0,53368200173049,[(151, 5700605190),(31, -8016012084144)],[159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,6470543329678,0,53101298752312,[(151, 4495430237070),(55, -8016012084144)],[183,191,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,6469593228813,0,53094648046257,[(183, 6650706055),(159, 5244668609915),(63, -9352014098168)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2087140588598,0,17446363081629,[(159, 35921837091420),(95, -9352014098168)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1337902215753,0,12041119941777,[(223, 5993906982760),(191, 41053528104480),(127, -10688016112192)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨26,749238372845,0,6743145355605,[(223, 10703217726024)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 6743145355605),(255, 12041119941777)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,479]⟩
def initial : Sparse.Cells := [(27, 160, 133148875277907),(26, 25, -163897269070007),(25, 135, -1497083681682106),(24, 25, -431477712220607),(23, 62, -2991627509937599),(22, 11, -507299977291370),(21, 14, -700196687731509),(20, 3, -142031461070405),(19, 48, -256120103185444),(18, 11, -131314588689130),(17, 37, -1511604841587919),(16, 8, -314626710259023),(15, 18, -472221751246176),(14, 5, -133446650829403),(13, 5, -133446650829403),(12, 2, -54258739248298),(11, 11, -470006195551090),(10, 3, -121991430860045),(9, 8, -235345489544420),(8, 2, -58493790712586),(7, 3, -88186372862165),(6, 1, -29249745658888),(5, 3, -88186372862165),(4, 1, -29249745658888),(3, 2, -58754169485368),(2, 1, -29251645860618),(1, 1, -29251645860618),(0, 1, -29252595961483)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩,⟨9,12,[]⟩,⟨11,10,[]⟩]
def batchB006 : List Choice := [⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R05222

namespace NOTTKernel.R05222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05222

namespace NOTTKernel.R05222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05222

namespace NOTTKernel.R05222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05222

namespace NOTTKernel.R05222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05222

namespace NOTTKernel.R05222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05222

namespace NOTTKernel.R05222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R05222

namespace NOTTKernel.R05222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,223],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05222
