import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,127,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10085281817275,[],[[50000000000000000,8,7,8],[10000000000000000000,32,8,500,4721,9442,3],[94757574750000000,1,0],[94757574750000000,1,1],[94757574750000000,1,2],[94757574750000000,1,3],[94757574750000000,1,4],[94757574750000000,1,5],[94757574750000000,1,6],[94757574750000000,1,7],[94757574750000000,1,8]]⟩
def wire : List Int := (([9,7,-34462142367955,17,0,0,0,5085281817275,0,0,1,1,0,5075806059800,0,1,0,9475757475,2,1,0,5075806059800,0,1,0,9475757475,3,2,1,5066330302325,0,2,2,18951514950,1,18951514950,5,2,1,5066330302325,0,1,1,18951514950,7,3,1,5056854544850] ++ [0,2,5,28427272425,3,28427272425,15,4,1,5047378787375,0,1,7,37903029900,31,5,1,5037903029900,0,1,15,47378787375,63,6,1,5028427272425,0,1,31,56854544850,127,7,1,5018951514950,0,1,63,66330302325,255,8,1,9475757475,0,1,127,40075806059800,263,4]) ++ ([1,5047378787375,0,1,7,37903029900,271,5,1,5037903029900,0,2,263,47378787375,15,47378787375,287,6,1,5028427272425,0,2,271,56854544850,31,56854544850,319,7,1,5018951514950,0,2,287,66330302325,63,66330302325,383,8,1,5009475757475,0,2,319,75806059800,127,75806059800,511,9] ++ [1,0,0,2,383,45085281817275,255,85281817275]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,255,263,271,287,319,383,511],17,511,-34462142367955,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5085281817275,0,40426409086375,[],[0,1,2,3,5,7,15,31,63,127,255,263,271,287,319,383,511]⟩] (HAppend.hAppend [⟨1,5075806059800,0,40416933328900,[(0, 9475757475)],[1,3,5,7,15,31,63,127,255,263,271,287,319,383,511]⟩] [⟨2,5075806059800,0,40416933328900,[(0, 9475757475)],[2,3,7,15,31,63,127,255,263,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5066330302325,0,40397981813950,[(2, 18951514950),(1, 18951514950)],[3,7,15,31,63,127,255,263,271,287,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5066330302325,0,40397981813950,[(1, 18951514950)],[5,7,15,31,63,127,255,263,271,287,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5056854544850,0,40369554541525,[(5, 28427272425),(3, 28427272425)],[7,15,31,63,127,255,263,271,287,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5047378787375,0,40331651511625,[(7, 37903029900)],[15,31,63,127,255,271,287,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5037903029900,0,40284272724250,[(15, 47378787375)],[31,63,127,255,287,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,5028427272425,0,40227418179400,[(31, 56854544850)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5018951514950,0,40161087877075,[(63, 66330302325)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨10,9475757475,0,85281817275,[(127, 40075806059800)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5047378787375,0,45331651511625,[(7, 37903029900)],[263,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5037903029900,0,45284272724250,[(263, 47378787375),(15, 47378787375)],[271,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5028427272425,0,45227418179400,[(271, 56854544850),(31, 56854544850)],[287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,5018951514950,0,45161087877075,[(287, 66330302325),(63, 66330302325)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,5009475757475,0,45085281817275,[(319, 75806059800),(127, 75806059800)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 45085281817275),(255, 85281817275)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,255,263,271,287,319,383]⟩
def initial : Sparse.Cells := [(16, 18, 182356800931560),(15, 15, -511815226482825),(14, 12, -410361853903860),(13, 9, -308368363148820),(12, 6, -205920036034980),(11, 3, -103102154379615),(10, 3, 17636954703435),(9, 3, -102590463475965),(8, 3, -102789454382940),(7, 3, -102960018017490),(6, 3, -103102154379615),(5, 3, -103215863469315),(4, 1, -34433715095530),(3, 2, -68867430191060),(2, 1, -34452666610480),(1, 1, -34452666610480),(0, 1, -34462142367955)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10776

namespace NOTTKernel.R10776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10776

namespace NOTTKernel.R10776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10776

namespace NOTTKernel.R10776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10776

namespace NOTTKernel.R10776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10776

namespace NOTTKernel.R10776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10776

namespace NOTTKernel.R10776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10776
