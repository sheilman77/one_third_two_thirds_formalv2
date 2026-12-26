import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,87],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071862151128,[],[[50000000000000000,7,5,6],[2185533592599000000000,5,6,7],[140723320370050000000,25,7,20,173],[89827688910000000,1,0],[89827688910000000,1,1],[89827688910000000,1,2],[89827688910000000,1,3],[89827688910000000,1,4],[89827688910000000,1,5],[89827688910000000,1,6],[89827688910000000,1,7]]⟩
def wire : List Int := (([8,4,-23100496639701,19,0,0,0,2886328558529,0,0,1,1,1,2877345789638,0,1,0,8982768891,2,1,1,2877345789638,0,1,0,8982768891,3,2,1,2868363020747,0,2,2,17965537782,1,17965537782,5,2,1,2868363020747,0,1,1,17965537782,7,3,1,2859380251856] ++ [0,2,5,26948306673,3,26948306673,9,2,1,2868363020747,0,1,1,17965537782,11,3,1,2859380251856,0,2,9,26948306673,3,26948306673,13,3,1,2859380251856,0,2,9,26948306673,5,26948306673,15,4,1,2850397482965,0,3,13,35931075564,11,35931075564,7,35931075564,23,4]) ++ ([1,6278681075564,0,1,7,-13677203294832,31,5,1,6269698306673,0,2,23,44913844455,15,-17096504118540,63,6,1,17965537782,0,1,31,37510396613346,87,5,1,6898631121475,0,1,23,-3099750229555,95,6,1,6889648352584,0,2,87,53896613346,31,-3719700275466,127,7,1,637915583693,0,2] ++ [95,43762129382237,63,-4339650321377,215,6,1,6260715537782,0,1,87,3827493502158,223,7,1,6251732768891,0,2,215,62879382237,95,4465409085851,255,8,1,0,0,2,223,50013862151128,127,5103324669544]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,215,223,255],19,255,-23100496639701,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2886328558529,0,21267394531883,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,215,223,255]⟩] [⟨1,2877345789638,0,21258411762992,[(0, 8982768891)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,2877345789638,0,21258411762992,[(0, 8982768891)],[2,3,7,11,15,23,31,63,87,95,127,215,223,255]⟩] [⟨3,2868363020747,0,21240446225210,[(2, 17965537782),(1, 17965537782)],[3,7,11,15,23,31,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2868363020747,0,21240446225210,[(1, 17965537782)],[5,7,13,15,23,31,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2859380251856,0,21213497918537,[(5, 26948306673),(3, 26948306673)],[7,15,23,31,63,87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2868363020747,0,21240446225210,[(1, 17965537782)],[9,11,13,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2859380251856,0,21213497918537,[(9, 26948306673),(3, 26948306673)],[11,15,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2859380251856,0,21213497918537,[(9, 26948306673),(5, 26948306673)],[13,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2850397482965,0,21177566842973,[(13, 35931075564),(11, 35931075564),(7, 35931075564)],[15,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6278681075564,0,38318984805968,[(7, -13677203294832)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6269698306673,0,38274070961513,[(23, 44913844455),(15, -17096504118540)],[31,63,95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,17965537782,0,763674348167,[(31, 37510396613346)],[63,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,6898631121475,0,48919350665127,[(23, -3099750229555)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6889648352584,0,48865454051781,[(87, 53896613346),(31, -3719700275466)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,637915583693,0,5103324669544,[(95, 43762129382237),(63, -4339650321377)],[127,255]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,6260715537782,0,50076741533365,[(87, 3827493502158)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,6251732768891,0,50013862151128,[(215, 62879382237),(95, 4465409085851)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 50013862151128),(127, 5103324669544)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(18, 42, 296949472434466),(17, 17, -636403541624285),(16, 3, -107988180145752),(15, 25, -44465759249025),(14, 14, -591119726827158),(13, 3, -119470660652226),(12, 11, -18279690238038),(11, 11, -430894052984844),(10, 3, -110171409963561),(9, 8, -184085351606328),(8, 2, -46093200052710),(7, 3, -69139800079065),(6, 1, -23073548333028),(5, 3, -69139800079065),(4, 1, -23073548333028),(3, 2, -46147096666056),(2, 1, -23091513870810),(1, 1, -23091513870810),(0, 1, -23100496639701)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01348

namespace NOTTKernel.R01348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01348

namespace NOTTKernel.R01348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01348

namespace NOTTKernel.R01348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01348

namespace NOTTKernel.R01348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01348

namespace NOTTKernel.R01348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01348

namespace NOTTKernel.R01348
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,87],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01348
