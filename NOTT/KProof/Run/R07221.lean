import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032170970520,[],[[252080788853400000,4,6,7],[37395960557330000,7,7,8],[186979802786650000000,26,8,20,177],[35745522800000000,1,0],[35745522800000000,1,1],[35745522800000000,1,2],[35745522800000000,1,3],[35745522800000000,1,4],[35745522800000000,1,5],[35745522800000000,1,6],[35745522800000000,1,7],[35745522800000000,1,8]]⟩
def wire : List Int := (([9,1,-30294886003549,28,0,0,0,3771767026250,0,0,1,1,1,3768192473970,0,1,0,3574552280,2,1,1,3768192473970,0,1,0,3574552280,3,2,1,3764617921690,0,2,2,7149104560,1,7149104560,5,2,1,3764617921690,0,1,1,7149104560,7,3,1,3761043369410] ++ ([0,2,5,10723656840,3,10723656840,11,3,1,3761043369410,0,1,3,10723656840,15,4,1,4686945416783,0,2,11,-3703608189492,7,-3703608189492,21,3,1,3761043369410,0,1,5,10723656840,23,4,1,3940983631416,0,2,21,-719761048024,7,-719761048024,31,5,1,4866885678789,0,2] ++ [23,-4629510236865,15,-899701310030,47,5,1,4866885678789,0,1,15,-899701310030,63,6,1,5046825940795,0,2,47,-1079641572036,31,-1079641572036,87,5,1,1233086376317,0,1,23,13539486275495,95,6,1,2158988423690,0,2,87,-5555412284238,31,16247383530594,127,7,1,2338928685696,0,2,95,-1259581834042])) ++ ([63,18955280785693,175,6,1,2531531545373,0,1,47,14012124800496,191,7,1,2711471807379,0,2,175,-1259581834042,63,16347478933912,255,8,1,3574552280,0,2,191,21663178040792,127,18682833067328,271,5,1,4683370864503,0,1,15,17872761400,287,6,1,4863311126509,0,2,271,-1079641572036,31,21447313680] ++ ([303,6,1,4863311126509,0,2,271,-1079641572036,47,21447313680,319,7,1,5043251388515,0,3,303,-1259581834042,287,-1259581834042,63,25021865960,351,7,1,2155413871410,0,2,287,18955280785693,95,25021865960,383,8,1,2335354133416,0,3,351,-1439522096048,319,21663178040792,127,28596418240,431,7,1,2527956993093] ++ [0,2,303,16347478933912,175,25021865960,447,8,1,2707897255099,0,3,431,-1439522096048,319,18682833067328,191,28596418240,511,9,1,0,0,3,447,24371075295891,383,21018187200744,255,32170970520])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511],28,511,-30294886003549,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3771767026250,0,24741182460719,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,3768192473970,0,24737607908439,[(0, 3574552280)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] [⟨2,3768192473970,0,24737607908439,[(0, 3574552280)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,3764617921690,0,24730458803879,[(2, 7149104560),(1, 7149104560)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3764617921690,0,24730458803879,[(1, 7149104560)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3761043369410,0,24719735147039,[(5, 10723656840),(3, 10723656840)],[7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3761043369410,0,29099496234878,[(3, 10723656840)],[11,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4686945416783,0,32803104424370,[(11, -3703608189492),(7, -3703608189492)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3761043369410,0,24719735147039,[(5, 10723656840)],[21,23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3940983631416,0,25439496195063,[(21, -719761048024),(7, -719761048024)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4866885678789,0,33702805734400,[(23, -4629510236865),(15, -899701310030)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,4866885678789,0,34447891977766,[(15, -899701310030)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5046825940795,0,37670284823541,[(47, -1079641572036),(31, -1079641572036)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,1233086376317,0,11900009919568,[(23, 13539486275495)],[87,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2158988423690,0,17455422203806,[(87, -5555412284238),(31, 16247383530594)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,2338928685696,0,18715004037848,[(95, -1259581834042),(63, 18955280785693)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨16,2531531545373,0,20435767177270,[(47, 14012124800496)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2711471807379,0,21695349011312,[(175, -1259581834042),(63, 16347478933912)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,3574552280,0,32170970520,[(191, 21663178040792),(127, 18682833067328)],[255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4683370864503,0,37454304318353,[(15, 17872761400)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,4863311126509,0,38533945890389,[(271, -1079641572036),(31, 21447313680)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4863311126509,0,39279032133755,[(271, -1079641572036),(47, 21447313680)],[303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5043251388515,0,42681365241536,[(303, -1259581834042),(287, -1259581834042),(63, 25021865960)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2155413871410,0,19578665104696,[(287, 18955280785693),(95, 25021865960)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2335354133416,0,21018187200744,[(351, -1439522096048),(319, 21663178040792),(127, 28596418240)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,2527956993093,0,22931553199843,[(303, 16347478933912),(175, 25021865960)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2707897255099,0,24371075295891,[(431, -1439522096048),(319, 18682833067328),(191, 28596418240)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 24371075295891),(383, 21018187200744),(255, 32170970520)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(27, 210, 729281718867570),(26, 72, -1367024446877560),(25, 15, -290193801104095),(24, 92, -1601413024721456),(23, 27, -488861050272855),(22, 38, -1377599177996406),(21, 10, -349470582828540),(20, 14, -491875633472852),(19, 5, -169795870589805),(18, 46, 7848682050066),(17, 19, -388129624841363),(16, 5, -104323116944475),(15, 27, -520058568701475),(14, 13, -262684632057185),(13, 4, -69814853849592),(12, 14, -506373303801446),(11, 5, -174383740946955),(10, 9, -316874580845987),(9, 4, -123972798951572),(8, 1, -30273438689869),(7, 5, -169885234396805),(6, 2, -60546877379738),(5, 3, -90820316069607),(4, 1, -30284162346709),(3, 2, -60568324693418),(2, 1, -30291311451269),(1, 1, -30291311451269),(0, 1, -30294886003549)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,5,[]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07221

namespace NOTTKernel.R07221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07221

namespace NOTTKernel.R07221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07221

namespace NOTTKernel.R07221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07221

namespace NOTTKernel.R07221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07221

namespace NOTTKernel.R07221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07221

namespace NOTTKernel.R07221
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07221
