import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,191],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023402963844,[],[[50000000000000000,7,6,7],[46033526493570000000,1,8],[399247679959000000000,5,7,8],[26003293160000000,1,0],[26003293160000000,1,1],[26003293160000000,1,2],[26003293160000000,1,3],[26003293160000000,1,4],[26003293160000000,1,5],[26003293160000000,1,6],[26003293160000000,1,7]]⟩
def wire : List Int := (([9,2,-46146886895697,28,0,0,0,4624155283885,0,0,1,1,0,4621554954569,0,1,0,2600329316,2,1,1,4621554954569,0,1,0,2600329316,3,2,1,4618954625253,0,2,2,5200658632,1,5200658632,5,2,1,4618954625253,0,1,1,5200658632,7,3,1,4616354295937] ++ ([0,2,5,7800987948,3,7800987948,9,2,1,4618954625253,0,1,1,5200658632,11,3,1,4616354295937,0,2,9,7800987948,3,7800987948,13,3,1,4616354295937,0,2,9,7800987948,5,7800987948,15,4,1,4613753966621,0,3,13,10401317264,11,10401317264,7,10401317264,23,4] ++ [1,6255751646580,0,1,7,-6557589402572,31,5,1,6253151317264,0,2,23,13001646580,15,-8196986753215,35,3,1,4616354295937,0,1,3,7800987948,39,4,1,4613753966621,0,2,35,10401317264,7,10401317264,43,4,1,4613753966621,0,2,35,10401317264,11,10401317264,47,5,1,4611153637305])) ++ ([0,3,43,13001646580,39,13001646580,15,13001646580,55,5,1,6253151317264,0,2,39,-8196986753215,23,13001646580,63,6,1,6250550987948,0,3,55,15601975896,47,-9836384103858,31,15601975896,95,6,1,7800987948,0,1,31,37472101975896,127,7,1,5200658632,0,2,95,18202305212,63,43717452305212] ++ ([151,5,1,10454655957346,0,1,23,-20994521553830,159,6,1,10452055628030,0,2,151,15601975896,31,-25193425864596,183,6,1,10452055628030,0,2,151,15601975896,55,-25193425864596,191,7,1,10449455298714,0,3,183,18202305212,159,18202305212,63,-29392330175362,223,7,1,4206705298714,0,2,159,43717452305212] ++ [95,-29392330175362,255,8,1,4204104969398,0,3,223,20802634528,191,49962802634528,127,-33591234486128,447,8,1,6245350329316,0,1,191,33632839755184,511,9,1,0,0,2,447,56208152963844,255,37836944724582])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447,511],28,511,-46146886895697,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4624155283885,0,33565031059507,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,4621554954569,0,33562430730191,[(0, 2600329316)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] [⟨2,4621554954569,0,33562430730191,[(0, 2600329316)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,4618954625253,0,33557230071559,[(2, 5200658632),(1, 5200658632)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4618954625253,0,33557230071559,[(1, 5200658632)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4616354295937,0,33549429083611,[(5, 7800987948),(3, 7800987948)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4618954625253,0,33557230071559,[(1, 5200658632)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4616354295937,0,33549429083611,[(9, 7800987948),(3, 7800987948)],[11,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4616354295937,0,33549429083611,[(9, 7800987948),(5, 7800987948)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4613753966621,0,33539027766347,[(13, 10401317264),(11, 10401317264),(7, 10401317264)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6255751646580,0,41749016166142,[(7, -6557589402572)],[23,31,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6253151317264,0,41736014519562,[(23, 13001646580),(15, -8196986753215)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4616354295937,0,38150181403652,[(3, 7800987948)],[35,39,43,47,55,63,127,183,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4613753966621,0,38139780086388,[(35, 10401317264),(7, 10401317264)],[39,47,55,63,127,183,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4613753966621,0,38139780086388,[(35, 10401317264),(11, 10401317264)],[43,47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,4611153637305,0,38126778439808,[(43, 13001646580),(39, 13001646580),(15, 13001646580)],[47,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,6253151317264,0,47978764519562,[(39, -8196986753215),(23, 13001646580)],[55,63,127,183,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6250550987948,0,47963162543666,[(55, 15601975896),(47, -9836384103858),(31, 15601975896)],[63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,7800987948,0,4263912543666,[(31, 37472101975896)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5200658632,0,4245710238454,[(95, 18202305212),(63, 43717452305212)],[127,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,10454655957346,0,81590801640218,[(23, -20994521553830)],[151,159,183,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,10452055628030,0,81575199664322,[(151, 15601975896),(31, -25193425864596)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,10452055628030,0,87817949664322,[(151, 15601975896),(55, -25193425864596)],[183,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,10449455298714,0,87799747359110,[(183, 18202305212),(159, 18202305212),(63, -29392330175362)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4206705298714,0,37857747359110,[(159, 43717452305212),(95, -29392330175362)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4204104969398,0,37836944724582,[(223, 20802634528),(191, 49962802634528),(127, -33591234486128)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨26,6245350329316,0,56208152963844,[(191, 33632839755184)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 56208152963844),(255, 37836944724582)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,447]⟩
def initial : Sparse.Cells := [(27, 197, 472456920524182),(26, 62, -2973582401759566),(25, 135, -5146853699293150),(24, 25, -982350405879425),(23, 62, -5058818466580974),(22, 11, -852167758423828),(21, 14, -1090701647084872),(20, 3, -221050187628609),(19, 48, -591519400702543),(18, 11, -180377459138539),(17, 37, -2028887902214180),(16, 8, -429616969806139),(15, 18, -829941875207226),(14, 5, -230604418012685),(13, 5, -230604418012685),(12, 2, -92262569839602),(11, 11, -592570580873395),(10, 3, -158066622967119),(9, 8, -368967068820296),(8, 2, -92262569839602),(7, 3, -138393854759403),(6, 1, -46139085907749),(5, 3, -138393854759403),(4, 1, -46139085907749),(3, 2, -92278171815498),(2, 1, -46144286566381),(1, 1, -46144286566381),(0, 1, -46146886895697)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,63,[]⟩]
def batchB001 : List Choice := [⟨3,52,[]⟩]
def batchB002 : List Choice := [⟨5,50,[]⟩,⟨7,33,[]⟩]
def batchB004 : List Choice := [⟨9,41,[]⟩,⟨11,25,[]⟩,⟨13,24,[]⟩]
def batchB007 : List Choice := [⟨15,17,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,6,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R05221

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05221

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05221

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05221

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05221

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05221

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05221

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05221

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05221

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R05221

namespace NOTTKernel.R05221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,191],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05221
