import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021320550901,[],[[41788389420380000,7,4,5],[1305949851971000000000,5,5,7],[22984951516660000,7,7,8],[221671605432600000,6,8],[23689501000000000,1,0],[23689501000000000,1,1],[23689501000000000,1,2],[23689501000000000,1,3],[23689501000000000,1,4],[23689501000000000,1,5],[23689501000000000,1,6],[23689501000000000,1,7],[23689501000000000,1,8]]⟩
def wire : List Int := (([9,7,-21223114347797,26,0,0,0,2238036605224,0,0,1,1,0,2235667655124,0,1,0,2368950100,2,1,0,2235667655124,0,1,0,2368950100,3,2,1,3010744268023,0,2,2,-1550153225798,1,-1550153225798,5,2,1,2233298705024,0,1,1,4737900200,7,3,1,3008375317923] ++ ([0,2,5,-2325229838697,3,7106850300,15,4,1,5350606638838,0,1,7,-9368925283660,31,5,1,130748327657,0,1,15,26099291555905,47,5,1,6915176926834,0,1,15,-7822851439980,63,6,1,1695318615653,0,2,47,31319149867086,31,-9387421727976,95,6,1,128379377557,0,1,31,14213700600] ++ [127,7,1,1692949665553,0,2,95,-10951992015972,63,16582650700,175,6,1,5348971707093,0,1,47,9397231318446,191,7,1,129113395912,0,2,175,36539008178267,63,10963436538187,255,8,1,126744445812,0,2,191,18951600800,127,12529641757928,259,3,1,2883999822211,0,1,3,380233337436,263,4])) ++ ([1,2881630872111,0,2,259,9475800400,7,506977783248,271,5,1,5223862193026,0,2,263,-11711156604575,15,633722229060,287,6,1,4003881845,0,2,271,31319149867086,31,760466674872,303,6,1,6788432481022,0,2,271,-9387421727976,47,760466674872,319,7,1,1568574169841,0,3,303,36539008178267,287,-10951992015972] ++ ([63,887211120684,351,7,1,1634931745,0,2,287,16582650700,95,887211120684,383,8,1,1566205219741,0,3,351,-12516562303968,319,18951600800,127,1013955566496,431,7,1,5222227261281,0,2,303,10963436538187,175,887211120684,447,8,1,2368950100,0,3,431,41758866489448,319,12529641757928,191,1013955566496,511,9] ++ [1,0,0,3,447,21320550900,383,14095846977669,255,1140700012308])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,259,263,271,287,303,319,351,383,431,447,511],26,511,-21223114347797,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2238036605224,0,16768577283121,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,259,263,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,2235667655124,0,16766208333021,[(0, 2368950100)],[1,3,5,7,15,31,47,63,95,127,175,191,255,259,263,271,287,303,319,351,383,431,447,511]⟩] [⟨2,2235667655124,0,17543653896020,[(0, 2368950100)],[2,3,7,15,31,47,63,95,127,175,191,255,259,263,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,3010744268023,0,19093807121818,[(2, -1550153225798),(1, -1550153225798)],[3,7,15,31,47,63,95,127,175,191,255,259,263,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2233298705024,0,16761470432821,[(1, 4737900200)],[5,7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3008375317923,0,19086700271518,[(5, -2325229838697),(3, 7106850300)],[7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5350606638838,0,28455625555178,[(7, -9368925283660)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,130748327657,0,2356333999273,[(15, 26099291555905)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,6915176926834,0,43317862522669,[(15, -7822851439980)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,1695318615653,0,11998712655583,[(47, 31319149867086),(31, -9387421727976)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,128379377557,0,2466495794385,[(31, 14213700600)],[95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,1692949665553,0,13670341770236,[(95, -10951992015972),(63, 16582650700)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨12,5348971707093,0,37574284295663,[(47, 9397231318446)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,129113395912,0,1035276117396,[(175, 36539008178267),(63, 10963436538187)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,126744445812,0,1140700012308,[(191, 18951600800),(127, 12529641757928)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,2883999822211,0,21213336387312,[(3, 380233337436)],[259,263,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2881630872111,0,21203860586912,[(259, 9475800400),(7, 506977783248)],[263,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5223862193026,0,32915017191487,[(263, -11711156604575),(15, 633722229060)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,4003881845,0,1595867324401,[(271, 31319149867086),(31, 760466674872)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6788432481022,0,49089970487095,[(271, -9387421727976),(47, 760466674872)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1568574169841,0,12550962308828,[(303, 36539008178267),(287, -10951992015972),(63, 887211120684)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,1634931745,0,1579284673701,[(287, 16582650700),(95, 887211120684)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1566205219741,0,14095846977669,[(351, -12516562303968),(319, 18951600800),(127, 1013955566496)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,5222227261281,0,41780187040348,[(303, 10963436538187),(175, 887211120684)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,2368950100,0,21320550900,[(431, 41758866489448),(319, 12529641757928),(191, 1013955566496)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 21320550900),(383, 14095846977669),(255, 1140700012308)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255,259,263,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(25, 120, 365814883595112),(24, 51, 246270120597535),(23, 14, -428795626242170),(22, 51, -617800969563484),(21, 14, -48174641122259),(20, 28, -278732451296749),(19, 11, -459602604426113),(18, 11, -32183602677962),(17, 8, -266140479573417),(16, 5, -112310266504158),(15, 2, -44781330572118),(14, 18, -3162411617502),(13, 9, 9218497963734),(12, 3, -92452457098166),(11, 9, -125318249809788),(10, 3, -18835080964049),(9, 6, -73726688702023),(8, 3, -120644151053504),(7, 3, -18877722065849),(6, 3, -97175596733564),(5, 3, -69068820882584),(4, 1, -21216007497497),(3, 2, -45541797246990),(2, 1, -21220745397697),(1, 1, -21220745397697),(0, 1, -21223114347797)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,18,[]⟩,⟨7,17,[]⟩,⟨15,19,[]⟩]
def batchB004 : List Choice := [⟨31,21,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,3,[]⟩,⟨287,4,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,1,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10634

namespace NOTTKernel.R10634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10634

namespace NOTTKernel.R10634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10634

namespace NOTTKernel.R10634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10634

namespace NOTTKernel.R10634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10634

namespace NOTTKernel.R10634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10634

namespace NOTTKernel.R10634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10634

namespace NOTTKernel.R10634
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10634
