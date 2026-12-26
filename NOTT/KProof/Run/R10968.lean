import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,95],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217936126607728653688768,[],[[26029537910783978983186900000,2,5,6],[571428571428600000,24,7,1214711769170000,9492800247880647],[4030446797160817110960000000,1,0],[4030446797160817110960000000,1,1],[4030446797160817110960000000,1,2],[4030446797160817110960000000,1,3],[4030446797160817110960000000,1,4],[4030446797160817110960000000,1,5],[4030446797160817110960000000,1,6],[4030446797160817110960000000,1,7]]⟩
def wire : List Int := ([8,0,-41963381785141,14,0,0,1,5740829932590,0,0,1,1,1,5737511905302,0,1,0,3318027288,3,2,1,5734193878014,0,1,1,6636054576,5,2,1,5734193878014,0,1,1,6636054576,7,3,1,5730875850726,0,2,5,9954081864,3,9954081864,11,3,1,5730875850726] ++ ([0,1,3,9954081864,15,4,1,5727557823438,0,2,11,13272109152,7,13272109152,31,5,1,5724239796150,0,1,15,16590136440,47,5,1,1438525510436,0,1,15,21445161565010,63,6,1,1435207483148,0,2,47,19908163728,31,25734193878012,95,6,1,10006636054576,0,1,31,-25694377550556] ++ [127,7,1,5717603741574,0,2,95,30023226191014,63,-29976773808982,223,7,1,4289032313002,0,1,95,40023226191018,255,8,1,0,0,2,223,34312258504016,127,45740829932592]))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,223,255],14,255,-41963381785141,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5740829932590,0,37262306125228,[],[0,1,3,5,7,11,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend [⟨1,5737511905302,0,37258988097940,[(0, 3318027288)],[1,3,5,7,11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,5734193878014,0,37252352043364,[(1, 6636054576)],[3,7,11,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,5734193878014,0,37252352043364,[(1, 6636054576)],[5,7,15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,5730875850726,0,37242397961500,[(5, 9954081864),(3, 9954081864)],[7,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨5,5730875850726,0,37242397961500,[(3, 9954081864)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,5727557823438,0,37229125852348,[(11, 13272109152),(7, 13272109152)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5724239796150,0,41498250001622,[(15, 16590136440)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,1438525510436,0,15783964287338,[(15, 21445161565010)],[47,63,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1435207483148,0,15764056123610,[(47, 19908163728),(31, 25734193878012)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,10006636054576,0,74335484695034,[(31, -25694377550556)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,5717603741574,0,45740829932592,[(95, 30023226191014),(63, -29976773808982)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨12,4289032313002,0,34312258504016,[(95, 40023226191018)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,0,0,0,[(223, 34312258504016),(127, 45740829932592)],[255]⟩])))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127,223]⟩
def initial : Sparse.Cells := [(13, 12, 29301377795322),(12, 3, -82754288206077),(11, 9, -402548578903977),(10, 3, -202823966779131),(9, 6, -109933647843996),(8, 3, -61455119841753),(7, 3, -125740834127463),(6, 3, -125790604536783),(5, 1, -41943473621413),(4, 2, -83886947242826),(3, 1, -41953427703277),(2, 1, -41953427703277),(1, 1, -41960063757853),(0, 1, -41963381785141)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,5,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10968

namespace NOTTKernel.R10968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10968

namespace NOTTKernel.R10968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10968

namespace NOTTKernel.R10968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10968

namespace NOTTKernel.R10968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10968

namespace NOTTKernel.R10968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10968

namespace NOTTKernel.R10968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,95],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10968
