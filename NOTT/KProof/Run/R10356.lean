import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10356
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006210372121,[],[[824525899905300000,0,3,4],[8773705004740000,7,3,4],[8781467969890000000,1,7],[7762965150000000,1,0],[7762965150000000,1,1],[7762965150000000,1,2],[7762965150000000,1,3],[7762965150000000,1,4],[7762965150000000,1,5],[7762965150000000,1,6]]⟩
def wire : List Int := ([8,7,-10707727620818,16,0,0,0,883580872593,0,0,1,1,0,882804576078,0,1,0,776296515,2,1,0,882804576078,0,1,0,776296515,3,2,1,882028279563,0,2,2,1552593030,1,1552593030,5,2,1,882028279563,0,1,1,1552593030,7,3,1,1099322420941] ++ ([0,2,5,-651882424134,3,-651882424134,15,4,1,3105186060,0,1,7,4384868939524,23,4,1,1975916624900,0,1,7,4738882183217,31,5,1,879699390019,0,2,23,5481086174405,15,-4382971019795,47,5,1,2328889545,0,1,15,3881482575,63,6,1,878923093504,0,2,47,-5259565223754] ++ [31,4657779090,87,5,1,1975140328385,0,1,23,3881482575,95,6,1,878923093504,0,2,87,6577303409286,31,4657779090,127,7,1,878146796989,0,2,95,5434075605,63,5434075605,223,7,1,776296515,0,1,95,6147027578923,255,8,1,0,0,2,223,6210372120,127,7025174375912]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,223,255],16,255,-10707727620818,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,883580872593,0,5510240115273,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,223,255]⟩] (HAppend.hAppend [⟨1,882804576078,0,5509463818758,[(0, 776296515)],[1,3,5,7,15,23,31,47,63,87,95,127,223,255]⟩] [⟨2,882804576078,0,5509463818758,[(0, 776296515)],[2,3,7,15,23,31,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,882028279563,0,5507911225728,[(2, 1552593030),(1, 1552593030)],[3,7,15,23,31,47,63,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,882028279563,0,5507911225728,[(1, 1552593030)],[5,7,15,23,31,47,63,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1099322420941,0,6159793649862,[(5, -651882424134),(3, -651882424134)],[7,15,23,31,47,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3105186060,0,1774924710338,[(7, 4384868939524)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1975916624900,0,11638981904538,[(7, 4738882183217)],[23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,879699390019,0,6157895730133,[(23, 5481086174405),(15, -4382971019795)],[31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2328889545,0,1771043227763,[(15, 3881482575)],[47,63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,878923093504,0,7030608451517,[(47, -5259565223754),(31, 4657779090)],[63,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨11,1975140328385,0,12730541360329,[(23, 3881482575)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,878923093504,0,6153237951043,[(87, 6577303409286),(31, 4657779090)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,878146796989,0,7025174375912,[(95, 5434075605),(63, 5434075605)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨14,776296515,0,6210372120,[(95, 6147027578923)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(223, 6210372120),(127, 7025174375912)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,223]⟩
def initial : Sparse.Cells := [(15, 27, 32672097055986),(14, 9, 17761464543471),(13, 18, -111598399602981),(12, 9, -37561783666836),(11, 3, -19843552468845),(10, 9, -74134429297035),(9, 3, -20905592199924),(8, 6, -37478088100389),(7, 3, -19855196916570),(6, 3, -20917236647649),(5, 3, -34071843466221),(4, 1, -10705398731273),(3, 2, -21410797462546),(2, 1, -10706951324303),(1, 1, -10706951324303),(0, 1, -10707727620818)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,34,[]⟩,⟨5,34,[]⟩,⟨7,20,[]⟩]
def batchB003 : List Choice := [⟨15,11,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10356

namespace NOTTKernel.R10356
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10356

namespace NOTTKernel.R10356
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10356

namespace NOTTKernel.R10356
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10356

namespace NOTTKernel.R10356
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10356

namespace NOTTKernel.R10356
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10356

namespace NOTTKernel.R10356
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10356

namespace NOTTKernel.R10356
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10356
