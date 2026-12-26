import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,34],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10094923687767,[],[[47879443840950000,7,4,5],[4359766927800000000,1,6],[26503759208370000000,1,7],[2149433924229000000000,5,5,7],[118654609710000000,1,0],[118654609710000000,1,1],[118654609710000000,1,2],[118654609710000000,1,3],[118654609710000000,1,4],[118654609710000000,1,5]]⟩
def wire : List Int := (([8,2,-27203176951124,33,0,0,0,3157545379442,0,0,1,1,0,3145679918471,0,1,0,11865460971,2,1,1,6485157419367,0,1,0,-3327612039925,3,2,1,6473291958396,0,2,2,23730921942,1,-6655224079850,5,2,1,3133814457500,0,1,1,23730921942,7,3,1,6461426497425] ++ ([0,2,5,-9982836119775,3,35596382913,9,2,1,3133814457500,0,1,1,23730921942,11,3,1,6461426497425,0,2,9,-9982836119775,3,35596382913,13,3,1,3121948996529,0,2,9,35596382913,5,35596382913,15,4,1,6449561036454,0,3,13,-13310448159700,11,47461843884,7,47461843884,23,4] ++ [1,471573075693,0,1,7,23959413686928,31,5,1,459707614722,0,2,23,59327304855,15,29949267108660,34,2,1,6962368494033,0,1,2,-954422149332,35,3,1,6950503033062,0,2,34,35596382913,3,-1431633223998,39,4,1,6938637572091,0,2,35,47461843884,7,-1908844298664,43,4,1,6938637572091])) ++ (([0,2,35,47461843884,11,-1908844298664,47,5,1,6926772111120,0,3,43,59327304855,39,59327304855,15,-2386055373330,55,5,1,948784150359,0,2,39,29949267108660,23,-2386055373330,63,6,1,936918689388,0,3,55,71192765826,47,35939120530392,31,-2863266447996,77,4,1,2685972303749,0,1,13,1743906771120] ++ [79,5,1,6013584343674,0,2,77,-16638060199625,15,2179883463900,95,6,1,23730921942,0,2,79,35939120530392,31,2615860156680,111,6,1,6490795418340,0,2,79,-2863266447996,47,2615860156680,127,7,1,500941996608,0,3,111,41928973952124,95,-3340477522662,63,3051836849460,162,3,1,6461426497425,0,1]) ++ ([34,1502825989824,163,4,1,6449561036454,0,2,162,47461843884,35,2003767986432,167,5,1,6437695575483,0,2,163,59327304855,39,2504709983040,171,5,1,6437695575483,0,2,163,59327304855,43,2504709983040,175,6,1,6425830114512,0,3,171,71192765826,167,71192765826,47,3005651979648,183,6,1,447842153751] ++ [0,2,167,35939120530392,55,3005651979648,191,7,1,435976692780,0,3,183,83058226797,175,41928973952124,63,3506593976256,239,7,1,5989853421732,0,2,175,3051836849460,111,3506593976256,255,8,1,0,0,3,239,47918827373856,191,3487813542240,127,4007535972864])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,162,163,167,171,175,183,191,239,255],33,255,-27203176951124,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3157545379442,0,17354419861803,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,162,163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,3145679918471,0,17342554400832,[(0, 11865460971)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,163,167,171,175,183,191,239,255]⟩] [⟨2,6485157419367,0,27360986903520,[(0, -3327612039925)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,162,163,167,171,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6473291958396,0,27337255981578,[(2, 23730921942),(1, -6655224079850)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3133814457500,0,17318823478890,[(1, 23730921942)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6461426497425,0,27301659598665,[(5, -9982836119775),(3, 35596382913)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3133814457500,0,19957333938755,[(1, 23730921942)],[9,11,13,15,31,43,47,63,77,79,95,111,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6461426497425,0,33279647559426,[(9, -9982836119775),(3, 35596382913)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3121948996529,0,19921737555842,[(9, 35596382913),(5, 35596382913)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6449561036454,0,33232185715542,[(13, -13310448159700),(11, 47461843884),(7, 47461843884)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,471573075693,0,3342245911737,[(7, 23959413686928)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,459707614722,0,3282918606882,[(23, 59327304855),(15, 29949267108660)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6962368494033,0,36608849084142,[(2, -954422149332)],[34,35,39,43,47,55,63,111,127,162,163,167,171,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6950503033062,0,36573252701229,[(34, 35596382913),(3, -1431633223998)],[35,39,43,47,55,63,111,127,163,167,171,175,183,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6938637572091,0,36525790857345,[(35, 47461843884),(7, -1908844298664)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,6938637572091,0,42992855353743,[(35, 47461843884),(11, -1908844298664)],[43,47,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨16,6926772111120,0,42933528048888,[(43, 59327304855),(39, 59327304855),(15, -2386055373330)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,948784150359,0,6576523748685,[(39, 29949267108660),(23, -2386055373330)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,936918689388,0,6994407518496,[(55, 71192765826),(47, 35939120530392),(31, -2863266447996)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨19,2685972303749,0,19968118780969,[(13, 1743906771120)],[77,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,6013584343674,0,36606178980594,[(77, -16638060199625),(15, 2179883463900)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,23730921942,0,667058450202,[(79, 35939120530392),(31, 2615860156680)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6490795418340,0,45936509924988,[(79, -2863266447996),(47, 2615860156680)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,500941996608,0,4007535972864,[(111, 41928973952124),(95, -3340477522662),(63, 3051836849460)],[127,255]⟩]) (HAppend.hAppend (List.replicate 34 (default : Site)) [⟨24,6461426497425,0,39616781448168,[(34, 1502825989824)],[162,163,167,171,175,183,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,6449561036454,0,39569319604284,[(162, 47461843884),(35, 2003767986432)],[163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,6437695575483,0,39509992299429,[(163, 59327304855),(39, 2504709983040)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6437695575483,0,45487980260190,[(163, 59327304855),(43, 2504709983040)],[171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,6425830114512,0,45416787494364,[(171, 71192765826),(167, 71192765826),(47, 3005651979648)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,447842153751,0,3570871769037,[(167, 35939120530392),(55, 3005651979648)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,435976692780,0,3487813542240,[(183, 83058226797),(175, 41928973952124),(63, 3506593976256)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨31,5989853421732,0,47918827373856,[(175, 3051836849460),(111, 3506593976256)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(239, 47918827373856),(191, 3487813542240),(127, 4007535972864)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,162,163,167,171,175,183,191,239]⟩
def initial : Sparse.Cells := [(32, 260, 2438889374737085),(31, 70, -2090020386361348),(30, 99, 390815518334235),(29, 19, 10733528537577),(28, 40, -1277688158397450),(27, 10, -313007964844475),(26, 10, -313007964844475),(25, 4, -122590094191951),(24, 1, -29982385150557),(23, 91, 73797012381894),(22, 30, -1039603521229978),(21, 21, -35161455704111),(20, 10, -350078936265638),(19, 2, -50776154828356),(18, 40, -161230675250235),(17, 9, -62700579738700),(16, 20, -713209123617980),(15, 6, -205683439770184),(14, 6, -205683439770184),(13, 3, -98666474844574),(12, 1, -31485211140381),(11, 11, -73248186465873),(10, 3, -29554576500486),(9, 8, -283465728749232),(8, 2, -54263968370596),(7, 3, -101432817561270),(6, 1, -27167580568211),(5, 3, -101432817561270),(4, 1, -27167580568211),(3, 2, -64353593639110),(2, 1, -30530788991049),(1, 1, -27191311490153),(0, 1, -27203176951124)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,14,[]⟩,⟨7,4,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨162,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03723

namespace NOTTKernel.R03723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03723

namespace NOTTKernel.R03723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03723

namespace NOTTKernel.R03723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03723

namespace NOTTKernel.R03723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03723

namespace NOTTKernel.R03723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03723

namespace NOTTKernel.R03723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,34],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03723
