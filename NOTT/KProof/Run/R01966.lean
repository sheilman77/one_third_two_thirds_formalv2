import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,45],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005629060311,[],[[90914975782200000,0,2,3],[385969894664200000,0,3,4],[473239887134000000,0,4,5],[2493762120980000,7,2,3],[2501803635710000000,1,6],[8041514730000000,1,0],[8041514730000000,1,1],[8041514730000000,1,2],[8041514730000000,1,3],[8041514730000000,1,4],[8041514730000000,1,5]]⟩
def wire : List Int := (([7,2,-5202443537398,24,0,0,0,255005272408,0,0,1,1,0,316183578452,0,1,0,-61178306044,2,1,1,254201120935,0,1,0,804151473,3,2,1,315379426979,0,2,2,-122356612088,1,1608302946,5,2,1,4020757365,0,1,1,624325642174,7,3,1,3216605892] ++ [0,2,5,2412454419,3,936488463261,9,2,1,564755639077,0,1,1,412005636572,11,3,1,563951487604,0,2,9,2412454419,3,163433575947,13,3,1,252592817990,0,2,9,936488463261,5,-745716181875,15,4,1,251788666517,0,3,13,3216605892,11,1248651284348,7,-994288242500,18,2]) ++ ([1,253396969462,0,1,2,3861307249588,19,3,1,314575275506,0,2,18,-183534918132,3,3862111401061,23,4,1,2412454419,0,2,19,1248651284348,7,3862915552534,27,4,1,563147336131,0,2,19,-85138484678,11,3216605892,31,5,1,250984515044,0,3,27,1560814105435,23,-1242860303125,15,4020757365] ++ ([37,3,1,3216605892,0,1,5,4734811325759,39,4,1,2412454419,0,2,37,3216605892,7,4735615477232,45,4,1,251788666517,0,2,37,-994288242500,13,4735615477232,47,5,1,250984515044,0,3,45,4020757365,39,-1242860303125,15,4736419628705,55,5,1,1608302946,0,2,39,3863719704007] ++ [23,4020757365,63,6,1,250180363571,0,3,55,-1491432363750,47,4824908838,31,4824908838,109,5,1,1608302946,0,1,45,1250901817855,111,6,1,804151473,0,2,109,4824908838,47,1501082181426,127,7,1,0,0,2,111,5629060311,63,1751262544997])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,109,111,127],24,127,-5202443537398,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,255005272408,0,1331379759249,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,109,111,127]⟩] [⟨1,316183578452,0,1392558065293,[(0, -61178306044)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,109,111,127]⟩]) (HAppend.hAppend [⟨2,254201120935,0,1579951819873,[(0, 804151473)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,315379426979,0,1702308431961,[(2, -122356612088),(1, 1608302946)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4020757365,0,768232423119,[(1, 624325642174)],[5,7,13,15,23,31,37,39,45,47,55,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3216605892,0,765819968700,[(5, 2412454419),(3, 936488463261)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,564755639077,0,2699813280353,[(1, 412005636572)],[9,11,13,15,27,31,45,47,63,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,563951487604,0,3008759495548,[(9, 2412454419),(3, 163433575947)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,252592817990,0,1763324817092,[(9, 936488463261),(5, -745716181875)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,251788666517,0,1760108211200,[(13, 3216605892),(11, 1248651284348),(7, -994288242500)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,253396969462,0,1328967304828,[(2, 3861307249588)],[18,19,23,27,31,55,63,127]⟩])) (HAppend.hAppend [⟨11,314575275506,0,1512502222960,[(18, -183534918132),(3, 3862111401061)],[19,23,27,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2412454419,0,263850938612,[(19, 1248651284348),(7, 3862915552534)],[23,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,563147336131,0,3316901559270,[(19, -85138484678),(11, 3216605892)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,250984515044,0,1756087453835,[(27, 1560814105435),(23, -1242860303125),(15, 4020757365)],[31,63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3216605892,0,267067544504,[(5, 4734811325759)],[37,39,45,47,55,63,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,2412454419,0,263850938612,[(37, 3216605892),(7, 4735615477232)],[39,47,55,63,111,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,251788666517,0,1261355787004,[(37, -994288242500),(13, 4735615477232)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,250984515044,0,1506711241737,[(45, 4020757365),(39, -1242860303125),(15, 4736419628705)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1608302946,0,259830181247,[(39, 3863719704007),(23, 4020757365)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,250180363571,0,1751262544997,[(55, -1491432363750),(47, 4824908838),(31, 4824908838)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 45 (default : Site)) (HAppend.hAppend [⟨21,1608302946,0,10453969149,[(45, 1250901817855)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨22,804151473,0,5629060311,[(109, 4824908838),(47, 1501082181426)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 5629060311),(63, 1751262544997)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,109,111]⟩
def initial : Sparse.Cells := [(23, 63, 38904739927718),(22, 18, 21726807926027),(21, 3, 3025023163268),(20, 45, -61730205608772),(19, 10, 14033795524415),(18, 15, -3828922685145),(17, 3, -727682290297),(16, 4, 955661803243),(15, 1, 95515124491),(14, 20, -57189626619872),(13, 6, -19739765566280),(12, 6, -2400869639046),(11, 3, -4385653790856),(10, 1, -1340332136337),(9, 8, -36988880287326),(8, 2, -9300140126752),(7, 3, -15108346139066),(6, 1, -4851616206870),(5, 3, -13349916358836),(4, 1, -4639296201268),(3, 2, -10586009538509),(2, 1, -5201639385925),(1, 1, -5263621843442),(0, 1, -5202443537398)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,67,[]⟩]
def batchB001 : List Choice := [⟨3,42,[]⟩]
def batchB002 : List Choice := [⟨5,54,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,26,[]⟩,⟨11,12,[]⟩,⟨13,9,[8]⟩,⟨15,6,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01966

namespace NOTTKernel.R01966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01966

namespace NOTTKernel.R01966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01966

namespace NOTTKernel.R01966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01966

namespace NOTTKernel.R01966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01966

namespace NOTTKernel.R01966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01966

namespace NOTTKernel.R01966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01966

namespace NOTTKernel.R01966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01966

namespace NOTTKernel.R01966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R01966

namespace NOTTKernel.R01966
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,45],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01966
