import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004125661271,[],[[301261153235800000,0,1,2],[230150681922800000,0,3,4],[430347818486400000,0,4,5],[188118375570000,7,4,5],[36359162599200000,6,5],[6876102120000000,1,0],[6876102120000000,1,1],[6876102120000000,1,2],[6876102120000000,1,3],[6876102120000000,1,4],[6876102120000000,1,5]]⟩
def wire : List Int := (([6,3,-6098320949810,18,0,0,0,367717287262,0,0,1,1,1,405519380493,0,1,0,-37802093231,2,1,1,367029677050,0,1,0,687610212,3,2,1,404831770281,0,2,2,-75604186462,1,1375220424,5,2,1,404831770281,0,1,1,3013986752782,7,3,1,404144160069] ++ [0,2,5,2062830636,3,2062830636,13,3,1,404144160069,0,1,5,2062830636,15,4,1,403456549857,0,2,13,2750440848,7,2750440848,23,4,1,379969030076,0,1,7,2398207339200,31,5,1,379281419864,0,2,23,3438051060,15,120875649965,33,2,1,26237960629,0,1]) ++ ([1,5062041024592,35,3,1,25550350417,0,2,33,2062830636,3,5441322444456,37,3,1,25550350417,0,2,33,3014674362994,5,5441322444456,39,4,1,24862740205,0,3,37,2750440848,35,2750440848,7,5820603864320,45,4,1,24862740205,0,2,37,2750440848,13,5820603864320,47,5,1,24175129993] ++ [0,3,45,3438051060,39,3438051060,15,6199885284184,55,5,1,687610212,0,2,39,2422382469193,23,1896407099320,63,6,1,0,0,3,55,4125661272,47,145050779958,31,2275688519184]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,33,35,37,39,45,47,55,63],18,63,-6098320949810,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,367717287262,0,2326460864383,[],[0,1,2,3,5,7,13,15,23,31,33,35,37,39,45,47,55,63]⟩] [⟨1,405519380493,0,2402752661057,[(0, -37802093231)],[1,3,5,7,13,15,23,31,33,35,37,39,45,47,55,63]⟩]) (HAppend.hAppend [⟨2,367029677050,0,2325773254171,[(0, 687610212)],[2,3,7,15,23,31,35,39,47,55,63]⟩] [⟨3,404831770281,0,2401377440633,[(2, -75604186462),(1, 1375220424)],[3,7,15,23,31,35,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,404831770281,0,2401377440633,[(1, 3013986752782)],[5,7,13,15,23,31,37,39,45,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,404144160069,0,2399314609997,[(5, 2062830636),(3, 2062830636)],[7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,404144160069,0,2399314609997,[(5, 2062830636)],[13,15,31,45,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,403456549857,0,2396564169149,[(13, 2750440848),(7, 2750440848)],[15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,379969030076,0,1900532760592,[(7, 2398207339200)],[23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,379281419864,0,2275688519184,[(23, 3438051060),(15, 120875649965)],[31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,26237960629,0,153302102502,[(1, 5062041024592)],[33,35,37,39,45,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,25550350417,0,151239271866,[(33, 2062830636),(3, 5441322444456)],[35,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,25550350417,0,151239271866,[(33, 3014674362994),(5, 5441322444456)],[37,39,45,47,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,24862740205,0,148488831018,[(37, 2750440848),(35, 2750440848),(7, 5820603864320)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,24862740205,0,148488831018,[(37, 2750440848),(13, 5820603864320)],[45,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,24175129993,0,145050779958,[(45, 3438051060),(39, 3438051060),(15, 6199885284184)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,687610212,0,4125661272,[(39, 2422382469193),(23, 1896407099320)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(55, 4125661272),(47, 145050779958),(31, 2275688519184)],[63]⟩])))))).toArray,[1,2,3,5,7,13,15,23,31,33,35,37,39,45,47,55]⟩
def initial : Sparse.Cells := [(17, 33, 29619697953023),(16, 11, 20653019423412),(15, 15, 17084214141608),(14, 3, 6965809785135),(13, 8, 3814049501336),(12, 2, 4259778498742),(11, 3, -2497359647578),(10, 1, -1074082018449),(9, 7, -26268499219647),(8, 3, -8229311129428),(7, 4, -18533004843259),(6, 1, -3120073459623),(5, 3, -15423933147028),(4, 1, -3122136290259),(3, 2, -12307985348677),(2, 1, -6097633339598),(1, 1, -6136123043041),(0, 1, -6098320949810)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,75,[12,26,43,46,47,49,51,52,55,56,58,64,65,66,70,71,72]⟩]
def hB001P00000_1 : List Nat := [1,2,25,26,28,44,45,47,57,58,60,62,63,65,67,69,70,71,76,77,93,94,96]
def hB001P00000_2 : List Nat := [104,105,107,109,110,112,114,116,117,118,123,129,131,132,134,136,138,139,141,145,146,147,149,150,153,155,156,157,159,160,161]
def batchB001 : List Choice := [⟨2,164,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,72,[1,2,14,15,23,25,26,28,30,32,33,38,48,49,51,55,56,57,59,61,63,64,65,67,68,69]⟩,⟨5,21,[19,20]⟩]
def batchB004 : List Choice := [⟨7,17,[6,8,9,11,13,15,16]⟩,⟨13,11,[8,9,10]⟩,⟨15,9,[1,3,4,6,7,8]⟩,⟨23,6,[1,4,5]⟩,⟨31,3,[1,2]⟩,⟨33,37,[1,2,8,9,10,11,12,16,17,18,19,20,21,25,26,27,28,29,30]⟩]
def batchB010 : List Choice := [⟨35,18,[1,2,3,4,5,6,7,8]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB010)))⟩
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 11, 83578673357263694864447358318158216222549444763751368692174930265351404719963492078077460244085254593251887891234610018355185570279523650967363476474324636040071046149012008104824933170111578288480528548536399511107767325117694397302199081999542268480408899705412529914996572033453400281870379705959339016181245754337474950007058648930836976976068673553)] 7 2583661467776082515970)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 8, 4988778000094272064222998725093750354008677162322388026833615141875888610000678892966693351637571759963272703681070583900468328323011059577436091939773501807070843938883697656186271769048995561244171690567111732584678064863765146421235286406548437357575994599155751608337)] 4 266384472071),(Sparse.frame 126 [(562949953421312, 10, 758250059438728768492153846579063362263798007230039952424470155227639507955814529205235015283625691262764320047266083597646051000778165157081201623239272158268573023977618460642023131880363892054293261905577420706943921747019765928273526156978311993815086951675867050955811988763841522356732500651422447083587253060970697281553)] 4 300777781263),(Sparse.frame 127 [(281474976710656, 11, 83578673357263694864447358318158216222549444763751368692174930265351404719963492078077460244085254593251887891234610018355185570279523650967363476474324636040071046149012008104824933170111578288480528548536399511107767325117694397302199081999542268480408899705412529914996572033453400281870379705959339016181245754337474950007058648930836976976068673553)] 5 615992896026631)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 164 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 68 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB010)))
end NOTTKernel.R07485

namespace NOTTKernel.R07485
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07485
