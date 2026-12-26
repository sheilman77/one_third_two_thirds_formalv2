import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006152141440,[],[[279954417910600000,4,3,4],[13616280000030000,7,6,7],[233792650773800000,4,7,8],[175045065657700000000,26,8,20,177],[6835712710000000,1,0],[6835712710000000,1,1],[6835712710000000,1,2],[6835712710000000,1,3],[6835712710000000,1,4],[6835712710000000,1,5],[6835712710000000,1,6],[6835712710000000,1,7],[6835712710000000,1,8]]⟩
def wire : List Int := (([9,4,-28570515532657,30,0,0,0,3507053454588,0,0,1,1,1,3710176699556,0,1,0,-203123244968,2,1,1,3506369883317,0,1,0,683571271,3,2,1,3709493128285,0,2,2,-406246489936,1,1367142542,5,2,1,3709493128285,0,1,1,1367142542,7,3,1,3912616373253] ++ ([0,2,5,-609369734904,3,-609369734904,9,2,1,706142132941,0,1,1,6008069133230,11,3,1,705458561670,0,2,9,2050713813,3,9012103699845,13,3,1,705458561670,0,2,9,2050713813,5,9012103699845,15,4,1,908581806638,0,3,13,-812492979872,11,-812492979872,7,12016138266460,23,4] ++ [1,7016303854015,0,1,7,-12414749923048,31,5,1,4012269287400,0,2,23,15020172833075,15,-15518437403810,39,4,1,3911932801982,0,1,7,2734285084,47,5,1,907898235367,0,2,39,15020172833075,15,3417856355,55,5,1,7185821332508,0,2,39,-16369442652630,23,-847587392465,63,6,1,4181786765893])) ++ (([0,3,55,18024207399690,47,-19643331183156,31,-1017104870958,95,6,1,2311525076726,0,1,31,10204465264044,127,7,1,2481042555219,0,2,95,-1186622349451,63,11905209474718,151,5,1,5869120725246,0,1,23,5735915643845,159,6,1,2865086158631,0,2,151,18024207399690,31,6883098772614,183,6,1,6038638203739] ++ [0,2,151,-1017104870958,55,6883098772614,191,7,1,3034603637124,0,3,183,21028241966305,159,-1186622349451,63,8030281901383,223,7,1,1164341947957,0,2,159,11905209474718,95,8030281901383,255,8,1,1333859426450,0,3,223,-1356139827944,191,13605953685392,127,9177465030152,311,6,1,5851961906058,0,1,55,8003156558700]) ++ ([319,7,1,2847927339443,0,2,311,21028241966305,63,9337015985150,383,8,1,1147183128769,0,2,319,13605953685392,127,10670875411600,439,7,1,4704778777289,0,2,311,8030281901383,183,9337015985150,447,8,1,1700744210674,0,3,439,24032276532920,319,9177465030152,191,10670875411600,511,9,1,0,0,3] ++ [447,15306697896066,383,10324648158921,255,12004734838050])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,311,319,383,439,447,511],30,511,-28570515532657,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3507053454588,0,18255323340641,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,311,319,383,439,447,511]⟩] (HAppend.hAppend [⟨1,3710176699556,0,18458446585609,[(0, -203123244968)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,311,319,383,439,447,511]⟩] [⟨2,3506369883317,0,21054183948475,[(0, 683571271)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,311,319,383,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3709493128285,0,21460430438411,[(2, -406246489936),(1, 1367142542)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,311,319,383,439,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3709493128285,0,21460430438411,[(1, 1367142542)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,311,319,383,439,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3912616373253,0,25276957984898,[(5, -609369734904),(3, -609369734904)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,311,319,383,439,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,706142132941,0,12450377452379,[(1, 6008069133230)],[9,11,13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,705458561670,0,12448326738566,[(9, 2050713813),(3, 9012103699845)],[11,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,705458561670,0,12448326738566,[(9, 2050713813),(5, 9012103699845)],[13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,908581806638,0,13260819718438,[(13, -812492979872),(11, -812492979872),(7, 12016138266460)],[15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,7016303854015,0,43903515008608,[(7, -12414749923048)],[23,31,55,63,95,127,151,159,183,191,223,255,311,319,383,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4012269287400,0,28883342175533,[(23, 15020172833075),(15, -15518437403810)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3911932801982,0,28277574695158,[(7, 2734285084)],[39,47,55,63,127,183,191,255,311,319,383,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,907898235367,0,13257401862083,[(39, 15020172833075),(15, 3417856355)],[47,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,7185821332508,0,50924940444929,[(39, -16369442652630),(23, -847587392465)],[55,63,127,183,191,255,311,319,383,439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4181786765893,0,32900733045239,[(55, 18024207399690),(47, -19643331183156),(31, -1017104870958)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,2311525076726,0,18678876911489,[(31, 10204465264044)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2481042555219,0,20995523570521,[(95, -1186622349451),(63, 11905209474718)],[127,255,383,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,5869120725246,0,40578011884514,[(23, 5735915643845)],[151,159,183,191,223,255,439,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2865086158631,0,22553804484824,[(151, 18024207399690),(31, 6883098772614)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,6038638203739,0,46638930489747,[(151, -1017104870958),(55, 6883098772614)],[183,191,255,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3034603637124,0,25610688523442,[(183, 21028241966305),(159, -1186622349451),(63, 8030281901383)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1164341947957,0,10648595010106,[(159, 11905209474718),(95, 8030281901383)],[223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1333859426450,0,12004734838050,[(223, -1356139827944),(191, 13605953685392),(127, 9177465030152)],[255,511]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5851961906058,0,44958843810618,[(55, 8003156558700)],[311,319,383,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,2847927339443,0,23930601844313,[(311, 21028241966305),(63, 9337015985150)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1147183128769,0,10324648158921,[(319, 13605953685392),(127, 10670875411600)],[383,511]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨27,4704778777289,0,39338974428986,[(311, 8030281901383),(183, 9337015985150)],[439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1700744210674,0,15306697896066,[(439, 24032276532920),(319, 9177465030152),(191, 10670875411600)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 15306697896066),(383, 10324648158921),(255, 12004734838050)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,311,319,383,439,447]⟩
def initial : Sparse.Cells := [(29, 288, 188783844700428),(28, 100, -1227956423204920),(27, 15, -421073378917305),(26, 73, -795475223924422),(25, 34, -785344798432114),(24, 6, -217565659549377),(23, 115, -1452698119753813),(22, 25, -343451555472028),(21, 51, -1238270850866069),(20, 9, -335722554642576),(19, 14, -344652616001881),(18, 3, -108385233763809),(17, 39, -888896991848036),(16, 11, -253804973031412),(15, 28, -955385038264767),(14, 6, -265584598901577),(13, 11, -204626796230180),(12, 3, -88340528070948),(11, 11, -366054090935896),(10, 3, -125592980695344),(9, 8, -161374129509297),(8, 2, -42523686865820),(7, 3, -62487661617297),(6, 1, -22765569644395),(5, 3, -88348730926200),(4, 1, -28772271635083),(3, 2, -57748350086405),(2, 1, -28569831961386),(1, 1, -28773638777625),(0, 1, -28570515532657)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,51,[]⟩,⟨2,15,[]⟩,⟨3,14,[]⟩]
def batchB003 : List Choice := [⟨5,14,[]⟩,⟨7,9,[]⟩,⟨9,57,[]⟩]
def batchB006 : List Choice := [⟨11,14,[]⟩,⟨13,14,[]⟩,⟨15,10,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R01186

namespace NOTTKernel.R01186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01186

namespace NOTTKernel.R01186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01186

namespace NOTTKernel.R01186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01186

namespace NOTTKernel.R01186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01186

namespace NOTTKernel.R01186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01186

namespace NOTTKernel.R01186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01186

namespace NOTTKernel.R01186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB006))
end NOTTKernel.R01186

namespace NOTTKernel.R01186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01186
