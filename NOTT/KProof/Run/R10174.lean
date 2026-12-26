import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002365110976,[],[[595316616732000000,0,3,4],[54947029968200000,0,5,6],[308778584276800000,0,6,7],[4098733291020000000,1,7],[2956388720000000,1,0],[2956388720000000,1,1],[2956388720000000,1,2],[2956388720000000,1,3],[2956388720000000,1,4],[2956388720000000,1,5],[2956388720000000,1,6]]⟩
def wire : List Int := (([8,7,-7047830665645,19,0,0,0,411942801206,0,0,1,1,0,411647162334,0,1,0,295638872,2,1,0,411647162334,0,1,0,295638872,3,2,1,411351523462,0,2,2,591277744,1,591277744,5,2,1,411351523462,0,1,1,591277744,7,3,1,411055884590] ++ [0,2,5,886916616,3,886916616,15,4,1,410760245718,0,1,7,1182555488,23,4,1,410760245718,0,1,7,5954348722808,31,5,1,410464606846,0,2,23,1478194360,15,1478194360,39,4,1,410760245718,0,1,7,1182555488,47,5,1,410464606846,0,2,39,1478194360]) ++ ([15,1478194360,55,5,1,410464606846,0,2,39,5954644361680,23,1478194360,63,6,1,410168967974,0,3,55,1773833232,47,1773833232,31,1773833232,95,6,1,410168967974,0,1,31,551244132914,127,7,1,409873329102,0,2,95,2069472104,63,2069472104,159,6,1,591277744,0,1] ++ [31,5547025817380,191,7,1,295638872,0,2,159,2069472104,63,5956899146482,223,7,1,295638872,0,2,159,551539771786,95,2869113303714,255,8,1,0,0,3,223,2365110976,191,2365110976,127,3278986632816]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,159,191,223,255],19,255,-7047830665645,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,411942801206,0,3287264521232,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩] [⟨1,411647162334,0,3286968882360,[(0, 295638872)],[1,3,5,7,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,411647162334,0,3286968882360,[(0, 295638872)],[2,3,7,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩] [⟨3,411351523462,0,3286377604616,[(2, 591277744),(1, 591277744)],[3,7,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,411351523462,0,3286377604616,[(1, 591277744)],[5,7,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,411055884590,0,3285490688000,[(5, 886916616),(3, 886916616)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,410760245718,0,3284308132512,[(7, 1182555488)],[15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,410760245718,0,3284308132512,[(7, 5954348722808)],[23,31,55,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,410464606846,0,3282829938152,[(23, 1478194360),(15, 1478194360)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,410760245718,0,3284308132512,[(7, 1182555488)],[39,47,55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,410464606846,0,3282829938152,[(39, 1478194360),(15, 1478194360)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,410464606846,0,3282829938152,[(39, 5954644361680),(23, 1478194360)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,410168967974,0,3281056104920,[(55, 1773833232),(47, 1773833232),(31, 1773833232)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,410168967974,0,2871478414690,[(31, 551244132914)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,409873329102,0,3278986632816,[(95, 2069472104),(63, 2069472104)],[127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,591277744,0,4434583080,[(31, 5547025817380)],[159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,295638872,0,2365110976,[(159, 2069472104),(63, 5956899146482)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,295638872,0,2365110976,[(159, 551539771786),(95, 2869113303714)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 2365110976),(191, 2365110976),(127, 3278986632816)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,95,127,159,191,223]⟩
def initial : Sparse.Cells := [(18, 60, 35825327901096),(17, 12, 8311782167904),(16, 24, 42947173398036),(15, 6, 8881276910850),(14, 24, -94214450847564),(13, 6, -21093413195946),(12, 18, -73170704982114),(11, 6, -6541379491470),(10, 6, -42260376495390),(9, 3, -21134622830775),(8, 6, -24400877993430),(7, 3, -3275124328815),(6, 3, -21134622830775),(5, 3, -21138170497239),(4, 1, -7046943749029),(3, 2, -14093887498058),(2, 1, -7047535026773),(1, 1, -7047535026773),(0, 1, -7047830665645)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,52,[]⟩]
def batchB001 : List Choice := [⟨5,44,[]⟩,⟨7,29,[]⟩]
def batchB003 : List Choice := [⟨15,54,[1,2,13,16,28,31,38,44,49,50,53]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩,⟨39,10,[]⟩,⟨47,11,[1,7,10]⟩,⟨55,0,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10174

namespace NOTTKernel.R10174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10174

namespace NOTTKernel.R10174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10174

namespace NOTTKernel.R10174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10174

namespace NOTTKernel.R10174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10174

namespace NOTTKernel.R10174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10174

namespace NOTTKernel.R10174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10174

namespace NOTTKernel.R10174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10174

namespace NOTTKernel.R10174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10174
