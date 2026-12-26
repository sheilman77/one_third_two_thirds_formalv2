import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,119],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001942715432,[],[[357698289269100000,0,1,2],[518662519440100000,0,3,4],[61819595645400000000,25,7,20,173],[2428394290000000,1,0],[2428394290000000,1,1],[2428394290000000,1,2],[2428394290000000,1,3],[2428394290000000,1,4],[2428394290000000,1,5],[2428394290000000,1,6],[2428394290000000,1,7]]⟩
def wire : List Int := (([8,4,-13630590387751,22,0,0,0,1238334628340,0,0,1,1,1,1238091788911,0,1,0,242839429,2,1,1,1238091788911,0,1,0,242839429,3,2,1,1237848949482,0,2,2,485678858,1,485678858,5,2,1,1237848949482,0,1,1,3577468571549,7,3,1,1237606110053] ++ [0,2,5,728518287,3,728518287,9,2,1,1237848949482,0,1,1,485678858,11,3,1,1237606110053,0,2,9,728518287,3,728518287,13,3,1,1237606110053,0,2,9,3577711410978,5,728518287,15,4,1,1237363270624,0,3,13,971357716,11,971357716,7,971357716,23,4]) ++ ([1,1237363270624,0,1,7,5187596552117,31,5,1,1237120431195,0,2,23,1214197145,15,1214197145,39,4,1,1237363270624,0,1,7,971357716,47,5,1,1237120431195,0,2,39,1214197145,15,1214197145,55,5,1,1237120431195,0,2,39,5187839391546,23,1214197145,63,6,1,1236877591766] ++ ([0,3,55,1457036574,47,1457036574,31,1457036574,87,5,1,1237120431195,0,1,23,1214197145,95,6,1,1236877591766,0,2,87,1457036574,31,1457036574,119,6,1,1236877591766,0,2,87,1457036574,55,1457036574,127,7,1,1236634752337,0,3,119,1699876003,95,1699876003,63,1699876003] ++ [247,7,1,242839429,0,1,119,8656443266359,255,8,1,0,0,2,247,1942715432,127,9893078018696])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247,255],22,255,-13630590387751,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1238334628340,0,9899877522708,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] [⟨1,1238091788911,0,9899634683279,[(0, 242839429)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,1238091788911,0,9899634683279,[(0, 242839429)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend [⟨3,1237848949482,0,9899149004421,[(2, 485678858),(1, 485678858)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1237848949482,0,9899149004421,[(1, 3577468571549)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1237606110053,0,9898420486134,[(5, 728518287),(3, 728518287)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1237848949482,0,9899149004421,[(1, 485678858)],[9,11,13,15,31,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1237606110053,0,9898420486134,[(9, 728518287),(3, 728518287)],[11,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1237606110053,0,9898420486134,[(9, 3577711410978),(5, 728518287)],[13,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1237363270624,0,9897449128418,[(13, 971357716),(11, 971357716),(7, 971357716)],[15,31,47,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1237363270624,0,8661057215510,[(7, 5187596552117)],[23,31,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1237120431195,0,9896234931273,[(23, 1214197145),(15, 1214197145)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1237363270624,0,9897449128418,[(7, 971357716)],[39,47,55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,1237120431195,0,9896234931273,[(39, 1214197145),(15, 1214197145)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1237120431195,0,8659843018365,[(39, 5187839391546),(23, 1214197145)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1236877591766,0,9894777894699,[(55, 1457036574),(47, 1457036574),(31, 1457036574)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,1237120431195,0,8659843018365,[(23, 1214197145)],[87,95,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1236877591766,0,9894777894699,[(87, 1457036574),(31, 1457036574)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,1236877591766,0,8658385981791,[(87, 1457036574),(55, 1457036574)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1236634752337,0,9893078018696,[(119, 1699876003),(95, 1699876003),(63, 1699876003)],[127,255]⟩] (List.replicate 119 (default : Site))) (HAppend.hAppend [⟨20,242839429,0,1942715432,[(119, 8656443266359)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(247, 1942715432),(127, 9893078018696)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247]⟩
def initial : Sparse.Cells := [(21, 60, 11304973042992),(20, 9, 12689147987235),(19, 51, -505948638336627),(18, 9, -65218841409996),(17, 14, -141752205006527),(16, 3, -21743984913054),(15, 28, -299064285596257),(14, 6, -43487969826108),(13, 11, -135588494188712),(12, 3, -37307503087692),(11, 11, -120028618605509),(10, 3, -21747627504489),(9, 8, -98294347269615),(8, 2, -20104300916972),(7, 3, -40887400053531),(6, 1, -13629861869464),(5, 3, -37310417160840),(4, 1, -10052878976773),(3, 2, -27259723738928),(2, 1, -13630347548322),(1, 1, -13630347548322),(0, 1, -13630590387751)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,9,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,7,[]⟩,⟨11,6,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01162

namespace NOTTKernel.R01162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01162

namespace NOTTKernel.R01162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01162

namespace NOTTKernel.R01162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01162

namespace NOTTKernel.R01162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01162

namespace NOTTKernel.R01162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01162

namespace NOTTKernel.R01162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,119],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01162
