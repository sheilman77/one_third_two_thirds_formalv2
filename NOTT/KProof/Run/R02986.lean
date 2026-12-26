import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,31,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001210266240,[],[[448076565833800000,0,2,3],[507046870316700000,0,3,4],[8156382475200000,0,6,7],[2463040623600000000,1,6],[1212003179430000000,1,7],[1512832800000000,1,0],[1512832800000000,1,1],[1512832800000000,1,2],[1512832800000000,1,3],[1512832800000000,1,4],[1512832800000000,1,5]]⟩
def wire : List Int := (([8,2,-6412413122477,23,0,0,0,368412079983,0,0,1,1,0,368260796703,0,1,0,151283280,2,1,1,368260796703,0,1,0,151283280,3,2,1,368109513423,0,2,2,302566560,1,302566560,5,2,1,368109513423,0,1,1,302566560,7,3,1,367958230143] ++ [0,2,5,453849840,3,453849840,9,2,1,368109513423,0,1,1,4481068224898,11,3,1,367958230143,0,2,9,453849840,3,4481219508178,13,3,1,367958230143,0,2,9,453849840,5,453849840,15,4,1,367806946863,0,3,13,605133120,11,605133120,7,605133120,19,3]) ++ ([1,367958230143,0,1,3,5070922553007,23,4,1,367806946863,0,2,19,605133120,7,5071073836287,27,4,1,367806946863,0,2,19,4481370791458,11,605133120,31,5,1,367655663583,0,3,27,756416400,23,756416400,15,756416400,39,4,1,367806946863,0,1,7,605133120,47,5] ++ ([1,367655663583,0,2,39,756416400,15,756416400,55,5,1,367655663583,0,2,39,5071225119567,23,756416400,63,6,1,367504380303,0,3,55,907699680,47,907699680,31,907699680,95,6,1,121351601223,0,1,31,1477824374160,127,7,1,121200317943,0,2,95,1058982960,63,1724128436520] ++ [183,6,1,246455345640,0,1,55,808765732410,191,7,1,246304062360,0,2,183,1058982960,63,929966050353,255,8,1,0,0,2,191,1970432498880,127,969602543544])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,183,191,255],23,255,-6412413122477,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,368412079983,0,2450755149864,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,183,191,255]⟩] [⟨1,368260796703,0,2450603866584,[(0, 151283280)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,368260796703,0,2450603866584,[(0, 151283280)],[2,3,7,11,15,19,23,27,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,368109513423,0,2450301300024,[(2, 302566560),(1, 302566560)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,368109513423,0,2450301300024,[(1, 302566560)],[5,7,13,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,367958230143,0,2449847450184,[(5, 453849840),(3, 453849840)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,368109513423,0,2450301300024,[(1, 4481068224898)],[9,11,13,15,27,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,367958230143,0,2449847450184,[(9, 453849840),(3, 4481219508178)],[11,15,27,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,367958230143,0,2449847450184,[(9, 453849840),(5, 453849840)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,367806946863,0,2449242317064,[(13, 605133120),(11, 605133120),(7, 605133120)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,367958230143,0,2449847450184,[(3, 5070922553007)],[19,23,27,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,367806946863,0,2449242317064,[(19, 605133120),(7, 5071073836287)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,367806946863,0,2449242317064,[(19, 4481370791458),(11, 605133120)],[27,31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,367655663583,0,2448485900664,[(27, 756416400),(23, 756416400),(15, 756416400)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,367806946863,0,2695395096144,[(7, 605133120)],[39,47,55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,367655663583,0,2694638679744,[(39, 756416400),(15, 756416400)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,367655663583,0,2694638679744,[(39, 5071225119567),(23, 756416400)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,367504380303,0,2693730980064,[(55, 907699680),(47, 907699680),(31, 907699680)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,121351601223,0,970661526504,[(31, 1477824374160)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,121200317943,0,969602543544,[(95, 1058982960),(63, 1724128436520)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨20,246455345640,0,1971491481840,[(55, 808765732410)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,246304062360,0,1970432498880,[(183, 1058982960),(63, 929966050353)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 1970432498880),(127, 969602543544)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(22, 100, 17348268642906),(21, 45, -72664814092049),(20, 8, -4247275501600),(19, 55, -51984519609565),(18, 18, -12961579136895),(17, 37, -102834754317190),(16, 8, -10717401360880),(15, 11, -52588519972695),(14, 3, -19232700869031),(13, 18, -39562417871775),(12, 5, 490264249639),(11, 5, -6702157932550),(10, 2, -2682073439260),(9, 8, -33364139684064),(8, 2, -8342245187256),(7, 3, -5792219293377),(6, 1, -1931193614299),(5, 3, -19234516268391),(4, 1, -6411959272637),(3, 2, -12823918545274),(2, 1, -6412261839197),(1, 1, -6412261839197),(0, 1, -6412413122477)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩,⟨3,25,[]⟩]
def batchB002 : List Choice := [⟨5,74,[35]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,11,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R02986

namespace NOTTKernel.R02986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02986

namespace NOTTKernel.R02986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02986

namespace NOTTKernel.R02986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02986

namespace NOTTKernel.R02986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02986

namespace NOTTKernel.R02986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02986

namespace NOTTKernel.R02986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02986

namespace NOTTKernel.R02986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R02986

namespace NOTTKernel.R02986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,31,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02986
