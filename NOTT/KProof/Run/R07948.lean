import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009816321673,[],[[28844611647120000,7,4,5],[19620622922980000,7,7,8],[453803075655800000,26,6,5000,37427],[144223058235600000000,26,8,20,177],[10907024080000000,1,0],[10907024080000000,1,1],[10907024080000000,1,2],[10907024080000000,1,3],[10907024080000000,1,4],[10907024080000000,1,5],[10907024080000000,1,6],[10907024080000000,1,7],[10907024080000000,1,8]]⟩
def wire : List Int := (([9,1,-40959781546412,18,0,0,0,5163292864661,0,0,1,1,1,5162202162253,0,1,0,1090702408,2,1,1,5162202162253,0,1,0,1090702408,3,2,1,5161111459845,0,2,2,2181404816,1,2181404816,5,2,1,5161111459845,0,1,1,2181404816,7,3,1,5160020757437] ++ [0,2,5,3272107224,3,3272107224,15,4,1,5875862877519,0,1,7,-2863368480328,31,5,1,2273378187910,0,1,15,18012423448045,47,5,1,8759233339823,0,1,15,-14416852311520,63,6,1,5644419232965,0,2,47,18688884641148,31,-20226246270330,95,6,1,3272107223,0,1,31,13620636484122]) ++ ([127,7,1,3374313152278,0,2,95,-23597287315385,63,15890742564809,191,7,1,3193595655509,0,1,63,17155765042192,255,8,1,923489574822,0,2,191,18160848645496,127,19606588619648,319,7,1,4720929658143,0,1,63,6464427023754,383,8,1,2450823577456,0,2,319,18160848645496,127,7387916598576,447,8] ++ [1,2270106080687,0,2,319,19606588619648,191,7387916598576,511,9,1,0,0,3,447,20430954726183,383,22057412197104,255,8311406173398]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,319,383,447,511],18,511,-40959781546412,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5163292864661,0,33096943143948,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,319,383,447,511]⟩] [⟨1,5162202162253,0,33095852441540,[(0, 1090702408)],[1,3,5,7,15,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,5162202162253,0,33095852441540,[(0, 1090702408)],[2,3,7,15,31,47,63,95,127,191,255,319,383,447,511]⟩] [⟨3,5161111459845,0,33093671036724,[(2, 2181404816),(1, 2181404816)],[3,7,15,31,47,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5161111459845,0,33093671036724,[(1, 2181404816)],[5,7,15,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5160020757437,0,33090398929500,[(5, 3272107224),(3, 3272107224)],[7,15,31,47,63,95,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5875862877519,0,35953767409828,[(7, -2863368480328)],[15,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,2273378187910,0,17941343961783,[(15, 18012423448045)],[31,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,8759233339823,0,62316904502234,[(15, -14416852311520)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5644419232965,0,43628019861086,[(47, 18688884641148),(31, -20226246270330)],[63,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,3272107223,0,4320707477661,[(31, 13620636484122)],[95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,3374313152278,0,27917994793046,[(95, -23597287315385),(63, 15890742564809)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,3193595655509,0,26472254818894,[(63, 17155765042192)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,923489574822,0,8311406173398,[(191, 18160848645496),(127, 19606588619648)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,4720929658143,0,40037543345831,[(63, 6464427023754)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,2450823577456,0,22057412197104,[(319, 18160848645496),(127, 7387916598576)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,2270106080687,0,20430954726183,[(319, 19606588619648),(191, 7387916598576)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 20430954726183),(383, 22057412197104),(255, 8311406173398)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(17, 42, 42647672576700),(16, 12, -209761828998426),(15, 15, -311205153498438),(14, 6, -217938444209199),(13, 15, -137089077198162),(12, 6, -153790416098571),(11, 9, -268723050549399),(10, 3, -36550637640375),(9, 6, -256725006351723),(8, 3, -174700374371436),(7, 3, -77412547092741),(6, 3, -131449817436876),(5, 3, -122859711995892),(4, 1, -40956509439188),(3, 2, -81913018878376),(2, 1, -40958690844004),(1, 1, -40958690844004),(0, 1, -40959781546412)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07948

namespace NOTTKernel.R07948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07948

namespace NOTTKernel.R07948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07948

namespace NOTTKernel.R07948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07948

namespace NOTTKernel.R07948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07948

namespace NOTTKernel.R07948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07948

namespace NOTTKernel.R07948
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07948
