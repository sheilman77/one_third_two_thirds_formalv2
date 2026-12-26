import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062124107696,[],[[50000000000000000,7,6,7],[250000000000000000000,25,7,20,173],[77655134620000000,1,0],[77655134620000000,1,1],[77655134620000000,1,2],[77655134620000000,1,3],[77655134620000000,1,4],[77655134620000000,1,5],[77655134620000000,1,6],[77655134620000000,1,7]]⟩
def wire : List Int := ([8,1,-38823797281161,16,0,0,0,5062124107696,0,0,1,1,1,5054358594234,0,1,0,7765513462,2,1,1,5054358594234,0,1,0,7765513462,3,2,1,6289343080772,0,2,2,-2469968973076,1,-2469968973076,5,2,1,5046593080772,0,1,1,15531026924,7,3,1,6281577567310] ++ ([0,2,5,-3704953459614,3,23296540386,15,4,1,6273812053848,0,1,7,31062053848,31,5,1,6266046540386,0,1,15,38827567310,63,6,1,6258281026924,0,1,31,46593080772,127,7,1,7765513462,0,1,63,43753608594234,131,3,1,6281577567310,0,1,3,23296540386,135,4] ++ [1,6273812053848,0,2,131,31062053848,7,31062053848,143,5,1,6266046540386,0,2,135,38827567310,15,38827567310,159,6,1,6258281026924,0,2,143,46593080772,31,46593080772,191,7,1,6250515513462,0,2,159,54358594234,63,54358594234,255,8,1,0,0,2,191,50004124107696,127,62124107696]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,131,135,143,159,191,255],16,255,-38823797281161,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5062124107696,0,40250558484632,[],[0,1,2,3,5,7,15,31,63,127,131,135,143,159,191,255]⟩] (HAppend.hAppend [⟨1,5054358594234,0,40242792971170,[(0, 7765513462)],[1,3,5,7,15,31,63,127,131,135,143,159,191,255]⟩] [⟨2,5054358594234,0,41485542971170,[(0, 7765513462)],[2,3,7,15,31,63,127,131,135,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6289343080772,0,43955511944246,[(2, -2469968973076),(1, -2469968973076)],[3,7,15,31,63,127,131,135,143,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5046593080772,0,40227261944246,[(1, 15531026924)],[5,7,15,31,63,127,135,143,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6281577567310,0,43932215403860,[(5, -3704953459614),(3, 23296540386)],[7,15,31,63,127,135,143,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6273812053848,0,43901153350012,[(7, 31062053848)],[15,31,63,127,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6266046540386,0,43862325782702,[(15, 38827567310)],[31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,6258281026924,0,43815732701930,[(31, 46593080772)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨9,7765513462,0,62124107696,[(63, 43753608594234)],[127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6281577567310,0,50174965403860,[(3, 23296540386)],[131,135,143,159,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,6273812053848,0,50143903350012,[(131, 31062053848),(7, 31062053848)],[135,143,159,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6266046540386,0,50105075782702,[(135, 38827567310),(15, 38827567310)],[143,159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6258281026924,0,50058482701930,[(143, 46593080772),(31, 46593080772)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,6250515513462,0,50004124107696,[(159, 54358594234),(63, 54358594234)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(191, 50004124107696),(127, 62124107696)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,131,135,143,159,191]⟩
def initial : Sparse.Cells := [(15, 17, 126566440459007),(14, 14, -580257080659150),(13, 11, -456336686483049),(12, 8, -332028016633848),(11, 5, -207400960732705),(10, 2, -82525408400778),(9, 3, 6579411287325),(8, 3, -124681414495377),(7, 3, -124821193737693),(6, 3, -124937676439623),(5, 3, -125030862601167),(4, 1, -38800500740775),(3, 2, -82572001481550),(2, 1, -38816031767699),(1, 1, -38816031767699),(0, 1, -38823797281161)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08007

namespace NOTTKernel.R08007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08007

namespace NOTTKernel.R08007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08007

namespace NOTTKernel.R08007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08007

namespace NOTTKernel.R08007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08007

namespace NOTTKernel.R08007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08007

namespace NOTTKernel.R08007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08007
