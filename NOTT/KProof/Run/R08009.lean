import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054386427568,[],[[50000000000000000,8,6,7],[250000000000000000000,25,7,20,173],[67983034460000000,1,0],[67983034460000000,1,1],[67983034460000000,1,2],[67983034460000000,1,3],[67983034460000000,1,4],[67983034460000000,1,5],[67983034460000000,1,6],[67983034460000000,1,7]]⟩
def wire : List Int := ([8,1,-32770204475603,15,0,0,0,5054386427568,0,0,1,1,1,5047588124122,0,1,0,6798303446,2,1,1,5047588124122,0,1,0,6798303446,3,2,1,5040789820676,0,2,2,13596606892,1,13596606892,5,2,1,5040789820676,0,1,1,13596606892,7,3,1,5033991517230] ++ ([0,2,5,20394910338,3,20394910338,15,4,1,5027193213784,0,1,7,27193213784,31,5,1,5020394910338,0,1,15,33991517230,63,6,1,5013596606892,0,1,31,40789820676,127,7,1,6798303446,0,1,63,35047588124122,135,4,1,5027193213784,0,1,7,27193213784,143,5] ++ [1,5020394910338,0,2,135,33991517230,15,33991517230,159,6,1,5013596606892,0,2,143,40789820676,31,40789820676,191,7,1,5006798303446,0,2,159,47588124122,63,47588124122,255,8,1,0,0,2,191,40054386427568,127,54386427568]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,135,143,159,191,255],15,255,-32770204475603,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5054386427568,0,35244738924056,[],[0,1,2,3,5,7,15,31,63,127,135,143,159,191,255]⟩] (HAppend.hAppend [⟨1,5047588124122,0,35237940620610,[(0, 6798303446)],[1,3,5,7,15,31,63,127,135,143,159,191,255]⟩] [⟨2,5047588124122,0,35237940620610,[(0, 6798303446)],[2,3,7,15,31,63,127,135,143,159,191,255]⟩])) (HAppend.hAppend [⟨3,5040789820676,0,35224344013718,[(2, 13596606892),(1, 13596606892)],[3,7,15,31,63,127,135,143,159,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5040789820676,0,35224344013718,[(1, 13596606892)],[5,7,15,31,63,127,135,143,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5033991517230,0,35203949103380,[(5, 20394910338),(3, 20394910338)],[7,15,31,63,127,135,143,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5027193213784,0,35176755889596,[(7, 27193213784)],[15,31,63,127,143,159,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5020394910338,0,35142764372366,[(15, 33991517230)],[31,63,127,159,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5013596606892,0,35101974551690,[(31, 40789820676)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,6798303446,0,54386427568,[(63, 35047588124122)],[127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5027193213784,0,40176755889596,[(7, 27193213784)],[135,143,159,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5020394910338,0,40142764372366,[(135, 33991517230),(15, 33991517230)],[143,159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5013596606892,0,40101974551690,[(143, 40789820676),(31, 40789820676)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5006798303446,0,40054386427568,[(159, 47588124122),(63, 47588124122)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(191, 40054386427568),(127, 54386427568)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,135,143,159,191]⟩
def initial : Sparse.Cells := [(14, 15, 97118016726795),(13, 12, -390958223749380),(12, 9, -293646960929133),(11, 6, -196009379543478),(10, 3, -98106664323429),(9, 3, 7260444062655),(8, 3, -97882320309711),(7, 3, -98004689771739),(6, 3, -98106664323429),(5, 3, -98188243964781),(4, 1, -32749809565265),(3, 2, -65499619130530),(2, 1, -32763406172157),(1, 1, -32763406172157),(0, 1, -32770204475603)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08009

namespace NOTTKernel.R08009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08009

namespace NOTTKernel.R08009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08009

namespace NOTTKernel.R08009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08009

namespace NOTTKernel.R08009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08009

namespace NOTTKernel.R08009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08009

namespace NOTTKernel.R08009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08009
