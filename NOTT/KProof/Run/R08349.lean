import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,119],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014806956776,[],[[500000000000000000,4,3,4],[50018508695970000000,1,7],[18508695970000000,1,0],[18508695970000000,1,1],[18508695970000000,1,2],[18508695970000000,1,3],[18508695970000000,1,4],[18508695970000000,1,5],[18508695970000000,1,6]]⟩
def wire : List Int := (([8,7,-44942268776723,23,0,0,0,5014806956776,0,0,1,1,0,5012956087179,0,1,0,1850869597,2,1,0,5012956087179,0,1,0,1850869597,3,2,1,5375105217582,0,2,2,-724298260806,1,-724298260806,5,2,1,5375105217582,0,1,1,-724298260806,7,3,1,5737254347985] ++ [0,2,5,-1086447391209,3,-1086447391209,11,3,1,9254347985,0,1,3,16097552608791,15,4,1,371403478388,0,2,11,-1448596521612,7,21463403478388,21,3,1,10009254347985,0,1,5,-13902447391209,23,4,1,10371403478388,0,2,21,-1448596521612,7,-18536596521612,31,5,1,5005552608791,0,2]) ++ ([23,26829254347985,15,-23170745652015,37,3,1,5373254347985,0,1,5,5552608791,39,4,1,5735403478388,0,2,37,-1448596521612,7,7403478388,47,5,1,369552608791,0,2,39,26829254347985,15,9254347985,53,4,1,10007403478388,0,2,37,-18536596521612,21,7403478388,55,5,1,10369552608791,0,3] ++ ([53,-1810745652015,39,-23170745652015,23,9254347985,63,6,1,5003701739194,0,3,55,32195105217582,47,-27804894782418,31,11105217582,87,5,1,10369552608791,0,1,23,9254347985,95,6,1,5003701739194,0,2,87,32195105217582,31,11105217582,119,6,1,10367701739194,0,2,87,11105217582,55,11105217582,127,7] ++ [1,5001850869597,0,3,119,37560956087179,95,12956087179,63,12956087179,247,7,1,5365850869597,0,1,119,35012956087179,255,8,1,0,0,2,247,42926806956776,127,40014806956776])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,247,255],23,255,-44942268776723,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5014806956776,0,26158631305492,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,247,255]⟩] [⟨1,5012956087179,0,26156780435895,[(0, 1850869597)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,5012956087179,0,26156780435895,[(0, 1850869597)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend [⟨3,5375105217582,0,26881078696701,[(2, -724298260806),(1, -724298260806)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5375105217582,0,32609078696701,[(1, -724298260806)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5737254347985,0,33695526087910,[(5, -1086447391209),(3, -1086447391209)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,9254347985,0,10783526087910,[(3, 16097552608791)],[11,15,31,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,371403478388,0,12232122609522,[(11, -1448596521612),(7, 21463403478388)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,10009254347985,0,65419526087910,[(5, -13902447391209)],[21,23,31,53,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,10371403478388,0,66868122609522,[(21, -1448596521612),(7, -18536596521612)],[23,31,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5005552608791,0,40038868261537,[(23, 26829254347985),(15, -23170745652015)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,5373254347985,0,37603526087910,[(5, 5552608791)],[37,39,47,53,55,63,119,127,247,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5735403478388,0,39052122609522,[(37, -1448596521612),(7, 7403478388)],[39,47,55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,369552608791,0,12222868261537,[(39, 26829254347985),(15, 9254347985)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,10007403478388,0,70412122609522,[(37, -18536596521612),(21, 7403478388)],[53,55,63,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,10369552608791,0,72222868261537,[(53, -1810745652015),(39, -23170745652015),(23, 9254347985)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5003701739194,0,40027763043955,[(55, 32195105217582),(47, -27804894782418),(31, 11105217582)],[63,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,10369552608791,0,72222868261537,[(23, 9254347985)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5003701739194,0,40027763043955,[(87, 32195105217582),(31, 11105217582)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,10367701739194,0,77575763043955,[(87, 11105217582),(55, 11105217582)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,5001850869597,0,40014806956776,[(119, 37560956087179),(95, 12956087179),(63, 12956087179)],[127,255]⟩] (List.replicate 119 (default : Site)))) (HAppend.hAppend [⟨21,5365850869597,0,42926806956776,[(119, 35012956087179)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(247, 42926806956776),(127, 40014806956776)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,247]⟩
def initial : Sparse.Cells := [(22, 69, 231613014485061),(21, 14, -430746221992098),(20, 55, -2139430443540385),(19, 14, -920927607212604),(18, 13, -531272206697418),(17, 4, -256842022931072),(16, 28, -1213615214425208),(15, 10, -664241057327680),(14, 2, -123755520161506),(13, 9, -217870551594912),(12, 4, -187339040323012),(11, 1, -45659163559141),(10, 9, -403310551594912),(9, 4, -256879040323012),(8, 1, -59567163559141),(7, 5, -137894800403765),(6, 2, -59134327118282),(5, 3, -140253490677423),(4, 1, -45664716167932),(3, 2, -91329432335864),(2, 1, -44940417907126),(1, 1, -44940417907126),(0, 1, -44942268776723)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,38,[]⟩,⟨5,18,[]⟩,⟨7,10,[]⟩,⟨11,20,[]⟩]
def batchB004 : List Choice := [⟨15,6,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08349

namespace NOTTKernel.R08349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08349

namespace NOTTKernel.R08349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08349

namespace NOTTKernel.R08349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08349

namespace NOTTKernel.R08349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08349

namespace NOTTKernel.R08349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08349

namespace NOTTKernel.R08349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08349

namespace NOTTKernel.R08349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,119],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08349
