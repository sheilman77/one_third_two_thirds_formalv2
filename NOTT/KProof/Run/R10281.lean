import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032343067278,[],[[59172929135000000,4,6,7],[21746051457000000000,5,4,7],[4408270708650000,28,5,7,3],[24891269742715000000,32,8,200,1849,9245,3],[35936741420000000,1,0],[35936741420000000,1,1],[35936741420000000,1,2],[35936741420000000,1,3],[35936741420000000,1,4],[35936741420000000,1,5],[35936741420000000,1,6],[35936741420000000,1,7],[35936741420000000,1,8]]⟩
def wire : List Int := (([9,7,-39984009941771,22,0,0,0,5010597015819,0,0,1,1,0,5007003341677,0,1,0,3593674142,2,1,0,5007003341677,0,1,0,3593674142,3,2,1,5003409667535,0,2,2,7187348284,1,7187348284,5,2,1,5003409667535,0,1,1,7187348284,7,3,1,5021562044850] ++ [0,2,5,-54457131945,3,-54457131945,15,4,1,5061046263119,0,1,7,-157936873076,23,4,1,5017554160205,0,1,7,16031538580,31,5,1,5057038378474,0,2,23,-197421091345,15,20039423225,47,5,1,649181880327,0,1,15,22059321913960,63,6,1,645173995682,0,2,47,24047307870]) ++ ([31,26471186296752,79,5,1,4422645405217,0,1,15,3192004289510,95,6,1,4418637520572,0,2,79,24047307870,31,3830405147412,111,6,1,10781022425,0,2,79,26471186296752,47,3830405147412,127,7,1,6773137780,0,3,111,28055192515,95,30883050679544,63,4468806005314,151,5,1,9992628645110,0,1] ++ ([23,-24875372424525,159,6,1,10032112863379,0,2,151,-236905309614,31,-29850446909430,191,7,1,5620248480587,0,2,159,30883050679544,63,-34825521394335,223,7,1,9393712005477,0,2,159,4468806005314,95,-34825521394335,255,8,1,4981847622685,0,3,223,35294915062336,191,5107206863216,127,-39800595879240,447,8,1,638400857902] ++ [0,1,191,39854780981480,511,9,1,0,0,2,447,5745607721118,255,44836628604165])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511],22,511,-39984009941771,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5010597015819,0,30752201996217,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] [⟨1,5007003341677,0,30748608322075,[(0, 3593674142)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,5007003341677,0,30748608322075,[(0, 3593674142)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,5003409667535,0,30741420973791,[(2, 7187348284),(1, 7187348284)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5003409667535,0,30741420973791,[(1, 7187348284)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5021562044850,0,30795878105736,[(5, -54457131945),(3, -54457131945)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5061046263119,0,30953814978812,[(7, -157936873076)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5017554160205,0,35778603935646,[(7, 16031538580)],[23,31,63,95,127,151,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5057038378474,0,35976025026991,[(23, -197421091345),(15, 20039423225)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,649181880327,0,8894493064852,[(15, 22059321913960)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,645173995682,0,9504838730239,[(47, 24047307870),(31, 26471186296752)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4422645405217,0,31535274214192,[(15, 3192004289510)],[79,95,111,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4418637520572,0,35919083404469,[(79, 24047307870),(31, 3830405147412)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,10781022425,0,5064087917440,[(79, 26471186296752),(47, 3830405147412)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6773137780,0,5036032724925,[(111, 28055192515),(95, 30883050679544),(63, 4468806005314)],[127,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,9992628645110,0,76246534072528,[(23, -24875372424525)],[151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,10032112863379,0,76483439382142,[(151, -236905309614),(31, -29850446909430)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,5620248480587,0,45600388702598,[(159, 30883050679544),(63, -34825521394335)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,9393712005477,0,80131543666501,[(159, 4468806005314),(95, -34825521394335)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4981847622685,0,44836628604165,[(223, 35294915062336),(191, 5107206863216),(127, -39800595879240)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨20,638400857902,0,5745607721118,[(191, 39854780981480)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 5745607721118),(255, 44836628604165)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(21, 78, 268027002512586),(20, 18, -70298254921878),(19, 60, -2455293397795560),(18, 18, -1217859154425978),(17, 18, -787684312588518),(16, 9, -615598455512715),(15, 3, -194661080811705),(14, 24, -221773824339240),(13, 6, -74454984603294),(12, 9, -329050260412074),(11, 3, -110980855904568),(10, 9, -136603620642684),(9, 3, -54378903031218),(8, 6, -241123977315588),(7, 3, -120034963538130),(6, 3, -120556868773098),(5, 3, -120083058153870),(4, 1, -39973228919345),(3, 2, -79946457838690),(2, 1, -39980416267629),(1, 1, -39980416267629),(0, 1, -39984009941771)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,27,[]⟩,⟨7,26,[]⟩]
def batchB003 : List Choice := [⟨15,24,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10281

namespace NOTTKernel.R10281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10281

namespace NOTTKernel.R10281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10281

namespace NOTTKernel.R10281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10281

namespace NOTTKernel.R10281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10281

namespace NOTTKernel.R10281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10281

namespace NOTTKernel.R10281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10281

namespace NOTTKernel.R10281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10281
