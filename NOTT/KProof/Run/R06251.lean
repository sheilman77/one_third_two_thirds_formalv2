import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013550074542,[],[[244158570790400000,3,5,6,5],[33334444400490000,7,7,8],[4224969852047000000,27,9418],[15055638380000000,1,0],[15055638380000000,1,1],[15055638380000000,1,2],[15055638380000000,1,3],[15055638380000000,1,4],[15055638380000000,1,5],[15055638380000000,1,6],[15055638380000000,1,7],[15055638380000000,1,8]]⟩
def wire : List Int := (([9,6,-36993846810005,29,0,0,0,4238519926587,-25349819112282,0,1,1,0,4237014362749,-25349819112282,1,0,1505563838,2,1,1,4237014362749,0,1,0,1505563838,3,2,1,4235508798911,0,2,2,3011127676,1,3011127676,5,2,1,4235508798911,-25349819112282,1,1,3011127676,7,3,1,4461070705909] ++ ([0,2,5,-676685720994,3,-676685720994,9,2,1,4235508798911,-25349819112282,1,1,3011127676,11,3,1,5062530850648,0,2,9,-2481066155211,3,-2481066155211,13,3,1,4234003235073,-25349819112282,2,9,4516691514,5,4516691514,15,4,1,5288092757646,0,3,13,-4216358090292,11,-902247627992,7,-3308088206948,23,4] ++ [1,4459565142071,0,1,7,6022255352,31,5,1,5286587193808,0,2,23,-4135110258685,15,7527819190,39,4,1,1790911963332,0,1,7,10680634970308,47,5,1,2617934015069,0,2,39,-4135110258685,15,13350793712885,55,5,1,1789406399494,0,2,39,7527819190,23,13350793712885,63,6,1,2616428451231])) ++ ([0,3,55,-4962132310422,47,9033383028,31,16020952455462,95,6,1,7726667337874,0,1,31,-14640480864396,127,7,1,5056508595297,0,2,95,18691111198039,63,-17080561008462,223,7,1,3563189718413,0,1,95,29144343336227,255,8,1,893030975836,0,2,223,21361269940616,127,33307820955688,267,4,1,4169499874812] ++ ([0,1,11,3572123903344,271,5,1,4395061781810,0,2,267,-1127809534990,15,4465154879180,287,6,1,4393556217972,0,2,271,9033383028,31,5358185855016,303,6,1,1724903039233,0,2,271,16020952455462,47,5358185855016,319,7,1,1723397475395,0,3,303,10538946866,287,18691111198039,63,6251216830852,351,7] ++ [1,6833636362038,0,2,287,-17080561008462,95,6251216830852,383,8,1,4163477619461,0,3,351,21361269940616,319,-19520641152528,127,7144247806688,479,8,1,2670158742577,0,2,351,33307820955688,223,7144247806688,511,9,1,0,0,3,479,24031428683193,383,37471298575149,255,8037278782524])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,267,271,287,303,319,351,383,479,511],29,511,-36993846810005,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4238519926587,-25349819112282,29192737906646,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,267,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend [⟨1,4237014362749,-25349819112282,29191232342808,[(0, 1505563838)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,267,271,287,303,319,351,383,479,511]⟩] [⟨2,4237014362749,0,29191232342808,[(0, 1505563838)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,267,271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend [⟨3,4235508798911,0,29188221215132,[(2, 3011127676),(1, 3011127676)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,267,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4235508798911,-25349819112282,29188221215132,[(1, 3011127676)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4461070705909,0,29864906936126,[(5, -676685720994),(3, -676685720994)],[7,15,23,31,39,47,55,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4235508798911,-25349819112282,32458334538610,[(1, 3011127676)],[9,11,13,15,31,47,63,95,127,223,255,267,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5062530850648,0,35767928309396,[(9, -2481066155211),(3, -2481066155211)],[11,15,31,47,63,95,127,223,255,267,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4234003235073,-25349819112282,32453817847096,[(9, 4516691514),(5, 4516691514)],[13,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5288092757646,0,36670175937388,[(13, -4216358090292),(11, -902247627992),(7, -3308088206948)],[15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4459565142071,0,32590535655936,[(7, 6022255352)],[23,31,55,63,95,127,223,255,287,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5286587193808,0,40222826708935,[(23, -4135110258685),(15, 7527819190)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,1790911963332,0,19184271965818,[(7, 10680634970308)],[39,47,55,63,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2617934015069,0,23319382224503,[(39, -4135110258685),(15, 13350793712885)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,1789406399494,0,19239741943051,[(39, 7527819190),(23, 13350793712885)],[55,63,127,255,319,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2616428451231,0,24201874253473,[(55, -4962132310422),(47, 9033383028),(31, 16020952455462)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,7726667337874,0,58542892059367,[(31, -14640480864396)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,5056508595297,0,41345099738212,[(95, 18691111198039),(63, -17080561008462)],[127,255,383,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3563189718413,0,29398548723140,[(95, 29144343336227)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,893030975836,0,8037278782524,[(223, 21361269940616),(127, 33307820955688)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,4169499874812,0,32854339289959,[(11, 3572123903344)],[267,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4395061781810,0,33982148824949,[(267, -1127809534990),(15, 4465154879180)],[271,287,303,319,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4393556217972,0,36641768620660,[(271, 9033383028),(31, 5358185855016)],[287,319,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1724903039233,0,17961196369487,[(271, 16020952455462),(47, 5358185855016)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,1723397475395,0,17950657422621,[(303, 10538946866),(287, 18691111198039),(63, 6251216830852)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6833636362038,0,57339249638881,[(287, -17080561008462),(95, 6251216830852)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,4163477619461,0,37471298575149,[(351, 21361269940616),(319, -19520641152528),(127, 7144247806688)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨27,2670158742577,0,24031428683193,[(351, 33307820955688),(223, 7144247806688)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 24031428683193),(383, 37471298575149),(255, 8037278782524)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,267,271,287,303,319,351,383,479]⟩
def initial : Sparse.Cells := [(28, 238, 356923420477339),(27, 44, -828830151458333),(26, 144, -5253578076790531),(25, 33, -1714349780205893),(24, 72, -1459753760866941),(23, 22, -479626782705690),(22, 22, -794527857796892),(21, 11, -401799593561523),(20, 3, -107694817111074),(19, 50, -415782147281945),(18, 11, -292225188663712),(17, 39, -1657535945236841),(16, 11, -612812965362209),(15, 28, -772069494816125),(14, 6, -153861158763705),(13, 11, -312997710559425),(12, 3, -80956142607531),(11, 11, -451767675853853),(10, 3, -112979980752399),(9, 8, -326442586878919),(8, 2, -124669265078518),(7, 3, -118411188821106),(6, 1, -62339149230773),(5, 3, -112998047518455),(4, 1, -62339149230773),(3, 2, -73978660236982),(2, 1, -36992341246167),(1, 1, -62342160358449),(0, 1, -62343665922287)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,35,[]⟩,⟨7,8,[]⟩,⟨9,23,[]⟩]
def batchB005 : List Choice := [⟨11,3,[]⟩,⟨13,7,[]⟩,⟨15,4,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨267,3,[]⟩,⟨271,2,[]⟩,⟨287,0,[]⟩,⟨303,2,[]⟩,⟨319,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R06251

namespace NOTTKernel.R06251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06251

namespace NOTTKernel.R06251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06251

namespace NOTTKernel.R06251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06251

namespace NOTTKernel.R06251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06251

namespace NOTTKernel.R06251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06251

namespace NOTTKernel.R06251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R06251

namespace NOTTKernel.R06251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06251
