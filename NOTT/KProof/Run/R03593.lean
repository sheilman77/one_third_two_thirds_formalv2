import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,21,29],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003844338656,[],[[784385008569300000,0,1,2],[114439417575000000,0,6,7],[4726947609080000000,1,5],[2674291623220000000,1,6],[2730734423230000000,1,7],[4805423320000000,1,0],[4805423320000000,1,1],[4805423320000000,1,2],[4805423320000000,1,3],[4805423320000000,1,4]]⟩
def wire : List Int := (([8,6,-11280561600324,27,0,0,0,1015600077213,0,0,1,1,0,1015119534881,0,1,0,480542332,2,1,1,1015119534881,0,1,0,480542332,3,2,1,1014638992549,0,2,2,961084664,1,961084664,5,2,1,1014638992549,0,1,1,7844811170357,7,3,1,1014158450217] ++ ([0,2,5,1441626996,3,1441626996,9,2,1,1014638992549,0,1,1,961084664,11,3,1,1014158450217,0,2,9,1441626996,3,1441626996,13,3,1,1014158450217,0,2,9,7845291712689,5,1441626996,15,4,1,1013677907885,0,3,13,1922169328,11,1922169328,7,1922169328,21,3] ++ [1,1014158450217,0,1,5,1441626996,23,4,1,1013677907885,0,2,21,1922169328,7,1922169328,29,4,1,1013677907885,0,2,21,1922169328,13,1922169328,31,5,1,1013197365553,0,3,29,2402711660,23,2402711660,15,2402711660,47,5,1,540983146977,0,1,15,2363473804540,63,6])) ++ ([1,540502604645,0,2,47,2883253992,31,2836168565448,85,4,1,746729287895,0,1,21,1069716649288,87,5,1,746248745563,0,2,85,2402711660,23,1337145811610,93,5,1,746248745563,0,2,85,2402711660,29,1337145811610,95,6,1,745768203231,0,3,93,2883253992,87,2883253992,31,1604574973932] ++ ([127,7,1,273073442323,0,2,95,3308863326356,63,1872004136254,157,5,1,740604465562,0,1,29,2509761387365,159,6,1,740123923230,0,2,157,2883253992,31,2782834829688,191,7,1,267429162322,0,2,159,3308863326356,63,3055908272011,221,6,1,473175303240,0,2,157,1604574973932,93,1638440653938] ++ [223,7,1,472694760908,0,3,221,3363796324,159,1872004136254,95,1911514096261,255,8,1,0,0,3,223,3781558087264,191,2139433298576,127,2184587538584])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,157,159,191,221,223,255],27,255,-11280561600324,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1015600077213,0,6427754156690,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,157,159,191,221,223,255]⟩] (HAppend.hAppend [⟨1,1015119534881,0,6427273614358,[(0, 480542332)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,157,159,191,221,223,255]⟩] [⟨2,1015119534881,0,6427273614358,[(0, 480542332)],[2,3,7,11,15,23,31,47,63,87,95,127,159,191,223,255]⟩])) (HAppend.hAppend [⟨3,1014638992549,0,6426312529694,[(2, 961084664),(1, 961084664)],[3,7,11,15,23,31,47,63,87,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1014638992549,0,6426312529694,[(1, 7844811170357)],[5,7,13,15,21,23,29,31,47,63,85,87,93,95,127,157,159,191,221,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1014158450217,0,6424870902698,[(5, 1441626996),(3, 1441626996)],[7,15,23,31,47,63,87,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1014638992549,0,6426312529694,[(1, 961084664)],[9,11,13,15,29,31,47,63,93,95,127,157,159,191,221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1014158450217,0,6424870902698,[(9, 1441626996),(3, 1441626996)],[11,15,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1014158450217,0,6424870902698,[(9, 7845291712689),(5, 1441626996)],[13,15,29,31,47,63,93,95,127,157,159,191,221,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1013677907885,0,6422948733370,[(13, 1922169328),(11, 1922169328),(7, 1922169328)],[15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1014158450217,0,6495481898474,[(5, 1441626996)],[21,23,29,31,63,85,87,93,95,127,157,159,191,221,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1013677907885,0,6833479930542,[(21, 1922169328),(7, 1922169328)],[23,31,63,87,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1013677907885,0,6760508349136,[(21, 1922169328),(13, 1922169328)],[29,31,63,93,95,127,157,159,191,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,1013197365553,0,6892760240286,[(29, 2402711660),(23, 2402711660),(15, 2402711660)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,540983146977,0,4059474928830,[(15, 2363473804540)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,540502604645,0,4056591674838,[(47, 2883253992),(31, 2836168565448)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨16,746729287895,0,5425765249186,[(21, 1069716649288)],[85,87,93,95,127,221,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,746248745563,0,5496334118932,[(85, 2402711660),(23, 1337145811610)],[87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,746248745563,0,5423362537526,[(85, 2402711660),(29, 1337145811610)],[93,95,127,221,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,745768203231,0,5493450864940,[(93, 2883253992),(87, 2883253992),(31, 1604574973932)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,273073442323,0,2184587538584,[(95, 3308863326356),(63, 1872004136254)],[127,255]⟩] (HAppend.hAppend (List.replicate 29 (default : Site)) [⟨21,740604465562,0,5389496857520,[(29, 2509761387365)],[157,159,191,221,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,740123923230,0,5448296624932,[(157, 2883253992),(31, 2782834829688)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,267429162322,0,2139433298576,[(159, 3308863326356),(63, 3055908272011)],[191,255]⟩] (HAppend.hAppend (List.replicate 29 (default : Site)) [⟨24,473175303240,0,3784921883588,[(157, 1604574973932),(93, 1638440653938)],[221,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,472694760908,0,3781558087264,[(221, 3363796324),(159, 1872004136254),(95, 1911514096261)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 3781558087264),(191, 2139433298576),(127, 2184587538584)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,157,159,191,221,223]⟩
def initial : Sparse.Cells := [(26, 137, 115064501889799),(25, 49, -105143107503521),(24, 7, -44936313084),(23, 41, -49069948572090),(22, 18, -67364763199158),(21, 3, -2766434111838),(20, 47, -106411167865590),(19, 24, -117329367328383),(18, 4, -8645989738794),(17, 5, -26428450189881),(16, 1, -2364111611351),(15, 23, -111550615503593),(14, 8, -47766708722633),(13, 15, -106349501294616),(12, 3, -10295718273933),(11, 4, -29415324536630),(10, 1, -3433828260639),(9, 8, -66674499158953),(8, 2, -6867656521278),(7, 3, -33833035038996),(6, 1, -11279119973328),(5, 3, -25989184953303),(4, 1, -3435269887635),(3, 2, -22558239946656),(2, 1, -11280081057992),(1, 1, -11280081057992),(0, 1, -11280561600324)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,83,[1,36,82]⟩]
def batchB001 : List Choice := [⟨3,38,[]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩,⟨9,5,[]⟩,⟨11,8,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨157,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨221,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R03593

namespace NOTTKernel.R03593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03593

namespace NOTTKernel.R03593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03593

namespace NOTTKernel.R03593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03593

namespace NOTTKernel.R03593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03593

namespace NOTTKernel.R03593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03593

namespace NOTTKernel.R03593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R03593

namespace NOTTKernel.R03593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,21,29],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03593
