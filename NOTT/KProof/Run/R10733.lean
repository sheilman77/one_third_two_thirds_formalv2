import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023758845705,[],[[49474168678310000,7,5,6],[927764348140000000000,5,6,8],[5258313216900000,32,7,20000,171607,9245,3],[20098262598455000000,32,8,200,1849,9245,3],[26398717450000000,1,0],[26398717450000000,1,1],[26398717450000000,1,2],[26398717450000000,1,3],[26398717450000000,1,4],[26398717450000000,1,5],[26398717450000000,1,6],[26398717450000000,1,7],[26398717450000000,1,8]]⟩
def wire : List Int := (([9,7,-36566925239946,19,0,0,0,4148577629733,0,0,1,1,0,4145937757988,0,1,0,2639871745,2,1,0,4145937757988,0,1,0,2639871745,3,2,1,4143297886243,0,2,2,5279743490,1,5279743490,5,2,1,4143297886243,0,1,1,5279743490,7,3,1,4140658014498] ++ [0,2,5,7919615235,3,7919615235,15,4,1,4138018142753,0,1,7,10559486980,31,5,1,6292823081648,0,1,15,-10774024694475,63,6,1,113085879573,0,1,31,37078423212450,95,6,1,9382071381454,0,1,31,-18535489798836,127,7,1,3202334179379,0,2,95,43258160414525,63,-21624738098642]) ++ ([159,6,1,6185016945565,0,1,31,646836816498,191,7,1,5279743490,0,2,159,43258160414525,63,754642952581,223,7,1,9274265245371,0,2,159,-21624738098642,95,754642952581,255,8,1,3094528043296,0,3,223,49437897616600,191,-24713986398448,127,862449088664,351,7,1,6287543338158,0,1,95,21661696303072] ++ [383,8,1,107806136083,0,2,351,49437897616600,127,24756224346368,479,8,1,6179737202075,0,2,351,862449088664,223,24756224346368,511,9,1,0,0,3,479,55617634818675,383,970255224747,255,27850752389664]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,351,383,479,511],19,511,-36566925239946,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4148577629733,0,30222206179222,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,351,383,479,511]⟩] [⟨1,4145937757988,0,30219566307477,[(0, 2639871745)],[1,3,5,7,15,31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,4145937757988,0,30219566307477,[(0, 2639871745)],[2,3,7,15,31,63,95,127,159,191,223,255,351,383,479,511]⟩] [⟨3,4143297886243,0,30214286563987,[(2, 5279743490),(1, 5279743490)],[3,7,15,31,63,95,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4143297886243,0,30214286563987,[(1, 5279743490)],[5,7,15,31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4140658014498,0,30206366948752,[(5, 7919615235),(3, 7919615235)],[7,15,31,63,95,127,159,191,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4138018142753,0,30195807461772,[(7, 10559486980)],[15,31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6292823081648,0,40969832156247,[(15, -10774024694475)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,113085879573,0,3891408943797,[(31, 37078423212450)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨9,9382071381454,0,68984639985640,[(31, -18535489798836)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3202334179379,0,25726479571115,[(95, 43258160414525),(63, -21624738098642)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,6185016945565,0,46394926405741,[(31, 646836816498)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5279743490,0,3136765991216,[(159, 43258160414525),(63, 754642952581)],[191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,9274265245371,0,77288650006264,[(159, -21624738098642),(95, 754642952581)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3094528043296,0,27850752389664,[(223, 49437897616600),(191, -24713986398448),(127, 862449088664)],[255,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨15,6287543338158,0,50408152841347,[(95, 21661696303072)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,107806136083,0,970255224747,[(351, 49437897616600),(127, 24756224346368)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,6179737202075,0,55617634818675,[(351, 862449088664),(223, 24756224346368)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(479, 55617634818675),(383, 970255224747),(255, 27850752389664)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(18, 36, 181251678527064),(17, 9, -381603892481028),(16, 9, 927764676468),(15, 3, -132565034138205),(14, 18, -448676747073126),(13, 6, -400163551687023),(12, 6, -38673117113664),(11, 3, -140003143201419),(10, 6, -163358240113335),(9, 3, -197550123047421),(8, 3, -30708384013563),(7, 3, -141943653650913),(6, 3, -109621579567488),(5, 3, -109653258028428),(4, 1, -36559005624711),(3, 2, -73118011249422),(2, 1, -36564285368201),(1, 1, -36564285368201),(0, 1, -36566925239946)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,6,[]⟩,⟨63,5,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10733

namespace NOTTKernel.R10733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10733

namespace NOTTKernel.R10733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10733

namespace NOTTKernel.R10733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10733

namespace NOTTKernel.R10733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10733

namespace NOTTKernel.R10733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10733

namespace NOTTKernel.R10733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10733
