import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,7,15,15,31,47],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217034853706110493741400,[],[[6073558845850000000000000000,7,4,5],[113894412256802125000000000000000,5,5,7],[406237500000000000,24,7,1214711769170000,9492800247880647],[2903855670138117176750000000,1,0],[2903855670138117176750000000,1,1],[2903855670138117176750000000,1,2],[2903855670138117176750000000,1,3],[2903855670138117176750000000,1,4],[2903855670138117176750000000,1,5],[2903855670138117176750000000,1,6],[2903855670138117176750000000,1,7]]⟩
def wire : List Int := ([8,0,-30193204655074,13,0,0,1,4081499574200,0,0,1,1,1,4079109002425,0,1,0,2390571775,3,2,1,4076718430650,0,1,1,4781143550,7,3,1,4074327858875,0,1,3,7171715325,15,4,1,6252312287100,0,1,7,-8711937712900,31,5,1,7171715325,0,1] ++ ([15,31225702858875,47,5,1,9374671715325,0,1,15,-15611797141125,63,6,1,3129531143550,0,2,47,37470843430650,31,-18734156569350,95,6,1,4781143550,0,1,31,14343430650,127,7,1,3127140571775,0,2,95,-21856515997575,63,16734002425,175,6,1,6247531143550,0,1,47,18762843430650,191,7] ++ [1,2390571775,0,2,175,43715984002425,63,21889984002425,255,8,1,0,0,2,191,19124574200,127,25017124574200]))
def view : Image := ⟨[0,1,3,7,15,31,47,63,95,127,175,191,255],13,255,-30193204655074,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4081499574200,0,25703060583900,[],[0,1,3,7,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨1,4079109002425,0,25700670012125,[(0, 2390571775)],[1,3,7,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,4076718430650,0,25695888868575,[(1, 4781143550)],[3,7,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,4074327858875,0,25688717153250,[(3, 7171715325)],[7,15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨4,6252312287100,0,34400654866150,[(7, -8711937712900)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨5,7171715325,0,3174952007275,[(15, 31225702858875)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨6,9374671715325,0,59379952007275,[(15, -15611797141125)],[47,63,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨7,3129531143550,0,21909108576625,[(47, 37470843430650),(31, -18734156569350)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨8,4781143550,0,3160608576625,[(31, 14343430650)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,3127140571775,0,25017124574200,[(95, -21856515997575),(63, 16734002425)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨10,6247531143550,0,43735108576625,[(47, 18762843430650)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,2390571775,0,19124574200,[(175, 43715984002425),(63, 21889984002425)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,0,0,0,[(191, 19124574200),(127, 25017124574200)],[255]⟩])))))).toArray,[0,1,3,7,15,31,47,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(12, 6, 10529135572956),(11, 3, 8325194063878),(10, 1, -35739752647799),(9, 3, -72904805936122),(8, 1, -7650752647799),(7, 2, -43431005295598),(6, 1, -54502596078449),(5, 1, -7665096078449),(4, 1, -38890798937324),(3, 1, -30178861224424),(2, 1, -30186032939749),(1, 1, -30190814083299),(0, 1, -30193204655074)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,9,[]⟩,⟨1,8,[]⟩,⟨3,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11089

namespace NOTTKernel.R11089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11089

namespace NOTTKernel.R11089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11089

namespace NOTTKernel.R11089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11089

namespace NOTTKernel.R11089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11089

namespace NOTTKernel.R11089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11089

namespace NOTTKernel.R11089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,7,15,15,31,47],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11089
