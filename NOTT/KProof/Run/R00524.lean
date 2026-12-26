import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005226362897,[],[[369977106309000000,0,2,3],[573091344078700000,0,3,4],[4610509407200000,0,5,6],[26160520102550000000,25,6,20,157],[7466232710000000,1,0],[7466232710000000,1,1],[7466232710000000,1,2],[7466232710000000,1,3],[7466232710000000,1,4],[7466232710000000,1,5],[7466232710000000,1,6]]⟩
def wire : List Int := (([7,4,-7297619660070,23,0,0,0,528436764948,0,0,1,1,1,527690141677,0,1,0,746623271,2,1,1,527690141677,0,1,0,746623271,3,2,1,526943518406,0,2,2,1493246542,1,1493246542,5,2,1,526943518406,0,1,1,1493246542,7,3,1,526196895135] ++ [0,2,5,2239869813,3,2239869813,9,2,1,526943518406,0,1,1,3701264309632,11,3,1,526196895135,0,2,9,2239869813,3,3702010932903,13,3,1,526196895135,0,2,9,2239869813,5,2239869813,15,4,1,525450271864,0,3,13,2986493084,11,2986493084,7,2986493084,18,2]) ++ ([1,526943518406,0,1,2,5732406687329,19,3,1,526196895135,0,2,18,2239869813,3,5733153310600,23,4,1,525450271864,0,2,19,2986493084,7,5733899933871,27,4,1,525450271864,0,2,19,3702757556174,11,2986493084,31,5,1,524703648593,0,3,27,3733116355,23,3733116355,15,3733116355] ++ ([39,4,1,525450271864,0,1,7,2986493084,47,5,1,524703648593,0,2,39,3733116355,15,3733116355,55,5,1,524703648593,0,2,39,5734646557142,23,3733116355,63,6,1,523957025322,0,3,55,4479739626,47,4479739626,31,4479739626,87,5,1,1493246542,0,1,23,2665890220682] ++ [95,6,1,746623271,0,2,87,4479739626,31,3189847246004,119,6,1,746623271,0,2,87,4479739626,55,3143742151932,127,7,1,0,0,3,119,5226362897,95,5226362897,63,3667699177254])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,87,95,119,127],23,127,-7297619660070,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,528436764948,0,3206272957966,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,87,95,119,127]⟩] [⟨1,527690141677,0,3205526334695,[(0, 746623271)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,527690141677,0,3205526334695,[(0, 746623271)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨3,526943518406,0,3204033088153,[(2, 1493246542),(1, 1493246542)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,526943518406,0,3204033088153,[(1, 1493246542)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,526196895135,0,3201793218340,[(5, 2239869813),(3, 2239869813)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,526943518406,0,3204033088153,[(1, 3701264309632)],[9,11,13,15,27,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,526196895135,0,3201793218340,[(9, 2239869813),(3, 3702010932903)],[11,15,27,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,526196895135,0,3201793218340,[(9, 2239869813),(5, 2239869813)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,525450271864,0,3198806725256,[(13, 2986493084),(11, 2986493084),(7, 2986493084)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,526943518406,0,2680822686102,[(2, 5732406687329)],[18,19,23,27,31,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨11,526196895135,0,2678582816289,[(18, 2239869813),(3, 5733153310600)],[19,23,27,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,525450271864,0,2675596323205,[(19, 2986493084),(7, 5733899933871)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,525450271864,0,3198806725256,[(19, 3702757556174),(11, 2986493084)],[27,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,524703648593,0,3195073608901,[(27, 3733116355),(23, 3733116355),(15, 3733116355)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,525450271864,0,3675912033235,[(7, 2986493084)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,524703648593,0,3672178916880,[(39, 3733116355),(15, 3733116355)],[47,63,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,524703648593,0,3148968514829,[(39, 5734646557142),(23, 3733116355)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,523957025322,0,3667699177254,[(55, 4479739626),(47, 4479739626),(31, 4479739626)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,1493246542,0,9706102523,[(23, 2665890220682)],[87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,746623271,0,5226362897,[(87, 4479739626),(31, 3189847246004)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨21,746623271,0,5226362897,[(87, 4479739626),(55, 3143742151932)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 5226362897),(95, 5226362897),(63, 3667699177254)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(22, 81, 44870009449412),(21, 15, 20960897377836),(20, 26, 13311250140373),(19, 6, 6639901404654),(18, 40, -136324386037734),(17, 9, -13999561831962),(16, 11, -65351539168695),(15, 3, -21870460282080),(14, 20, -57152474622117),(13, 6, -4349553863259),(12, 6, -9355439919438),(11, 3, -4686679438971),(10, 1, -1564466349470),(9, 8, -43522143166520),(8, 2, -10886508777798),(7, 3, -10780106572062),(6, 1, -3595608727167),(5, 3, -21879419761332),(4, 1, -7295379790257),(3, 2, -14590759580514),(2, 1, -7296873036799),(1, 1, -7296873036799),(0, 1, -7297619660070)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,51,[]⟩,⟨2,29,[]⟩]
def batchB002 : List Choice := [⟨3,18,[]⟩,⟨5,25,[13]⟩,⟨7,10,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00524

namespace NOTTKernel.R00524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00524

namespace NOTTKernel.R00524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00524

namespace NOTTKernel.R00524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00524

namespace NOTTKernel.R00524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00524

namespace NOTTKernel.R00524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00524

namespace NOTTKernel.R00524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00524

namespace NOTTKernel.R00524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00524
