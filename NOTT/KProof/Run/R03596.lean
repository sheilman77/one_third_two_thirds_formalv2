import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,21,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005171871144,[],[[459401564984200000,0,1,2],[250440077434000000,0,6,7],[145079178790900000,4,1,2],[1450791787909000000,27,8688],[6464838930000000,1,0],[6464838930000000,1,1],[6464838930000000,1,2],[6464838930000000,1,3],[6464838930000000,1,4],[6464838930000000,1,5],[6464838930000000,1,6],[6464838930000000,1,7]]⟩
def wire : List Int := (([8,6,-14439314862695,23,0,0,0,1561581301211,-8704750727454,0,1,1,0,1666552459478,-8704750727454,1,0,-104971158267,2,1,1,4525387250,0,1,0,1557055913961,3,2,1,109496545517,0,2,2,-209942316534,1,3114111827922,5,2,1,3011080121335,-8704750727454,1,1,1904960326128,7,3,1,1454024207374] ++ [0,2,5,4671167741883,3,-4033582985571,9,2,1,1665905975585,-8704750727454,1,1,1292967786,11,3,1,108850061624,0,2,9,4671167741883,3,1939451679,13,3,1,3010433637442,-8704750727454,2,9,560432664271,5,1939451679,15,4,1,1453377723481,0,3,13,6228223655844,11,-5378110647428,7,2585935572,21,3]) ++ ([1,3010433637442,-8704750727454,1,5,1939451679,23,4,1,1453377723481,0,2,21,6228223655844,7,2585935572,29,4,1,3009787153549,-8704750727454,2,21,2585935572,13,2585935572,31,5,1,1452731239588,0,3,29,7785279569805,23,3232419465,15,3232419465,47,5,1,1452731239588,0,1,15,3232419465,63,6] ++ ([1,1452084755695,0,2,47,3878903358,31,3878903358,85,4,1,3009787153549,-8704750727454,1,21,2585935572,87,5,1,1452731239588,0,2,85,7785279569805,23,3232419465,93,5,1,3009140669656,-8704750727454,2,85,3232419465,29,3232419465,95,6,1,1452084755695,0,3,93,9342335483766,87,3878903358,31,3878903358] ++ [127,7,1,1451438271802,0,2,95,4525387251,63,4525387251,191,7,1,646483893,0,1,63,12664468676954,255,8,1,0,0,2,191,5171871144,127,11611506174416])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,191,255],23,255,-14439314862695,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1561581301211,-8704750727454,7594085286168,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,191,255]⟩] [⟨1,1666552459478,-8704750727454,9361083516663,[(0, -104971158267)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,4525387250,0,6037029372207,[(0, 1557055913961)],[2,3,7,11,15,23,31,47,63,87,95,127,191,255]⟩] (HAppend.hAppend [⟨3,109496545517,0,6246971688741,[(2, -209942316534),(1, 3114111827922)],[3,7,11,15,23,31,47,63,87,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3011080121335,-8704750727454,16296896561945,[(1, 1904960326128)],[5,7,13,15,21,23,29,31,47,63,85,87,93,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1454024207374,0,11625728820062,[(5, 4671167741883),(3, -4033582985571)],[7,15,23,31,47,63,87,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1665905975585,-8704750727454,10916199978945,[(1, 1292967786)],[9,11,13,15,29,31,47,63,93,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,108850061624,0,6245032237062,[(9, 4671167741883),(3, 1939451679)],[11,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3010433637442,-8704750727454,17851366540334,[(9, 560432664271),(5, 1939451679)],[13,15,29,31,47,63,93,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1453377723481,0,11623142884490,[(13, 6228223655844),(11, -5378110647428),(7, 2585935572)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,3010433637442,-8704750727454,17851366540334,[(5, 1939451679)],[21,23,29,31,63,85,87,93,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1453377723481,0,11623142884490,[(21, 6228223655844),(7, 2585935572)],[23,31,63,87,95,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3009787153549,-8704750727454,19405190034830,[(21, 2585935572),(13, 2585935572)],[29,31,63,93,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,1452731239588,0,11619910465025,[(29, 7785279569805),(23, 3232419465),(15, 3232419465)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1452731239588,0,11619910465025,[(15, 3232419465)],[47,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1452084755695,0,11616031561667,[(47, 3878903358),(31, 3878903358)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨16,3009787153549,-8704750727454,19405190034830,[(21, 2585935572)],[85,87,93,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1452731239588,0,11619910465025,[(85, 7785279569805),(23, 3232419465)],[87,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,3009140669656,-8704750727454,20958367045433,[(85, 3232419465),(29, 3232419465)],[93,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,1452084755695,0,11616031561667,[(93, 9342335483766),(87, 3878903358),(31, 3878903358)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,1451438271802,0,11611506174416,[(95, 4525387251),(63, 4525387251)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,646483893,0,5171871144,[(63, 12664468676954)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 5171871144),(127, 11611506174416)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,191]⟩
def initial : Sparse.Cells := [(22, 70, 56732515363179),(21, 23, 18107612805228),(20, 47, -507234840675913),(19, 24, -234272367111996),(18, 4, -86690448608038),(17, 5, -51795695222914),(16, 1, -21339551035037),(15, 23, -273175166764714),(14, 8, -105212235348864),(13, 15, -168052146193084),(12, 3, -65363827250861),(11, 4, -46959104162996),(10, 1, -21342136970609),(9, 8, -105238094704584),(8, 2, -44029448086968),(7, 3, -34390321866243),(6, 1, -23247743780630),(5, 3, -40557699382401),(4, 1, -21344076422288),(3, 2, -24522375458308),(2, 1, -12882258948734),(1, 1, -23249036748416),(0, 1, -23144065590149)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,41,[]⟩,⟨3,18,[]⟩,⟨5,6,[]⟩,⟨7,3,[]⟩,⟨9,16,[]⟩,⟨11,3,[]⟩]
def batchB006 : List Choice := [⟨13,3,[]⟩,⟨15,2,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R03596

namespace NOTTKernel.R03596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03596

namespace NOTTKernel.R03596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03596

namespace NOTTKernel.R03596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03596

namespace NOTTKernel.R03596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03596

namespace NOTTKernel.R03596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03596

namespace NOTTKernel.R03596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R03596

namespace NOTTKernel.R03596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,21,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03596
