import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10355
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008526996657,[],[[48836664148870000,7,3,4],[2558166792557000000000,5,4,6],[23265654969120000000,1,7],[232667170227000000000,5,6,7],[10658745820000000,1,0],[10658745820000000,1,1],[10658745820000000,1,2],[10658745820000000,1,3],[10658745820000000,1,4],[10658745820000000,1,5],[10658745820000000,1,6]]⟩
def wire : List Int := (([8,7,-20189651209302,17,0,0,0,2334026618985,0,0,1,1,0,2332960744403,0,1,0,1065874582,2,1,0,2332960744403,0,1,0,1065874582,3,2,1,2331894869821,0,2,2,2131749164,1,2131749164,5,2,1,2331894869821,0,1,1,2131749164,7,3,1,6102831075217] ++ [0,2,5,-11312808616188,3,-11312808616188,15,4,1,4263498328,0,1,7,24394270307556,23,4,1,6101765200635,0,1,7,4263498328,31,5,1,3197623746,0,2,23,30492837884445,15,5329372910,47,5,1,3197623746,0,1,15,5329372910,63,6,1,2131749164,0,2,47,6395247492]) ++ ([31,6395247492,87,5,1,8193531778156,0,1,23,-10458832887605,95,6,1,2094964201267,0,2,87,36591405461334,31,-12550599465126,127,7,1,2093898326685,0,2,95,7461122074,63,-14642366042647,215,6,1,6099633451471,0,1,87,12563389960110,223,7,1,1065874582,0,2,215,42689973038223,95,14657288286795] ++ [255,8,1,0,0,2,223,8526996656,127,16751186613480]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,215,223,255],17,255,-20189651209302,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2334026618985,0,15205204506349,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,215,223,255]⟩] (HAppend.hAppend [⟨1,2332960744403,0,15204138631767,[(0, 1065874582)],[1,3,5,7,15,23,31,47,63,87,95,127,215,223,255]⟩] [⟨2,2332960744403,0,15204138631767,[(0, 1065874582)],[2,3,7,15,23,31,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2331894869821,0,15202006882603,[(2, 2131749164),(1, 2131749164)],[3,7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2331894869821,0,15202006882603,[(1, 2131749164)],[5,7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6102831075217,0,26514815498791,[(5, -11312808616188),(3, -11312808616188)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,4263498328,0,2120545191235,[(7, 24394270307556)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6101765200635,0,32608053702770,[(7, 4263498328)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,3197623746,0,2115215818325,[(23, 30492837884445),(15, 5329372910)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3197623746,0,2115215818325,[(15, 5329372910)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,2131749164,0,2108820570833,[(47, 6395247492),(31, 6395247492)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨11,8193531778156,0,51257220744785,[(23, -10458832887605)],[87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2094964201267,0,14665815283451,[(87, 36591405461334),(31, -12550599465126)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2093898326685,0,16751186613480,[(95, 7461122074),(63, -14642366042647)],[127,255]⟩]) (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨14,6099633451471,0,42698500034879,[(87, 12563389960110)],[215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1065874582,0,8526996656,[(215, 42689973038223),(95, 14657288286795)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(223, 8526996656),(127, 16751186613480)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(16, 30, 64784136762165),(15, 12, 56117843602527),(14, 3, -88171324892733),(13, 18, -292957389842874),(12, 9, -115696345200564),(11, 3, -125861494773063),(10, 9, -45546900357153),(9, 3, -21298987563834),(8, 6, -24305470020747),(7, 3, -94484996110248),(6, 3, -21314975682564),(5, 3, -94497786605232),(4, 1, -20186453585556),(3, 2, -40372907171112),(2, 1, -20188585334720),(1, 1, -20188585334720),(0, 1, -20189651209302)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,21,[]⟩,⟨5,21,[]⟩,⟨7,20,[]⟩,⟨15,21,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩]
def batchB006 : List Choice := [⟨47,4,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R10355

namespace NOTTKernel.R10355
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10355

namespace NOTTKernel.R10355
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10355

namespace NOTTKernel.R10355
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10355

namespace NOTTKernel.R10355
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10355

namespace NOTTKernel.R10355
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10355

namespace NOTTKernel.R10355
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R10355

namespace NOTTKernel.R10355
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10355
