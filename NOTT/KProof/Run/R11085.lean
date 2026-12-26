import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,7,15,15,31,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226723962318530283010144,[],[[6073558845850000000000000000,7,6,7],[500000000000000000,24,7,1214711769170000,9492800247880647],[15015241435662853762680000000,1,0],[15015241435662853762680000000,1,1],[15015241435662853762680000000,1,2],[15015241435662853762680000000,1,3],[15015241435662853762680000000,1,4],[15015241435662853762680000000,1,5],[15015241435662853762680000000,1,6],[15015241435662853762680000000,1,7]]⟩
def wire : List Int := (([8,0,-34863532068060,18,0,0,1,5098889246432,0,0,1,1,1,5086528090628,0,1,0,12361155804,3,2,1,6316916934824,0,1,1,-2460777688392,7,3,1,6304555779020,0,1,3,37083467412,15,4,1,6292194623216,0,1,7,49444623216,31,5,1,6279833467412,0,1] ++ [15,61805779020,47,5,1,6279833467412,0,1,15,61805779020,63,6,1,6267472311608,0,2,47,74166934824,31,74166934824,95,6,1,24722311608,0,1,31,37530666934824,127,7,1,12361155804,0,2,95,86528090628,63,43785778090628,131,3,1,6304555779020,0,1,3,37083467412,135,4]) ++ ([1,6292194623216,0,2,131,49444623216,7,49444623216,143,5,1,6279833467412,0,2,135,61805779020,15,61805779020,159,6,1,6267472311608,0,2,143,74166934824,31,74166934824,175,6,1,6267472311608,0,2,143,74166934824,47,74166934824,191,7,1,6255111155804,0,3,175,86528090628,159,86528090628] ++ [63,86528090628,223,7,1,12361155804,0,2,159,43785778090628,95,86528090628,255,8,1,0,0,3,223,98889246432,191,50040889246432,127,98889246432]))
def view : Image := ⟨[0,1,3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255],18,255,-34863532068060,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5098889246432,0,35416001608944,[],[0,1,3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩] [⟨1,5086528090628,0,35403640453140,[(0, 12361155804)],[1,3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,6316916934824,0,37864418141532,[(1, -2460777688392)],[3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,6304555779020,0,37827334674120,[(3, 37083467412)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨4,6292194623216,0,37777890050904,[(7, 49444623216)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨5,6279833467412,0,37716084271884,[(15, 61805779020)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨6,6279833467412,0,43958834271884,[(15, 61805779020)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6267472311608,0,43884667337060,[(47, 74166934824),(31, 74166934824)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,24722311608,0,185417337060,[(31, 37530666934824)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,12361155804,0,98889246432,[(95, 86528090628),(63, 43785778090628)],[127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,6304555779020,0,44070084674120,[(3, 37083467412)],[131,135,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,6292194623216,0,44020640050904,[(131, 49444623216),(7, 49444623216)],[135,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,6279833467412,0,43958834271884,[(135, 61805779020),(15, 61805779020)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6267472311608,0,43884667337060,[(143, 74166934824),(31, 74166934824)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,6267472311608,0,50127417337060,[(143, 74166934824),(47, 74166934824)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,6255111155804,0,50040889246432,[(175, 86528090628),(159, 86528090628),(63, 86528090628)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,12361155804,0,98889246432,[(159, 43785778090628),(95, 86528090628)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 98889246432),(191, 50040889246432),(127, 98889246432)],[255]⟩]))))))).toArray,[0,1,3,7,15,31,47,63,95,127,131,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(17, 18, 172255951735912),(16, 5, 27238901472260),(15, 10, -370029197055480),(14, 4, -148357791184704),(13, 4, -148357791184704),(12, 3, -111490844193000),(11, 2, -74450841020040),(10, 1, -37274865133236),(9, 3, 13846240883356),(8, 1, 367052203824),(7, 2, -74178895592352),(6, 1, -37163614731000),(5, 1, -37163614731000),(4, 1, -37225420510020),(3, 1, -37274865133236),(2, 1, -37311948600648),(1, 1, -34851170912256),(0, 1, -34863532068060)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11085

namespace NOTTKernel.R11085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11085

namespace NOTTKernel.R11085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11085

namespace NOTTKernel.R11085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11085

namespace NOTTKernel.R11085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11085

namespace NOTTKernel.R11085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11085

namespace NOTTKernel.R11085
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,7,15,15,31,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11085
