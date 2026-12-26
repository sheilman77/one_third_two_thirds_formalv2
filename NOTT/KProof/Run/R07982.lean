import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10084020767752,[],[[50000000000000000,7,5,6],[781387500000000000000,5,6,7],[210930625000000000000,25,7,20,173],[105025959690000000,1,0],[105025959690000000,1,1],[105025959690000000,1,2],[105025959690000000,1,3],[105025959690000000,1,4],[105025959690000000,1,5],[105025959690000000,1,6],[105025959690000000,1,7]]⟩
def wire : List Int := ([8,1,-34276109834111,14,0,0,0,4302633267752,0,0,1,1,1,4292130671783,0,1,0,10502595969,2,1,1,4292130671783,0,1,0,10502595969,3,2,1,4281628075814,0,2,2,21005191938,1,21005191938,5,2,1,4281628075814,0,1,1,21005191938,7,3,1,4271125479845] ++ ([0,2,5,31507787907,3,31507787907,15,4,1,6284760383876,0,1,7,-8054539616124,31,5,1,6274257787907,0,1,15,52512979845,63,6,1,21005191938,0,1,31,37519515575814,79,5,1,9711482787907,0,1,15,-17133612020155,95,6,1,9700980191938,0,2,79,63015575814,31,-20560334424186] ++ [127,7,1,3447727595969,0,2,95,43772768171783,63,-23987056828217,223,7,1,6253252595969,0,1,95,24134093171783,255,8,1,0,0,2,223,50026020767752,127,27581820767752]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,223,255],14,255,-34276109834111,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4302633267752,0,33175268454884,[],[0,1,2,3,5,7,15,31,63,79,95,127,223,255]⟩] (HAppend.hAppend [⟨1,4292130671783,0,33164765858915,[(0, 10502595969)],[1,3,5,7,15,31,63,79,95,127,223,255]⟩] [⟨2,4292130671783,0,33164765858915,[(0, 10502595969)],[2,3,7,15,31,63,79,95,127,223,255]⟩])) (HAppend.hAppend [⟨3,4281628075814,0,33143760666977,[(2, 21005191938),(1, 21005191938)],[3,7,15,31,63,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4281628075814,0,33143760666977,[(1, 21005191938)],[5,7,15,31,63,79,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4271125479845,0,33112252879070,[(5, 31507787907),(3, 31507787907)],[7,15,31,63,79,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6284760383876,0,41166792495194,[(7, -8054539616124)],[15,31,63,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6274257787907,0,41114279515349,[(15, 52512979845)],[31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,21005191938,0,3594763939535,[(31, 37519515575814)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,9711482787907,0,71417604515349,[(15, -17133612020155)],[79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,9700980191938,0,71354588939535,[(79, 63015575814),(31, -20560334424186)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,3447727595969,0,27581820767752,[(95, 43772768171783),(63, -23987056828217)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨12,6253252595969,0,50026020767752,[(95, 24134093171783)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,0,0,0,[(223, 50026020767752),(127, 27581820767752)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,79,95,127,223]⟩
def initial : Sparse.Cells := [(13, 15, 137103579311595),(12, 6, -221536497881874),(11, 9, -189752434322811),(10, 6, -366341056912572),(9, 3, -178203737683728),(8, 3, -14086815956286),(7, 3, -126645362683728),(6, 3, -126802901623263),(5, 3, -102639282774891),(4, 1, -34244602046204),(3, 2, -68489204092408),(2, 1, -34265607238142),(1, 1, -34265607238142),(0, 1, -34276109834111)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07982

namespace NOTTKernel.R07982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07982

namespace NOTTKernel.R07982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07982

namespace NOTTKernel.R07982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07982

namespace NOTTKernel.R07982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07982

namespace NOTTKernel.R07982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07982

namespace NOTTKernel.R07982
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07982
