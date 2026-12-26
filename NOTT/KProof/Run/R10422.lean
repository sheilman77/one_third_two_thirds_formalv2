import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040126347315,[],[[248940677966100000,2,6,7],[25105932203390000000,32,8,200,1849,9245,3],[44584830350000000,1,0],[44584830350000000,1,1],[44584830350000000,1,2],[44584830350000000,1,3],[44584830350000000,1,4],[44584830350000000,1,5],[44584830350000000,1,6],[44584830350000000,1,7],[44584830350000000,1,8]]⟩
def wire : List Int := (([9,7,-43366903790829,18,0,0,0,5061312787993,0,0,1,1,0,5056854304958,0,1,0,4458483035,2,1,0,5056854304958,0,1,0,4458483035,3,2,1,5052395821923,0,2,2,8916966070,1,8916966070,5,2,1,5052395821923,0,1,1,8916966070,7,3,1,5047937338888] ++ [0,2,5,13375449105,3,13375449105,15,4,1,5043478855853,0,1,7,17833932140,23,4,1,5043478855853,0,1,7,17833932140,31,5,1,5039020372818,0,2,23,22292415175,15,22292415175,47,5,1,5039020372818,0,1,15,22292415175,63,6,1,5034561889783,0,2,47,26750898210]) ++ ([31,26750898210,111,6,1,55748330461,0,1,47,29899632254142,127,7,1,51289847426,0,2,111,31209381245,63,34882904296499,159,6,1,10013375449105,0,1,31,-29846130457722,191,7,1,10008916966070,0,2,159,31209381245,63,-34820485534009,255,8,1,5025644923713,0,2,191,39866176338856,127,-39794840610296] ++ [447,8,1,4983272042357,0,1,191,40205159389704,511,9,1,0,0,2,447,44849448381213,255,45230804313417]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,447,511],18,511,-43366903790829,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5061312787993,0,35433682584033,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,447,511]⟩] [⟨1,5056854304958,0,35429224100998,[(0, 4458483035)],[1,3,5,7,15,23,31,47,63,111,127,159,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,5056854304958,0,35429224100998,[(0, 4458483035)],[2,3,7,15,23,31,47,63,111,127,159,191,255,447,511]⟩] [⟨3,5052395821923,0,35420307134928,[(2, 8916966070),(1, 8916966070)],[3,7,15,23,31,47,63,111,127,159,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5052395821923,0,35420307134928,[(1, 8916966070)],[5,7,15,23,31,47,63,111,127,159,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5047937338888,0,35406931685823,[(5, 13375449105),(3, 13375449105)],[7,15,23,31,47,63,111,127,159,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5043478855853,0,35389097753683,[(7, 17833932140)],[15,31,47,63,111,127,159,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5043478855853,0,40367911313005,[(7, 17833932140)],[23,31,63,127,159,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5039020372818,0,40345618897830,[(23, 22292415175),(15, 22292415175)],[31,63,127,159,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5039020372818,0,35366805338508,[(15, 22292415175)],[47,63,111,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5034561889783,0,40318867999620,[(47, 26750898210),(31, 26750898210)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,55748330461,0,5467173084366,[(47, 29899632254142)],[111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,51289847426,0,5435963703121,[(111, 31209381245),(63, 34882904296499)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,10013375449105,0,85085817152162,[(31, -29846130457722)],[159,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,10008916966070,0,85054607770917,[(159, 31209381245),(63, -34820485534009)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,5025644923713,0,45230804313417,[(191, 39866176338856),(127, -39794840610296)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨16,4983272042357,0,44849448381213,[(191, 40205159389704)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 44849448381213),(255, 45230804313417)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,111,127,159,191,255,447]⟩
def initial : Sparse.Cells := [(17, 42, 218817421178970),(16, 15, -538456145515053),(15, 27, -1136699875486431),(14, 15, -1141533536360613),(13, 6, -438876942018156),(12, 12, -115620896885106),(11, 3, -40201182873486),(10, 9, -389459480823846),(9, 3, -129900079635912),(8, 6, -259800159271824),(7, 3, -129966956881437),(6, 3, -129966956881437),(5, 3, -130020458677857),(4, 1, -43353528341724),(3, 2, -86707056683448),(2, 1, -43362445307794),(1, 1, -43362445307794),(0, 1, -43366903790829)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10422

namespace NOTTKernel.R10422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10422

namespace NOTTKernel.R10422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10422

namespace NOTTKernel.R10422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10422

namespace NOTTKernel.R10422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10422

namespace NOTTKernel.R10422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10422

namespace NOTTKernel.R10422
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10422
