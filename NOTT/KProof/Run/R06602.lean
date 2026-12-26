import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,63,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002403386408,[],[[434639421375300000,0,1,2],[451041345634900000,0,2,3],[3920751211700000,7,2,3],[3590420875580000,8,6,7],[392075121170000000,27,8688],[3004233010000000,1,0],[3004233010000000,1,1],[3004233010000000,1,2],[3004233010000000,1,3],[3004233010000000,1,4],[3004233010000000,1,5],[3004233010000000,1,6],[3004233010000000,1,7]]⟩
def wire : List Int := (([8,6,-5827763452144,17,0,0,0,394478507577,-2352450727020,0,1,1,0,491628355643,-2352450727020,1,0,-97149848066,2,1,1,394178084276,0,1,0,300423301,3,2,1,491327932342,0,2,2,-194299696132,1,600846602,5,2,1,1802539806,-2352450727020,1,1,5326045845427,7,3,1,1502116505] ++ [0,2,5,901269903,3,1469477447511,9,2,1,883403053512,-2352450727020,1,1,3726864060611,11,3,1,883102630211,0,2,9,901269903,3,3335089362742,13,3,1,393577237675,-2352450727020,2,9,5815871661264,5,-1175324093607,15,4,1,393276814374,0,3,13,1201693204,11,1959303263348,7,-1567098791476,23,4]) ++ ([1,1201693204,0,1,7,1201693204,31,5,1,392976391073,0,2,23,-1958873489345,15,1502116505,63,6,1,392675967772,0,1,31,1802539806,127,7,1,33333456913,0,1,63,2515397576013,159,6,1,359642934160,0,1,31,200000741478,191,7,1,359342510859,0,2,159,2102963107] ++ [63,233334198391,255,8,1,0,0,2,191,2874740086872,127,266667655304]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,127,159,191,255],17,255,-5827763452144,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,394478507577,-2352450727020,2101674149662,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,127,159,191,255]⟩] (HAppend.hAppend [⟨1,491628355643,-2352450727020,2296274269095,[(0, -97149848066)],[1,3,5,7,9,11,13,15,23,31,63,127,159,191,255]⟩] [⟨2,394178084276,0,2101373726361,[(0, 300423301)],[2,3,7,11,15,23,31,63,127,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,491327932342,0,2295673422493,[(2, -194299696132),(1, 600846602)],[3,7,11,15,23,31,63,127,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1802539806,-2352450727020,827097244885,[(1, 5326045845427)],[5,7,13,15,23,31,63,127,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1502116505,0,826195974982,[(5, 901269903),(3, 1469477447511)],[7,15,23,31,63,127,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,883403053512,-2352450727020,4745574420879,[(1, 3726864060611)],[9,11,13,15,31,63,127,159,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,883102630211,0,4744673150976,[(9, 901269903),(3, 3335089362742)],[11,15,31,63,127,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,393577237675,-2352450727020,2786571580832,[(9, 5815871661264),(5, -1175324093607)],[13,15,31,63,127,159,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,393276814374,0,2785369887628,[(13, 1201693204),(11, 1959303263348),(7, -1567098791476)],[15,31,63,127,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1201693204,0,824994281778,[(7, 1201693204)],[23,31,63,127,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,392976391073,0,2783867771123,[(23, -1958873489345),(15, 1502116505)],[31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,392675967772,0,2782065231317,[(31, 1802539806)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,33333456913,0,266667655304,[(63, 2515397576013)],[127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,359642934160,0,2876843049979,[(31, 200000741478)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,359342510859,0,2874740086872,[(159, 2102963107),(63, 233334198391)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(191, 2874740086872),(127, 266667655304)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,127,159,191]⟩
def initial : Sparse.Cells := [(16, 33, 10111767841856),(15, 22, -54233491410920),(14, 11, -27321559984503),(13, 11, -1832366866752),(12, 11, -29501740202895),(11, 11, -29521568140761),(10, 3, -9601481388829),(9, 8, -14055483215937),(8, 2, -2861270580765),(7, 3, -7473044422795),(6, 1, -4550499966619),(5, 3, -9605086468441),(4, 1, -2951318181803),(3, 2, -11946075178583),(2, 1, -5827463028843),(1, 1, -8277364027230),(0, 1, -8180214179164)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,59,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,23,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06602

namespace NOTTKernel.R06602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06602

namespace NOTTKernel.R06602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06602

namespace NOTTKernel.R06602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06602

namespace NOTTKernel.R06602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06602

namespace NOTTKernel.R06602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06602

namespace NOTTKernel.R06602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06602

namespace NOTTKernel.R06602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,63,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06602
