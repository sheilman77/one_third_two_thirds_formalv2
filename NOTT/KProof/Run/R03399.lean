import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,2,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062486940392,[],[[117268132383600000,4,4,5],[40000000000000000,7,5,6],[20078108675490000000,1,7],[2000000000000000000000,5,6,7],[827318676164000,13,3,5,6],[78108675490000000,1,0],[78108675490000000,1,1],[78108675490000000,1,2],[78108675490000000,1,3],[78108675490000000,1,4],[78108675490000000,1,5],[78108675490000000,1,6]]⟩
def wire : List Int := (([8,2,-16168558648427,33,0,0,0,2062486940390,0,0,1,1,0,2054676072841,0,1,0,7810867549,2,1,1,5048876072841,0,1,0,-2986389132451,3,2,1,5041065205292,0,2,2,15621735098,1,-5972778264902,5,2,1,2132236405668,0,1,1,-155120665654,7,3,1,5203996738495] ++ ([0,2,5,-9215280998481,3,-488794599609,9,2,1,1219546529128,0,1,1,1670259087426,11,3,1,4205935661579,0,2,9,-8959167397353,3,2505388631139,13,3,1,1297106861955,0,2,9,-232680998481,5,2505388631139,15,4,1,4368867194782,0,3,13,-12287041331308,11,-651726132812,7,3340518174852,21,3] ++ [1,866373013908,0,1,5,3797590175280,23,4,1,3938133346735,0,2,21,-12287041331308,7,5063453567040,29,4,1,31243470195,0,2,21,3340518174852,13,5063453567040,31,5,1,3103003803022,0,3,29,-15358801664135,23,4175647718565,15,6329316958800,39,4,1,2116614670571,0,1,7,12349528271696,47,5])) ++ (([1,1281485126858,0,2,39,4175647718565,15,15436910339620,55,5,1,850751278811,0,2,39,6329316958800,23,15436910339620,63,6,1,15621735098,0,3,55,5010777262278,47,7595180350560,31,18524292407544,66,2,1,5041065205292,0,1,2,15621735098,67,3,1,5033254337743,0,2,66,23432602647,3,23432602647] ++ [71,4,1,5196185870946,0,2,67,-651726132812,7,31243470196,75,4,1,4198124794030,0,2,67,3340518174852,11,31243470196,79,5,1,4361056327233,0,3,75,-814657666015,71,4175647718565,15,39054337745,87,5,1,3930322479186,0,2,71,6329316958800,23,39054337745,95,6,1,3095192935473,0,3]) ++ ([87,5010777262278,79,7595180350560,31,46865205294,103,5,1,2108803803022,0,2,71,15436910339620,39,39054337745,111,6,1,1273674259309,0,3,103,5010777262278,79,18524292407544,47,46865205294,119,6,1,842940411262,0,3,103,7595180350560,87,18524292407544,55,46865205294,127,7,1,7810867549,0,4,119,5845906805991] ++ [111,8861043742320,95,21611674475468,63,54676072843,231,6,1,2100992935473,0,1,103,46865205294,239,7,1,1265863391760,0,2,231,5845906805991,111,54676072843,247,7,1,835129543713,0,2,231,8861043742320,119,54676072843,255,8,1,0,0,3,247,6681036349704,239,10126907134080,127,62486940392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,231,239,247,255],33,255,-16168558648427,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2062486940390,0,9791496280178,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,2054676072841,0,9783685412629,[(0, 7810867549)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,5048876072841,0,23333612641498,[(0, -2986389132451)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5041065205292,0,23317990906400,[(2, 15621735098),(1, -5972778264902)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2132236405668,0,10420762106776,[(1, -155120665654)],[5,7,13,15,21,23,29,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5203996738495,0,23806785506009,[(5, -9215280998481),(3, -488794599609)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1219546529128,0,8113426325203,[(1, 1670259087426)],[9,11,13,15,29,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4205935661579,0,22497527570603,[(9, -8959167397353),(3, 2505388631139)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1297106861955,0,8346107323684,[(9, -232680998481),(5, 2505388631139)],[13,15,29,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4368867194782,0,23149253703415,[(13, -12287041331308),(11, -651726132812),(7, 3340518174852)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,866373013908,0,6623171931496,[(5, 3797590175280)],[21,23,29,31,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,3938133346735,0,20564850615133,[(21, -12287041331308),(7, 5063453567040)],[23,31,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,31243470195,0,3282653756644,[(21, 3340518174852),(13, 5063453567040)],[29,31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3103003803022,0,18641455420779,[(29, -15358801664135),(23, 4175647718565),(15, 6329316958800)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2116614670571,0,11457257234313,[(7, 12349528271696)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1281485126858,0,7712343363795,[(39, 4175647718565),(15, 15436910339620)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,850751278811,0,5127940275513,[(39, 6329316958800),(23, 15436910339620)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,15621735098,0,117163013235,[(55, 5010777262278),(47, 7595180350560),(31, 18524292407544)],[63,127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,5041065205292,0,28312190906398,[(2, 15621735098)],[66,67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨19,5033254337743,0,28288758303751,[(66, 23432602647),(3, 23432602647)],[67,71,75,79,87,95,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,5196185870946,0,28940484436563,[(67, -651726132812),(7, 31243470196)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4198124794030,0,26633165424241,[(67, 3340518174852),(11, 31243470196)],[75,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,4361056327233,0,27447823090256,[(75, -814657666015),(71, 4175647718565),(15, 39054337745)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,3930322479186,0,24432686153927,[(71, 6329316958800),(23, 39054337745)],[87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3095192935473,0,21674161415860,[(87, 5010777262278),(79, 7595180350560),(31, 46865205294)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2108803803022,0,13503574096943,[(71, 15436910339620),(39, 39054337745)],[103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1273674259309,0,8923530682712,[(103, 5010777262278),(79, 18524292407544),(47, 46865205294)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,842940411262,0,5908393746383,[(103, 7595180350560),(87, 18524292407544),(55, 46865205294)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,7810867549,0,62486940392,[(119, 5845906805991),(111, 8861043742320),(95, 21611674475468),(63, 54676072843)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 103 (default : Site)) [⟨29,2100992935473,0,15542080092024,[(103, 46865205294)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,1265863391760,0,10126907134080,[(231, 5845906805991),(111, 54676072843)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,835129543713,0,6681036349704,[(231, 8861043742320),(119, 54676072843)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,0,0,0,[(247, 6681036349704),(239, 10126907134080),(127, 62486940392)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(32, 228, 1407894904338453),(31, 35, 2918449334867),(30, 49, -123863253858239),(29, 9, -67557513075140),(28, 144, 789786867635817),(27, 26, -10695009164791),(26, 40, -111105944950738),(25, 9, -67979299922786),(24, 45, -614769548177241),(23, 10, -169249349586489),(22, 20, -391979548049820),(21, 6, -109938326314342),(20, 6, -129984919053038),(19, 3, -60341880329399),(18, 1, -19139326045780),(17, 33, 45592381480142),(16, 7, -27393963323054),(15, 11, -67245457747748),(14, 3, -30733005920703),(13, 15, -256255008254322),(12, 3, -27584502469646),(11, 4, -77396549637231),(10, 1, -12518278271252),(9, 8, -172534677699700),(8, 2, -28533649507326),(7, 3, -59711730920087),(6, 1, -14490488693452),(5, 3, -67781590735791),(4, 1, -16315868446532),(3, 2, -41272852091560),(2, 1, -19154947780878),(1, 1, -16160747780878),(0, 1, -16168558648427)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,12,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,0,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03399

namespace NOTTKernel.R03399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03399

namespace NOTTKernel.R03399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03399

namespace NOTTKernel.R03399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03399

namespace NOTTKernel.R03399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03399

namespace NOTTKernel.R03399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03399

namespace NOTTKernel.R03399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,2,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03399
