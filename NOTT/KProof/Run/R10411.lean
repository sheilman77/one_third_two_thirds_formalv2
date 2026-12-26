import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10411
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010637061867,[],[[181844475318300000,4,4,5],[322784506096500000,4,6,7],[24316024578280000,7,7,8],[252210772802400000,6,8],[11818957630000000,1,0],[11818957630000000,1,1],[11818957630000000,1,2],[11818957630000000,1,3],[11818957630000000,1,4],[11818957630000000,1,5],[11818957630000000,1,6],[11818957630000000,1,7],[11818957630000000,1,8]]⟩
def wire : List Int := (([9,7,-23819436689664,28,0,0,0,2532744789886,0,0,1,1,0,2531562894123,0,1,0,1181895763,2,1,0,2531562894123,0,1,0,1181895763,3,2,1,3369311807960,0,2,2,-1675497827674,1,-1675497827674,5,2,1,2530380998360,0,1,1,2363791526,7,3,1,3500512690229] ++ ([0,2,5,-2910395075607,3,-393602646807,15,4,1,3631713572498,0,1,7,-524803529076,23,4,1,1548503263252,0,1,7,7808037707908,31,5,1,1914691265960,0,2,23,-1830940013540,15,8585111532690,47,5,1,5551580772326,0,1,15,-9599335999140,63,6,1,3834558465788,0,2,47,10302133839228] ++ [31,-11519203198968,111,6,1,2087566695160,0,1,47,20784084462996,127,7,1,370544388622,0,2,111,12019156145766,63,24248098540162,159,6,1,1870390062003,0,1,31,265807223742,191,7,1,3790257261831,0,2,159,-13439070398796,63,310108427699,255,8,1,326243184665,0,2,191,27712112617328,127,354409631656])) ++ ([259,3,1,3043068623295,0,1,3,978729553995,263,4,1,3174269505564,0,2,259,-524803529076,7,1304972738660,271,5,1,3305470387833,0,2,263,-656004411345,15,1631215923325,279,5,1,1222260078587,0,2,263,9760047134885,23,1631215923325,287,6,1,1588448081295,0,3,279,-2197128016248,271,10302133839228] ++ ([31,1957459107990,303,6,1,5225337587661,0,2,271,-11519203198968,47,1957459107990,319,7,1,3508315281123,0,3,303,12019156145766,287,-13439070398796,63,2283702292655,367,7,1,1761323510495,0,2,303,24248098540162,111,2283702292655,383,8,1,44301203957,0,3,367,13736178452304,319,27712112617328,127,2609945477320,415,7] ++ [1,1544146877338,0,2,287,310108427699,159,2283702292655,447,8,1,3464014077166,0,3,415,-15358937598624,319,354409631656,191,2609945477320,511,9,1,0,0,3,447,31176126694494,383,398710835613,255,2936188661985])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,259,263,271,279,287,303,319,367,383,415,447,511],28,511,-23819436689664,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2532744789886,0,18807799960177,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,259,263,271,279,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend [⟨1,2531562894123,0,18806618064414,[(0, 1181895763)],[1,3,5,7,15,23,31,47,63,111,127,159,191,255,259,263,271,279,287,303,319,367,383,415,447,511]⟩] [⟨2,2531562894123,0,19645548874014,[(0, 1181895763)],[2,3,7,15,23,31,47,63,111,127,159,191,255,259,263,271,279,287,303,319,367,383,415,447,511]⟩])) (HAppend.hAppend [⟨3,3369311807960,0,21321046701688,[(2, -1675497827674),(1, -1675497827674)],[3,7,15,23,31,47,63,111,127,159,191,255,259,263,271,279,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2530380998360,0,18804254272888,[(1, 2363791526)],[5,7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3500512690229,0,21714649348495,[(5, -2910395075607),(3, -393602646807)],[7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3631713572498,0,24322663186817,[(7, -524803529076)],[15,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,1548503263252,0,13906611640587,[(7, 7808037707908)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1914691265960,0,15737551654127,[(23, -1830940013540),(15, 8585111532690)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5551580772326,0,35811896921695,[(15, -9599335999140)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3834558465788,0,27256754853095,[(47, 10302133839228),(31, -11519203198968)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2087566695160,0,15027812458699,[(47, 20784084462996)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,370544388622,0,3008656312933,[(111, 12019156145766),(63, 24248098540162)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1870390062003,0,17209230880517,[(31, 265807223742)],[159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,3790257261831,0,30648301279313,[(159, -13439070398796),(63, 310108427699)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨15,326243184665,0,2936188661985,[(191, 27712112617328),(127, 354409631656)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,3043068623295,0,21709868643706,[(3, 978729553995)],[259,263,271,279,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,3174269505564,0,22234672172782,[(259, -524803529076),(7, 1304972738660)],[263,271,279,287,303,319,367,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3305470387833,0,24973886893373,[(263, -656004411345),(15, 1631215923325)],[271,287,303,319,367,383,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1222260078587,0,12474625037897,[(263, 9760047134885),(23, 1631215923325)],[279,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,1588448081295,0,14671753054145,[(279, -2197128016248),(271, 10302133839228),(31, 1957459107990)],[287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5225337587661,0,38382987828079,[(271, -11519203198968),(47, 1957459107990)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3508315281123,0,28110823452941,[(303, 12019156145766),(287, -13439070398796),(63, 2283702292655)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,1761323510495,0,14134889287917,[(303, 24248098540162),(111, 2283702292655)],[367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,44301203957,0,398710835613,[(367, 13736178452304),(319, 27712112617328),(127, 2609945477320)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1544146877338,0,15817189095870,[(287, 310108427699),(159, 2283702292655)],[415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3464014077166,0,31176126694494,[(415, -15358937598624),(319, 354409631656),(191, 2609945477320)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 31176126694494),(383, 398710835613),(255, 2936188661985)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,159,191,255,259,263,271,279,287,303,319,367,383,415,447]⟩
def initial : Sparse.Cells := [(27, 180, 200450572515430),(26, 85, -2460008723389310),(25, 28, -460251553251054),(24, 68, -8522304791964),(23, 14, -171223147538629),(22, 42, -1170630915718493),(21, 11, -398282176547970),(20, 22, -367481219623268),(19, 8, -126048731638700),(18, 8, -203127513080802),(17, 5, -124665731592078),(16, 2, -49030046135160),(15, 27, -87378599030565),(14, 15, -453110388347643),(13, 6, -113294932793094),(12, 12, -54202815522714),(11, 3, -46521161810406),(10, 9, -261972009011064),(9, 3, -108873415199394),(8, 6, -114889776135546),(7, 3, -55076883491022),(6, 3, -80075407201974),(5, 3, -78500996614746),(4, 1, -23815891002375),(3, 2, -50987505243150),(2, 1, -23818254793901),(1, 1, -23818254793901),(0, 1, -23819436689664)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,2,[]⟩,⟨23,7,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,3,[]⟩,⟨127,5,[1,2]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,3,[]⟩,⟨263,2,[]⟩,⟨271,0,[]⟩,⟨279,2,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10411

namespace NOTTKernel.R10411
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10411

namespace NOTTKernel.R10411
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10411

namespace NOTTKernel.R10411
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10411

namespace NOTTKernel.R10411
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10411

namespace NOTTKernel.R10411
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10411

namespace NOTTKernel.R10411
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10411
