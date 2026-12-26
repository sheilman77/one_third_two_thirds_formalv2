import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,15,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10069044892750,[],[[21714044233290000,7,6,7],[2017719185332000000000,5,7,8],[2828595576671000,28,5,7,3],[14911404073340000000,32,8,200,1849,9245,3],[76716547500000000,1,0],[76716547500000000,1,1],[76716547500000000,1,2],[76716547500000000,1,3],[76716547500000000,1,4],[76716547500000000,1,5],[76716547500000000,1,6],[76716547500000000,1,7],[76716547500000000,1,8]]⟩
def wire : List Int := (([9,7,-23427006752008,21,0,0,0,3051325707417,0,0,1,1,0,3043654052667,0,1,0,7671654750,2,1,0,3043654052667,0,1,0,7671654750,3,2,1,3035982397917,0,2,2,15343309500,1,15343309500,5,2,1,3035982397917,0,1,1,15343309500,7,3,1,3028310743167] ++ [0,2,5,23014964250,3,23014964250,15,4,1,5578060843168,0,1,7,-10199000400004,23,4,1,3020639088417,0,1,7,30686619000,31,5,1,5570389188418,0,2,23,-12748750500005,15,38358273750,47,5,1,2741793611747,0,1,15,14181336157105,63,6,1,2734121956997,0,2,47,46029928500]) ++ ([31,17017603388526,95,6,1,2851610540921,0,1,31,16312671884982,127,7,1,15343309500,0,2,95,19853870619947,63,19031450532479,143,5,1,6534950817754,0,1,15,-4784449872930,159,6,1,6527279163004,0,2,143,46029928500,31,-5741339847516,175,6,1,3698683586333,0,2,143,17017603388526,47,-5741339847516] ++ ([191,7,1,3691011931583,0,3,175,53701583250,159,19853870619947,63,-6698229822102,223,7,1,3808500515507,0,2,159,19031450532479,95,-6698229822102,255,8,1,972233284086,0,3,223,22690137851368,191,21750229179976,127,-7655119796688,479,8,1,2836267231421,0,1,223,7777866272688,511,9,1,0,0,2] ++ [479,25526405082789,255,8750099556774])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,479,511],21,511,-23427006752008,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3051325707417,0,24200825906666,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] [⟨1,3043654052667,0,24193154251916,[(0, 7671654750)],[1,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,3043654052667,0,24193154251916,[(0, 7671654750)],[2,3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] [⟨3,3035982397917,0,24177810942416,[(2, 15343309500),(1, 15343309500)],[3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3035982397917,0,24177810942416,[(1, 15343309500)],[5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3028310743167,0,24154795978166,[(5, 23014964250),(3, 23014964250)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5578060843168,0,34353796378170,[(7, -10199000400004)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3020639088417,0,24395283181086,[(7, 30686619000)],[23,31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5570389188418,0,37144033681091,[(23, -12748750500005),(15, 38358273750)],[31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2741793611747,0,20172460221065,[(15, 14181336157105)],[47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,2734121956997,0,20126430292565,[(47, 46029928500),(31, 17017603388526)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2851610540921,0,20948850380033,[(31, 16312671884982)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,15343309500,0,1094979760086,[(95, 19853870619947),(63, 19031450532479)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6534950817754,0,47571633708526,[(15, -4784449872930)],[143,159,175,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,6527279163004,0,50354199356697,[(143, 46029928500),(31, -5741339847516)],[159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3698683586333,0,30554030320000,[(143, 17017603388526),(47, -5741339847516)],[175,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3691011931583,0,30500328736750,[(175, 53701583250),(159, 19853870619947),(63, -6698229822102)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,3808500515507,0,31440237408142,[(159, 19031450532479),(95, -6698229822102)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,972233284086,0,8750099556774,[(223, 22690137851368),(191, 21750229179976),(127, -7655119796688)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨19,2836267231421,0,25526405082789,[(223, 7777866272688)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(479, 25526405082789),(255, 8750099556774)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(20, 69, 513594554878734),(19, 15, -221609487254661),(18, 54, -120197410174236),(17, 15, -338277481344981),(16, 24, -543936838782549),(15, 6, -139460413865517),(14, 9, -358325209551747),(13, 3, -115093281289326),(12, 15, 14486138813670),(11, 6, -111045947652933),(10, 9, -164874192045390),(9, 3, -58195923199221),(8, 6, -208921978962825),(7, 3, -70050870613524),(6, 3, -100739931670536),(5, 3, -70142930470524),(4, 1, -23403991787758),(3, 2, -46807983575516),(2, 1, -23419335097258),(1, 1, -23419335097258),(0, 1, -23427006752008)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10375

namespace NOTTKernel.R10375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10375

namespace NOTTKernel.R10375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10375

namespace NOTTKernel.R10375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10375

namespace NOTTKernel.R10375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10375

namespace NOTTKernel.R10375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10375

namespace NOTTKernel.R10375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,15,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10375
