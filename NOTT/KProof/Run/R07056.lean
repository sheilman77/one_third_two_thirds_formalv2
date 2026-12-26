import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,43],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000725432024,[],[[875287289955400000,0,0,1],[28797426215100000,0,4,5],[65849352129200000,0,6,7],[15032965850150000000,25,7,20,173],[906790030000000,1,0],[906790030000000,1,1],[906790030000000,1,2],[906790030000000,1,3],[906790030000000,1,4],[906790030000000,1,5],[906790030000000,1,6],[906790030000000,1,7]]⟩
def wire : List Int := (([8,1,-5841624119654,20,0,0,0,301384749027,0,0,1,1,1,301294070024,0,1,0,90679003,2,1,1,301294070024,0,1,0,8752963578557,3,2,1,301203391021,0,2,2,181358006,1,181358006,5,2,1,301203391021,0,1,1,181358006,7,3,1,301112712018] ++ [0,2,5,272037009,3,272037009,11,3,1,301112712018,0,1,3,272037009,15,4,1,301022033015,0,2,11,362716012,7,362716012,21,3,1,301112712018,0,1,5,272037009,23,4,1,301022033015,0,2,21,362716012,7,362716012,31,5,1,300931354012,0,2]) ++ ([23,453395015,15,453395015,43,4,1,301022033015,0,1,11,288336978163,47,5,1,300931354012,0,2,43,453395015,15,288427657166,63,6,1,300840675009,0,2,47,544074018,31,544074018,95,6,1,300840675009,0,1,31,544074018,127,7,1,300749996006,0,2,95,634753021] ++ [63,634753021,171,5,1,272037009,0,1,43,2162243501322,175,6,1,181358006,0,2,171,544074018,47,2462993497328,191,7,1,90679003,0,2,175,634753021,63,2763743493334,255,8,1,0,0,2,191,725432024,127,2405999968048]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,171,175,191,255],20,255,-5841624119654,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,301384749027,0,2408538980132,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,171,175,191,255]⟩] [⟨1,301294070024,0,2408448301129,[(0, 90679003)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,171,175,191,255]⟩]) (HAppend.hAppend [⟨2,301294070024,0,2408448301129,[(0, 8752963578557)],[2,3,7,11,15,23,31,43,47,63,95,127,171,175,191,255]⟩] [⟨3,301203391021,0,2408266943123,[(2, 181358006),(1, 181358006)],[3,7,11,15,23,31,43,47,63,95,127,171,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,301203391021,0,2408266943123,[(1, 181358006)],[5,7,15,21,23,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,301112712018,0,2407994906114,[(5, 272037009),(3, 272037009)],[7,15,23,31,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,301112712018,0,2407994906114,[(3, 272037009)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,301022033015,0,2407632190102,[(11, 362716012),(7, 362716012)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,301112712018,0,2407994906114,[(5, 272037009)],[21,23,31,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,301022033015,0,2407632190102,[(21, 362716012),(7, 362716012)],[23,31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,300931354012,0,2407178795087,[(23, 453395015),(15, 453395015)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,301022033015,0,2164147760385,[(11, 288336978163)],[43,47,63,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,300931354012,0,2407178795087,[(43, 453395015),(15, 288427657166)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,300840675009,0,2406634721069,[(47, 544074018),(31, 544074018)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,300840675009,0,2406634721069,[(31, 544074018)],[95,127,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,300749996006,0,2405999968048,[(95, 634753021),(63, 634753021)],[127,255]⟩] (List.replicate 43 (default : Site))) (HAppend.hAppend [⟨16,272037009,0,1904259063,[(43, 2162243501322)],[171,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,181358006,0,1360185045,[(171, 544074018),(47, 2462993497328)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,90679003,0,725432024,[(175, 634753021),(63, 2763743493334)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 725432024),(127, 2405999968048)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,171,175,191]⟩
def initial : Sparse.Cells := [(19, 50, 6912338765091),(18, 25, 11929655521498),(17, 9, 6606507388040),(16, 2, 1971873767252),(15, 25, -65185451758207),(14, 9, -26298860046657),(13, 16, -38902460537075),(12, 7, -12607409008544),(11, 2, -2352613235392),(10, 9, -26303756712819),(9, 4, -14609996418942),(8, 1, -5841080045636),(7, 5, -11697840849012),(6, 2, -2929287191718),(5, 3, -8770367237354),(4, 1, -5841352082645),(3, 2, -2929831265736),(2, 1, 2911339458903),(1, 1, -5841533440651),(0, 1, -5841624119654)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,116,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,55,[]⟩,⟨7,5,[]⟩,⟨11,0,[]⟩,⟨15,3,[]⟩,⟨21,16,[]⟩,⟨23,5,[]⟩]
def batchB009 : List Choice := [⟨31,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB009))⟩
end NOTTKernel.R07056

namespace NOTTKernel.R07056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07056

namespace NOTTKernel.R07056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07056

namespace NOTTKernel.R07056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07056

namespace NOTTKernel.R07056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 282481543959853886567076575542660396713778644895551480301646988903660477157853422488933360948248512448755217456734429212965968053844236673440812224565444922375170271831335552795774274407188787866327562812528781431232155706782762879285340725711314554315881585286524281355829124708502754776093955867607165160546155150629353141391923087851990273956879645593164301739569389945464847789921829703153016012238430728862516127921983124055037682967480800114126352642927598941495800315417220660697130291573027429947107521523306096308565680512449403647221775525328916596179969405367336853888336732487406667157523)] 14 1416614716848178617024584073423739260051134465)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 282481543959853886567076575542660396713778644895551480301646988903660477157853422488933360948248512448755217456734429212965968053844236673440812224565444922375170271831335552795774274407188787866327562812528781431232155706782762879285340725711314554315881585286524281355829124708502754776093955867607165160546155150629353141391923087851990273956879645593164301739569389945464847789921829703153016012238430728862516127921983124055037682967480800114126352642927598941495800315417220660697130291573027429947107521523306096308565680512449403647221775525328916596179969405367336853888336732487406667157523)] 9 39318956891692364214579537935)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 116 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07056

namespace NOTTKernel.R07056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07056

namespace NOTTKernel.R07056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07056

namespace NOTTKernel.R07056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07056

namespace NOTTKernel.R07056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB009))
end NOTTKernel.R07056

namespace NOTTKernel.R07056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,43],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07056
