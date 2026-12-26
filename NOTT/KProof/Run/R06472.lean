import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,63,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034481968660,[],[[128345357328400000,4,6,7],[42817938005870000,7,7,8],[4434752626130000000,27,9418],[38313298510000000,1,0],[38313298510000000,1,1],[38313298510000000,1,2],[38313298510000000,1,3],[38313298510000000,1,4],[38313298510000000,1,5],[38313298510000000,1,6],[38313298510000000,1,7],[38313298510000000,1,8]]⟩
def wire : List Int := (([9,6,-38276395566958,28,0,0,0,4469234594786,-26608515756780,0,1,1,0,4465403264935,-26608515756780,1,0,3831329851,2,1,1,4465403264935,0,1,0,3831329851,3,2,1,4461571935084,0,2,2,7662659702,1,7662659702,5,2,1,4461571935084,-26608515756780,1,1,7662659702,7,3,1,5521980454369] ++ ([0,2,5,-3181225557855,3,-3181225557855,9,2,1,4461571935084,-26608515756780,1,1,7662659702,11,3,1,4457740605233,0,2,9,11493989553,3,11493989553,13,3,1,4457740605233,-26608515756780,2,9,11493989553,5,11493989553,15,4,1,5518149124518,0,3,13,-4241634077140,11,-4241634077140,7,15325319404,23,4] ++ [1,5518149124518,0,1,7,15325319404,31,5,1,5607753214803,0,2,23,-448020451425,15,-448020451425,55,5,1,5514317794667,0,1,23,19156649255,63,6,1,5697357305088,0,2,55,-1098237062526,31,-537624541710,95,6,1,4227032891533,0,1,31,8284321939620,127,7,1,4316636981818,0,2])) ++ ([95,-627228631995,63,9665042262890,191,7,1,1537510478664,0,1,63,29118927784968,255,8,1,156790155394,0,2,191,11045762586160,127,33278774611392,263,4,1,5365190298975,0,1,7,627160621576,271,5,1,5361358969124,0,2,263,19156649255,15,783950776970,279,5,1,5361358969124,0,2,263,19156649255] ++ ([23,783950776970,287,6,1,5450963059409,0,3,279,-537624541710,271,-537624541710,31,940740932364,311,6,1,5357527639273,0,2,279,22987979106,55,940740932364,319,7,1,5540567149694,0,3,311,-1281276572947,287,-627228631995,63,1097531087758,351,7,1,4070242736139,0,2,287,9665042262890,95,1097531087758,383,8] ++ [1,4159846826424,0,3,351,-716832722280,319,11045762586160,127,1254321243152,447,8,1,1380720323270,0,2,319,33278774611392,191,1254321243152,511,9,1,0,0,3,447,12426482909430,383,37438621437816,255,1411111398546])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,263,271,279,287,311,319,351,383,447,511],28,511,-38276395566958,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4469234594786,-26608515756780,36371510678505,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,263,271,279,287,311,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,4465403264935,-26608515756780,36367679348654,[(0, 3831329851)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,263,271,279,287,311,319,351,383,447,511]⟩] [⟨2,4465403264935,0,36367679348654,[(0, 3831329851)],[2,3,7,11,15,23,31,55,63,95,127,191,255,263,271,279,287,311,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,4461571935084,0,36360016688952,[(2, 7662659702),(1, 7662659702)],[3,7,11,15,23,31,55,63,95,127,191,255,263,271,279,287,311,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4461571935084,-26608515756780,36360016688952,[(1, 7662659702)],[5,7,13,15,23,31,55,63,95,127,191,255,263,271,279,287,311,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5521980454369,0,40512046675807,[(5, -3181225557855),(3, -3181225557855)],[7,15,23,31,55,63,95,127,191,255,263,271,279,287,311,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4461571935084,-26608515756780,36360016688952,[(1, 7662659702)],[9,11,13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4457740605233,0,36348522699399,[(9, 11493989553),(3, 11493989553)],[11,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4457740605233,-26608515756780,36348522699399,[(9, 11493989553),(5, 11493989553)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5518149124518,0,40590156776539,[(13, -4241634077140),(11, -4241634077140),(7, 15325319404)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5518149124518,0,40496721356403,[(7, 15325319404)],[23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5607753214803,0,41038177227964,[(23, -448020451425),(15, -448020451425)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,5514317794667,0,40477564707148,[(23, 19156649255)],[55,63,127,191,255,311,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5697357305088,0,41575801769674,[(55, -1098237062526),(31, -537624541710)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,4227032891533,0,34062657377943,[(31, 8284321939620)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,4316636981818,0,34689886009938,[(95, -627228631995),(63, 9665042262890)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨16,1537510478664,0,12456873984706,[(63, 29118927784968)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,156790155394,0,1411111398546,[(191, 11045762586160),(127, 33278774611392)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5365190298975,0,44466125576236,[(7, 627160621576)],[263,271,279,287,311,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5361358969124,0,44540404347117,[(263, 19156649255),(15, 783950776970)],[271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,5361358969124,0,44446968926981,[(263, 19156649255),(23, 783950776970)],[279,287,311,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5450963059409,0,45078028888827,[(279, -537624541710),(271, -537624541710),(31, 940740932364)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,5357527639273,0,44423980947875,[(279, 22987979106),(55, 940740932364)],[311,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5540567149694,0,45705257520822,[(311, -1281276572947),(287, -627228631995),(63, 1097531087758)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4070242736139,0,36721788715536,[(287, 9665042262890),(95, 1097531087758)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4159846826424,0,37438621437816,[(351, -716832722280),(319, 11045762586160),(127, 1254321243152)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,1380720323270,0,12426482909430,[(319, 33278774611392),(191, 1254321243152)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 12426482909430),(383, 37438621437816),(255, 1411111398546)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,263,271,279,287,311,319,351,383,447]⟩
def initial : Sparse.Cells := [(27, 219, 825261333785958),(26, 65, -617778884249880),(25, 115, -3674117863664478),(24, 39, -1254181808522530),(23, 51, -2140790114992590),(22, 9, -365614767538020),(21, 28, -1162015130998837),(20, 6, -244339982709945),(19, 11, -452895437150055),(18, 3, -122456899541052),(17, 39, -51038117304768),(16, 14, -191766771842410),(15, 25, -845881386953398),(14, 11, -374860702849951),(13, 14, -599431760831962),(12, 3, -124234935499803),(11, 11, -465988244185771),(10, 3, -124292405447568),(9, 8, -336767613772528),(8, 2, -129723846689264),(7, 3, -114760222763556),(6, 1, -64873417334185),(5, 3, -124338381405780),(4, 1, -64873417334185),(3, 2, -76529803154810),(2, 1, -38272564237107),(1, 1, -64881079993887),(0, 1, -64884911323738)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,0,[]⟩,⟨9,9,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06472

namespace NOTTKernel.R06472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06472

namespace NOTTKernel.R06472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06472

namespace NOTTKernel.R06472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06472

namespace NOTTKernel.R06472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06472

namespace NOTTKernel.R06472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06472

namespace NOTTKernel.R06472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,63,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06472
