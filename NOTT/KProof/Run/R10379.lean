import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003942526095,[],[[151556672944050000,2,6,7],[35179489855860000,7,7,8],[345091755553300000,6,8],[4380584550000000,1,0],[4380584550000000,1,1],[4380584550000000,1,2],[4380584550000000,1,3],[4380584550000000,1,4],[4380584550000000,1,5],[4380584550000000,1,6],[4380584550000000,1,7],[4380584550000000,1,8]]⟩
def wire : List Int := (([9,7,-33051347608912,28,0,0,0,3454860081627,0,0,1,1,0,3454422023172,0,1,0,438058455,2,1,0,3454422023172,0,1,0,438058455,3,2,1,4649305517749,0,2,2,-2389766989154,1,-2389766989154,5,2,1,3453983964717,0,1,1,876116910,7,3,1,4648867459294] ++ ([0,2,5,-3584650483731,3,1314175365,15,4,1,4648429400839,0,1,7,1752233820,23,4,1,4648429400839,0,1,7,1752233820,31,5,1,4647991342384,0,2,23,2190292275,15,2190292275,47,5,1,4647991342384,0,1,15,2190292275,63,6,1,4647553283929,0,2,47,2628350730] ++ [31,2628350730,95,6,1,1616419825048,0,1,31,18189429104016,127,7,1,1615981766593,0,2,95,3066409185,63,21221000621352,175,6,1,3286351536857,0,1,47,8169838833162,191,7,1,3285913478402,0,2,175,3066409185,63,9531478638689,255,8,1,254341961066,0,2,191,24252572138688,127,10893118444216])) ++ ([259,3,1,4394963556683,0,1,3,763025883198,263,4,1,4394525498228,0,2,259,1752233820,7,1017367844264,271,5,1,4394087439773,0,2,263,2190292275,15,1271709805330,279,5,1,4394087439773,0,2,263,2190292275,23,1271709805330,287,6,1,4393649381318,0,3,279,2628350730,271,2628350730] ++ ([31,1526051766396,303,6,1,4393649381318,0,2,271,2628350730,47,1526051766396,319,7,1,4393211322863,0,3,303,3066409185,287,3066409185,63,1780393727462,351,7,1,1362077863982,0,2,287,21221000621352,95,1780393727462,383,8,1,1361639805527,0,3,351,3504467640,319,24252572138688,127,2034735688528,431,7] ++ [1,3032009575791,0,2,303,9531478638689,175,1780393727462,447,8,1,3031571517336,0,3,431,3504467640,319,10893118444216,191,2034735688528,511,9,1,0,0,3,447,27284143656024,383,12254758249743,255,2289077649594])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511],28,511,-33051347608912,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3454860081627,0,27795297824740,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,3454422023172,0,27794859766285,[(0, 438058455)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩] [⟨2,3454422023172,0,28990181319317,[(0, 438058455)],[2,3,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,4649305517749,0,31379948308471,[(2, -2389766989154),(1, -2389766989154)],[3,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3453983964717,0,27793983649375,[(1, 876116910)],[5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4648867459294,0,31378634133106,[(5, -3584650483731),(3, 1314175365)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4648429400839,0,31376881899286,[(7, 1752233820)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,4648429400839,0,31376881899286,[(7, 1752233820)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4647991342384,0,31374691607011,[(23, 2190292275),(15, 2190292275)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4647991342384,0,34405825065892,[(15, 2190292275)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4647553283929,0,34403196715162,[(47, 2628350730),(31, 2628350730)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1616419825048,0,13185262502995,[(31, 18189429104016)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,1615981766593,0,13182196093810,[(95, 3066409185),(63, 21221000621352)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,3286351536857,0,26544716197467,[(47, 8169838833162)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3285913478402,0,26541649788282,[(175, 3066409185),(63, 9531478638689)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨15,254341961066,0,2289077649594,[(191, 24252572138688),(127, 10893118444216)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,4394963556683,0,33485834215560,[(3, 763025883198)],[259,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,4394525498228,0,33484081981740,[(259, 1752233820),(7, 1017367844264)],[263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,4394087439773,0,33481891689465,[(263, 2190292275),(15, 1271709805330)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4394087439773,0,33481891689465,[(263, 2190292275),(23, 1271709805330)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,4393649381318,0,33479263338735,[(279, 2628350730),(271, 2628350730),(31, 1526051766396)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4393649381318,0,36510396797616,[(271, 2628350730),(47, 1526051766396)],[303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4393211322863,0,36507330388431,[(303, 3066409185),(287, 3066409185),(63, 1780393727462)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1362077863982,0,12258262717383,[(287, 21221000621352),(95, 1780393727462)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1361639805527,0,12254758249743,[(351, 3504467640),(319, 24252572138688),(127, 2034735688528)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,3032009575791,0,27287648123664,[(303, 9531478638689),(175, 1780393727462)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3031571517336,0,27284143656024,[(431, 3504467640),(319, 10893118444216),(191, 2034735688528)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 27284143656024),(383, 12254758249743),(255, 2289077649594)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,175,191,255,259,263,271,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(27, 180, 192953496406477),(26, 68, -1638455039477680),(25, 14, -353202190347600),(24, 85, -1024779505672555),(23, 28, -389117355451490),(22, 42, -1447549068958320),(21, 11, -380397571987566),(20, 22, -760795143975132),(19, 8, -277495173025109),(18, 8, -277495173025109),(17, 5, -173813101958164),(16, 2, -69355301312826),(15, 27, -102593274820113),(14, 12, -319680645638128),(13, 3, -82992064567999),(12, 15, -237340271509481),(11, 6, -105866587510874),(10, 9, -322481088045885),(9, 3, -107501581067485),(8, 6, -215003162134970),(7, 3, -107508151944310),(6, 3, -107508151944310),(5, 3, -107513408645770),(4, 1, -33050033433547),(3, 2, -70881353079222),(2, 1, -33050909550457),(1, 1, -33050909550457),(0, 1, -33051347608912)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,3,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,9,[3,4,5,6,7]⟩,⟨127,6,[2,3,4,5]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,5,[1,2,3,4]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,1,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10379

namespace NOTTKernel.R10379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10379

namespace NOTTKernel.R10379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10379

namespace NOTTKernel.R10379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10379

namespace NOTTKernel.R10379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10379

namespace NOTTKernel.R10379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10379

namespace NOTTKernel.R10379
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10379
