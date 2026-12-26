import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090974058160,[],[[50000000000000000,7,4,5],[29551780343610000000,1,7],[2056193722909000000000,5,5,7],[113717572700000000,1,0],[113717572700000000,1,1],[113717572700000000,1,2],[113717572700000000,1,3],[113717572700000000,1,4],[113717572700000000,1,5],[113717572700000000,1,6]]⟩
def wire : List Int := (([8,2,-26421384744481,26,0,0,0,3034780335251,0,0,1,1,0,3023408577981,0,1,0,11371757270,2,1,1,6322352300890,0,1,0,-3287571965639,3,2,1,6310980543620,0,2,2,22743514540,1,-6575143931278,5,2,1,3012036820711,0,1,1,22743514540,7,3,1,6299608786350] ++ ([0,2,5,-9862715896917,3,34115271810,9,2,1,3012036820711,0,1,1,22743514540,11,3,1,6299608786350,0,2,9,-9862715896917,3,34115271810,13,3,1,3000665063441,0,2,9,34115271810,5,34115271810,15,4,1,6288237029080,0,3,13,-13150287862556,11,45487029080,7,45487029080,23,4] ++ [1,45487029080,0,1,7,25016487029080,31,5,1,34115271810,0,2,23,56858786350,15,31270608786350,34,2,1,7198593097802,0,1,2,-1752481593824,35,3,1,7187221340532,0,2,34,34115271810,3,-2628722390736,39,4,1,7175849583262,0,2,35,45487029080,7,-3504963187648,43,4,1,7175849583262])) ++ ([0,2,35,45487029080,11,-3504963187648,47,5,1,7164477825992,0,3,43,56858786350,39,56858786350,15,-4381203984560,55,5,1,921727825992,0,2,39,31270608786350,23,-4381203984560,63,6,1,910356068722,0,3,55,68230543620,47,37524730543620,31,-5257444781472,77,4,1,2989293306171,0,1,13,45487029080] ++ ([79,5,1,6276865271810,0,2,77,-16437859828195,15,56858786350,95,6,1,22743514540,0,2,79,37524730543620,31,68230543620,111,6,1,7153106068722,0,2,79,-5257444781472,47,68230543620,127,7,1,898984311452,0,3,111,43778852300890,95,-6133685578384,63,79602300890,239,7,1,6254121757270,0,1] ++ [111,6292890180164,255,8,1,0,0,2,239,50032974058160,127,7191874491616])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,239,255],26,255,-26421384744481,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3034780335251,0,16371164647175,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,239,255]⟩] [⟨1,3023408577981,0,16359792889905,[(0, 11371757270)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,6322352300890,0,26256624058632,[(0, -3287571965639)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,6310980543620,0,26233880544092,[(2, 22743514540),(1, -6575143931278)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3012036820711,0,16337049375365,[(1, 22743514540)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6299608786350,0,26199765272282,[(5, -9862715896917),(3, 34115271810)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3012036820711,0,19280855652456,[(1, 22743514540)],[9,11,13,15,31,43,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6299608786350,0,32442515272282,[(9, -9862715896917),(3, 34115271810)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3000665063441,0,19246740380646,[(9, 34115271810),(5, 34115271810)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6288237029080,0,32397028243202,[(13, -13150287862556),(11, 45487029080),(7, 45487029080)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,45487029080,0,1183278243202,[(7, 25016487029080)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,34115271810,0,1126419456852,[(23, 56858786350),(15, 31270608786350)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,7198593097802,0,38689918423366,[(2, -1752481593824)],[34,35,39,43,47,55,63,111,127,239,255]⟩] [⟨13,7187221340532,0,38655803151556,[(34, 34115271810),(3, -2628722390736)],[35,39,43,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,7175849583262,0,38610316122476,[(35, 45487029080),(7, -3504963187648)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,7175849583262,0,44853066122476,[(35, 45487029080),(11, -3504963187648)],[43,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,7164477825992,0,44796207336126,[(43, 56858786350),(39, 56858786350),(15, -4381203984560)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,921727825992,0,7339707336126,[(39, 31270608786350),(23, -4381203984560)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,910356068722,0,7271476792506,[(55, 68230543620),(47, 37524730543620),(31, -5257444781472)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨19,2989293306171,0,22145059628657,[(13, 45487029080)],[77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,6276865271810,0,38582919456852,[(77, -16437859828195),(15, 56858786350)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,22743514540,0,1058188913232,[(79, 37524730543620),(31, 68230543620)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,7153106068722,0,50970726792506,[(79, -5257444781472),(47, 68230543620)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,898984311452,0,7191874491616,[(111, 43778852300890),(95, -6133685578384),(63, 79602300890)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨24,6254121757270,0,50032974058160,[(111, 6292890180164)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 50032974058160),(127, 7191874491616)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(25, 121, 1072727608497277),(24, 30, -951882448038520),(23, 91, -130839743946059),(22, 30, -1140669153443440),(21, 21, -35386983160935),(20, 10, -361476395541580),(19, 2, -52615334343562),(18, 40, -142525871257920),(17, 9, -57911314431793),(16, 20, -727982920959540),(15, 6, -208587691343416),(14, 6, -208587691343416),(13, 3, -99356137927675),(12, 1, -31461438303944),(11, 11, -49908429035375),(10, 3, -23803663852797),(9, 8, -276440211832428),(8, 2, -52706308401722),(7, 3, -98853124940037),(6, 1, -26387269472671),(5, 3, -98853124940037),(4, 1, -26387269472671),(3, 2, -62671370114069),(2, 1, -29708956710120),(1, 1, -26410012987211),(0, 1, -26421384744481)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,17,[]⟩,⟨7,14,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩]
def batchB012 : List Choice := [⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R03733

namespace NOTTKernel.R03733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03733

namespace NOTTKernel.R03733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03733

namespace NOTTKernel.R03733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03733

namespace NOTTKernel.R03733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03733

namespace NOTTKernel.R03733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03733

namespace NOTTKernel.R03733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R03733

namespace NOTTKernel.R03733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03733
