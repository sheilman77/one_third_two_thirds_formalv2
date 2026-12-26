import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028460172249,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[31622413610000000,1,0],[31622413610000000,1,1],[31622413610000000,1,2],[31622413610000000,1,3],[31622413610000000,1,4],[31622413610000000,1,5],[31622413610000000,1,6],[31622413610000000,1,7],[31622413610000000,1,8]]⟩
def wire : List Int := (([9,1,-41107756705533,19,0,0,0,5028460172249,0,0,1,1,1,5025297930888,0,1,0,3162241361,2,1,1,5025297930888,0,1,0,3162241361,3,2,1,5022135689527,0,2,2,6324482722,1,6324482722,5,2,1,5022135689527,0,1,1,6324482722,7,3,1,5018973448166] ++ [0,2,5,9486724083,3,9486724083,11,3,1,5018973448166,0,1,3,9486724083,15,4,1,5015811206805,0,2,11,12648965444,7,12648965444,21,3,1,5018973448166,0,1,5,9486724083,23,4,1,5015811206805,0,2,21,12648965444,7,12648965444,31,5,1,5012648965444,0,2]) ++ ([23,15811206805,15,15811206805,47,5,1,5012648965444,0,1,15,15811206805,63,6,1,5009486724083,0,2,47,18973448166,31,18973448166,95,6,1,9486724083,0,1,31,30018973448166,127,7,1,6324482722,0,2,95,22135689527,63,35022135689527,175,6,1,10009486724083,0,1,47,-29981026551834] ++ [191,7,1,10006324482722,0,2,175,22135689527,63,-34977864310473,255,8,1,5003162241361,0,2,191,40025297930888,127,-39974702069112,511,9,1,0,0,1,255,45028460172249]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,511],19,511,-41107756705533,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5028460172249,0,35142300861245,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,511]⟩] [⟨1,5025297930888,0,35139138619884,[(0, 3162241361)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,511]⟩]) (HAppend.hAppend [⟨2,5025297930888,0,35139138619884,[(0, 3162241361)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,511]⟩] [⟨3,5022135689527,0,35132814137162,[(2, 6324482722),(1, 6324482722)],[3,7,11,15,23,31,47,63,95,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5022135689527,0,35132814137162,[(1, 6324482722)],[5,7,15,21,23,31,47,63,95,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5018973448166,0,35123327413079,[(5, 9486724083),(3, 9486724083)],[7,15,23,31,47,63,95,127,175,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5018973448166,0,35123327413079,[(3, 9486724083)],[11,15,31,47,63,95,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5015811206805,0,35110678447635,[(11, 12648965444),(7, 12648965444)],[15,31,47,63,95,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5018973448166,0,35123327413079,[(5, 9486724083)],[21,23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5015811206805,0,35110678447635,[(21, 12648965444),(7, 12648965444)],[23,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5012648965444,0,35094867240830,[(23, 15811206805),(15, 15811206805)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5012648965444,0,40094867240830,[(15, 15811206805)],[47,63,127,175,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5009486724083,0,40075893792664,[(47, 18973448166),(31, 18973448166)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,9486724083,0,5075893792664,[(31, 30018973448166)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6324482722,0,5053758103137,[(95, 22135689527),(63, 35022135689527)],[127,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,10009486724083,0,85075893792664,[(47, -29981026551834)],[175,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,10006324482722,0,85053758103137,[(175, 22135689527),(63, -34977864310473)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,5003162241361,0,45028460172249,[(191, 40025297930888),(127, -39974702069112)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,0,0,[(255, 45028460172249)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255]⟩
def initial : Sparse.Cells := [(18, 42, 129450854539904),(17, 42, -1761744472694554),(16, 19, -1419365065001075),(15, 5, -355206748184760),(14, 23, -183441920790775),(13, 9, -99372146732568),(12, 14, -574578894917328),(11, 5, -205301615425590),(10, 9, -369542907766062),(9, 4, -164304537167692),(8, 1, -41088783257367),(7, 5, -205380671459615),(6, 2, -82177566514734),(5, 3, -123266349772101),(4, 1, -41098269981450),(3, 2, -82196539962900),(2, 1, -41104594464172),(1, 1, -41104594464172),(0, 1, -41107756705533)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩]
def batchB012 : List Choice := [⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R07263

namespace NOTTKernel.R07263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07263

namespace NOTTKernel.R07263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07263

namespace NOTTKernel.R07263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07263

namespace NOTTKernel.R07263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07263

namespace NOTTKernel.R07263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07263

namespace NOTTKernel.R07263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R07263

namespace NOTTKernel.R07263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07263
