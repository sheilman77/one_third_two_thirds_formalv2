import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,63,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055706005152,[],[[50000000000000000,7,5,6],[1388977777778000000000,5,6,8],[18055111111110000000,32,8,200,1849,9245,3],[61895561280000000,1,0],[61895561280000000,1,1],[61895561280000000,1,2],[61895561280000000,1,3],[61895561280000000,1,4],[61895561280000000,1,5],[61895561280000000,1,6],[61895561280000000,1,7],[61895561280000000,1,8]]⟩
def wire : List Int := (([9,7,-31030940647265,17,0,0,0,3666728227374,0,0,1,1,0,3660538671246,0,1,0,6189556128,2,1,0,3660538671246,0,1,0,6189556128,3,2,1,3654349115118,0,2,2,12379112256,1,12379112256,5,2,1,3654349115118,0,1,1,12379112256,7,3,1,3648159558990] ++ [0,2,5,18568668384,3,18568668384,15,4,1,6273697780640,0,1,7,-10502152886600,31,5,1,6267508224512,0,1,15,30947780640,63,6,1,18568668384,0,1,31,37493637336768,79,5,1,8489552668956,0,1,15,-11079274441580,95,6,1,8483363112828,0,2,79,37137336768,31,-13295129329896]) ++ ([127,7,1,2234423556700,0,2,95,43742576892896,63,-15510984218212,191,7,1,12379112256,0,1,63,43326892896,255,8,1,2228234000572,0,2,191,-17726839106528,127,49516449024,351,7,1,6255129112256,0,1,95,15597638004004,383,8,1,6189556128,0,2,351,49991516449024,127,17825872004576,511,9] ++ [1,0,0,2,383,55706005152,255,20054106005148]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,191,255,351,383,511],17,511,-31030940647265,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3666728227374,0,29430163359092,[],[0,1,2,3,5,7,15,31,63,79,95,127,191,255,351,383,511]⟩] (HAppend.hAppend [⟨1,3660538671246,0,29423973802964,[(0, 6189556128)],[1,3,5,7,15,31,63,79,95,127,191,255,351,383,511]⟩] [⟨2,3660538671246,0,29423973802964,[(0, 6189556128)],[2,3,7,15,31,63,79,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3654349115118,0,29411594690708,[(2, 12379112256),(1, 12379112256)],[3,7,15,31,63,79,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3654349115118,0,29411594690708,[(1, 12379112256)],[5,7,15,31,63,79,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3648159558990,0,29393026022324,[(5, 18568668384),(3, 18568668384)],[7,15,31,63,79,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,6273697780640,0,39895178908924,[(7, -10502152886600)],[15,31,63,79,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6267508224512,0,39864231128284,[(15, 30947780640)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,18568668384,0,2370593791516,[(31, 37493637336768)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,8489552668956,0,61661292239392,[(15, -11079274441580)],[79,95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,8483363112828,0,61624154902624,[(79, 37137336768),(31, -13295129329896)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,2234423556700,0,17881578009728,[(95, 43742576892896),(63, -15510984218212)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,12379112256,0,2327266898620,[(63, 43326892896)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,2228234000572,0,20054106005148,[(191, -17726839106528),(127, 49516449024)],[255,511]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨14,6255129112256,0,50047222454176,[(95, 15597638004004)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6189556128,0,55706005152,[(351, 49991516449024),(127, 17825872004576)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 55706005152),(255, 20054106005148)],[511]⟩])))))).toArray,[3,5,7,15,31,63,79,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(16, 27, 173266346552649),(15, 15, 114186783933453),(14, 6, -228308865120762),(13, 12, -182405299519860),(12, 3, -11784132560379),(11, 9, -117886297681113),(10, 6, -321894693144786),(9, 3, -157725691916031),(8, 3, -11914113239067),(7, 3, -124395025249371),(6, 3, -124487868591291),(5, 3, -92981409931491),(4, 1, -31012371978881),(3, 2, -62024743957762),(2, 1, -31024751091137),(1, 1, -31024751091137),(0, 1, -31030940647265)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10704

namespace NOTTKernel.R10704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10704

namespace NOTTKernel.R10704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10704

namespace NOTTKernel.R10704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10704

namespace NOTTKernel.R10704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10704

namespace NOTTKernel.R10704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10704

namespace NOTTKernel.R10704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,63,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10704
