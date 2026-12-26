import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003913656398,[],[[723202923340100000,0,4,5],[13839853832990000,7,4,5],[58705937365350000,26,7,20000,163707],[10493331799600000000,26,8,20,177],[4348507110000000,1,0],[4348507110000000,1,1],[4348507110000000,1,2],[4348507110000000,1,3],[4348507110000000,1,4],[4348507110000000,1,5],[4348507110000000,1,6],[4348507110000000,1,7],[4348507110000000,1,8]]⟩
def wire : List Int := ([9,1,-13445036906240,16,0,0,0,1387899039697,0,0,1,1,1,1387464188986,0,1,0,434850711,2,1,1,1387464188986,0,1,0,434850711,3,2,1,1387029338275,0,2,2,869701422,1,869701422,5,2,1,1387029338275,0,1,1,869701422,7,3,1,1386594487564] ++ ([0,2,5,1304552133,3,1304552133,15,4,1,1730149203872,0,1,7,-1374218865232,31,5,1,1739402844,0,1,15,8642049005140,47,5,1,3113699736460,0,1,15,314276570461,63,6,1,1385289935432,0,2,47,10370458806168,31,-8301303195528,95,6,1,1304552133,0,1,31,2609104266] ++ [127,7,1,1384855084721,0,2,95,-9684853728116,63,3043954977,191,7,1,210736337414,0,1,63,8221875186126,255,8,1,210301486703,0,2,191,3478805688,127,9396428784144,383,8,1,1174553598018,0,1,127,1682411893624,511,9,1,0,0,2,383,10570982382162,255,1892713380327]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,383,511],16,511,-13445036906240,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1387899039697,0,8877336784795,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,1387464188986,0,8876901934084,[(0, 434850711)],[1,3,5,7,15,31,47,63,95,127,191,255,383,511]⟩] [⟨2,1387464188986,0,8876901934084,[(0, 434850711)],[2,3,7,15,31,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1387029338275,0,8876032232662,[(2, 869701422),(1, 869701422)],[3,7,15,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1387029338275,0,8876032232662,[(1, 869701422)],[5,7,15,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1386594487564,0,8874727680529,[(5, 1304552133),(3, 1304552133)],[7,15,31,47,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1730149203872,0,10248946545761,[(7, -1374218865232)],[15,31,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1739402844,0,1606897540621,[(15, 8642049005140)],[31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3113699736460,0,20488526178309,[(15, 314276570461)],[47,63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1385289935432,0,10118067372141,[(47, 10370458806168),(31, -8301303195528)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1304552133,0,1604288436355,[(31, 2609104266)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,1384855084721,0,11289142164471,[(95, -9684853728116),(63, 3043954977)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,210736337414,0,1896192186015,[(63, 8221875186126)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,210301486703,0,1892713380327,[(191, 3478805688),(127, 9396428784144)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,1174553598018,0,10570982382162,[(127, 1682411893624)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 10570982382162),(255, 1892713380327)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(15, 24, 10016396605848),(14, 9, -88233992529783),(13, 15, -25279153008732),(12, 6, -6492185327757),(11, 9, -103375699572399),(10, 3, -18515965673400),(9, 6, -55823436444513),(8, 3, -43507110290235),(7, 3, -18523792986198),(6, 3, -44449940001618),(5, 3, -40327283405922),(4, 1, -13443732354107),(3, 2, -26887464708214),(2, 1, -13444602055529),(1, 1, -13444602055529),(0, 1, -13445036906240)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,94,[]⟩]
def batchB001 : List Choice := [⟨2,67,[]⟩]
def batchB002 : List Choice := [⟨3,40,[]⟩,⟨5,35,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨15,10,[]⟩,⟨31,7,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R07950

namespace NOTTKernel.R07950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07950

namespace NOTTKernel.R07950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07950

namespace NOTTKernel.R07950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07950

namespace NOTTKernel.R07950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07950

namespace NOTTKernel.R07950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07950

namespace NOTTKernel.R07950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07950

namespace NOTTKernel.R07950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07950

namespace NOTTKernel.R07950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R07950

namespace NOTTKernel.R07950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07950
