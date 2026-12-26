import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,127,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007339845033,[],[[45764596198990000,7,7,8],[54235403801010000000,32,8,100,997,9970,5],[8155383370000000,1,0],[8155383370000000,1,1],[8155383370000000,1,2],[8155383370000000,1,3],[8155383370000000,1,4],[8155383370000000,1,5],[8155383370000000,1,6],[8155383370000000,1,7],[8155383370000000,1,8]]⟩
def wire : List Int := (([9,7,-50688178414005,21,0,0,0,5430880225133,0,0,1,1,0,5430064686796,0,1,0,815538337,2,1,0,5430064686796,0,1,0,815538337,3,2,1,5429249148459,0,2,2,1631076674,1,1631076674,5,2,1,5429249148459,0,1,1,1631076674,7,3,1,5428433610122] ++ [0,2,5,2446615011,3,2446615011,11,3,1,5428433610122,0,1,3,2446615011,15,4,1,6565097110311,0,2,11,-4546654000756,7,-4546654000756,21,3,1,5428433610122,0,1,5,2446615011,23,4,1,5427618071785,0,2,21,3262153348,7,3262153348,31,5,1,6564281571974,0,2]) ++ ([23,-5683317500945,15,4077691685,47,5,1,6564281571974,0,1,15,4077691685,63,6,1,6563466033637,0,2,47,4893230022,31,4893230022,127,7,1,6562650495300,0,1,63,5708768359,255,8,1,847896298539,0,1,127,45718033574088,271,5,1,5717200811772,0,1,15,4239481492695,287,6] ++ ([1,5716385273435,0,2,271,4893230022,31,5087377791234,303,6,1,5716385273435,0,2,271,4893230022,47,5087377791234,319,7,1,5715569735098,0,3,303,5708768359,287,5708768359,63,5935274089773,383,8,1,5714754196761,0,2,319,6524306696,127,6783170388312,511,9,1,0,0,2,383,51432787770849] ++ [255,7631066686851])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,271,287,303,319,383,511],21,511,-50688178414005,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5430880225133,0,47684540141745,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,271,287,303,319,383,511]⟩] [⟨1,5430064686796,0,47683724603408,[(0, 815538337)],[1,3,5,7,11,15,21,23,31,47,63,127,255,271,287,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,5430064686796,0,47683724603408,[(0, 815538337)],[2,3,7,11,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩] [⟨3,5429249148459,0,47682093526734,[(2, 1631076674),(1, 1631076674)],[3,7,11,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5429249148459,0,47682093526734,[(1, 1631076674)],[5,7,15,21,23,31,47,63,127,255,271,287,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5428433610122,0,47679646911723,[(5, 2446615011),(3, 2446615011)],[7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5428433610122,0,48817125950249,[(3, 2446615011)],[11,15,31,47,63,127,255,271,287,303,319,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6565097110311,0,53363779951005,[(11, -4546654000756),(7, -4546654000756)],[15,31,47,63,127,255,271,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5428433610122,0,47679646911723,[(5, 2446615011)],[21,23,31,63,127,255,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5427618071785,0,47676384758375,[(21, 3262153348),(7, 3262153348)],[23,31,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6564281571974,0,53359702259320,[(23, -5683317500945),(15, 4077691685)],[31,63,127,255,287,319,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6564281571974,0,53359702259320,[(15, 4077691685)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,6563466033637,0,53354809029298,[(47, 4893230022),(31, 4893230022)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6562650495300,0,53349100260939,[(63, 5708768359)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨14,847896298539,0,7631066686851,[(127, 45718033574088)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5717200811772,0,51449914075926,[(15, 4239481492695)],[271,287,303,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5716385273435,0,51445020845904,[(271, 4893230022),(31, 5087377791234)],[287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5716385273435,0,51445020845904,[(271, 4893230022),(47, 5087377791234)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5715569735098,0,51439312077545,[(303, 5708768359),(287, 5708768359),(63, 5935274089773)],[319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,5714754196761,0,51432787770849,[(319, 6524306696),(127, 6783170388312)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 51432787770849),(255, 7631066686851)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,255,271,287,303,319,383]⟩
def initial : Sparse.Cells := [(20, 66, 50720621930140),(19, 52, -2593108196727628),(18, 38, -1910756956738918),(17, 10, -505620240819210),(16, 14, -710724091780594),(15, 5, -254952288460220),(14, 14, -137511079042294),(13, 14, -777563549079526),(12, 14, -777643471836552),(11, 5, -276129307465270),(10, 9, -501582669591590),(9, 4, -202720092122540),(8, 1, -50683285183983),(7, 5, -276149695923695),(6, 2, -101366570367966),(5, 3, -152049855551949),(4, 1, -50685731798994),(3, 2, -101371463597988),(2, 1, -50687362875668),(1, 1, -50687362875668),(0, 1, -50688178414005)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,2,[1]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09680

namespace NOTTKernel.R09680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09680

namespace NOTTKernel.R09680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09680

namespace NOTTKernel.R09680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09680

namespace NOTTKernel.R09680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09680

namespace NOTTKernel.R09680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09680

namespace NOTTKernel.R09680
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09680
