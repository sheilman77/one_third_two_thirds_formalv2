import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001977837932,[],[[398955307399100000,0,2,3],[497496376196300000,0,3,4],[57242874190200000,0,5,6],[4633369704200000000,1,6],[2825482760000000,1,0],[2825482760000000,1,1],[2825482760000000,1,2],[2825482760000000,1,3],[2825482760000000,1,4],[2825482760000000,1,5]]⟩
def wire : List Int := (([7,2,-7064214929772,26,0,0,0,465032260076,0,0,1,1,0,464749711800,0,1,0,282548276,2,1,1,464749711800,0,1,0,282548276,3,2,1,464467163524,0,2,2,565096552,1,565096552,5,2,1,464467163524,0,1,1,565096552,7,3,1,464184615248] ++ ([0,2,5,847644828,3,847644828,9,2,1,464467163524,0,1,1,3990118170543,11,3,1,464184615248,0,2,9,847644828,3,3990400718819,13,3,1,464184615248,0,2,9,847644828,5,847644828,15,4,1,463902066972,0,3,13,1130193104,11,1130193104,7,1130193104,19,3] ++ [1,464184615248,0,1,3,4975811406791,23,4,1,463902066972,0,2,19,1130193104,7,4976093955067,27,4,1,463902066972,0,2,19,3990683267095,11,1130193104,31,5,1,463619518696,0,3,27,1412741380,23,1412741380,15,1412741380,35,3,1,464184615248,0,1,3,847644828,39,4])) ++ ([1,463902066972,0,2,35,1130193104,7,1130193104,43,4,1,463902066972,0,2,35,3990683267095,11,1130193104,47,5,1,463619518696,0,3,43,1412741380,39,1412741380,15,1412741380,51,4,1,463902066972,0,2,35,4976093955067,19,1130193104,55,5,1,463619518696,0,3,51,1412741380] ++ ([39,4976376503343,23,1412741380,59,5,1,463619518696,0,3,51,3990965815371,43,1412741380,27,1412741380,63,6,1,463336970420,0,4,59,1695289656,55,1695289656,47,1695289656,31,1695289656,87,5,1,565096552,0,1,23,2889113594002,95,6,1,282548276,0,2,87,1695289656,31,3352450564422] ++ [119,6,1,282548276,0,2,87,1695289656,55,2780021822520,127,7,1,0,0,3,119,1977837932,95,1977837932,63,3243358792940])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127],26,127,-7064214929772,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,465032260076,0,3249292306736,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend [⟨1,464749711800,0,3249009758460,[(0, 282548276)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] [⟨2,464749711800,0,3249009758460,[(0, 282548276)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,464467163524,0,3248444661908,[(2, 565096552),(1, 565096552)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,464467163524,0,3248444661908,[(1, 565096552)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,464184615248,0,3247597017080,[(5, 847644828),(3, 847644828)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,464467163524,0,3248444661908,[(1, 3990118170543)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,464184615248,0,3247597017080,[(9, 847644828),(3, 3990400718819)],[11,15,27,31,43,47,59,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,464184615248,0,3247597017080,[(9, 847644828),(5, 847644828)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,463902066972,0,3246466823976,[(13, 1130193104),(11, 1130193104),(7, 1130193104)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,464184615248,0,2784542594936,[(3, 4975811406791)],[19,23,27,31,51,55,59,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,463902066972,0,2783412401832,[(19, 1130193104),(7, 4976093955067)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,463902066972,0,3246466823976,[(19, 3990683267095),(11, 1130193104)],[27,31,59,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,463619518696,0,3245054082596,[(27, 1412741380),(23, 1412741380),(15, 1412741380)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,464184615248,0,3247597017080,[(3, 847644828)],[35,39,43,47,51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,463902066972,0,3246466823976,[(35, 1130193104),(7, 1130193104)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,463902066972,0,3246466823976,[(35, 3990683267095),(11, 1130193104)],[43,47,59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,463619518696,0,3245054082596,[(43, 1412741380),(39, 1412741380),(15, 1412741380)],[47,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,463902066972,0,2783412401832,[(35, 4976093955067),(19, 1130193104)],[51,55,59,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,463619518696,0,2781999660452,[(51, 1412741380),(39, 4976376503343),(23, 1412741380)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,463619518696,0,3245054082596,[(51, 3990965815371),(43, 1412741380),(27, 1412741380)],[59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,463336970420,0,3243358792940,[(59, 1695289656),(55, 1695289656),(47, 1695289656),(31, 1695289656)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,565096552,0,3673127588,[(23, 2889113594002)],[87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,282548276,0,1977837932,[(87, 1695289656),(31, 3352450564422)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,282548276,0,1977837932,[(87, 1695289656),(55, 2780021822520)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 1977837932),(95, 1977837932),(63, 3243358792940)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119]⟩
def initial : Sparse.Cells := [(25, 106, 39686951007437),(24, 19, 13752040296959),(23, 23, 8017169450925),(22, 5, 4013439544765),(21, 64, -189740290681751),(20, 14, -13136148271196),(19, 14, -29190181211366),(18, 4, -8345702740196),(17, 18, -91173603035457),(16, 5, -15359181865105),(15, 5, -35306947235060),(14, 2, -14125039280232),(13, 18, -56348856701716),(12, 5, -5409254341179),(11, 5, -10432128425245),(10, 2, -4175111756306),(9, 8, -40532903280132),(8, 2, -10135486206241),(7, 3, -9218899698375),(6, 1, -3073814210953),(5, 3, -21187558920348),(4, 1, -7063367284944),(3, 2, -14126734569888),(2, 1, -7063932381496),(1, 1, -7063932381496),(0, 1, -7064214929772)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,49,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,43,[23,24,33]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,10,[]⟩,⟨39,4,[]⟩]
def batchB014 : List Choice := [⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB014))⟩
end NOTTKernel.R02217

namespace NOTTKernel.R02217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02217

namespace NOTTKernel.R02217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02217

namespace NOTTKernel.R02217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02217

namespace NOTTKernel.R02217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02217

namespace NOTTKernel.R02217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02217

namespace NOTTKernel.R02217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02217

namespace NOTTKernel.R02217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB014))
end NOTTKernel.R02217

namespace NOTTKernel.R02217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02217
