import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036977318010,[],[[497750277495400000,4,6,7],[205420452025000000000,5,4,7],[44994450092000000000,5,7,8],[47720823229290000000,32,8,100,953,9530,5],[41085908900000000,1,0],[41085908900000000,1,1],[41085908900000000,1,2],[41085908900000000,1,3],[41085908900000000,1,4],[41085908900000000,1,5],[41085908900000000,1,6],[41085908900000000,1,7],[41085908900000000,1,8]]⟩
def wire : List Int := (([9,7,-43777369460915,21,0,0,0,4809059640937,0,0,1,1,0,4804951050047,0,1,0,4108590890,2,1,0,4804951050047,0,1,0,4108590890,3,2,1,4800842459157,0,2,2,8217181780,1,8217181780,5,2,1,5006262911182,0,1,1,-402623722270,7,3,1,5002154320292] ++ [0,2,5,12325772670,3,-603935583405,11,3,1,4796733868267,0,1,3,12325772670,15,4,1,4998045729402,0,2,11,-805247444540,7,16434363560,21,3,1,4591313416242,0,1,5,1244848484820,23,4,1,4587204825352,0,2,21,16434363560,7,1659797979760,31,5,1,4990452886571,0,2]) ++ ([23,-2016240306095,15,37964214155,47,5,1,5356299340529,0,1,15,-1791268055635,63,6,1,5348706497698,0,2,47,45557056986,31,-2149521666762,111,6,1,12325772669,0,1,47,32063841407160,127,7,1,4732929838,0,2,111,53149899817,63,37407814975020,159,6,1,9716916420460,0,1,31,-28358781203334] ++ [191,7,1,10075170031587,0,2,159,-2507775277889,63,-33085244737223,255,8,1,4731196463727,0,2,191,42751788542880,127,-37811708271112,415,7,1,4985719956733,0,1,159,33118375246089,447,8,1,5343973567860,0,2,415,-2866028889016,191,37849571709816,511,9,1,0,0,2,447,48095762110740,255,42580768173543]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,415,447,511],21,511,-43777369460915,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4809059640937,0,34314187254573,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,415,447,511]⟩] [⟨1,4804951050047,0,34310078663683,[(0, 4108590890)],[1,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend [⟨2,4804951050047,0,34310078663683,[(0, 4108590890)],[2,3,7,11,15,23,31,47,63,111,127,159,191,255,415,447,511]⟩] [⟨3,4800842459157,0,34301861481903,[(2, 8217181780),(1, 8217181780)],[3,7,11,15,23,31,47,63,111,127,159,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5006262911182,0,35123543290003,[(1, -402623722270)],[5,7,15,21,23,31,47,63,111,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5002154320292,0,35111217517333,[(5, 12325772670),(3, -603935583405)],[7,15,23,31,47,63,111,127,159,191,255,415,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4796733868267,0,34289535709233,[(3, 12325772670)],[11,15,31,47,63,111,127,159,191,255,415,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4998045729402,0,35094783153773,[(11, -805247444540),(7, 16434363560)],[15,31,47,63,111,127,159,191,255,415,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4591313416242,0,38027547268154,[(5, 1244848484820)],[21,23,31,63,127,159,191,255,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4587204825352,0,38011112904594,[(21, 16434363560),(7, 1659797979760)],[23,31,63,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4990452886571,0,40027353210689,[(23, -2016240306095),(15, 37964214155)],[31,63,127,159,191,255,415,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5356299340529,0,36886051209408,[(15, -1791268055635)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5348706497698,0,42176874877451,[(47, 45557056986),(31, -2149521666762)],[63,127,191,255,447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,12325772669,0,4822209802248,[(47, 32063841407160)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,4732929838,0,4769059902431,[(111, 53149899817),(63, 37407814975020)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,9716916420460,0,78348108467813,[(31, -28358781203334)],[159,191,255,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,10075170031587,0,85332556716423,[(159, -2507775277889),(63, -33085244737223)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,4731196463727,0,42580768173543,[(191, 42751788542880),(127, -37811708271112)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4985719956733,0,45229733221724,[(159, 33118375246089)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5343973567860,0,48095762110740,[(415, -2866028889016),(191, 37849571709816)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 48095762110740),(255, 42580768173543)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,159,191,255,415,447]⟩
def initial : Sparse.Cells := [(20, 74, 297085330645700),(19, 32, -1305492624870208),(18, 9, -357843663928845),(17, 42, -1724878695316578),(16, 23, -1792394850265987),(15, 9, -655909041143646),(14, 19, -197352524385703),(13, 5, -70605278234850),(12, 14, -650722405300218),(11, 5, -230924485270650),(10, 9, -400680010313640),(9, 4, -170836725167560),(8, 1, -42931036107475),(7, 5, -221968144992475),(6, 2, -87505435831150),(5, 3, -132901517362925),(4, 1, -44175884592295),(3, 2, -87530087376490),(2, 1, -43773260870025),(1, 1, -43773260870025),(0, 1, -43777369460915)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,12,[]⟩,⟨7,10,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09608

namespace NOTTKernel.R09608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09608

namespace NOTTKernel.R09608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09608

namespace NOTTKernel.R09608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09608

namespace NOTTKernel.R09608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09608

namespace NOTTKernel.R09608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09608

namespace NOTTKernel.R09608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09608
