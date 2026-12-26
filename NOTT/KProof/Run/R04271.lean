import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014042224904,[],[[77863924898100000,3,3,4,3],[44009747548350000,7,4,5],[4211665194610000000,1,6],[27720406155360000000,1,7],[1630689417413000000000,5,5,7],[17552781130000000,1,0],[17552781130000000,1,1],[17552781130000000,1,2],[17552781130000000,1,3],[17552781130000000,1,4],[17552781130000000,1,5]]⟩
def wire : List Int := (([8,2,-27708404351977,29,0,0,0,3203738803673,0,0,1,1,0,3274396975716,0,1,0,-70658172043,2,1,1,3201983525560,0,1,0,1755278113,3,2,1,5997193390331,0,2,2,-5590419729542,1,-5445592829230,5,2,1,3272641697603,0,1,1,3510556226,7,3,1,5995438112218] ++ ([0,2,5,-8168389243845,3,5265834339,9,2,1,2421588998467,0,1,1,1705615954498,11,3,1,5144385413082,0,2,9,-8168389243845,3,2558423931747,13,3,1,2419833720354,0,2,9,5265834339,5,2558423931747,15,4,1,5142630134969,0,3,13,-10891185658460,11,7021112452,7,3411231908996,23,4] ++ [1,1277485052937,0,1,7,18871812237124,31,5,1,424677075688,0,2,23,4264039886245,15,23589765296405,35,3,1,7135034032227,0,1,3,-3413521925688,39,4,1,7133278754114,0,2,35,7021112452,7,-4551362567584,43,4,1,6282226054978,0,2,35,3411231908996,11,-4551362567584,47,5,1,6280470776865])) ++ ([0,3,43,8776390565,39,4264039886245,15,-5689203209480,55,5,1,2415325694833,0,2,39,23589765296405,23,-5689203209480,63,6,1,1562517717584,0,3,55,5116847863494,47,28307718355686,31,-6827043851376,73,3,1,2000422479006,0,1,9,1263499558383,75,4,1,4723218893621,0,2,73,-10891185658460,11,1684666077844] ++ ([77,4,1,1998667200893,0,2,73,7021112452,13,1684666077844,79,5,1,4721463615508,0,3,77,-13613982073075,75,8776390565,15,2105832597305,95,6,1,3510556227,0,2,79,28307718355686,31,2526999116766,107,5,1,5861059535517,0,2,75,-5689203209480,43,2105832597305,111,6,1,5859304257404,0,3] ++ [107,10531668678,79,-6827043851376,47,2526999116766,127,7,1,1141351198123,0,3,111,33025671414967,95,-7964884493272,63,2948165636227,183,6,1,1273974496710,0,1,55,6848107188738,191,7,1,421166519461,0,2,183,5969655840743,63,7989458386861,255,8,1,0,0,2,191,3369332155688,127,9130809584984])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,183,191,255],29,255,-27708404351977,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3203738803673,0,18031727463217,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,183,191,255]⟩] (HAppend.hAppend [⟨1,3274396975716,0,18102385635260,[(0, -70658172043)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,183,191,255]⟩] [⟨2,3201983525560,0,21243622436644,[(0, 1755278113)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,5997193390331,0,26834042166186,[(2, -5590419729542),(1, -5445592829230)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3272641697603,0,18660387088002,[(1, 3510556226)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5995438112218,0,26828776331847,[(5, -8168389243845),(3, 5265834339)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2421588998467,0,16396769680762,[(1, 1705615954498)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5144385413082,0,27289710617335,[(9, -8168389243845),(3, 2558423931747)],[11,15,31,43,47,63,75,79,95,107,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2419833720354,0,16391503846423,[(9, 5265834339),(5, 2558423931747)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5142630134969,0,27282689504883,[(13, -10891185658460),(11, 7021112452),(7, 3411231908996)],[15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1277485052937,0,7956964094723,[(7, 18871812237124)],[23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,424677075688,0,3692924208478,[(23, 4264039886245),(15, 23589765296405)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,7135034032227,0,39783881594026,[(3, -3413521925688)],[35,39,43,47,55,63,107,111,127,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7133278754114,0,39776860481574,[(35, 7021112452),(7, -4551362567584)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6282226054978,0,39675285288800,[(35, 3411231908996),(11, -4551362567584)],[43,47,63,107,111,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6280470776865,0,39666508898235,[(43, 8776390565),(39, 4264039886245),(15, -5689203209480)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2415325694833,0,16187095185169,[(39, 23589765296405),(23, -5689203209480)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1562517717584,0,11358790542549,[(55, 5116847863494),(47, 28307718355686),(31, -6827043851376)],[63,127,191,255]⟩] (List.replicate 9 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2000422479006,0,15866682486775,[(9, 1263499558383)],[73,75,77,79,95,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4723218893621,0,29482419837963,[(73, -10891185658460),(11, 1684666077844)],[75,79,95,107,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,1998667200893,0,15859661374323,[(73, 7021112452),(13, 1684666077844)],[77,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4721463615508,0,29473643447398,[(77, -13613982073075),(75, 8776390565),(15, 2105832597305)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3510556227,0,1165925091712,[(79, 28307718355686),(31, 2526999116766)],[95,127,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5861059535517,0,42167012668629,[(75, -5689203209480),(43, 2105832597305)],[107,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,5859304257404,0,42156480999951,[(107, 10531668678),(79, -6827043851376),(47, 2526999116766)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1141351198123,0,9130809584984,[(111, 33025671414967),(95, -7964884493272),(63, 2948165636227)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨26,1273974496710,0,9338987996431,[(55, 6848107188738)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,421166519461,0,3369332155688,[(183, 5969655840743),(63, 7989458386861)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(191, 3369332155688),(127, 9130809584984)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,183,191]⟩
def initial : Sparse.Cells := [(28, 150, 191850661813487),(27, 45, -150856143240227),(26, 8, -79617569810253),(25, 105, -767648148375566),(24, 42, -1505396547115924),(23, 9, -314348600393312),(22, 26, -136719151933808),(21, 15, -483887695765302),(20, 3, -72718902514229),(19, 4, -126293846542596),(18, 1, -24809947011139),(17, 37, -414605780469775),(16, 8, -134402427320157),(15, 18, -650335362306560),(14, 5, -175827103999321),(13, 5, -189443947185497),(12, 2, -73348768008032),(11, 11, -105244221788222),(10, 3, -45839696988245),(9, 8, -260914766829952),(8, 2, -51285308771230),(7, 3, -95646712106529),(6, 1, -26073446569522),(5, 3, -102455133699617),(4, 1, -27775551967794),(3, 2, -66521724156656),(2, 1, -27706649073864),(1, 1, -27779062524020),(0, 1, -27708404351977)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,14,[]⟩,⟨5,16,[]⟩,⟨7,11,[]⟩,⟨9,16,[]⟩,⟨11,8,[]⟩,⟨13,8,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R04271

namespace NOTTKernel.R04271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04271

namespace NOTTKernel.R04271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04271

namespace NOTTKernel.R04271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04271

namespace NOTTKernel.R04271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04271

namespace NOTTKernel.R04271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04271

namespace NOTTKernel.R04271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R04271

namespace NOTTKernel.R04271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04271
