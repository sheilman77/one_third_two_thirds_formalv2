import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007386260192,[],[[502752346357300000,0,6,7],[22727925894520000,7,4,5],[134984197348750000000,25,7,20,173],[9232825240000000,1,0],[9232825240000000,1,1],[9232825240000000,1,2],[9232825240000000,1,3],[9232825240000000,1,4],[9232825240000000,1,5],[9232825240000000,1,6],[9232825240000000,1,7]]⟩
def wire : List Int := (([8,4,-24316053364685,25,0,0,0,2707070207166,0,0,1,1,1,2706146924642,0,1,0,923282524,2,1,1,2706146924642,0,1,0,923282524,3,2,1,2705223642118,0,2,2,1846565048,1,1846565048,5,2,1,2705223642118,0,1,1,1846565048,7,3,1,3269202957703] ++ ([0,2,5,-1691937946755,3,-1691937946755,9,2,1,2705223642118,0,1,1,1846565048,11,3,1,2704300359594,0,2,9,2769847572,3,2769847572,13,3,1,2704300359594,0,2,9,2769847572,5,2769847572,15,4,1,3268279675179,0,3,13,-2255917262340,11,-2255917262340,7,3693130096,23,4] ++ [1,430584487619,0,1,7,11354473880336,31,5,1,429661205095,0,2,23,4616412620,15,14193092350420,39,4,1,5541072264631,0,1,7,-9087477227712,47,5,1,5540148982107,0,2,39,4616412620,15,-11359346534640,55,5,1,2702453794547,0,2,39,14193092350420,23,-11359346534640,63,6,1,2701530512023])) ++ ([0,3,55,5539695144,47,17031710820504,31,-13631215841568,75,4,1,2703377077070,0,1,11,3693130096,79,5,1,3267356392655,0,2,75,-2819896577925,15,4616412620,95,6,1,428737922571,0,2,79,17031710820504,31,5539695144,111,6,1,5539225699583,0,2,79,-13631215841568,47,5539695144,127,7] ++ ([1,2700607229499,0,3,111,19870329290588,95,-15903085148496,63,6462977668,175,6,1,2839541752608,0,1,47,21231166840567,191,7,1,923282524,0,2,175,19870329290588,63,23931774070066,239,7,1,2838618470084,0,2,175,6462977668,111,18904250606493,255,8,1,0,0,3,239,22708947760672,191,7386260192] ++ [127,21604857835992])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255],25,255,-24316053364685,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2707070207166,0,15377234576413,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] [⟨1,2706146924642,0,15376311293889,[(0, 923282524)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,2706146924642,0,15376311293889,[(0, 923282524)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,2705223642118,0,15374464728841,[(2, 1846565048),(1, 1846565048)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2705223642118,0,15374464728841,[(1, 1846565048)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3269202957703,0,17066402675596,[(5, -1691937946755),(3, -1691937946755)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2705223642118,0,17647257318292,[(1, 1846565048)],[9,11,13,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2704300359594,0,17644487470720,[(9, 2769847572),(3, 2769847572)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2704300359594,0,17644487470720,[(9, 2769847572),(5, 2769847572)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3268279675179,0,19900404733060,[(13, -2255917262340),(11, -2255917262340),(7, 3693130096)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,430584487619,0,5711928795260,[(7, 11354473880336)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,429661205095,0,5707312382640,[(23, 4616412620),(15, 14193092350420)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,5541072264631,0,35809952859224,[(7, -9087477227712)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5540148982107,0,38643031634164,[(39, 4616412620),(15, -11359346534640)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2702453794547,0,21616860508804,[(39, 14193092350420),(23, -11359346534640)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2701530512023,0,21611320813660,[(55, 5539695144),(47, 17031710820504),(31, -13631215841568)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,2703377077070,0,19913586930075,[(11, 3693130096)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,3267356392655,0,22733483508000,[(75, -2819896577925),(15, 4616412620)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,428737922571,0,5701772687496,[(79, 17031710820504),(31, 5539695144)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5539225699583,0,41475187126580,[(79, -13631215841568),(47, 5539695144)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,2700607229499,0,21604857835992,[(111, 19870329290588),(95, -15903085148496),(63, 6462977668)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,2839541752608,0,19877715550780,[(47, 21231166840567)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,923282524,0,7386260192,[(175, 19870329290588),(63, 23931774070066)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,2838618470084,0,22708947760672,[(175, 6462977668),(111, 18904250606493)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 22708947760672),(191, 7386260192),(127, 21604857835992)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(24, 144, 103385440368698),(23, 33, -606506473528546),(22, 39, 63733801046178),(21, 11, -173432923528484),(20, 72, -1659074991590022),(19, 22, -849038156097256),(18, 22, -246000598409840),(17, 11, -292179959711871),(16, 3, -72920461618335),(15, 28, -651496571583654),(14, 6, -140729101377996),(13, 11, -406975758774721),(12, 3, -105278096074740),(11, 11, -141230394370097),(10, 3, -43952242750596),(9, 8, -210836739660721),(8, 2, -48621027339082),(7, 3, -72931541008623),(6, 1, -24313283517113),(5, 3, -78015664391604),(4, 1, -24313283517113),(3, 2, -48626567034226),(2, 1, -24315130082161),(1, 1, -24315130082161),(0, 1, -24316053364685)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,67,[]⟩]
def batchB001 : List Choice := [⟨2,45,[]⟩,⟨3,34,[]⟩]
def batchB003 : List Choice := [⟨5,41,[]⟩,⟨7,26,[]⟩,⟨9,15,[]⟩,⟨11,8,[]⟩]
def batchB007 : List Choice := [⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,16,[]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R01051

namespace NOTTKernel.R01051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01051

namespace NOTTKernel.R01051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01051

namespace NOTTKernel.R01051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01051

namespace NOTTKernel.R01051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01051

namespace NOTTKernel.R01051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01051

namespace NOTTKernel.R01051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01051

namespace NOTTKernel.R01051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01051

namespace NOTTKernel.R01051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R01051

namespace NOTTKernel.R01051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01051
