import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,127],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217119086599346726163848,[],[[1000000000000000000,24,7,1214711769170000,9492800247880647],[3009146786683407704810000000,1,0],[3009146786683407704810000000,1,1],[3009146786683407704810000000,1,2],[3009146786683407704810000000,1,3],[3009146786683407704810000000,1,4],[3009146786683407704810000000,1,5],[3009146786683407704810000000,1,6],[3009146786683407704810000000,1,7]]⟩
def wire : List Int := ([8,0,-78264715717127,15,0,0,1,10019818013544,0,0,1,1,1,10017340761851,0,1,0,2477251693,3,2,1,10014863510158,0,1,1,4954503386,7,3,1,10012386258465,0,1,3,7431755079,11,3,1,10012386258465,0,1,3,7431755079,15,4,1,10009909006772,0,2] ++ ([11,9909006772,7,9909006772,23,4,1,10009909006772,0,1,7,9909006772,31,5,1,10007431755079,0,2,23,12386258465,15,12386258465,39,4,1,10009909006772,0,1,7,9909006772,47,5,1,10007431755079,0,2,39,12386258465,15,12386258465,55,5,1,10007431755079,0,2,39,12386258465] ++ [23,12386258465,63,6,1,10004954503386,0,3,55,14863510158,47,14863510158,31,14863510158,95,6,1,10004954503386,0,1,31,14863510158,127,7,1,10002477251693,0,2,95,17340761851,63,17340761851,255,8,1,0,0,1,127,80019818013544]))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,255],15,255,-78264715717127,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,10019818013544,0,80089181060948,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] (HAppend.hAppend [⟨1,10017340761851,0,80086703809255,[(0, 2477251693)],[1,3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,10014863510158,0,80081749305869,[(1, 4954503386)],[3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨3,10012386258465,0,80074317550790,[(3, 7431755079)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,10012386258465,0,80074317550790,[(3, 7431755079)],[11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,10009909006772,0,80064408544018,[(11, 9909006772),(7, 9909006772)],[15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,10009909006772,0,80064408544018,[(7, 9909006772)],[23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,10007431755079,0,80052022285553,[(23, 12386258465),(15, 12386258465)],[31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,10009909006772,0,80064408544018,[(7, 9909006772)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨9,10007431755079,0,80052022285553,[(39, 12386258465),(15, 12386258465)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,10007431755079,0,80052022285553,[(39, 12386258465),(23, 12386258465)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,10004954503386,0,80037158775395,[(55, 14863510158),(47, 14863510158),(31, 14863510158)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,10004954503386,0,80037158775395,[(31, 14863510158)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,10002477251693,0,80019818013544,[(95, 17340761851),(63, 17340761851)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(127, 80019818013544)],[255]⟩])))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(14, 11, 20069118782031),(13, 11, -860148879366953),(12, 3, -234638080294722),(11, 8, -625701547452592),(10, 2, -156455113883464),(9, 3, -234682670825196),(8, 1, -78239943200197),(7, 3, -234682670825196),(6, 1, -78239943200197),(5, 2, -156479886400394),(4, 1, -78249852206969),(3, 1, -78249852206969),(2, 1, -78257283962048),(1, 1, -78262238465434),(0, 1, -78264715717127)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11030

namespace NOTTKernel.R11030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11030

namespace NOTTKernel.R11030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11030

namespace NOTTKernel.R11030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11030

namespace NOTTKernel.R11030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11030

namespace NOTTKernel.R11030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11030

namespace NOTTKernel.R11030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,127],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11030
