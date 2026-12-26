import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,31,383],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024053435509,[],[[31084828834440000,7,6,7],[357740714106900000,4,7,8],[19725733467780000000,1,9],[1343941972259000000000,5,8,9],[24053435510000000,1,0],[24053435510000000,1,1],[24053435510000000,1,2],[24053435510000000,1,3],[24053435510000000,1,4],[24053435510000000,1,5],[24053435510000000,1,6],[24053435510000000,1,7],[24053435510000000,1,8]]⟩
def wire : List Int := ((([10,2,-20119270384501,37,0,0,0,1994221438735,0,0,1,1,0,1991816095184,0,1,0,2405343551,2,1,1,1991816095184,0,1,0,2405343551,3,2,1,1989410751633,0,2,2,4810687102,1,4810687102,5,2,1,1989410751633,0,1,1,4810687102,7,3,1,1987005408082] ++ [0,2,5,7216030653,3,7216030653,9,2,1,1989410751633,0,1,1,4810687102,11,3,1,1987005408082,0,2,9,7216030653,3,7216030653,13,3,1,1987005408082,0,2,9,7216030653,5,7216030653,15,4,1,1984600064531,0,3,13,9621374204,11,9621374204,7,9621374204,23,4]) ++ ([1,3017648725081,0,1,7,-4122573267996,31,5,1,4619620593659,0,2,23,-8009859342890,15,-13175102645640,34,2,1,1989410751633,0,1,2,4810687102,35,3,1,1987005408082,0,2,34,7216030653,3,7216030653,39,4,1,1984600064531,0,2,35,9621374204,7,9621374204,43,4,1,1984600064531] ++ [0,2,35,9621374204,11,9621374204,47,5,1,1982194720980,0,3,43,12026717755,39,12026717755,15,12026717755,55,5,1,3015243381530,0,2,39,-5153216584995,23,12026717755,63,6,1,4617215250108,0,3,55,-9611831211468,47,-15810123174768,31,14432061306,95,6,1,736118945984,0,1,31,23301009886050])) ++ (([127,7,1,733713602433,0,2,95,16837404857,63,27184511533725,151,5,1,2285883884036,0,1,23,3658824205225,159,6,1,3887855752614,0,2,151,-9611831211468,31,4390589046270,183,6,1,2283478540485,0,2,151,14432061306,55,4390589046270,191,7,1,3885450409063,0,3,183,-11213803080046,159,16837404857] ++ [63,5122353887315,223,7,1,4354104939,0,2,159,27184511533725,95,5122353887315,255,8,1,1948761388,0,3,223,19242748408,191,31068013181400,127,5854118728360,287,6,1,5246303206790,0,1,31,-3760095678786,319,7,1,5243897863239,0,2,287,16837404857,63,-4386778291917,351,7,1,1362801559115,0,2]) ++ ([287,27184511533725,95,-4386778291917,383,8,1,1360396215564,0,3,351,19242748408,319,31068013181400,127,-5013460905048,415,7,1,4514538365745,0,2,287,5122353887315,159,-4386778291917,447,8,1,4512133022194,0,3,415,19242748408,319,5854118728360,191,-5013460905048,479,8,1,631036718070,0,3,415,31068013181400,351,5854118728360] ++ [223,-5013460905048,511,9,1,628631374519,0,4,479,21648091959,447,34951514829075,383,6585883569405,255,-5640143518179,895,9,1,731764841045,0,1,383,5657682370671,1023,10,1,0,0,2,895,7317648410450,511,6286313745190])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,895,1023],37,1023,-20119270384501,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1994221438735,0,15937727538654,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] [⟨1,1991816095184,0,15935322195103,[(0, 2405343551)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend [⟨2,1991816095184,0,15935322195103,[(0, 2405343551)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] [⟨3,1989410751633,0,15930511508001,[(2, 4810687102),(1, 4810687102)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1989410751633,0,15930511508001,[(1, 4810687102)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1987005408082,0,15923295477348,[(5, 7216030653),(3, 7216030653)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1989410751633,0,15930511508001,[(1, 4810687102)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1987005408082,0,15923295477348,[(9, 7216030653),(3, 7216030653)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1987005408082,0,15923295477348,[(9, 7216030653),(5, 7216030653)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1984600064531,0,15913674103144,[(13, 9621374204),(11, 9621374204),(7, 9621374204)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3017648725081,0,21078917405894,[(7, -4122573267996)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4619620593659,0,29088776748784,[(23, -8009859342890),(15, -13175102645640)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1989410751633,0,17903541436940,[(2, 4810687102)],[34,35,39,43,47,55,63,127,183,191,255,319,383,447,511,895,1023]⟩] [⟨13,1987005408082,0,17896325406287,[(34, 7216030653),(3, 7216030653)],[35,39,43,47,55,63,127,183,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1984600064531,0,17886704032083,[(35, 9621374204),(7, 9621374204)],[39,47,55,63,127,183,191,255,319,383,447,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1984600064531,0,17886704032083,[(35, 9621374204),(11, 9621374204)],[43,47,63,127,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,1982194720980,0,17874677314328,[(43, 12026717755),(39, 12026717755),(15, 12026717755)],[47,63,127,191,255,319,383,447,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3015243381530,0,24072969277628,[(39, -5153216584995),(23, 12026717755)],[55,63,127,183,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,4617215250108,0,33684800489096,[(55, -9611831211468),(47, -15810123174768),(31, 14432061306)],[63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,736118945984,0,5787766862734,[(31, 23301009886050)],[95,127,223,255,351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,733713602433,0,6500288955371,[(95, 16837404857),(63, 27184511533725)],[127,255,383,511,895,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2285883884036,0,18238093297676,[(23, 3658824205225)],[151,159,183,191,223,255,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,3887855752614,0,27849924509144,[(151, -9611831211468),(31, 4390589046270)],[159,191,223,255,415,447,479,511,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,2283478540485,0,20500380328365,[(151, 14432061306),(55, 4390589046270)],[183,191,255,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,3885450409063,0,31714183408411,[(183, -11213803080046),(159, 16837404857),(63, 5122353887315)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,4354104939,0,665412975419,[(159, 27184511533725),(95, 5122353887315)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨26,1948761388,0,646170227011,[(223, 19242748408),(191, 31068013181400),(127, 5854118728360)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,5246303206790,0,39346592099234,[(31, -3760095678786)],[287,319,351,383,415,447,479,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,5243897863239,0,43940210495995,[(287, 16837404857),(63, -4386778291917)],[319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,1362801559115,0,12162080565509,[(287, 27184511533725),(95, -4386778291917)],[351,383,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,1360396215564,0,12872197314595,[(351, 19242748408),(319, 31068013181400),(127, -5013460905048)],[383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨31,4514538365745,0,37375975018549,[(287, 5122353887315),(159, -4386778291917)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,4512133022194,0,41237828574265,[(415, 19242748408),(319, 5854118728360),(191, -5013460905048)],[447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,631036718070,0,6307961837149,[(415, 31068013181400),(351, 5854118728360),(223, -5013460905048)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,628631374519,0,6286313745190,[(479, 21648091959),(447, 34951514829075),(383, 6585883569405),(255, -5640143518179)],[511,1023]⟩] (List.replicate 383 (default : Site))) (HAppend.hAppend [⟨35,731764841045,0,7317648410450,[(383, 5657682370671)],[895,1023]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨36,0,0,0,[(895, 7317648410450),(511, 6286313745190)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,895]⟩
def initial : Sparse.Cells := [(36, 604, 1717582584469156),(35, 124, -610234670381044),(34, 480, -1597001745736800),(33, 72, -369046121863752),(32, 142, -4789081276809964),(31, 25, -814423571194933),(30, 124, -1311787284344248),(29, 22, -260023617178790),(28, 51, -1970746463981631),(27, 11, -404235422025937),(26, 142, -107510014093336),(25, 25, -74753352422749),(24, 66, -1972063945756792),(23, 12, -246283920381774),(22, 14, -405119145842623),(21, 3, -61705762157898),(20, 51, -410222709742755),(19, 11, -106563260812741),(18, 40, -1391225121732441),(17, 9, -224136755824224),(16, 20, -401663804624720),(15, 6, -120571301693946),(14, 6, -120571301693946),(13, 3, -60314514969585),(12, 1, -20112054353848),(11, 11, -362874369559291),(10, 3, -72682234773573),(9, 8, -160761735591928),(8, 2, -40209676646390),(7, 3, -60314514969585),(6, 1, -20112054353848),(5, 3, -60314514969585),(4, 1, -20112054353848),(3, 2, -40224108707696),(2, 1, -20116865040950),(1, 1, -20116865040950),(0, 1, -20119270384501)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,22,[]⟩,⟨3,20,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,16,[]⟩,⟨11,14,[]⟩,⟨13,13,[]⟩,⟨15,12,[]⟩,⟨23,7,[]⟩,⟨31,10,[]⟩,⟨34,5,[]⟩,⟨35,4,[]⟩,⟨39,2,[]⟩,⟨43,2,[]⟩]
def batchB014 : List Choice := [⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,14,[]⟩,⟨127,4,[]⟩,⟨151,5,[]⟩,⟨159,4,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB014))⟩
end NOTTKernel.R04058

namespace NOTTKernel.R04058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04058

namespace NOTTKernel.R04058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04058

namespace NOTTKernel.R04058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04058

namespace NOTTKernel.R04058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04058

namespace NOTTKernel.R04058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04058

namespace NOTTKernel.R04058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04058

namespace NOTTKernel.R04058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB014))
end NOTTKernel.R04058

namespace NOTTKernel.R04058
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,31,383],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04058
