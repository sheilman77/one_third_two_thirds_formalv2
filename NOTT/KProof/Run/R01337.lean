import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048419032104,[],[[47689239256760000,7,7,8],[45267709267200000,26,6,5000,37427],[250236876399400000000,26,8,20,177],[53798924560000000,1,0],[53798924560000000,1,1],[53798924560000000,1,2],[53798924560000000,1,3],[53798924560000000,1,4],[53798924560000000,1,5],[53798924560000000,1,6],[53798924560000000,1,7],[53798924560000000,1,8]]⟩
def wire : List Int := (([9,4,-43711972872110,26,0,0,0,5279495106427,0,0,1,1,1,5274115213971,0,1,0,5379892456,2,1,1,5274115213971,0,1,0,5379892456,3,2,1,5268735321515,0,2,2,10759784912,1,10759784912,5,2,1,5268735321515,0,1,1,10759784912,7,3,1,5263355429059] ++ ([0,2,5,16139677368,3,16139677368,9,2,1,5268735321515,0,1,1,10759784912,11,3,1,6448671470786,0,2,9,-3539808447813,3,-3539808447813,13,3,1,5263355429059,0,2,9,16139677368,5,16139677368,15,4,1,6443291578330,0,3,13,-4719744597084,11,21519569824,7,-4719744597084,23,4] ++ [1,5257975536603,0,1,7,21519569824,31,5,1,6437911685874,0,2,23,-5899680746355,15,26899462280,63,6,1,6432531793418,0,1,31,32279354736,87,5,1,5026257097811,0,1,23,1158592193960,95,6,1,6206193247082,0,2,87,-7079616895626,31,1390310632752,127,7,1,6200813354626,0,2])) ++ ([95,37659247192,63,1622029071544,191,7,1,472911933560,0,1,63,41717339019006,255,8,1,241193494768,0,2,191,1853747510336,127,47676958878864,267,4,1,6207477976018,0,1,11,964773979072,271,5,1,6202098083562,0,2,267,26899462280,15,1205967473840,287,6,1,6196718191106,0,2,271,32279354736] ++ ([31,1447160968608,319,7,1,6191338298650,0,2,287,37659247192,63,1688354463376,351,7,1,5964999752314,0,2,287,1622029071544,95,1688354463376,383,8,1,5959619859858,0,3,351,43039139648,319,1853747510336,127,1929547958144,447,8,1,231718438792,0,2,319,47676958878864,191,1929547958144,511,9,1,0] ++ [0,3,447,2085465949128,383,53636578738722,255,2170741452912])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511],26,511,-43711972872110,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5279495106427,0,39918750459219,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5274115213971,0,39913370566763,[(0, 5379892456)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511]⟩] [⟨2,5274115213971,0,39913370566763,[(0, 5379892456)],[2,3,7,11,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5268735321515,0,39902610781851,[(2, 10759784912),(1, 10759784912)],[3,7,11,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5268735321515,0,39902610781851,[(1, 10759784912)],[5,7,13,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5263355429059,0,39886471104483,[(5, 16139677368),(3, 16139677368)],[7,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5268735321515,0,41087926823578,[(1, 10759784912)],[9,11,13,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6448671470786,0,45813051313118,[(9, -3539808447813),(3, -3539808447813)],[11,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5263355429059,0,41071787146210,[(9, 16139677368),(5, 16139677368)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6443291578330,0,45791531743294,[(13, -4719744597084),(11, 21519569824),(7, -4719744597084)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5257975536603,0,39864951534659,[(7, 21519569824)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6437911685874,0,45764632281014,[(23, -5899680746355),(15, 26899462280)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,6432531793418,0,45732352926278,[(31, 32279354736)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,5026257097811,0,42805742683342,[(23, 1158592193960)],[87,95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6206193247082,0,49885359578968,[(87, -7079616895626),(31, 1390310632752)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,6200813354626,0,49847700331776,[(95, 37659247192),(63, 1622029071544)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,472911933560,0,4015013907272,[(63, 41717339019006)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,241193494768,0,2170741452912,[(191, 1853747510336),(127, 47676958878864)],[255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨18,6207477976018,0,49859262892200,[(11, 964773979072)],[267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6202098083562,0,49832363429920,[(267, 26899462280),(15, 1205967473840)],[271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6196718191106,0,49800084075184,[(271, 32279354736),(31, 1447160968608)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,6191338298650,0,49762424827992,[(287, 37659247192),(63, 1688354463376)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,5964999752314,0,53679617878370,[(287, 1622029071544),(95, 1688354463376)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,5959619859858,0,53636578738722,[(351, 43039139648),(319, 1853747510336),(127, 1929547958144)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,231718438792,0,2085465949128,[(319, 47676958878864),(191, 1929547958144)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 2085465949128),(383, 53636578738722),(255, 2170741452912)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 174, 909503364724356),(24, 44, -19177705477748),(23, 94, -4243612189641204),(22, 36, -1634768305320648),(21, 33, -1540890252957048),(20, 22, -1028547803220546),(19, 11, -512723721603372),(18, 3, -138812602990449),(17, 36, -39452335663024),(16, 11, -72852123062796),(15, 25, -1178915407185524),(14, 14, -665542104161334),(13, 3, -127498745260770),(12, 11, -531742852271862),(11, 11, -532097925173958),(10, 3, -130974521842650),(9, 8, -383639556790483),(8, 2, -87359387034748),(7, 3, -141706924927665),(6, 1, -43695833194742),(5, 3, -131039080552122),(4, 1, -43695833194742),(3, 2, -87391666389484),(2, 1, -43706592979654),(1, 1, -43706592979654),(0, 1, -43711972872110)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01337

namespace NOTTKernel.R01337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01337

namespace NOTTKernel.R01337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01337

namespace NOTTKernel.R01337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01337

namespace NOTTKernel.R01337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01337

namespace NOTTKernel.R01337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01337

namespace NOTTKernel.R01337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01337
