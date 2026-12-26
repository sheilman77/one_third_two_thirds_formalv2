import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,34],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111110,[],[[30971126531600000,4,0,1],[866380058661000000000,5,0,2],[51990567550200000,4,3,4],[41520015002600000,7,4,5],[2076000750130000000000,5,5,6],[103800037506500000000,25,6,20,157],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5],[158730158730000000,1,6]]⟩
def wire : List Int := (([7,4,-15186284126091,26,0,0,0,3098585880130,0,0,1,1,1,1055543634681,0,1,0,2043042245449,2,1,1,6477857872478,0,1,0,-3379271992348,3,2,1,4434815627029,0,2,2,4086084490898,1,-6758543984696,5,2,1,1906050677469,0,1,1,-1701014085576,7,3,1,5323171802994] ++ ([0,2,5,-10251363376575,3,-2665068527895,9,2,1,481915810130,0,1,1,1147255649102,11,3,1,3861187802478,0,2,9,-10137815977044,3,1720883473653,13,3,1,1332422852918,0,2,9,-2551521128364,5,1720883473653,15,4,1,4749543978443,0,3,13,-13668484502100,11,-3553424703860,7,2294511298204,23,4] ++ [1,605373856297,0,1,7,18871191786788,31,5,1,31746031746,0,2,23,2868139122755,15,23588989733485,34,2,1,6461984856605,0,1,2,31746031746,35,3,1,4418942611156,0,2,34,6129126736347,3,47619047619,39,4,1,5307298787121,0,2,35,-3553424703860,7,63492063492,43,4,1,3845314786605])) ++ ([0,2,35,2294511298204,11,63492063492,47,5,1,4733670962570,0,3,43,-4441780879825,39,2868139122755,15,79365079365,55,5,1,589500840424,0,2,39,23588989733485,23,79365079365,63,6,1,15873015873,0,3,55,3441766947306,47,28306787680182,31,95238095238,98,3,1,6446111840732,0,1,34,47619047619] ++ ([99,4,1,4403069595283,0,2,98,8172168981796,35,63492063492,103,5,1,5291425771248,0,2,99,-4441780879825,39,79365079365,107,5,1,3829441770732,0,2,99,2868139122755,43,79365079365,111,6,1,4717797946697,0,3,107,-5330137055790,103,3441766947306,47,95238095238,119,6,1,573627824551,0,2] ++ [103,28306787680182,55,95238095238,127,7,1,0,0,3,119,4015394771857,111,33024585626879,63,111111111111])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,98,99,103,107,111,119,127],26,127,-15186284126091,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3098585880130,0,10765631203921,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,98,99,103,107,111,119,127]⟩] [⟨1,1055543634681,0,8722588958472,[(0, 2043042245449)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩]) (HAppend.hAppend [⟨2,6477857872478,0,23366696078895,[(0, -3379271992348)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,98,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨3,4434815627029,0,19280611587997,[(2, 4086084490898),(1, -6758543984696)],[3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1906050677469,0,11694316739317,[(1, -1701014085576)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5323171802994,0,21945680115892,[(5, -10251363376575),(3, -2665068527895)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,481915810130,0,7575333309370,[(1, 1147255649102)],[9,11,13,15,31,43,47,63,107,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3861187802478,0,20241914235974,[(9, -10137815977044),(3, 1720883473653)],[11,15,31,43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1332422852918,0,10126854437734,[(9, -2551521128364),(5, 1720883473653)],[13,15,31,47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4749543978443,0,23795338939834,[(13, -13668484502100),(11, -3553424703860),(7, 2294511298204)],[15,31,47,63,111,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,605373856297,0,3074488329104,[(7, 18871191786788)],[23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,31746031746,0,206349206349,[(23, 2868139122755),(15, 23588989733485)],[31,63,127]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,6461984856605,0,29717569824389,[(2, 31746031746)],[34,35,39,43,47,55,63,98,99,103,107,111,119,127]⟩] [⟨13,4418942611156,0,23588443088042,[(34, 6129126736347),(3, 47619047619)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,5307298787121,0,27141867791902,[(35, -3553424703860),(7, 63492063492)],[39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,3845314786605,0,23976117911468,[(35, 2294511298204),(11, 63492063492)],[43,47,63,107,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,4733670962570,0,28417898791293,[(43, -4441780879825),(39, 2868139122755),(15, 79365079365)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,589500840424,0,3552878058417,[(39, 23588989733485),(23, 79365079365)],[55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,15873015873,0,111111111111,[(55, 3441766947306),(47, 28306787680182),(31, 95238095238)],[63,127]⟩] (List.replicate 34 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,6446111840732,0,36052570554010,[(34, 47619047619)],[98,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨20,4403069595283,0,27880401572214,[(98, 8172168981796),(35, 63492063492)],[99,103,107,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,5291425771248,0,32322182452039,[(99, -4441780879825),(39, 79365079365)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,3829441770732,0,27694448571089,[(99, 2868139122755),(43, 79365079365)],[107,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,4717797946697,0,33024585626879,[(107, -5330137055790),(103, 3441766947306),(47, 95238095238)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,573627824551,0,4015394771857,[(103, 28306787680182),(55, 95238095238)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 4015394771857),(111, 33024585626879),(63, 111111111111)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,98,99,103,107,111,119]⟩
def initial : Sparse.Cells := [(25, 99, 972546357211007),(24, 19, 99463403987864),(23, 40, -750736448067532),(22, 10, -137555487064635),(21, 10, -196072696218452),(20, 4, -56814248614789),(19, 1, -18486191039074),(18, 40, 222099031105792),(17, 9, 11611080547354),(16, 20, -400129325604365),(15, 6, -92689985417056),(14, 6, -121967514560553),(13, 3, -46690702747987),(12, 1, -18533810086693),(11, 11, 12458000985791),(10, 3, -8193438531098),(9, 8, -176664895719256),(8, 2, -27670879852469),(7, 3, -53073292754157),(6, 1, -11995986231540),(5, 3, -64807013891462),(4, 1, -14844255966218),(3, 2, -34381257492879),(2, 1, -18565556118439),(1, 1, -13143241880642),(0, 1, -15186284126091)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨98,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00893

namespace NOTTKernel.R00893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00893

namespace NOTTKernel.R00893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00893

namespace NOTTKernel.R00893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00893

namespace NOTTKernel.R00893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00893

namespace NOTTKernel.R00893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00893

namespace NOTTKernel.R00893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,34],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00893
