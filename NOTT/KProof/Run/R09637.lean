import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,31,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011811445451,[],[[33390665765080000,7,6,7],[32245526271230000,7,7,8],[34363807963680000000,32,8,100,997,9970,5],[13123828280000000,1,0],[13123828280000000,1,1],[13123828280000000,1,2],[13123828280000000,1,3],[13123828280000000,1,4],[13123828280000000,1,5],[13123828280000000,1,6],[13123828280000000,1,7],[13123828280000000,1,8]]⟩
def wire : List Int := (([9,7,-32149167605186,27,0,0,0,3448192241818,0,0,1,1,0,3446879858990,0,1,0,1312382828,2,1,0,3446879858990,0,1,0,1312382828,3,2,1,3445567476162,0,2,2,2624765656,1,2624765656,5,2,1,3445567476162,0,1,1,2624765656,7,3,1,4245717648806] ++ ([0,2,5,-2400450517932,3,-2400450517932,11,3,1,3444255093334,0,1,3,3937148484,15,4,1,4244405265978,0,2,11,-3200600690576,7,5249531312,21,3,1,3444255093334,0,1,5,3937148484,23,4,1,4244405265978,0,2,21,-3200600690576,7,5249531312,31,5,1,5073017880742,0,2] ++ [23,-4143063073820,15,-4143063073820,47,5,1,4243092883150,0,1,15,6561914140,63,6,1,5071705497914,0,2,47,-4971675688584,31,7874296968,127,7,1,901401540987,0,1,63,29192127698489,159,6,1,4384756891828,0,1,31,4129565933484,191,7,1,4383444509000,0,2,159,9186679796,63,4817826922398])) ++ ([255,8,1,213140552073,0,2,191,33362431655416,127,5506087911312,263,4,1,4032577096733,0,1,7,852562208292,271,5,1,4031264713905,0,2,263,6561914140,15,1065702760365,279,5,1,4031264713905,0,2,263,6561914140,23,1065702760365,287,6,1,4859877328669,0,3,279,-4971675688584,271,-4971675688584] ++ ([31,1278843312438,303,6,1,4029952331077,0,2,271,7874296968,47,1278843312438,319,7,1,4858564945841,0,3,303,-5800288303348,287,9186679796,63,1491983864511,383,8,1,688260988914,0,2,319,33362431655416,127,1705124416584,415,7,1,4171616339755,0,2,287,4817826922398,159,1491983864511,447,8,1,4170303956927] ++ [0,3,415,10499062624,319,5506087911312,191,1705124416584,511,9,1,0,0,3,447,37532735612343,383,6194348900226,255,1918264968657])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511],27,511,-32149167605186,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3448192241818,0,28458640410406,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend [⟨1,3446879858990,0,28457328027578,[(0, 1312382828)],[1,3,5,7,11,15,21,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] [⟨2,3446879858990,0,28457328027578,[(0, 1312382828)],[2,3,7,11,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩])) (HAppend.hAppend [⟨3,3445567476162,0,28454703261922,[(2, 2624765656),(1, 2624765656)],[3,7,11,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3445567476162,0,29256165817394,[(1, 2624765656)],[5,7,15,21,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4245717648806,0,31656616335326,[(5, -2400450517932),(3, -2400450517932)],[7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3444255093334,0,28450766113438,[(3, 3937148484)],[11,15,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4244405265978,0,31651366804014,[(11, -3200600690576),(7, 5249531312)],[15,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3444255093334,0,29280691111030,[(5, 3937148484)],[21,23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4244405265978,0,32481291801606,[(21, -3200600690576),(7, 5249531312)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5073017880742,0,36624354875426,[(23, -4143063073820),(15, -4143063073820)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4243092883150,0,31644804889874,[(15, 6561914140)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5071705497914,0,36616480578458,[(47, -4971675688584),(31, 7874296968)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,901401540987,0,7424352879969,[(63, 29192127698489)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4384756891828,0,35289883303869,[(31, 4129565933484)],[159,191,255,415,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,4383444509000,0,35280696624073,[(159, 9186679796),(63, 4817826922398)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,213140552073,0,1918264968657,[(191, 33362431655416),(127, 5506087911312)],[255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4032577096733,0,33770928463402,[(7, 852562208292)],[263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4031264713905,0,33764366549262,[(263, 6561914140),(15, 1065702760365)],[271,287,303,319,383,415,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,4031264713905,0,34594291546854,[(263, 6561914140),(23, 1065702760365)],[279,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4859877328669,0,39565967235438,[(279, -4971675688584),(271, -4971675688584),(31, 1278843312438)],[287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4029952331077,0,33756492252294,[(271, 7874296968),(47, 1278843312438)],[303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4858564945841,0,39556780555642,[(303, -5800288303348),(287, 9186679796),(63, 1491983864511)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,688260988914,0,6194348900226,[(319, 33362431655416),(127, 1705124416584)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,4171616339755,0,37543234674967,[(287, 4817826922398),(159, 1491983864511)],[415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4170303956927,0,37532735612343,[(415, 10499062624),(319, 5506087911312),(191, 1705124416584)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 37532735612343),(383, 6194348900226),(255, 1918264968657)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447]⟩
def initial : Sparse.Cells := [(26, 209, 480853151642428),(25, 107, -3540030095413392),(24, 33, -1103751714764940),(23, 65, -376750162848548),(22, 51, -1961180086038030),(21, 13, -437851300901255),(20, 24, -919417670763753),(19, 7, -235760047843906),(18, 8, -270036239082335),(17, 3, -101079356299026),(16, 37, -91977782971332),(15, 23, -795473108735358),(14, 9, -313389744919338),(13, 14, -140925833068910),(12, 14, -549615620847756),(11, 5, -174272272756854),(10, 9, -350555838320694),(9, 4, -138963188328760),(8, 1, -32141293308218),(7, 5, -174305082327554),(6, 2, -64282586616436),(5, 3, -103637042923902),(4, 1, -32145230456702),(3, 2, -64290460913404),(2, 1, -32147855222358),(1, 1, -32147855222358),(0, 1, -32149167605186)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,7,[4,5,6]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,2,[1]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09637

namespace NOTTKernel.R09637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09637

namespace NOTTKernel.R09637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09637

namespace NOTTKernel.R09637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09637

namespace NOTTKernel.R09637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09637

namespace NOTTKernel.R09637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09637

namespace NOTTKernel.R09637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,31,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09637
