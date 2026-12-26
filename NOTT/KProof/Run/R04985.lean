import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,15,223],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038852316334,[],[[14794223157300000,3,5,6,5],[49260288842140000,7,6,7],[25542206474070000000,1,8],[2376125160844000000000,5,7,8],[43169240370000000,1,0],[43169240370000000,1,1],[43169240370000000,1,2],[43169240370000000,1,3],[43169240370000000,1,4],[43169240370000000,1,5],[43169240370000000,1,6],[43169240370000000,1,7]]⟩
def wire : List Int := (([9,2,-24957665503792,28,0,0,0,2588756039701,0,0,1,1,0,2584439115664,0,1,0,4316924037,2,1,1,2584439115664,0,1,0,4316924037,3,2,1,2593880819164,0,2,2,-18883407000,1,-18883407000,5,2,1,2580122191627,0,1,1,8633848074,7,3,1,2589563895127] ++ ([0,2,5,-28325110500,3,12950772111,9,2,1,2580122191627,0,1,1,8633848074,11,3,1,2589563895127,0,2,9,-28325110500,3,12950772111,13,3,1,2575805267590,0,2,9,12950772111,5,12950772111,15,4,1,6185736611106,0,3,13,-14439725374064,11,-14384690863916,7,-14384690863916,23,4] ++ [1,2585246971090,0,1,7,17267696148,31,5,1,6181419687069,0,2,23,-17980863579895,15,21584620185,35,3,1,2427863036018,0,1,3,498053349438,39,4,1,2423546111981,0,2,35,17267696148,7,664071132584,43,4,1,2423546111981,0,2,35,17267696148,11,664071132584,47,5,1,6019718827960])) ++ ([0,3,43,-17980863579895,39,-17980863579895,15,830088915730,55,5,1,2419229187944,0,2,39,21584620185,23,830088915730,63,6,1,6015401903923,0,3,55,-21577036295874,47,25901544222,31,996106698876,95,6,1,174651631220,0,1,31,36040608335094,127,7,1,8633848074,0,2,95,1162124482022,63,42047376390943] ++ ([143,5,1,6355198249595,0,1,15,-847308192445,159,6,1,6350881325558,0,2,143,25901544222,31,-1016769830934,175,6,1,6189180466449,0,2,143,996106698876,47,-1016769830934,191,7,1,6184863542412,0,3,175,30218468259,159,1162124482022,63,-1186231469423,223,7,1,344113269709,0,2,159,42047376390943] ++ [95,-1186231469423,255,8,1,178095486563,0,3,223,1328142265168,191,48054144446792,127,-1355693107912,479,8,1,166017783146,0,1,223,1424763892504,511,9,1,0,0,2,479,1494160048314,255,1602859379067])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511],28,511,-24957665503792,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2588756039701,0,19470928866135,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2584439115664,0,19466611942098,[(0, 4316924037)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] [⟨2,2584439115664,0,19480370569635,[(0, 4316924037)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2593880819164,0,19499253976635,[(2, -18883407000),(1, -18883407000)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2580122191627,0,19457978094024,[(1, 8633848074)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2589563895127,0,19486303204524,[(5, -28325110500),(3, 12950772111)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2580122191627,0,23044709106503,[(1, 8633848074)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2589563895127,0,23086792844540,[(9, -28325110500),(3, 12950772111)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2575805267590,0,23031758334392,[(9, 12950772111),(5, 12950772111)],[13,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6185736611106,0,37471483708456,[(13, -14439725374064),(11, -14384690863916),(7, -14384690863916)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2585246971090,0,19469035508376,[(7, 17267696148)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6181419687069,0,37449899088271,[(23, -17980863579895),(15, 21584620185)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2427863036018,0,20756358682557,[(3, 498053349438)],[35,39,43,47,55,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2423546111981,0,20739090986409,[(35, 17267696148),(7, 664071132584)],[39,47,55,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2423546111981,0,24339580626425,[(35, 17267696148),(11, 664071132584)],[43,47,63,127,175,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,6019718827960,0,42320444206320,[(43, -17980863579895),(39, -17980863579895),(15, 830088915730)],[47,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,2419229187944,0,20717506366224,[(39, 21584620185),(23, 830088915730)],[55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6015401903923,0,42294542662098,[(55, -21577036295874),(47, 25901544222),(31, 996106698876)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,174651631220,0,1409290753177,[(31, 36040608335094)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,8633848074,0,247166271155,[(95, 1162124482022),(63, 42047376390943)],[127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,6355198249595,0,44992201875983,[(15, -847308192445)],[143,159,175,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6350881325558,0,44966300331761,[(143, 25901544222),(31, -1016769830934)],[159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6189180466449,0,49687222294118,[(143, 996106698876),(47, -1016769830934)],[175,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6184863542412,0,49657003825859,[(175, 30218468259),(159, 1162124482022),(63, -1186231469423)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,344113269709,0,2918923940818,[(159, 42047376390943),(95, -1186231469423)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,178095486563,0,1602859379067,[(223, 1328142265168),(191, 48054144446792),(127, -1355693107912)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨26,166017783146,0,1494160048314,[(223, 1424763892504)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 1494160048314),(255, 1602859379067)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(27, 190, 785141406222514),(26, 30, 5563081295794),(25, 160, 478296022826580),(24, 30, -37179835479326),(23, 82, -3390953506496358),(22, 26, -1063574471677988),(21, 19, -776034091074692),(20, 8, -321612793933262),(19, 48, -8781478609944),(18, 11, -46997349668898),(17, 37, -1530320424708179),(16, 8, -194054820090965),(15, 18, -731628674378922),(14, 5, -121813210756055),(13, 5, -121813210756055),(12, 2, -48948357274634),(11, 11, -443444041354932),(10, 3, -74839799183025),(9, 8, -314834328393702),(8, 2, -49863527919140),(7, 3, -74891602271469),(6, 1, -24944714731681),(5, 3, -74891602271469),(4, 1, -24944714731681),(3, 2, -49944463973510),(2, 1, -24953348579755),(1, 1, -24953348579755),(0, 1, -24957665503792)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,7,[1]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04985

namespace NOTTKernel.R04985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04985

namespace NOTTKernel.R04985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04985

namespace NOTTKernel.R04985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04985

namespace NOTTKernel.R04985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04985

namespace NOTTKernel.R04985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04985

namespace NOTTKernel.R04985
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,15,223],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04985
