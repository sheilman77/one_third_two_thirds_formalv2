import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002792791792,[],[[945945945945900000,0,3,4],[27027027027050000000,25,7,20,173],[3490989740000000,1,0],[3490989740000000,1,1],[3490989740000000,1,2],[3490989740000000,1,3],[3490989740000000,1,4],[3490989740000000,1,5],[3490989740000000,1,6],[3490989740000000,1,7]]⟩
def wire : List Int := ([8,1,-7848663067206,15,0,0,0,543333332333,0,0,1,1,1,542984233359,0,1,0,349098974,2,1,1,542984233359,0,1,0,349098974,3,2,1,542635134385,0,2,2,698197948,1,698197948,5,2,1,542635134385,0,1,1,698197948,7,3,1,542286035411] ++ ([0,2,5,1047296922,3,1047296922,15,4,1,541936936437,0,1,7,1396395896,23,4,1,541936936437,0,1,7,9460855855355,31,5,1,541587837463,0,2,23,1745494870,15,1745494870,47,5,1,541587837463,0,1,15,1745494870,63,6,1,541238738489,0,2,47,2094593844] ++ [31,2094593844,95,6,1,541238738489,0,1,31,2094593844,127,7,1,540889639515,0,2,95,2443692818,63,2443692818,223,7,1,349098974,0,1,95,3786227476605,255,8,1,0,0,2,223,2792791792,127,4327117116120]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,223,255],15,255,-7848663067206,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,543333332333,0,3796351346851,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,223,255]⟩] (HAppend.hAppend [⟨1,542984233359,0,3796002247877,[(0, 349098974)],[1,3,5,7,15,23,31,47,63,95,127,223,255]⟩] [⟨2,542984233359,0,3796002247877,[(0, 349098974)],[2,3,7,15,23,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend [⟨3,542635134385,0,3795304049929,[(2, 698197948),(1, 698197948)],[3,7,15,23,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,542635134385,0,3795304049929,[(1, 698197948)],[5,7,15,23,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,542286035411,0,3794256753007,[(5, 1047296922),(3, 1047296922)],[7,15,23,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,541936936437,0,3792860357111,[(7, 1396395896)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,541936936437,0,3792860357111,[(7, 9460855855355)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,541587837463,0,3791114862241,[(23, 1745494870),(15, 1745494870)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,541587837463,0,4331655402782,[(15, 1745494870)],[47,63,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,541238738489,0,4329560808938,[(47, 2094593844),(31, 2094593844)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,541238738489,0,3789020268397,[(31, 2094593844)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,540889639515,0,4327117116120,[(95, 2443692818),(63, 2443692818)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨13,349098974,0,2792791792,[(95, 3786227476605)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,0,0,0,[(223, 2792791792),(127, 4327117116120)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,223]⟩
def initial : Sparse.Cells := [(14, 21, 8144697115791),(13, 6, 4047751305495),(12, 15, -60826567682256),(11, 6, -18669613554135),(10, 9, -42193609520391),(9, 3, -23530279747788),(8, 6, -18682181117199),(7, 3, 4842862145979),(6, 3, -23535516232398),(5, 3, -23539705420086),(4, 1, -7847615770284),(3, 2, -15695231540568),(2, 1, -7848313968232),(1, 1, -7848313968232),(0, 1, -7848663067206)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,62,[]⟩]
def batchB001 : List Choice := [⟨2,45,[]⟩,⟨3,25,[]⟩,⟨5,16,[]⟩]
def batchB004 : List Choice := [⟨7,11,[]⟩,⟨15,10,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R07816

namespace NOTTKernel.R07816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07816

namespace NOTTKernel.R07816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07816

namespace NOTTKernel.R07816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07816

namespace NOTTKernel.R07816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07816

namespace NOTTKernel.R07816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07816

namespace NOTTKernel.R07816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07816

namespace NOTTKernel.R07816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R07816

namespace NOTTKernel.R07816
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07816
