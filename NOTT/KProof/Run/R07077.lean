import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,43],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001941896181,[],[[572450307694300000,0,0,1],[214943705220100000,0,3,4],[191061071306700000,0,4,5],[10772457889500000000,25,6,20,157],[2774137400000000,1,0],[2774137400000000,1,1],[2774137400000000,1,2],[2774137400000000,1,3],[2774137400000000,1,4],[2774137400000000,1,5],[2774137400000000,1,6]]⟩
def wire : List Int := (([7,1,-4966789078225,17,0,0,0,217391053970,0,0,1,1,1,217113640230,0,1,0,277413740,2,1,1,217113640230,0,1,0,5724780490683,3,2,1,216836226490,0,2,2,554827480,1,554827480,5,2,1,216836226490,0,1,1,554827480,7,3,1,216558812750] ++ [0,2,5,832241220,3,832241220,11,3,1,216558812750,0,1,3,832241220,15,4,1,216281399010,0,2,11,1109654960,7,1109654960,21,3,1,216558812750,0,1,5,2150269293421,23,4,1,216281399010,0,2,21,1109654960,7,2150546707161,31,5,1,216003985270,0,2]) ++ ([23,1387068700,15,1387068700,43,4,1,216281399010,0,1,11,1911720368027,47,5,1,216003985270,0,2,43,1387068700,15,1911997781767,63,6,1,215726571530,0,2,47,1664482440,31,1664482440,107,5,1,554827480,0,1,43,1078632857650,111,6,1,277413740,0,2,107,1664482440] ++ [47,1294359429180,127,7,1,0,0,2,111,1941896180,63,1510086000710]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,107,111,127],17,127,-4966789078225,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,217391053970,0,1515911689250,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,107,111,127]⟩] (HAppend.hAppend [⟨1,217113640230,0,1515634275510,[(0, 277413740)],[1,3,5,7,11,15,21,23,31,43,47,63,107,111,127]⟩] [⟨2,217113640230,0,1515634275510,[(0, 5724780490683)],[2,3,7,11,15,23,31,43,47,63,107,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,216836226490,0,1515079448030,[(2, 554827480),(1, 554827480)],[3,7,11,15,23,31,43,47,63,107,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,216836226490,0,1515079448030,[(1, 554827480)],[5,7,15,21,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,216558812750,0,1514247206810,[(5, 832241220),(3, 832241220)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,216558812750,0,1514247206810,[(3, 832241220)],[11,15,31,43,47,63,107,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,216281399010,0,1513137551850,[(11, 1109654960),(7, 1109654960)],[15,31,47,63,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,216558812750,0,1514247206810,[(5, 2150269293421)],[21,23,31,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,216281399010,0,1513137551850,[(21, 1109654960),(7, 2150546707161)],[23,31,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,216003985270,0,1511750483150,[(23, 1387068700),(15, 1387068700)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,216281399010,0,1082239236270,[(11, 1911720368027)],[43,47,63,107,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,216003985270,0,1296301325360,[(43, 1387068700),(15, 1911997781767)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,215726571530,0,1510086000710,[(47, 1664482440),(31, 1664482440)],[63,127]⟩]) (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨14,554827480,0,3606378620,[(43, 1078632857650)],[107,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,277413740,0,1941896180,[(107, 1664482440),(47, 1294359429180)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(111, 1941896180),(63, 1510086000710)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,107,111]⟩
def initial : Sparse.Cells := [(16, 25, 7770674927241),(15, 9, 6648194423290),(14, 2, 1774960336727),(13, 16, -23056372573029),(12, 7, -4190610882577),(11, 2, -382305378573),(10, 9, -18892393409492),(9, 4, -5533808477553),(8, 1, -2815687543584),(7, 5, -13371068550239),(6, 2, -4205746114627),(5, 3, -9170870710412),(4, 1, -4965956837005),(3, 2, -4207410597067),(2, 1, 757991412458),(1, 1, -4966511664485),(0, 1, -4966789078225)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,81,[]⟩,⟨2,5,[]⟩]
def batchB002 : List Choice := [⟨3,17,[]⟩,⟨5,23,[]⟩,⟨7,8,[]⟩,⟨11,8,[]⟩,⟨15,4,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07077

namespace NOTTKernel.R07077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07077

namespace NOTTKernel.R07077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07077

namespace NOTTKernel.R07077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07077

namespace NOTTKernel.R07077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07077

namespace NOTTKernel.R07077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07077

namespace NOTTKernel.R07077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07077

namespace NOTTKernel.R07077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,43],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07077
