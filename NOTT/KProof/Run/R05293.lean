import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,31,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026235417261,[],[[84434679279200000,4,5,6],[32538343429450000,7,6,7],[29509094321320000,7,7,8],[15150465099860000000,1,9],[1438486463872000000000,5,8,9],[26235417260000000,1,0],[26235417260000000,1,1],[26235417260000000,1,2],[26235417260000000,1,3],[26235417260000000,1,4],[26235417260000000,1,5],[26235417260000000,1,6],[26235417260000000,1,7],[26235417260000000,1,8]]⟩
def wire : List Int := (([10,2,-14965623035480,33,0,0,0,1538658385517,0,0,1,1,0,1536034843791,0,1,0,2623541726,2,1,1,1536034843791,0,1,0,2623541726,3,2,1,1594879748581,0,2,2,-117689809580,1,-117689809580,5,2,1,1533411302065,0,1,1,5247083452,7,3,1,1592256206855] ++ ([0,2,5,-176534714370,3,7870625178,9,2,1,1533411302065,0,1,1,5247083452,11,3,1,1592256206855,0,2,9,-176534714370,3,7870625178,13,3,1,1530787760339,0,2,9,7870625178,5,7870625178,15,4,1,1589632665129,0,3,13,-235379619160,11,10494166904,7,10494166904,23,4] ++ [1,1589632665129,0,1,7,10494166904,31,5,1,4629153099087,0,2,23,-15197602169790,15,-15197602169790,35,3,1,686440967548,0,1,3,2725316343099,39,4,1,683817425822,0,2,35,10494166904,7,3633755124132,43,4,1,683817425822,0,2,35,10494166904,11,3633755124132,47,5,1,681193884096])) ++ (([0,3,43,13117708630,39,13117708630,15,4542193905165,55,5,1,681193884096,0,2,39,13117708630,23,4542193905165,63,6,1,3720714318054,0,3,55,-18237122603748,47,-18237122603748,31,5450632686198,95,6,1,1346833034754,0,1,31,19693920385998,127,7,1,438394253721,0,2,95,6359071467231,63,22976240450331] ++ [159,6,1,4196005928818,0,1,31,2598883021614,191,7,1,3287567147785,0,2,159,6359071467231,63,3032030191883,223,7,1,913685864485,0,2,159,22976240450331,95,3032030191883,255,8,1,5247083452,0,3,223,7267510248264,191,26258560514664,127,3465177362152,287,6,1,4700466061749,0,1,31,-427877775972]) ++ ([319,7,1,3792027280716,0,2,287,6359071467231,63,-499190738634,351,7,1,1418145997416,0,2,287,22976240450331,95,-499190738634,383,8,1,509707216383,0,3,351,7267510248264,319,26258560514664,127,-570503701296,415,7,1,4267318891480,0,2,287,3032030191883,159,-499190738634,447,8,1,3358880110447,0,3] ++ [415,7267510248264,319,3465177362152,191,-570503701296,479,8,1,984998827147,0,3,415,26258560514664,351,3465177362152,223,-570503701296,511,9,1,76560046114,0,4,479,8175949029297,447,29540880578997,383,3898324532421,255,-641816663958,1023,10,1,0,0,1,511,765600461140])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023],33,1023,-14965623035480,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1538658385517,0,10961940956696,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (HAppend.hAppend [⟨1,1536034843791,0,10959317414970,[(0, 2623541726)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] [⟨2,1536034843791,0,10959317414970,[(0, 2623541726)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1594879748581,0,11077007224550,[(2, -117689809580),(1, -117689809580)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1533411302065,0,11798417124309,[(1, 5247083452)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1592256206855,0,11974951838679,[(5, -176534714370),(3, 7870625178)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1533411302065,0,11798417124309,[(1, 5247083452)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1592256206855,0,11974951838679,[(9, -176534714370),(3, 7870625178)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1530787760339,0,12634893291922,[(9, 7870625178),(5, 7870625178)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1589632665129,0,12870272911082,[(13, -235379619160),(11, 10494166904),(7, 10494166904)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1589632665129,0,12870272911082,[(7, 10494166904)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,4629153099087,0,29641953012563,[(23, -15197602169790),(15, -15197602169790)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,686440967548,0,8351690881451,[(3, 2725316343099)],[35,39,43,47,55,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,683817425822,0,8341196714547,[(35, 10494166904),(7, 3633755124132)],[39,47,55,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,683817425822,0,8341196714547,[(35, 10494166904),(11, 3633755124132)],[43,47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,681193884096,0,8328079005917,[(43, 13117708630),(39, 13117708630),(15, 4542193905165)],[47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,681193884096,0,8328079005917,[(39, 13117708630),(23, 4542193905165)],[55,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3720714318054,0,26565201609665,[(55, -18237122603748),(47, -18237122603748),(31, 5450632686198)],[63,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,1346833034754,0,9948032626565,[(31, 19693920385998)],[95,127,223,255,351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,438394253721,0,3588961159334,[(95, 6359071467231),(63, 22976240450331)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,4196005928818,0,30367534495777,[(31, 2598883021614)],[159,191,223,255,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3287567147785,0,26382344311846,[(159, 6359071467231),(63, 3032030191883)],[191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,913685864485,0,7391294045446,[(159, 22976240450331),(95, 3032030191883)],[223,255,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,5247083452,0,123783797182,[(223, 7267510248264),(191, 26258560514664),(127, 3465177362152)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,4700466061749,0,34907675692156,[(31, -427877775972)],[287,319,351,383,415,447,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3792027280716,0,30922485508225,[(287, 6359071467231),(63, -499190738634)],[319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1418145997416,0,11931435241825,[(287, 22976240450331),(95, -499190738634)],[351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,509707216383,0,4663924993561,[(351, 7267510248264),(319, 26258560514664),(127, -570503701296)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,4267318891480,0,35200110005101,[(287, 3032030191883),(159, -499190738634)],[415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,3358880110447,0,30306481040137,[(415, 7267510248264),(319, 3465177362152),(191, -570503701296)],[447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,984998827147,0,8941549490437,[(415, 26258560514664),(351, 3465177362152),(223, -570503701296)],[479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,76560046114,0,765600461140,[(479, 8175949029297),(447, 29540880578997),(383, 3898324532421),(255, -641816663958)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨32,0,0,0,[(511, 765600461140)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(32, 420, 1280691299458782),(31, 420, 959139105779982),(30, 66, -316137562066164),(29, 118, -2806406149876668),(28, 22, -614836653546347),(27, 118, -378910844134140),(26, 22, -207404929695195),(25, 48, -1327174300357896),(24, 11, -337996128152766),(23, 118, 50889189123072),(22, 22, -135267130686062),(21, 48, -1163224757155321),(20, 11, -304701759379320),(19, 48, -237243566584521),(18, 11, -116656348371096),(17, 37, -1040657901015213),(16, 8, -90624688416877),(15, 18, -202535511831992),(14, 5, -59068416695250),(13, 5, -59068416695250),(12, 2, -24710745920470),(11, 11, -333289472617074),(10, 3, -45248441980272),(9, 8, -120867406769112),(8, 2, -29899763570248),(7, 3, -45279924480984),(6, 1, -14957752410302),(5, 3, -45279924480984),(4, 1, -14957752410302),(3, 2, -30161378606668),(2, 1, -14962999493754),(1, 1, -14962999493754),(0, 1, -14965623035480)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,31,[]⟩,⟨3,23,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩]
def batchB010 : List Choice := [⟨35,16,[]⟩,⟨39,7,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,3,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R05293

namespace NOTTKernel.R05293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05293

namespace NOTTKernel.R05293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05293

namespace NOTTKernel.R05293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05293

namespace NOTTKernel.R05293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05293

namespace NOTTKernel.R05293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05293

namespace NOTTKernel.R05293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R05293

namespace NOTTKernel.R05293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,31,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05293
