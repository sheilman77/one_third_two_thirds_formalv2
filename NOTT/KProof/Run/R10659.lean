import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,95,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066355910549,[],[[233118846835300000,3,5,6,5],[38344057658230000,7,7,8],[7668811531646000000,32,8,500,4721,9442,3],[73728789500000000,1,0],[73728789500000000,1,1],[73728789500000000,1,2],[73728789500000000,1,3],[73728789500000000,1,4],[73728789500000000,1,5],[73728789500000000,1,6],[73728789500000000,1,7],[73728789500000000,1,8]]⟩
def wire : List Int := (([9,7,-31923477570494,23,0,0,0,3900761676371,0,0,1,1,0,3893388797421,0,1,0,7372878950,2,1,0,3893388797421,0,1,0,7372878950,3,2,1,3886015918471,0,2,2,14745757900,1,14745757900,5,2,1,3886015918471,0,1,1,14745757900,7,3,1,4831684592617] ++ [0,2,5,-2837006022438,3,-2837006022438,15,4,1,5041112241224,0,1,7,-837710594428,31,5,1,5033739362274,0,1,15,36864394750,47,5,1,2485750366365,0,1,15,12776809374295,63,6,1,2478377487415,0,2,47,44237273700,31,15332171249154,95,6,1,7357554951677,0,1,31,-13942893536418]) ++ ([127,7,1,4802193076818,0,2,95,17887533124013,63,-16266709125821,223,7,1,2562734753809,0,1,95,33563741385076,255,8,1,7372878950,0,2,223,20442894998872,127,38358561582944,263,4,1,4824311713667,0,1,7,29491515800,271,5,1,5033739362274,0,2,263,-1047138243035,15,36864394750,287,6] ++ ([1,5026366483324,0,2,271,44237273700,31,44237273700,303,6,1,2478377487415,0,2,271,15332171249154,47,44237273700,319,7,1,2471004608465,0,3,303,51610152650,287,17887533124013,63,51610152650,351,7,1,7350182072727,0,2,287,-16266709125821,95,51610152650,383,8,1,4794820197868,0,3,351,20442894998872] ++ [319,-18590524715224,127,58983031600,479,8,1,2555361874859,0,2,351,38358561582944,223,58983031600,511,9,1,0,0,3,479,22998256873731,383,43153381780812,255,66355910550])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511],23,511,-31923477570494,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3900761676371,0,31326657035652,[],[0,1,2,3,5,7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩] [⟨1,3893388797421,0,31319284156702,[(0, 7372878950)],[1,3,5,7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,3893388797421,0,31319284156702,[(0, 7372878950)],[2,3,7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend [⟨3,3886015918471,0,31304538398802,[(2, 14745757900),(1, 14745757900)],[3,7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3886015918471,0,31304538398802,[(1, 14745757900)],[5,7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4831684592617,0,34141544421240,[(5, -2837006022438),(3, -2837006022438)],[7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5041112241224,0,34979255015668,[(7, -837710594428)],[15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5033739362274,0,37490379616827,[(15, 36864394750)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,2485750366365,0,22202445641373,[(15, 12776809374295)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2478377487415,0,22158208367673,[(47, 44237273700),(31, 15332171249154)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,7357554951677,0,54072992294498,[(31, -13942893536418)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,4802193076818,0,38424917493494,[(95, 17887533124013),(63, -16266709125821)],[127,255,383,511]⟩] (List.replicate 95 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2562734753809,0,20509250909422,[(95, 33563741385076)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,7372878950,0,66355910550,[(223, 20442894998872),(127, 38358561582944)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,4824311713667,0,38899500224357,[(7, 29491515800)],[263,271,287,303,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5033739362274,0,39946638467392,[(263, -1047138243035),(15, 36864394750)],[271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5026366483324,0,42450390189601,[(271, 44237273700),(31, 44237273700)],[287,319,351,383,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2478377487415,0,24614467218238,[(271, 15332171249154),(47, 44237273700)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,2471004608465,0,24562857065588,[(303, 51610152650),(287, 17887533124013),(63, 51610152650)],[319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,7350182072727,0,61356818456675,[(287, -16266709125821),(95, 51610152650)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,4794820197868,0,43153381780812,[(351, 20442894998872),(319, -18590524715224),(127, 58983031600)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,2555361874859,0,22998256873731,[(351, 38358561582944),(223, 58983031600)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 22998256873731),(383, 43153381780812),(255, 66355910550)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479]⟩
def initial : Sparse.Cells := [(22, 72, 509348979174726),(21, 15, -202072434103362),(20, 45, -1613781364326039),(19, 12, -614797032272184),(18, 24, -477387150272559),(17, 9, -190157727729852),(16, 9, -320105166521211),(15, 6, -213885668517231),(14, 3, -104126620320846),(13, 12, 37530473435022),(12, 3, -47755089921306),(11, 9, -321270175886784),(10, 3, -148446314076534),(9, 6, -128886206427363),(8, 3, -68397798528645),(7, 3, -106617633467280),(6, 3, -106728226651530),(5, 3, -104215094868246),(4, 1, -31901358933644),(3, 2, -63802717867288),(2, 1, -31916104691544),(1, 1, -31916104691544),(0, 1, -31923477570494)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10659

namespace NOTTKernel.R10659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10659

namespace NOTTKernel.R10659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10659

namespace NOTTKernel.R10659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10659

namespace NOTTKernel.R10659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10659

namespace NOTTKernel.R10659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10659

namespace NOTTKernel.R10659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,95,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10659
