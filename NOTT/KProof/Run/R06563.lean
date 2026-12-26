import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,87],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064863060352,[],[[50000000000000000,7,5,6],[2210609187099000000000,5,6,7],[2789390812901000000,27,8688],[81078825440000000,1,0],[81078825440000000,1,1],[81078825440000000,1,2],[81078825440000000,1,3],[81078825440000000,1,4],[81078825440000000,1,5],[81078825440000000,1,6],[81078825440000000,1,7]]⟩
def wire : List Int := (([8,6,-22948574926212,19,0,0,0,2854253873253,-16736344877406,0,1,1,0,2846145990709,-16736344877406,1,0,8107882544,2,1,1,2846145990709,0,1,0,8107882544,3,2,1,2838038108165,0,2,2,16215765088,1,16215765088,5,2,1,2838038108165,-16736344877406,1,1,16215765088,7,3,1,2829930225621] ++ [0,2,5,24323647632,3,24323647632,9,2,1,2838038108165,-16736344877406,1,1,16215765088,11,3,1,2829930225621,0,2,9,24323647632,3,24323647632,13,3,1,2829930225621,-16736344877406,2,9,24323647632,5,24323647632,15,4,1,2821822343077,0,3,13,32431530176,11,32431530176,7,32431530176,23,4]) ++ ([1,6275181530176,0,1,7,-13781005218220,31,5,1,6267073647632,0,2,23,40539412720,15,-17226256522775,63,6,1,16215765088,0,1,31,37505147295264,87,5,1,6845855273434,0,1,23,-2853368716290,95,6,1,6837747390890,0,2,87,48647295264,31,-3424042459548,127,7,1,586889508346,0,2] ++ [95,43756005177808,63,-3994716202806,215,6,1,6258965765088,0,1,87,3521337050076,223,7,1,6250857882544,0,2,215,56755177808,95,4108226558422,255,8,1,0,0,2,223,50006863060352,127,4695116066768]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,215,223,255],19,255,-22948574926212,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2854253873253,-16736344877406,21060369461891,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,215,223,255]⟩] [⟨1,2846145990709,-16736344877406,21052261579347,[(0, 8107882544)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,2846145990709,0,21052261579347,[(0, 8107882544)],[2,3,7,11,15,23,31,63,87,95,127,215,223,255]⟩] [⟨3,2838038108165,0,21036045814259,[(2, 16215765088),(1, 16215765088)],[3,7,11,15,23,31,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2838038108165,-16736344877406,21036045814259,[(1, 16215765088)],[5,7,13,15,23,31,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2829930225621,0,21011722166627,[(5, 24323647632),(3, 24323647632)],[7,15,23,31,63,87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2838038108165,-16736344877406,21036045814259,[(1, 16215765088)],[9,11,13,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2829930225621,0,21011722166627,[(9, 24323647632),(3, 24323647632)],[11,15,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2829930225621,-16736344877406,21011722166627,[(9, 24323647632),(5, 24323647632)],[13,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2821822343077,0,20979290636451,[(13, 32431530176),(11, 32431530176),(7, 32431530176)],[15,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6275181530176,0,38246086571946,[(7, -13781005218220)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6267073647632,0,38205547159226,[(23, 40539412720),(15, -17226256522775)],[31,63,95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,16215765088,0,700399863962,[(31, 37505147295264)],[63,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,6845855273434,0,48499768539840,[(23, -2853368716290)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6837747390890,0,48451121244576,[(87, 48647295264),(31, -3424042459548)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,586889508346,0,4695116066768,[(95, 43756005177808),(63, -3994716202806)],[127,255]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,6258965765088,0,50063618238160,[(87, 3521337050076)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,6250857882544,0,50006863060352,[(215, 56755177808),(95, 4108226558422)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 50006863060352),(127, 4695116066768)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(18, 42, 294083468382340),(17, 17, -637146087358144),(16, 3, -108038893546146),(15, 25, -36265017954700),(14, 14, -586792631163330),(13, 3, -118602904696374),(12, 11, -18114581049816),(11, 11, -430671201297720),(10, 3, -110042798547504),(9, 8, -182939968806176),(8, 2, -79272545016708),(7, 3, -68699782892844),(6, 1, -39660596155986),(5, 3, -68699782892844),(4, 1, -39660596155986),(3, 2, -45848502557160),(2, 1, -22940467043668),(1, 1, -39676811921074),(0, 1, -39684919803618)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06563

namespace NOTTKernel.R06563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06563

namespace NOTTKernel.R06563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06563

namespace NOTTKernel.R06563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06563

namespace NOTTKernel.R06563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06563

namespace NOTTKernel.R06563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06563

namespace NOTTKernel.R06563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,87],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06563
