import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067987124000,[],[[50000000000000000,7,6,7],[250000000000000000000,25,7,20,173],[84983905000000000,1,0],[84983905000000000,1,1],[84983905000000000,1,2],[84983905000000000,1,3],[84983905000000000,1,4],[84983905000000000,1,5],[84983905000000000,1,6],[84983905000000000,1,7]]⟩
def wire : List Int := (([8,1,-38858154556708,17,0,0,0,5067987124000,0,0,1,1,1,5059488733500,0,1,0,8498390500,2,1,1,6302238733500,0,1,0,-1234251609500,3,2,1,6293740343000,0,2,2,16996781000,1,-2468503219000,5,2,1,5050990343000,0,1,1,16996781000,7,3,1,6285241952500] ++ [0,2,5,-3702754828500,3,25495171500,15,4,1,6276743562000,0,1,7,33993562000,31,5,1,6268245171500,0,1,15,42491952500,63,6,1,6259746781000,0,1,31,50990343000,127,7,1,8498390500,0,1,63,43758738733500,130,2,1,6293740343000,0,1,2,16996781000,131,3]) ++ ([1,6285241952500,0,2,130,25495171500,3,25495171500,135,4,1,6276743562000,0,2,131,33993562000,7,33993562000,143,5,1,6268245171500,0,2,135,42491952500,15,42491952500,159,6,1,6259746781000,0,2,143,50990343000,31,50990343000,191,7,1,6251248390500,0,2,159,59488733500,63,59488733500] ++ [255,8,1,0,0,2,191,50009987124000,127,67987124000]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,130,131,135,143,159,191,255],17,255,-38858154556708,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5067987124000,0,40276942058000,[],[0,1,2,3,5,7,15,31,63,127,130,131,135,143,159,191,255]⟩] (HAppend.hAppend [⟨1,5059488733500,0,40268443667500,[(0, 8498390500)],[1,3,5,7,15,31,63,127,131,135,143,159,191,255]⟩] [⟨2,6302238733500,0,43996693667500,[(0, -1234251609500)],[2,3,7,15,31,63,127,130,131,135,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6293740343000,0,43979696886500,[(2, 16996781000),(1, -2468503219000)],[3,7,15,31,63,127,131,135,143,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5050990343000,0,40251446886500,[(1, 16996781000)],[5,7,15,31,63,127,135,143,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6285241952500,0,43954201715000,[(5, -3702754828500),(3, 25495171500)],[7,15,31,63,127,135,143,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6276743562000,0,43920208153000,[(7, 33993562000)],[15,31,63,127,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6268245171500,0,43877716200500,[(15, 42491952500)],[31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,6259746781000,0,43826725857500,[(31, 50990343000)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨9,8498390500,0,67987124000,[(63, 43758738733500)],[127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6293740343000,0,50222446886500,[(2, 16996781000)],[130,131,135,143,159,191,255]⟩] [⟨11,6285241952500,0,50196951715000,[(130, 25495171500),(3, 25495171500)],[131,135,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6276743562000,0,50162958153000,[(131, 33993562000),(7, 33993562000)],[135,143,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6268245171500,0,50120466200500,[(135, 42491952500),(15, 42491952500)],[143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,6259746781000,0,50069475857500,[(143, 50990343000),(31, 50990343000)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6251248390500,0,50009987124000,[(159, 59488733500),(63, 59488733500)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(191, 50009987124000),(127, 67987124000)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,130,131,135,143,159,191]⟩
def initial : Sparse.Cells := [(16, 18, 144034425023256),(15, 15, -614099994340620),(14, 12, -491496760274496),(13, 9, -368460108292872),(12, 6, -245066523910248),(11, 3, -121392492641124),(10, 1, -40075409385208),(9, 3, 7780651131876),(8, 3, -123495565068624),(7, 3, -123648536097624),(6, 3, -123776011955124),(5, 3, -123877992641124),(4, 1, -38832659385208),(3, 2, -81393568770416),(2, 1, -40092406166208),(1, 1, -38849656166208),(0, 1, -38858154556708)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08006

namespace NOTTKernel.R08006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08006

namespace NOTTKernel.R08006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08006

namespace NOTTKernel.R08006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08006

namespace NOTTKernel.R08006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08006

namespace NOTTKernel.R08006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08006

namespace NOTTKernel.R08006
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08006
