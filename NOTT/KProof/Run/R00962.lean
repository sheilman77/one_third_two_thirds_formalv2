import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,255],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042184875825,[],[[50000000000000000,7,6,7],[250000000000000000000,26,8,20,177],[46872084250000000,1,0],[46872084250000000,1,1],[46872084250000000,1,2],[46872084250000000,1,3],[46872084250000000,1,4],[46872084250000000,1,5],[46872084250000000,1,6],[46872084250000000,1,7],[46872084250000000,1,8]]⟩
def wire : List Int := (([9,4,-42852545820290,25,0,0,0,5042184875825,0,0,1,1,1,5037497667400,0,1,0,4687208425,2,1,1,5037497667400,0,1,0,4687208425,3,2,1,5032810458975,0,2,2,9374416850,1,9374416850,5,2,1,5032810458975,0,1,1,9374416850,7,3,1,5028123250550] ++ [0,2,5,14061625275,3,14061625275,9,2,1,5032810458975,0,1,1,9374416850,11,3,1,5028123250550,0,2,9,14061625275,3,14061625275,13,3,1,5028123250550,0,2,9,14061625275,5,14061625275,15,4,1,5023436042125,0,3,13,18748833700,11,18748833700,7,18748833700,23,4]) ++ ([1,5023436042125,0,1,7,18748833700,31,5,1,6261498833700,0,2,23,-6190313957875,15,-6190313957875,35,3,1,5028123250550,0,1,3,14061625275,39,4,1,5023436042125,0,2,35,18748833700,7,18748833700,43,4,1,5023436042125,0,2,35,18748833700,11,18748833700,47,5,1,5018748833700] ++ ([0,3,43,23436042125,39,23436042125,15,23436042125,55,5,1,5018748833700,0,2,39,23436042125,23,23436042125,63,6,1,6256811625275,0,3,55,-7428376749450,47,-7428376749450,31,28123250550,95,6,1,14061625275,0,1,31,37484623250550,127,7,1,9374416850,0,2,95,32810458975,63,43732060458975] ++ [159,6,1,11256811625275,0,1,31,-29971876749450,191,7,1,11252124416850,0,2,159,32810458975,63,-34967189541025,223,7,1,5009374416850,0,2,159,43732060458975,95,-34967189541025,255,8,1,5004687208425,0,3,223,37497667400,191,49979497667400,127,-39962502332600,511,9,1,0,0,1,255,45042184875825])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,511],25,511,-42852545820290,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5042184875825,0,36453674379125,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,511]⟩] [⟨1,5037497667400,0,36448987170700,[(0, 4687208425)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,5037497667400,0,36448987170700,[(0, 4687208425)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨3,5032810458975,0,36439612753850,[(2, 9374416850),(1, 9374416850)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5032810458975,0,36439612753850,[(1, 9374416850)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5028123250550,0,36425551128575,[(5, 14061625275),(3, 14061625275)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5032810458975,0,36439612753850,[(1, 9374416850)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5028123250550,0,36425551128575,[(9, 14061625275),(3, 14061625275)],[11,15,31,43,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5028123250550,0,36425551128575,[(9, 14061625275),(5, 14061625275)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5023436042125,0,36406802294875,[(13, 18748833700),(11, 18748833700),(7, 18748833700)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5023436042125,0,36406802294875,[(7, 18748833700)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6261498833700,0,42597116252750,[(23, -6190313957875),(15, -6190313957875)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,5028123250550,0,41425551128575,[(3, 14061625275)],[35,39,43,47,55,63,127,191,255,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5023436042125,0,41406802294875,[(35, 18748833700),(7, 18748833700)],[39,47,55,63,127,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,5023436042125,0,41406802294875,[(35, 18748833700),(11, 18748833700)],[43,47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5018748833700,0,41383366252750,[(43, 23436042125),(39, 23436042125),(15, 23436042125)],[47,63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5018748833700,0,41383366252750,[(39, 23436042125),(23, 23436042125)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,6256811625275,0,48811743002200,[(55, -7428376749450),(47, -7428376749450),(31, 28123250550)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,14061625275,0,5112493002200,[(31, 37484623250550)],[95,127,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,9374416850,0,5079682543225,[(95, 32810458975),(63, 43732060458975)],[127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,11256811625275,0,88811743002200,[(31, -29971876749450)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,11252124416850,0,95021682543225,[(159, 32810458975),(63, -34967189541025)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5009374416850,0,45079682543225,[(159, 43732060458975),(95, -34967189541025)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,5004687208425,0,45042184875825,[(223, 37497667400),(191, 49979497667400),(127, -39962502332600)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨24,0,0,0,[(255, 45042184875825)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(24, 118, 539266169942530),(23, 118, -4775711645404820),(22, 22, -898857937656580),(21, 48, -4006194091250720),(20, 11, -868646508877015),(19, 48, -352300341250720),(18, 11, -126625008877015),(17, 37, -1844122484404505),(16, 8, -342257901551320),(15, 18, -770080278490470),(14, 5, -214028368680200),(13, 5, -214028368680200),(12, 2, -85648845139480),(11, 11, -538955864633065),(10, 3, -128417021208120),(9, 8, -342445389888320),(8, 2, -85648845139480),(7, 3, -128473267709220),(6, 1, -42838484195015),(5, 3, -128473267709220),(4, 1, -42838484195015),(3, 2, -85676968390030),(2, 1, -42847858611865),(1, 1, -42847858611865),(0, 1, -42852545820290)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩]
def batchB014 : List Choice := [⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R00962

namespace NOTTKernel.R00962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00962

namespace NOTTKernel.R00962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00962

namespace NOTTKernel.R00962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00962

namespace NOTTKernel.R00962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00962

namespace NOTTKernel.R00962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00962

namespace NOTTKernel.R00962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R00962

namespace NOTTKernel.R00962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,255],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00962
