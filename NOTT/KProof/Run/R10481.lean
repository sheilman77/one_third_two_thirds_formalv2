import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036403073631,[],[[37965484010650000,7,6,7],[31574178764850000,7,7,8],[304603372245000000,6,8],[40447859590000000,1,0],[40447859590000000,1,1],[40447859590000000,1,2],[40447859590000000,1,3],[40447859590000000,1,4],[40447859590000000,1,5],[40447859590000000,1,6],[40447859590000000,1,7],[40447859590000000,1,8]]⟩
def wire : List Int := (([9,7,-29199553857147,24,0,0,0,3082436796078,0,0,1,1,0,3078392010119,0,1,0,4044785959,2,1,0,3078392010119,0,1,0,4044785959,3,2,1,4142404573549,0,2,2,-2128025126860,1,-2128025126860,5,2,1,3074347224160,0,1,1,8089571918,7,3,1,4138359787590] ++ [0,2,5,-3192037690290,3,12134357877,15,4,1,4134315001631,0,1,7,16179143836,23,4,1,4134315001631,0,1,7,16179143836,31,5,1,4130270215672,0,2,23,20223929795,15,20223929795,47,5,1,4130270215672,0,1,15,20223929795,63,6,1,5069857534798,0,2,47,-5637523914756]) ++ ([31,-5637523914756,127,7,1,325632242690,0,1,63,33209577044756,191,7,1,4920167060219,0,1,63,1047833322053,255,8,1,175941768111,0,2,191,37953802336864,127,1197523796632,259,3,1,3966462805438,0,1,3,527825304333,263,4,1,3962418019479,0,2,259,16179143836,7,703767072444,271,5] ++ ([1,3958373233520,0,2,263,20223929795,15,879708840555,279,5,1,3958373233520,0,2,263,20223929795,23,879708840555,287,6,1,3954328447561,0,3,279,24268715754,271,24268715754,31,1055650608666,303,6,1,3954328447561,0,2,271,24268715754,47,1055650608666,319,7,1,4893915766687,0,3,303,-6577111233882] ++ [287,-6577111233882,63,1231592376777,383,8,1,149690474579,0,2,319,37953802336864,127,1407534144888,447,8,1,4744225292108,0,2,319,1197523796632,191,1407534144888,511,9,1,0,0,3,447,42698027628972,383,1347214271211,255,1583475912999])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511],24,511,-29199553857147,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3082436796078,0,27183301287317,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511]⟩] [⟨1,3078392010119,0,27179256501358,[(0, 4044785959)],[1,3,5,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3078392010119,0,28247313850747,[(0, 4044785959)],[2,3,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,4142404573549,0,30375338977607,[(2, -2128025126860),(1, -2128025126860)],[3,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3074347224160,0,27171166929440,[(1, 8089571918)],[5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4138359787590,0,30363204619730,[(5, -3192037690290),(3, 12134357877)],[7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4134315001631,0,30347025475894,[(7, 16179143836)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4134315001631,0,30347025475894,[(7, 16179143836)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,4130270215672,0,30326801546099,[(23, 20223929795),(15, 20223929795)],[31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4130270215672,0,30326801546099,[(15, 20223929795)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5069857534798,0,35964325460855,[(47, -5637523914756),(31, -5637523914756)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨11,325632242690,0,2754748416099,[(63, 33209577044756)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,4920167060219,0,39537278249863,[(63, 1047833322053)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,175941768111,0,1583475912999,[(191, 37953802336864),(127, 1197523796632)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3966462805438,0,32784577163578,[(3, 527825304333)],[259,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3962418019479,0,32768398019742,[(259, 16179143836),(7, 703767072444)],[263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3958373233520,0,32748174089947,[(263, 20223929795),(15, 879708840555)],[271,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3958373233520,0,32748174089947,[(263, 20223929795),(23, 879708840555)],[279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3954328447561,0,32723905374193,[(279, 24268715754),(271, 24268715754),(31, 1055650608666)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3954328447561,0,32723905374193,[(271, 24268715754),(47, 1055650608666)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4893915766687,0,39301016608075,[(303, -6577111233882),(287, -6577111233882),(63, 1231592376777)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨21,149690474579,0,1347214271211,[(319, 37953802336864),(127, 1407534144888)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,4744225292108,0,42698027628972,[(319, 1197523796632),(191, 1407534144888)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 42698027628972),(383, 1347214271211),(255, 1583475912999)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,191,255,259,263,271,279,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(23, 120, 459902102526579),(22, 51, -1818986052576945),(21, 51, 14233339617126),(20, 42, -1555963501058127),(19, 11, -338195434517061),(18, 22, -676390869034122),(17, 8, -246663488420082),(16, 8, -246663488420082),(15, 5, -154450015152328),(14, 2, -61591417787430),(13, 18, -10155087856917),(12, 9, -325986358281354),(11, 9, -36530664777027),(10, 9, -335416858179831),(9, 3, -94893047649009),(8, 6, -189786095298018),(7, 3, -94953719438394),(6, 3, -94953719438394),(5, 3, -95002256869902),(4, 1, -29187419499270),(3, 2, -62647068396096),(2, 1, -29195509071188),(1, 1, -29195509071188),(0, 1, -29199553857147)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,3,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10481

namespace NOTTKernel.R10481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10481

namespace NOTTKernel.R10481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10481

namespace NOTTKernel.R10481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10481

namespace NOTTKernel.R10481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10481

namespace NOTTKernel.R10481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10481

namespace NOTTKernel.R10481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10481
