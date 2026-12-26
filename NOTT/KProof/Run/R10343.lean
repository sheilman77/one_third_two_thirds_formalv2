import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,47,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004656158621,[],[[697575318279700000,0,6,7],[13894649803400000,7,7,8],[8173909184310000000,32,8,200,1849,9245,3],[5173509580000000,1,0],[5173509580000000,1,1],[5173509580000000,1,2],[5173509580000000,1,3],[5173509580000000,1,4],[5173509580000000,1,5],[5173509580000000,1,6],[5173509580000000,1,7],[5173509580000000,1,8]]⟩
def wire : List Int := (([9,7,-16718654284125,26,0,0,0,1639437995483,0,0,1,1,0,1638920644525,0,1,0,517350958,2,1,0,1638920644525,0,1,0,517350958,3,2,1,1638403293567,0,2,2,1034701916,1,1034701916,5,2,1,1638403293567,0,1,1,1034701916,7,3,1,1637885942609] ++ ([0,2,5,1552052874,3,1552052874,15,4,1,1982720112515,0,1,7,-1379336679624,23,4,1,1637368591651,0,1,7,2069403832,31,5,1,1982202761557,0,2,23,-1724170849530,15,2586754790,47,5,1,1982202761557,0,1,15,2586754790,63,6,1,1981685410599,0,2,47,3104105748] ++ [31,3104105748,87,5,1,1636851240693,0,1,23,2586754790,95,6,1,1981685410599,0,2,87,-2069005019436,31,3104105748,127,7,1,1981168059641,0,2,95,3621456706,63,3621456706,175,6,1,246868909396,0,1,47,17387756295763,191,7,1,246351558438,0,2,175,3621456706,63,19123090147924])) ++ ([255,8,1,245834207480,0,2,191,4138807664,127,13882670817288,271,5,1,1736885905035,0,1,15,1229171037400,287,6,1,1736368554077,0,2,271,3104105748,31,1475005244880,303,6,1,1736368554077,0,2,271,3104105748,47,1475005244880,319,7,1,1735851203119,0,3,303,3621456706,287,3621456706] ++ ([63,1720839452360,351,7,1,1735851203119,0,2,287,3621456706,95,1720839452360,383,8,1,1735333852161,0,3,351,4138807664,319,4138807664,127,1966673659840,431,7,1,1034701916,0,2,303,19123090147924,175,1720839452360,447,8,1,517350958,0,3,431,4138807664,319,20858424000085,191,1966673659840,511,9] ++ [1,0,0,3,447,4656158622,383,15618004669449,255,2212507867320])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511],26,511,-16718654284125,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1639437995483,0,14037555386248,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,1638920644525,0,14037038035290,[(0, 517350958)],[1,3,5,7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] [⟨2,1638920644525,0,14037038035290,[(0, 517350958)],[2,3,7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,1638403293567,0,14036003333374,[(2, 1034701916),(1, 1034701916)],[3,7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1638403293567,0,14036003333374,[(1, 1034701916)],[5,7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1637885942609,0,14034451280500,[(5, 1552052874),(3, 1552052874)],[7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,1982720112515,0,16104491001852,[(7, -1379336679624)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1637368591651,0,14032381876668,[(7, 2069403832)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,1982202761557,0,16101904247062,[(23, -1724170849530),(15, 2586754790)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,1982202761557,0,16101904247062,[(15, 2586754790)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1981685410599,0,16098800141314,[(47, 3104105748),(31, 3104105748)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨11,1636851240693,0,14029795121878,[(23, 2586754790)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,1981685410599,0,16098800141314,[(87, -2069005019436),(31, 3104105748)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1981168059641,0,16095178684608,[(95, 3621456706),(63, 3621456706)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨14,246868909396,0,1729634418646,[(47, 17387756295763)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,246351558438,0,1971329818462,[(175, 3621456706),(63, 19123090147924)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,245834207480,0,2212507867320,[(191, 4138807664),(127, 13882670817288)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1736885905035,0,15628869039567,[(15, 1229171037400)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,1736368554077,0,15625764933819,[(271, 3104105748),(31, 1475005244880)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1736368554077,0,15625764933819,[(271, 3104105748),(47, 1475005244880)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1735851203119,0,15622143477113,[(303, 3621456706),(287, 3621456706),(63, 1720839452360)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,1735851203119,0,15622143477113,[(287, 3621456706),(95, 1720839452360)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1735333852161,0,15618004669449,[(351, 4138807664),(319, 4138807664),(127, 1966673659840)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,1034701916,0,8794966286,[(303, 19123090147924),(175, 1720839452360)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,517350958,0,4656158622,[(431, 4138807664),(319, 20858424000085),(191, 1966673659840)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 4656158622),(383, 15618004669449),(255, 2212507867320)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(25, 135, 81880209599466),(24, 45, 147689122836537),(23, 9, 17347708102728),(22, 60, -995893362720090),(21, 18, -301718438340486),(20, 24, -400064320194618),(19, 6, -100439719719552),(18, 9, -151327658857137),(17, 3, -50597147461803),(16, 30, -73580593841511),(15, 12, 6166225739331),(14, 3, -2113631422344),(13, 18, -329684559983994),(12, 9, -165910927664943),(11, 3, -50132682059265),(10, 9, -163838818539759),(9, 3, -54276900309633),(8, 6, -109589855181858),(7, 3, -50140442323635),(6, 3, -54284660574003),(5, 3, -50146650535131),(4, 1, -16717102231251),(3, 2, -33434204462502),(2, 1, -16718136933167),(1, 1, -16718136933167),(0, 1, -16718654284125)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,9,[]⟩,⟨15,6,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨87,4,[]⟩,⟨95,3,[]⟩,⟨127,2,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10343

namespace NOTTKernel.R10343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10343

namespace NOTTKernel.R10343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10343

namespace NOTTKernel.R10343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10343

namespace NOTTKernel.R10343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10343

namespace NOTTKernel.R10343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10343

namespace NOTTKernel.R10343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,47,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10343
