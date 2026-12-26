import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028068211152,[],[[17142599025620000,7,5,6],[26838783829480000,7,6,7],[287086488446600000,4,7,8],[13654984150120000000,32,8,200,1849,9245,3],[31186901280000000,1,0],[31186901280000000,1,1],[31186901280000000,1,2],[31186901280000000,1,3],[31186901280000000,1,4],[31186901280000000,1,5],[31186901280000000,1,6],[31186901280000000,1,7],[31186901280000000,1,8]]⟩
def wire : List Int := (([9,7,-22285808535973,24,0,0,0,2759065041173,0,0,1,1,0,2755946351045,0,1,0,3118690128,2,1,0,2755946351045,0,1,0,3118690128,3,2,1,2752827660917,0,2,2,6237380256,1,6237380256,5,2,1,2752827660917,0,1,1,6237380256,7,3,1,2749708970789] ++ [0,2,5,9356070384,3,9356070384,15,4,1,3622667216332,0,1,7,-3491832982172,31,5,1,4254626788576,0,1,15,-3159797861220,63,6,1,2111168897105,0,1,31,12860747348826,95,6,1,2614811645981,0,1,31,9838890855570,127,7,1,471353754510,0,2,95,15004205240297,63,11478705998165]) ++ ([143,5,1,3223563061097,0,1,15,1995520776175,159,6,1,3855522633341,0,2,143,-3791757433464,31,2394624931410,191,7,1,1712064741870,0,2,159,15004205240297,63,2793729086645,223,7,1,2215707490746,0,2,159,11478705998165,95,2793729086645,255,8,1,72249599275,0,3,223,17147663131768,191,13118521140760] ++ ([127,3192833241880,287,6,1,4182377189301,0,1,31,433497595650,319,7,1,2038919297830,0,2,287,15004205240297,63,505747194925,351,7,1,2542562046706,0,2,287,11478705998165,95,505747194925,383,8,1,399104155235,0,3,351,17147663131768,319,13118521140760,127,577996794200,415,7,1,3783273034066,0,2] ++ [287,2793729086645,159,505747194925,447,8,1,1639815142595,0,3,415,17147663131768,319,3192833241880,191,577996794200,479,8,1,2143457891471,0,3,415,13118521140760,351,3192833241880,223,577996794200,511,9,1,0,0,4,479,19291121023239,447,14758336283355,383,3591937397115,255,650246393475])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511],24,511,-22285808535973,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2759065041173,0,21549614279722,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨1,2755946351045,0,21546495589594,[(0, 3118690128)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2755946351045,0,21546495589594,[(0, 3118690128)],[2,3,7,15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨3,2752827660917,0,21540258209338,[(2, 6237380256),(1, 6237380256)],[3,7,15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2752827660917,0,21540258209338,[(1, 6237380256)],[5,7,15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2749708970789,0,21530902138954,[(5, 9356070384),(3, 9356070384)],[7,15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3622667216332,0,25022735121126,[(7, -3491832982172)],[15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4254626788576,0,28182532982346,[(15, -3159797861220)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,2111168897105,0,15321785633520,[(31, 12860747348826)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,2614811645981,0,18847284875652,[(31, 9838890855570)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,471353754510,0,3843079635355,[(95, 15004205240297),(63, 11478705998165)],[127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,3223563061097,0,24981215341068,[(15, 1995520776175)],[143,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3855522633341,0,28772972774532,[(143, -3791757433464),(31, 2394624931410)],[159,191,223,255,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1712064741870,0,13768767534235,[(159, 15004205240297),(63, 2793729086645)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,2215707490746,0,17797909525243,[(159, 11478705998165),(95, 2793729086645)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,72249599275,0,650246393475,[(223, 17147663131768),(191, 13118521140760),(127, 3192833241880)],[255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,4182377189301,0,31714663778172,[(31, 433497595650)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,2038919297830,0,16710458537875,[(287, 15004205240297),(63, 505747194925)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2542562046706,0,20739600528883,[(287, 11478705998165),(95, 505747194925)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,399104155235,0,3591937397115,[(351, 17147663131768),(319, 13118521140760),(127, 577996794200)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3783273034066,0,31905999415123,[(287, 2793729086645),(159, 505747194925)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,1639815142595,0,14758336283355,[(415, 17147663131768),(319, 3192833241880),(191, 577996794200)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,2143457891471,0,19291121023239,[(415, 13118521140760),(351, 3192833241880),(223, 577996794200)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 19291121023239),(447, 14758336283355),(383, 3591937397115),(255, 650246393475)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(23, 90, 274552375229172),(22, 24, -342817892083362),(21, 24, -256694982025566),(20, 9, -236277823524915),(19, 18, -34741238493780),(18, 6, -106741838498652),(17, 6, -87099771292488),(16, 3, -85455688928841),(15, 24, 11358725882154),(14, 9, -142223890925715),(13, 9, -112005325993155),(12, 6, -162237805025559),(11, 3, -71290225803606),(10, 6, -25964715103008),(9, 3, -57239509149081),(8, 3, -48173939669313),(7, 3, -86756181715791),(6, 3, -77276788132131),(5, 3, -66801289185615),(4, 1, -22276452465589),(3, 2, -44552904931178),(2, 1, -22282689845845),(1, 1, -22282689845845),(0, 1, -22285808535973)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10718

namespace NOTTKernel.R10718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10718

namespace NOTTKernel.R10718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10718

namespace NOTTKernel.R10718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10718

namespace NOTTKernel.R10718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10718

namespace NOTTKernel.R10718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10718

namespace NOTTKernel.R10718
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10718
