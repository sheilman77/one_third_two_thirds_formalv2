import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030609429500,[],[[12714123278590000,7,2,3],[185392596167500000,4,3,4],[356847220891000000,4,4,5],[20629239666820000000,1,6],[1247638310516000000000,5,5,6],[43727756430000000,1,0],[43727756430000000,1,1],[43727756430000000,1,2],[43727756430000000,1,3],[43727756430000000,1,4],[43727756430000000,1,5]]⟩
def wire : List Int := (([7,2,-14841212843676,27,0,0,0,2089160620536,0,0,1,1,0,2535763188993,0,1,0,-446602568457,2,1,1,2479538431712,0,1,0,-390377811176,3,2,1,4433564087494,0,2,2,-3908051311564,1,-3795601797002,5,2,1,943968551402,0,1,1,3183589275182,7,3,1,2841769449903] ++ ([0,2,5,-5693402695503,3,4775383912773,9,2,1,1813910969525,0,1,1,1443704438936,11,3,1,3711711868026,0,2,9,-5693402695503,3,2165556658404,13,3,1,222116331934,0,2,9,4775383912773,5,2165556658404,15,4,1,2119917230435,0,3,13,-7591203594004,11,6367178550364,7,2887408877872,18,2] ++ [1,365868822016,0,1,2,4227339219392,19,3,1,2319894477798,0,2,18,-5862076967346,3,6341008829088,23,4,1,728099840207,0,2,19,6367178550364,7,8454678438784,27,4,1,1598042258330,0,2,19,2887408877872,11,8454678438784,31,5,1,6247620739,0,3,27,7958973187955,23,3609261097340,15,10568348048480])) ++ ([35,3,1,5242602122921,0,1,3,-2427114106281,39,4,1,3650807485330,0,2,35,6367178550364,7,-3236152141708,43,4,1,4520749903453,0,2,35,2887408877872,11,-3236152141708,47,5,1,2928955265862,0,3,43,7958973187955,39,3609261097340,15,-4045190177135,51,4,1,3128932513225,0,2,35,8454678438784] ++ ([19,-3236152141708,55,5,1,1537137875634,0,3,51,7958973187955,39,10568348048480,23,-4045190177135,59,5,1,2407080293757,0,3,51,3609261097340,43,10568348048480,27,-4045190177135,63,6,1,815285656166,0,4,59,9550767825546,55,4331113316808,47,12682017658176,31,-4854228212562,107,5,1,3705464247287,0,1,43,4076428280830] ++ [111,6,1,2113669609696,0,2,107,9550767825546,47,4891713936996,123,6,1,1591794637591,0,2,107,12682017658176,59,4891713936996,127,7,1,0,0,3,123,11142562463137,111,14795687267872,63,5706999593162])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127],27,127,-14841212843676,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2089160620536,0,8732459200205,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend [⟨1,2535763188993,0,9179061768662,[(0, -446602568457)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] [⟨2,2479538431712,0,9194473280350,[(0, -390377811176)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend [⟨3,4433564087494,0,17170219857392,[(2, -3908051311564),(1, -3795601797002)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,943968551402,0,5995472493480,[(1, 3183589275182)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2841769449903,0,12916710916724,[(5, -5693402695503),(3, 4775383912773)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1813910969525,0,8605299747849,[(1, 1443704438936)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3711711868026,0,17266423007339,[(9, -5693402695503),(3, 2165556658404)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,222116331934,0,3829915835076,[(9, 4775383912773),(5, 2165556658404)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2119917230435,0,11421119429080,[(13, -7591203594004),(11, 6367178550364),(7, 2887408877872)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,365868822016,0,4967134060958,[(2, 4227339219392)],[18,19,23,27,31,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,2319894477798,0,10829211028304,[(18, -5862076967346),(3, 6341008829088)],[19,23,27,31,51,55,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,728099840207,0,4462032477940,[(19, 6367178550364),(7, 8454678438784)],[23,31,55,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,1598042258330,0,8811744568555,[(19, 2887408877872),(11, 8454678438784)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6247620739,0,852771380600,[(27, 7958973187955),(23, 3609261097340),(15, 10568348048480)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5242602122921,0,26451764536709,[(3, -2427114106281)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3650807485330,0,20606460958450,[(35, 6367178550364),(7, -3236152141708)],[39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4520749903453,0,25826115467188,[(35, 2887408877872),(11, -3236152141708)],[43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2928955265862,0,18389017251338,[(43, 7958973187955),(39, 3609261097340),(15, -4045190177135)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,3128932513225,0,17997086097925,[(35, 8454678438784),(19, -3236152141708)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1537137875634,0,10038112909970,[(51, 7958973187955),(39, 10568348048480),(23, -4045190177135)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,2407080293757,0,15257767418708,[(51, 3609261097340),(43, 10568348048480),(27, -4045190177135)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,815285656166,0,5706999593162,[(59, 9550767825546),(55, 4331113316808),(47, 12682017658176),(31, -4854228212562)],[63,127]⟩] (List.replicate 43 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3705464247287,0,23824580121313,[(43, 4076428280830)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,2113669609696,0,14795687267872,[(107, 9550767825546),(47, 4891713936996)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,1591794637591,0,11142562463137,[(107, 12682017658176),(59, 4891713936996)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 11142562463137),(111, 14795687267872),(63, 5706999593162)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123]⟩
def initial : Sparse.Cells := [(26, 114, 321558781955035),(25, 21, -132298538170122),(24, 23, -212061017809810),(23, 5, -80058244180786),(22, 70, -307866252473306),(21, 16, -193917805272152),(20, 16, -140851317766649),(19, 5, -78283756855850),(18, 18, -267807463622682),(17, 5, -100440385584936),(16, 5, -86521306894968),(15, 2, -43077287388113),(14, 20, -58591517685415),(13, 6, -61810567497656),(12, 6, -44411719135196),(11, 3, -42407369920181),(10, 1, -11004251435460),(9, 8, -106325421152173),(8, 2, -19007396538971),(7, 3, -53429459527443),(6, 1, -13844110973197),(5, 3, -46469920182459),(4, 1, -12104226136951),(3, 2, -38223059175551),(2, 1, -15231590654852),(1, 1, -15287815412133),(0, 1, -14841212843676)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,4,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,12,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01873

namespace NOTTKernel.R01873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01873

namespace NOTTKernel.R01873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01873

namespace NOTTKernel.R01873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01873

namespace NOTTKernel.R01873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01873

namespace NOTTKernel.R01873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01873

namespace NOTTKernel.R01873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01873
