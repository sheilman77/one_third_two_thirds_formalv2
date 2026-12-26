import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,3,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003207060240,[],[[288370888589000000,0,0,1],[371463639196600000,0,1,2],[318351225739800000,0,2,3],[8683013186200000,0,3,4],[1318468429240000000,1,5],[5345100400000000,1,0],[5345100400000000,1,1],[5345100400000000,1,2],[5345100400000000,1,3],[5345100400000000,1,4]]⟩
def wire : List Int := (([6,3,-4275226167313,20,0,0,0,134519393124,0,0,1,1,1,133984883084,0,1,0,534510040,2,1,1,133984883084,0,1,0,2884243395930,3,2,1,133450373044,0,2,2,1069020080,1,1069020080,4,1,1,133984883084,0,1,0,3715170902006,5,2,1,133450373044] ++ [0,2,4,1069020080,1,3715705412046,6,2,1,133450373044,0,2,4,2884777905970,2,1069020080,7,3,1,132915863004,0,3,6,1603530120,5,1603530120,3,1603530120,9,2,1,133450373044,0,1,1,3184581277478,11,3,1,132915863004,0,2,9,1603530120,3,3185115787518,13,3]) ++ ([1,132915863004,0,2,9,3716239922086,5,1603530120,15,4,1,132381352964,0,3,13,2138040160,11,2138040160,7,2138040160,19,3,1,132915863004,0,1,3,88433661982,23,4,1,132381352964,0,2,19,2138040160,7,88968172022,27,4,1,132381352964,0,2,19,3185650297558,11,2138040160] ++ ([31,5,1,131846842924,0,3,27,2672550200,23,2672550200,15,2672550200,43,4,1,1069020080,0,1,11,527387371696,47,5,1,534510040,0,2,43,2672550200,15,659234214620,59,5,1,534510040,0,2,43,2672550200,27,659234214620,63,6,1,0,0,3,59,3207060240] ++ [47,3207060240,31,791081057544])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,43,47,59,63],20,63,-4275226167313,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,134519393124,0,667786375260,[],[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,43,47,59,63]⟩] [⟨1,133984883084,0,667251865220,[(0, 534510040)],[1,3,5,7,9,11,13,15,19,23,27,31,43,47,59,63]⟩]) (HAppend.hAppend [⟨2,133984883084,0,667251865220,[(0, 2884243395930)],[2,3,6,7,11,15,19,23,27,31,43,47,59,63]⟩] [⟨3,133450373044,0,666182845140,[(2, 1069020080),(1, 1069020080)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨4,133984883084,0,667251865220,[(0, 3715170902006)],[4,5,6,7,13,15,23,31,47,63]⟩] [⟨5,133450373044,0,666182845140,[(4, 1069020080),(1, 3715705412046)],[5,7,13,15,23,31,47,63]⟩]) (HAppend.hAppend [⟨6,133450373044,0,666182845140,[(4, 2884777905970),(2, 1069020080)],[6,7,15,23,31,47,63]⟩] [⟨7,132915863004,0,664579315020,[(6, 1603530120),(5, 1603530120),(3, 1603530120)],[7,15,23,31,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,133450373044,0,534870512256,[(1, 3184581277478)],[9,11,13,15,27,31,43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,132915863004,0,533266982136,[(9, 1603530120),(3, 3185115787518)],[11,15,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,132915863004,0,664579315020,[(9, 3716239922086),(5, 1603530120)],[13,15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,132381352964,0,662441274860,[(13, 2138040160),(11, 2138040160),(7, 2138040160)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,132915863004,0,795891647904,[(3, 88433661982)],[19,23,27,31,59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,132381352964,0,793753607744,[(19, 2138040160),(7, 88968172022)],[23,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,132381352964,0,662441274860,[(19, 3185650297558),(11, 2138040160)],[27,31,59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,131846842924,0,791081057544,[(27, 2672550200),(23, 2672550200),(15, 2672550200)],[31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,1069020080,0,5879610440,[(11, 527387371696)],[43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,534510040,0,3207060240,[(43, 2672550200),(15, 659234214620)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,534510040,0,3207060240,[(43, 2672550200),(27, 659234214620)],[59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,0,0,0,[(59, 3207060240),(47, 3207060240),(31, 791081057544)],[63]⟩])))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,43,47,59]⟩
def initial : Sparse.Cells := [(19, 48, 14410385891658),(18, 8, 5013773163582),(17, 15, 4437308799985),(16, 3, 1200350451953),(15, 25, -14891484896029),(14, 5, 509233987929),(13, 8, -10785662760950),(12, 2, -5486669064532),(11, 12, -4681869878008),(10, 3, 1511364112077),(9, 3, -381811663135),(8, 1, -1090110379795),(7, 6, -5837078808870),(6, 2, 934808889360),(5, 2, -1117972490454),(4, 1, -560055265307),(3, 2, -5663536388496),(2, 1, -1390982771383),(1, 1, -4274691657273),(0, 1, -4275226167313)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,63,[29,43]⟩,⟨2,22,[]⟩]
def batchB002 : List Choice := [⟨3,22,[]⟩,⟨4,0,[]⟩,⟨5,3,[]⟩,⟨6,3,[]⟩,⟨7,2,[]⟩,⟨9,1,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00038

namespace NOTTKernel.R00038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00038

namespace NOTTKernel.R00038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00038

namespace NOTTKernel.R00038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00038

namespace NOTTKernel.R00038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00038

namespace NOTTKernel.R00038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00038

namespace NOTTKernel.R00038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00038

namespace NOTTKernel.R00038
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,3,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00038
