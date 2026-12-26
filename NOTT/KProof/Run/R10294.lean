import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012126080564,[],[[196923855274500000,4,4,5],[40153807236270000,7,5,6],[1626123809371000000000,5,6,8],[11946284571280000000,32,8,200,1849,9245,3],[13473422850000000,1,0],[13473422850000000,1,1],[13473422850000000,1,2],[13473422850000000,1,3],[13473422850000000,1,4],[13473422850000000,1,5],[13473422850000000,1,6],[13473422850000000,1,7],[13473422850000000,1,8]]⟩
def wire : List Int := (([9,7,-20062241093464,22,0,0,0,2401382994819,0,0,1,1,0,2400035652534,0,1,0,1347342285,2,1,0,2400035652534,0,1,0,1347342285,3,2,1,2398688310249,0,2,2,2694684570,1,2694684570,5,2,1,2398688310249,0,1,1,2694684570,7,3,1,2540701534604] ++ [0,2,5,-426039673065,3,-426039673065,15,4,1,5306861447188,0,1,7,-11064639650336,23,4,1,426755072935,0,1,7,8455785846676,31,5,1,3192914985519,0,2,23,-13830799562920,15,10569732308345,47,5,1,2117988488524,0,1,15,15944364793320,63,6,1,4042026855,0,2,47,12683678770014]) ++ ([31,19133237751984,79,5,1,6068647209788,0,1,15,-3808928813000,95,6,1,3954700748119,0,2,79,12683678770014,31,-4570714575600,111,6,1,2879774251124,0,2,79,19133237751984,47,-4570714575600,127,7,1,765827789455,0,3,111,14797625231683,95,22322110710648,63,-5332500338200,159,6,1,3191567643234,0,1] ++ ([31,8084053710,191,7,1,2694684570,0,2,159,22322110710648,63,9431395995,223,7,1,3953353405834,0,2,159,-5332500338200,95,9431395995,255,8,1,764480447170,0,3,223,25510983669312,191,-6094286100800,127,10778738280,367,7,1,2115293803954,0,1,111,5351363130190,383,8,1,1347342285,0,2] ++ [367,16911571693352,127,6115843577360,511,9,1,0,0,2,383,12126080565,255,6880324024530])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511],22,511,-20062241093464,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2401382994819,0,14131695709255,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] [⟨1,2400035652534,0,14130348366970,[(0, 1347342285)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,2400035652534,0,14130348366970,[(0, 1347342285)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (HAppend.hAppend [⟨3,2398688310249,0,14127653682400,[(2, 2694684570),(1, 2694684570)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2398688310249,0,14127653682400,[(1, 2694684570)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2540701534604,0,14553693355465,[(5, -426039673065),(3, -426039673065)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5306861447188,0,29423512883059,[(7, -11064639650336)],[15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,426755072935,0,6097907508789,[(7, 8455785846676)],[23,31,63,95,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3192914985519,0,19928707071709,[(23, -13830799562920),(15, 10569732308345)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2117988488524,0,13479148089739,[(15, 15944364793320)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,4042026855,0,795469319725,[(47, 12683678770014),(31, 19133237751984)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6068647209788,0,40058832641592,[(15, -3808928813000)],[79,95,111,127,223,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3954700748119,0,28450080368573,[(79, 12683678770014),(31, -4570714575600)],[95,127,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,2879774251124,0,20925594889608,[(79, 19133237751984),(47, -4570714575600)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,765827789455,0,6127969657925,[(111, 14797625231683),(95, 22322110710648),(63, -5332500338200)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,3191567643234,0,23108148634378,[(31, 8084053710)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2694684570,0,786037923730,[(159, 22322110710648),(63, 9431395995)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,3953353405834,0,32391307693842,[(159, -5332500338200),(95, 9431395995)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,764480447170,0,6880324024530,[(223, 25510983669312),(191, -6094286100800),(127, 10778738280)],[255,511]⟩] (List.replicate 111 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2115293803954,0,16923697773917,[(111, 5351363130190)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1347342285,0,12126080565,[(367, 16911571693352),(127, 6115843577360)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 12126080565),(255, 6880324024530)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383]⟩
def initial : Sparse.Cells := [(21, 84, 109408217603268),(20, 30, 33211171853916),(19, 6, -77091214088808),(18, 54, -295704233992218),(17, 15, -408338679121071),(16, 15, -40927418043519),(15, 6, -140466691290489),(14, 24, -137947290074028),(13, 6, -109199392869948),(12, 9, -235961868365337),(11, 3, -106073421609030),(10, 9, -34478273580873),(9, 3, -46813540790070),(8, 6, -140515195612749),(7, 3, -36085358678994),(6, 3, -94646635170030),(5, 3, -61452716219022),(4, 1, -20058199066609),(3, 2, -40116398133218),(2, 1, -20060893751179),(1, 1, -20060893751179),(0, 1, -20062241093464)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,14,[]⟩,⟨7,8,[]⟩,⟨15,6,[]⟩,⟨23,12,[]⟩,⟨31,6,[]⟩,⟨47,8,[]⟩,⟨63,7,[1]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10294

namespace NOTTKernel.R10294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10294

namespace NOTTKernel.R10294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10294

namespace NOTTKernel.R10294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10294

namespace NOTTKernel.R10294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10294

namespace NOTTKernel.R10294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10294

namespace NOTTKernel.R10294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10294
