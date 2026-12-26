import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014267968673,[],[[278449858810400000,0,4,5],[33348597674470000,7,2,3],[27289093850100000,4,4,5],[1677458625714000000000,5,3,5],[96514604011700000000,25,6,20,157],[20382812390000000,1,0],[20382812390000000,1,1],[20382812390000000,1,2],[20382812390000000,1,3],[20382812390000000,1,4],[20382812390000000,1,5],[20382812390000000,1,6]]⟩
def wire : List Int := (([7,4,-14941320513281,18,0,0,0,1944560048904,0,0,1,1,1,4448859788578,0,1,0,-2504299739674,2,1,1,1942521767665,0,1,0,2038281239,3,2,1,4466687967662,0,2,2,-5048332399994,1,-35656358168,5,2,1,283082344694,0,1,1,8331554887768,7,3,1,300910523778] ++ [0,2,5,-53484537252,3,12497332331652,9,2,1,4426764023358,0,1,1,44191530440,11,3,1,4444592202442,0,2,9,-53484537252,3,66287295660,13,3,1,260986579474,0,2,9,12497332331652,5,66287295660,15,4,1,298681218881,0,3,13,-150778557628,11,16583643934244,7,8917219588,19,3]) ++ ([1,4171892287600,0,1,3,884387040186,23,4,1,6114843716,0,2,19,16663109775536,7,1179182720248,27,4,1,4149796522380,0,2,19,88383060880,11,1179182720248,31,5,1,3885538819,0,3,27,20729554917805,23,11146524485,15,1473978400310,47,5,1,2227126041535,0,1,15,-6857725525166,63,6] ++ [1,1932330361473,0,2,47,1768774080372,31,-11570668935924,111,6,1,294795680062,0,1,47,11593982168838,127,7,1,0,0,2,111,2063569760434,63,13526312530311]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,111,127],18,127,-14941320513281,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1944560048904,0,8919743449962,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,111,127]⟩] [⟨1,4448859788578,0,11424043189636,[(0, -2504299739674)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,111,127]⟩]) (HAppend.hAppend [⟨2,1942521767665,0,10594972770778,[(0, 2038281239)],[2,3,7,11,15,19,23,27,31,47,63,111,127]⟩] [⟨3,4466687967662,0,15643305170772,[(2, -5048332399994),(1, -35656358168)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,283082344694,0,3092488301868,[(1, 8331554887768)],[5,7,13,15,23,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,300910523778,0,3145972839120,[(5, -53484537252),(3, 12497332331652)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4426764023358,0,15776175768721,[(1, 44191530440)],[9,11,13,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4444592202442,0,20013265928941,[(9, -53484537252),(3, 66287295660)],[11,15,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,260986579474,0,3278843437069,[(9, 12497332331652),(5, 66287295660)],[13,15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,298681218881,0,3429621994697,[(13, -150778557628),(11, 16583643934244),(7, 8917219588)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,4171892287600,0,18629899894408,[(3, 884387040186)],[19,23,27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,6114843716,0,1966790118872,[(19, 16663109775536),(7, 1179182720248)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4149796522380,0,22685198512192,[(19, 88383060880),(11, 1179182720248)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3885538819,0,1955643594387,[(27, 20729554917805),(23, 11146524485),(15, 1473978400310)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2227126041535,0,13657551929272,[(15, -6857725525166)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1932330361473,0,13526312530311,[(47, 1768774080372),(31, -11570668935924)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,294795680062,0,2063569760434,[(47, 11593982168838)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 2063569760434),(63, 13526312530311)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,111]⟩
def initial : Sparse.Cells := [(17, 34, 42612996780576),(16, 8, -3018701358674),(15, 26, -322560985732308),(14, 8, -95770558709378),(13, 18, -32668578819274),(12, 5, -86777032791889),(11, 5, -20478125933265),(10, 2, -35700117162787),(9, 8, -40908754508050),(8, 2, -13951874460390),(7, 3, -54791229911606),(6, 1, -17401428722515),(5, 3, -21641776482294),(4, 1, -9114065365187),(3, 2, -37468891243159),(2, 1, -14939282232042),(1, 1, -17445620252955),(0, 1, -14941320513281)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,45,[]⟩,⟨2,12,[]⟩,⟨3,11,[]⟩]
def batchB003 : List Choice := [⟨5,83,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00723

namespace NOTTKernel.R00723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00723

namespace NOTTKernel.R00723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00723

namespace NOTTKernel.R00723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00723

namespace NOTTKernel.R00723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00723

namespace NOTTKernel.R00723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00723

namespace NOTTKernel.R00723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00723

namespace NOTTKernel.R00723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R00723

namespace NOTTKernel.R00723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00723
