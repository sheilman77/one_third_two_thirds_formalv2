import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨810000000000,8100315218628000,[1,1,1,2,1,3,3,3,6,3,9,6,15,15],[[396774783631548000000,0,3,4],[3789333389214000000,0,5,6],[1632903532875000000,2,1,2],[2068738498243800000000,1,7],[42831847907100000000,31],[394023285000000000,1,0],[394023285000000000,1,1],[394023285000000000,1,2],[394023285000000000,1,3],[394023285000000000,1,4],[394023285000000000,1,5],[394023285000000000,1,6],[1,34,3,1,1927433155819500000000000],[1,34,5,1,3854866311639000000000000]]⟩
def wire : List Int := ([8,7,-3911782277561,14,0,0,0,255740328548,0,0,1,1,0,255691683698,0,1,0,48644850,2,1,0,215373077948,0,1,0,40367250600,3,2,1,215324433098,-2379547105950,2,2,97289700,1,80734501200,5,2,1,295961644598,-4759094211900,1,1,-80539921800,7,3,1,255594393998] ++ ([0,2,5,121101751800,3,-120809882700,15,4,1,255545749148,0,1,7,194579400,23,4,1,255545749148,0,1,7,4898648698308,31,5,1,255497104298,0,2,23,243224250,15,243224250,47,5,1,255497104298,0,1,15,243224250,63,6,1,255448459448,0,2,47,291869100] ++ [31,291869100,95,6,1,255448459448,0,1,31,47073762794,127,7,1,255399814598,0,2,95,340513950,63,340513950,255,8,1,0,0,1,127,2043198516784]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,255],14,255,-3911782277561,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,255740328548,0,1963923361084,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,255]⟩] (HAppend.hAppend [⟨1,255691683698,0,2004193321984,[(0, 48644850)],[1,3,5,7,15,23,31,47,63,95,127,255]⟩] [⟨2,215373077948,0,1923556110484,[(0, 40367250600)],[2,3,7,15,23,31,47,63,95,127,255]⟩])) (HAppend.hAppend [⟨3,215324433098,-2379547105950,1923458820784,[(2, 97289700),(1, 80734501200)],[3,7,15,23,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,295961644598,-4759094211900,2165370455284,[(1, -80539921800)],[5,7,15,23,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,255594393998,0,2044268703484,[(5, 121101751800),(3, -120809882700)],[7,15,23,31,47,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,255545749148,0,2044074124084,[(7, 194579400)],[15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,255545749148,0,2044074124084,[(7, 4898648698308)],[23,31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,255497104298,0,2043830899834,[(23, 243224250),(15, 243224250)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,255497104298,0,2043830899834,[(15, 243224250)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,255448459448,0,2043539030734,[(47, 291869100),(31, 291869100)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,255448459448,0,2043539030734,[(31, 47073762794)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,255399814598,0,2043198516784,[(95, 340513950),(63, 340513950)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,0,0,0,[(127, 2043198516784)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,95,127]⟩
def initial : Sparse.Cells := [(13, 15, 1259904443457),(12, 15, -29388073308303),(11, 6, -8649785118378),(10, 9, -20743395899175),(9, 3, -11813795025933),(8, 6, -8932227695142),(7, 3, 2880837658041),(6, 3, -11814524698683),(5, 3, -11815108436883),(4, 1, -8751367766411),(3, 2, -12461411080672),(2, 1, -3871415026961),(1, 1, -3911733632711),(0, 1, -3911782277561)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,69,[]⟩]
def batchB001 : List Choice := [⟨5,88,[]⟩]
def batchB002 : List Choice := [⟨7,15,[]⟩,⟨15,10,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10405

namespace NOTTKernel.R10405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10405

namespace NOTTKernel.R10405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10405

namespace NOTTKernel.R10405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10405

namespace NOTTKernel.R10405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10405

namespace NOTTKernel.R10405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10405

namespace NOTTKernel.R10405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10405

namespace NOTTKernel.R10405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10405

namespace NOTTKernel.R10405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10405
