import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,31,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002214719192,[],[[387632707602500000,0,2,3],[530901129856100000,0,3,4],[50026589585400000,0,5,6],[3146725694590000000,1,7],[2768398990000000,1,0],[2768398990000000,1,1],[2768398990000000,1,2],[2768398990000000,1,3],[2768398990000000,1,4],[2768398990000000,1,5],[2768398990000000,1,6]]⟩
def wire : List Int := (([8,2,-6187808438195,22,0,0,0,316610448752,0,0,1,1,0,316333608853,0,1,0,276839899,2,1,1,316333608853,0,1,0,276839899,3,2,1,316056768954,0,2,2,553679798,1,553679798,5,2,1,316056768954,0,1,1,553679798,7,3,1,315779929055] ++ [0,2,5,830519697,3,830519697,9,2,1,316056768954,0,1,1,3876880755823,11,3,1,315779929055,0,2,9,830519697,3,3877157595722,13,3,1,315779929055,0,2,9,830519697,5,830519697,15,4,1,315503089156,0,3,13,1107359596,11,1107359596,7,1107359596,19,3]) ++ ([1,315779929055,0,1,3,5309841818258,23,4,1,315503089156,0,2,19,1107359596,7,5310118658157,27,4,1,315503089156,0,2,19,3877434435621,11,1107359596,31,5,1,315226249257,0,3,27,1384199495,23,1384199495,15,1384199495,39,4,1,315503089156,0,1,7,1107359596,47,5] ++ ([1,315226249257,0,2,39,1384199495,15,1384199495,55,5,1,315226249257,0,2,39,5310395498056,23,1384199495,63,6,1,314949409358,0,3,55,1661039394,47,1661039394,31,1661039394,95,6,1,314949409358,0,1,31,501926935248,127,7,1,314672569459,0,2,95,1937879293,63,1937879293] ++ [223,7,1,276839899,0,1,95,2202707986213,255,8,1,0,0,2,223,2214719192,127,2517380555672])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,223,255],22,255,-6187808438195,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,316610448752,0,2525132072844,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,223,255]⟩] [⟨1,316333608853,0,2524855232945,[(0, 276839899)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,316333608853,0,2524855232945,[(0, 276839899)],[2,3,7,11,15,19,23,27,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,316056768954,0,2524301553147,[(2, 553679798),(1, 553679798)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,316056768954,0,2524301553147,[(1, 553679798)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,315779929055,0,2523471033450,[(5, 830519697),(3, 830519697)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,316056768954,0,2524301553147,[(1, 3876880755823)],[9,11,13,15,27,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,315779929055,0,2523471033450,[(9, 830519697),(3, 3877157595722)],[11,15,27,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,315779929055,0,2523471033450,[(9, 830519697),(5, 830519697)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,315503089156,0,2522363673854,[(13, 1107359596),(11, 1107359596),(7, 1107359596)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,315779929055,0,2523471033450,[(3, 5309841818258)],[19,23,27,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,315503089156,0,2522363673854,[(19, 1107359596),(7, 5310118658157)],[23,31,55,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,315503089156,0,2522363673854,[(19, 3877434435621),(11, 1107359596)],[27,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,315226249257,0,2520979474359,[(27, 1384199495),(23, 1384199495),(15, 1384199495)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,315503089156,0,2522363673854,[(7, 1107359596)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,315226249257,0,2520979474359,[(39, 1384199495),(15, 1384199495)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,315226249257,0,2520979474359,[(39, 5310395498056),(23, 1384199495)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,314949409358,0,2519318434965,[(55, 1661039394),(47, 1661039394),(31, 1661039394)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,314949409358,0,2204922705405,[(31, 501926935248)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,314672569459,0,2517380555672,[(95, 1937879293),(63, 1937879293)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,276839899,0,2214719192,[(95, 2202707986213)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 2214719192),(127, 2517380555672)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(21, 73, 19102541463085),(20, 18, 9427646245670),(19, 55, -128820900290001),(18, 18, -30221097506164),(17, 37, -98706386144952),(16, 8, -6997156329192),(15, 11, -52514905932710),(14, 3, -18555120117615),(13, 18, -39255782340628),(12, 5, -925542218778),(11, 5, -4380143703220),(10, 2, -1754272200480),(9, 8, -33975012009540),(8, 2, -8495967721577),(7, 3, -6929460968328),(6, 1, -2310650842473),(5, 3, -18558442196403),(4, 1, -6186977918498),(3, 2, -12373955836996),(2, 1, -6187531598296),(1, 1, -6187531598296),(0, 1, -6187808438195)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,70,[]⟩]
def batchB001 : List Choice := [⟨3,41,[]⟩]
def batchB002 : List Choice := [⟨5,64,[]⟩,⟨7,24,[]⟩]
def batchB004 : List Choice := [⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,16,[]⟩,⟨15,10,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,8,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R02988

namespace NOTTKernel.R02988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02988

namespace NOTTKernel.R02988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02988

namespace NOTTKernel.R02988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02988

namespace NOTTKernel.R02988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02988

namespace NOTTKernel.R02988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02988

namespace NOTTKernel.R02988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02988

namespace NOTTKernel.R02988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02988

namespace NOTTKernel.R02988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R02988

namespace NOTTKernel.R02988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,31,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02988
