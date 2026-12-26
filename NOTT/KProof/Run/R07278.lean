import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033553118520,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[37281242800000000,1,0],[37281242800000000,1,1],[37281242800000000,1,2],[37281242800000000,1,3],[37281242800000000,1,4],[37281242800000000,1,5],[37281242800000000,1,6],[37281242800000000,1,7],[37281242800000000,1,8]]⟩
def wire : List Int := (([9,1,-41140147843821,19,0,0,0,5033553118520,0,0,1,1,1,5029824994240,0,1,0,3728124280,2,1,1,5029824994240,0,1,0,3728124280,3,2,1,5026096869960,0,2,2,7456248560,1,7456248560,5,2,1,5026096869960,0,1,1,7456248560,7,3,1,5022368745680] ++ [0,2,5,11184372840,3,11184372840,11,3,1,5022368745680,0,1,3,11184372840,15,4,1,5018640621400,0,2,11,14912497120,7,14912497120,21,3,1,5022368745680,0,1,5,11184372840,23,4,1,5018640621400,0,2,21,14912497120,7,14912497120,31,5,1,5014912497120,0,2]) ++ ([23,18640621400,15,18640621400,47,5,1,5014912497120,0,1,15,18640621400,63,6,1,5011184372840,0,2,47,22368745680,31,22368745680,95,6,1,11184372840,0,1,31,30022368745680,127,7,1,7456248560,0,2,95,26096869960,63,35026096869960,191,7,1,10007456248560,0,1,63,-34973903130040] ++ [255,8,1,5003728124280,0,2,191,40029824994240,127,-39970175005760,447,8,1,5003728124280,0,1,191,40029824994240,511,9,1,0,0,2,447,45033553118520,255,45033553118520]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,447,511],19,511,-41140147843821,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5033553118520,0,35167765592600,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,447,511]⟩] [⟨1,5029824994240,0,35164037468320,[(0, 3728124280)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,5029824994240,0,35164037468320,[(0, 3728124280)],[2,3,7,11,15,23,31,47,63,95,127,191,255,447,511]⟩] [⟨3,5026096869960,0,35156581219760,[(2, 7456248560),(1, 7456248560)],[3,7,11,15,23,31,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5026096869960,0,35156581219760,[(1, 7456248560)],[5,7,15,21,23,31,47,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5022368745680,0,35145396846920,[(5, 11184372840),(3, 11184372840)],[7,15,23,31,47,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5022368745680,0,35145396846920,[(3, 11184372840)],[11,15,31,47,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5018640621400,0,35130484349800,[(11, 14912497120),(7, 14912497120)],[15,31,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5022368745680,0,35145396846920,[(5, 11184372840)],[21,23,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5018640621400,0,35130484349800,[(21, 14912497120),(7, 14912497120)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5014912497120,0,35111843728400,[(23, 18640621400),(15, 18640621400)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5014912497120,0,40111843728400,[(15, 18640621400)],[47,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5011184372840,0,40089474982720,[(47, 22368745680),(31, 22368745680)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,11184372840,0,5089474982720,[(31, 30022368745680)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7456248560,0,5063378112760,[(95, 26096869960),(63, 35026096869960)],[127,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,10007456248560,0,85063378112760,[(63, -34973903130040)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5003728124280,0,45033553118520,[(191, 40029824994240),(127, -39970175005760)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,5003728124280,0,45033553118520,[(191, 40029824994240)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 45033553118520),(255, 45033553118520)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(18, 51, 185408505187729),(17, 14, -504083095176374),(16, 37, -1607219608680417),(15, 14, -1064500645095734),(14, 23, -183822488371563),(13, 9, -99556715105469),(12, 14, -574866001275174),(11, 5, -205421129898105),(10, 9, -369758033816589),(9, 4, -164411466404084),(8, 1, -41117779098141),(7, 5, -205514333005105),(6, 2, -82235558196282),(5, 3, -123353337294423),(4, 1, -41128963470981),(3, 2, -82257926941962),(2, 1, -41136419719541),(1, 1, -41136419719541),(0, 1, -41140147843821)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩]
def batchB012 : List Choice := [⟨95,4,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R07278

namespace NOTTKernel.R07278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07278

namespace NOTTKernel.R07278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07278

namespace NOTTKernel.R07278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07278

namespace NOTTKernel.R07278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07278

namespace NOTTKernel.R07278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07278

namespace NOTTKernel.R07278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R07278

namespace NOTTKernel.R07278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07278
