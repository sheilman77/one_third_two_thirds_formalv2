import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,15,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003818550693,[],[[845325952203500000,0,1,2],[7733702389820000,8,1,2],[5912877297540000000,1,5],[1831735237120000000,1,6],[5455072420000000,1,0],[5455072420000000,1,1],[5455072420000000,1,2],[5455072420000000,1,3],[5455072420000000,1,4]]⟩
def wire : List Int := (([7,3,-7816523531669,18,0,0,0,777188789676,0,0,1,1,1,776643282434,0,1,0,545507242,3,2,1,2727536210,0,1,1,1547831492448,4,1,1,1550013521416,0,1,0,7680434790295,5,2,1,1549468014174,0,2,4,1091014484,1,6907610058555,7,3,1,775552267950] ++ [0,2,5,2321747238672,3,-2318474195220,11,3,1,2182028968,0,1,3,1636521726,15,4,1,775006760708,0,2,11,-3091298926960,7,2182028968,19,3,1,2182028968,0,1,3,1636521726,23,4,1,775006760708,0,2,19,-3091298926960,7,2182028968,27,4,1,1636521726,0,2]) ++ ([19,2182028968,11,2182028968,31,5,1,774461253466,0,3,27,-3864123658700,23,2727536210,15,2727536210,47,5,1,183719030954,0,1,15,2956438648770,63,6,1,183173523712,0,2,47,3273043452,31,3547726378524,79,5,1,591833236996,0,1,15,915867618560,95,6,1,591287729754,0,2] ++ [79,3273043452,31,1099041142272,111,6,1,545507242,0,2,79,3547726378524,47,1099041142272,127,7,1,0,0,3,111,3818550694,95,4139014108278,63,1282214665984]))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,47,63,79,95,111,127],18,127,-7816523531669,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,777188789676,0,2518012936192,[],[0,1,3,4,5,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩] [⟨1,776643282434,0,2517467428950,[(0, 545507242)],[1,3,5,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,2727536210,0,969635936502,[(1, 1547831492448)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1550013521416,0,6384318623860,[(0, 7680434790295)],[4,5,7,15,23,31,47,63,79,95,111,127]⟩] [⟨4,1549468014174,0,6383227609376,[(4, 1091014484),(1, 6907610058555)],[5,7,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,775552267950,0,4061480370704,[(5, 2321747238672),(3, -2318474195220)],[7,15,23,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2182028968,0,967999414776,[(3, 1636521726)],[11,15,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,775006760708,0,4059298341736,[(11, -3091298926960),(7, 2182028968)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,2182028968,0,967999414776,[(3, 1636521726)],[19,23,27,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,775006760708,0,4832668580718,[(19, -3091298926960),(7, 2182028968)],[23,31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1636521726,0,965817385808,[(19, 2182028968),(11, 2182028968)],[27,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,774461253466,0,4829941044508,[(27, -3864123658700),(23, 2727536210),(15, 2727536210)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,183719030954,0,1102859692966,[(15, 2956438648770)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,183173523712,0,1282214665984,[(47, 3273043452),(31, 3547726378524)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,591833236996,0,3551544929218,[(15, 915867618560)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,591287729754,0,4139014108278,[(79, 3273043452),(31, 1099041142272)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,545507242,0,3818550694,[(79, 3547726378524),(47, 1099041142272)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 3818550694),(95, 4139014108278),(63, 1282214665984)],[127]⟩])))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(17, 36, 16814926698632),(16, 8, 5400785566652),(15, 14, -48581373298300),(14, 4, -10674284318686),(13, 14, -15932236814940),(12, 4, -2512000197846),(11, 10, -48910592576142),(10, 2, -12528655962570),(9, 4, -14337754792926),(8, 1, -6266510010253),(7, 4, -14337754792926),(6, 1, -6266510010253),(5, 3, -4986491942617),(4, 2, -1043365692762),(3, 1, -136088741374),(2, 1, -6268146531979),(1, 1, -7815978024427),(0, 1, -7816523531669)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[]⟩]
def batchB001 : List Choice := [⟨3,47,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,11,[]⟩,⟨15,0,[]⟩,⟨19,13,[]⟩,⟨23,0,[]⟩,⟨27,4,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R10824

namespace NOTTKernel.R10824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10824

namespace NOTTKernel.R10824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10824

namespace NOTTKernel.R10824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10824

namespace NOTTKernel.R10824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10824

namespace NOTTKernel.R10824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10824

namespace NOTTKernel.R10824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R10824

namespace NOTTKernel.R10824
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,15,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10824
