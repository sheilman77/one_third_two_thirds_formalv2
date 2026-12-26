import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10083069235711,[],[[10530705430900000,7,6,7],[1842178423848000000000,5,7,8],[3946929456910000,28,5,7,3],[15789107880760000000,32,8,200,1849,9245,3],[92299150790000000,1,0],[92299150790000000,1,1],[92299150790000000,1,2],[92299150790000000,1,3],[92299150790000000,1,4],[92299150790000000,1,5],[92299150790000000,1,6],[92299150790000000,1,7],[92299150790000000,1,8]]⟩
def wire : List Int := (([9,7,-23766215838275,17,0,0,0,3240890811862,0,0,1,1,0,3231660896783,0,1,0,9229915079,2,1,0,3231660896783,0,1,0,9229915079,3,2,1,3222430981704,0,2,2,18459830158,1,18459830158,5,2,1,3222430981704,0,1,1,18459830158,7,3,1,3213201066625] ++ [0,2,5,27689745237,3,27689745237,15,4,1,5307890258880,0,1,7,-8378756769020,31,5,1,5298660343801,0,1,15,46149575395,63,6,1,1342500971812,0,1,31,23736956231934,95,6,1,3974619202147,0,1,31,7944246849924,127,7,1,18459830158,0,2,95,27693115603923,63,9268287991578]) ++ ([143,5,1,6614303496105,0,1,15,-6532066186125,159,6,1,6605073581026,0,2,143,55379490474,31,-7838479423350,191,7,1,2648914209037,0,2,159,27693115603923,63,-9144892660575,223,7,1,5281032439372,0,2,159,9268287991578,95,-9144892660575,255,8,1,1324873067383,0,3,223,31649274975912,191,10592329133232] ++ [127,-10451305897800,511,9,1,0,0,1,255,11923857606447]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,511],17,511,-23766215838275,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3240890811862,0,26200568229008,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,511]⟩] (HAppend.hAppend [⟨1,3231660896783,0,26191338313929,[(0, 9229915079)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,511]⟩] [⟨2,3231660896783,0,26191338313929,[(0, 9229915079)],[2,3,7,15,31,63,95,127,143,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3222430981704,0,26172878483771,[(2, 18459830158),(1, 18459830158)],[3,7,15,31,63,95,127,143,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3222430981704,0,26172878483771,[(1, 18459830158)],[5,7,15,31,63,95,127,143,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3213201066625,0,26145188738534,[(5, 27689745237),(3, 27689745237)],[7,15,31,63,95,127,143,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5307890258880,0,34523945507554,[(7, -8378756769020)],[15,31,63,95,127,143,159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5298660343801,0,34477795932159,[(15, 46149575395)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,1342500971812,0,10740839700225,[(31, 23736956231934)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3974619202147,0,29165667312570,[(31, 7944246849924)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,18459830158,0,1472551708647,[(95, 27693115603923),(63, 9268287991578)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6614303496105,0,50264681834076,[(15, -6532066186125)],[143,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6605073581026,0,50209302343602,[(143, 55379490474),(31, -7838479423350)],[159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2648914209037,0,22516186739679,[(159, 27693115603923),(63, -9144892660575)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,5281032439372,0,43573132582359,[(159, 9268287991578),(95, -9144892660575)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,1324873067383,0,11923857606447,[(223, 31649274975912),(191, 10592329133232),(127, -10451305897800)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨16,0,0,0,[(255, 11923857606447)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255]⟩
def initial : Sparse.Cells := [(16, 24, 216299139876831),(15, 24, -69873442677897),(14, 9, -279467148438507),(13, 9, -121540054618407),(12, 6, -235344608331744),(11, 3, -115864977908838),(10, 6, 13667158783521),(9, 3, -72297590074506),(8, 3, -24919461928476),(7, 3, -96130330624278),(6, 3, -96268779350463),(5, 3, -71132509043403),(4, 1, -23738526093038),(3, 2, -47477052186076),(2, 1, -23756985923196),(1, 1, -23756985923196),(0, 1, -23766215838275)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10726

namespace NOTTKernel.R10726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10726

namespace NOTTKernel.R10726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10726

namespace NOTTKernel.R10726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10726

namespace NOTTKernel.R10726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10726

namespace NOTTKernel.R10726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10726

namespace NOTTKernel.R10726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10726
