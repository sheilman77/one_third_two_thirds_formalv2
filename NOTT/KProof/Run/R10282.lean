import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042586432659,[],[[4753846153846000,28,5,7,3],[26230769230770000000,32,8,200,1849,9245,3],[47318258510000000,1,0],[47318258510000000,1,1],[47318258510000000,1,2],[47318258510000000,1,3],[47318258510000000,1,4],[47318258510000000,1,5],[47318258510000000,1,6],[47318258510000000,1,7],[47318258510000000,1,8]]⟩
def wire : List Int := (([9,7,-42284443567910,22,0,0,0,5288740278813,0,0,1,1,0,5284008452962,0,1,0,4731825851,2,1,0,5284008452962,0,1,0,4731825851,3,2,1,5279276627111,0,2,2,9463651702,1,9463651702,5,2,1,5279276627111,0,1,1,9463651702,7,3,1,5274544801260] ++ [0,2,5,14195477553,3,14195477553,15,4,1,5269812975409,0,1,7,18927303404,23,4,1,5269812975409,0,1,7,18927303404,31,5,1,5265081149558,0,2,23,23659129255,15,23659129255,47,5,1,511234995712,0,1,15,23792889898485,63,6,1,506503169861,0,2,47,28390955106]) ++ ([31,28551467878182,79,5,1,5265081149558,0,1,15,23659129255,95,6,1,5260349323707,0,2,79,28390955106,31,28390955106,111,6,1,506503169861,0,2,79,28551467878182,47,28390955106,127,7,1,501771344010,0,3,111,33122780957,95,33310045857879,63,33122780957,151,5,1,10018927303404,0,1] ++ ([23,-23745571639975,159,6,1,10014195477553,0,2,151,28390955106,31,-28494685967970,191,7,1,5255617497856,0,2,159,33310045857879,63,-33243800295965,223,7,1,10009463651702,0,2,159,33122780957,95,-33243800295965,255,8,1,5250885672005,0,3,223,38068623837576,191,37854606808,127,-37992914623960,479,8,1,4758577979697] ++ [0,1,223,42007085376040,511,9,1,0,0,2,479,42827201817273,255,47257971048045])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511],22,511,-42284443567910,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5288740278813,0,33166778317143,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] [⟨1,5284008452962,0,33162046491292,[(0, 4731825851)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,5284008452962,0,33162046491292,[(0, 4731825851)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,5279276627111,0,33152582839590,[(2, 9463651702),(1, 9463651702)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5279276627111,0,33152582839590,[(1, 9463651702)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5274544801260,0,33138387362037,[(5, 14195477553),(3, 14195477553)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5269812975409,0,33119460058633,[(7, 18927303404)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5269812975409,0,37873306212479,[(7, 18927303404)],[23,31,63,95,127,151,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5265081149558,0,37849647083224,[(23, 23659129255),(15, 23659129255)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,511234995712,0,9326570160148,[(15, 23792889898485)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,506503169861,0,9298179205042,[(47, 28390955106),(31, 28551467878182)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5265081149558,0,37849647083224,[(15, 23659129255)],[79,95,111,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5260349323707,0,42575102281964,[(79, 28390955106),(31, 28390955106)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,506503169861,0,9298179205042,[(79, 28551467878182),(47, 28390955106)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,501771344010,0,9265056424085,[(111, 33122780957),(95, 33310045857879),(63, 33122780957)],[127,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,10018927303404,0,80634262467838,[(23, -23745571639975)],[151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,10014195477553,0,80605871512732,[(151, 28390955106),(31, -28494685967970)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,5255617497856,0,47295825654853,[(159, 33310045857879),(63, -33243800295965)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,10009463651702,0,84834287193313,[(159, 33122780957),(95, -33243800295965)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5250885672005,0,47257971048045,[(223, 38068623837576),(191, 37854606808),(127, -37992914623960)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨20,4758577979697,0,42827201817273,[(223, 42007085376040)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(479, 42827201817273),(255, 47257971048045)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(21, 78, 463668264286284),(20, 18, -544546068763200),(19, 60, -2598153562544130),(18, 18, -1300673605531920),(17, 18, -758735143993476),(16, 9, -622111830871497),(15, 3, -197948090848125),(14, 24, -312831474042606),(13, 6, -96233528273316),(12, 9, -379665677025351),(11, 3, -126640398540435),(10, 9, -137219523179205),(9, 3, -55332706232745),(8, 6, -253280797080870),(7, 3, -126711375928200),(6, 3, -126711375928200),(5, 3, -126768157838412),(4, 1, -42270248090357),(3, 2, -84540496180714),(2, 1, -42279711742059),(1, 1, -42279711742059),(0, 1, -42284443567910)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,17,[]⟩,⟨5,17,[]⟩,⟨7,22,[]⟩,⟨15,20,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩]
def batchB006 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R10282

namespace NOTTKernel.R10282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10282

namespace NOTTKernel.R10282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10282

namespace NOTTKernel.R10282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10282

namespace NOTTKernel.R10282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10282

namespace NOTTKernel.R10282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10282

namespace NOTTKernel.R10282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R10282

namespace NOTTKernel.R10282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10282
