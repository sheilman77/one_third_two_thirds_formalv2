import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004469327119,[],[[752884993460800000,0,5,6],[42849267511200000,4,7,8],[102132869514050000000,26,8,20,177],[4965919020000000,1,0],[4965919020000000,1,1],[4965919020000000,1,2],[4965919020000000,1,3],[4965919020000000,1,4],[4965919020000000,1,5],[4965919020000000,1,6],[4965919020000000,1,7],[4965919020000000,1,8]]⟩
def wire : List Int := (([9,1,-20451679256290,20,0,0,0,2047126717397,0,0,1,1,1,2046630125495,0,1,0,496591902,2,1,1,2046630125495,0,1,0,496591902,3,2,1,2046133533593,0,2,2,993183804,1,993183804,5,2,1,2046133533593,0,1,1,993183804,7,3,1,2045636941691] ++ [0,2,5,1489775706,3,1489775706,15,4,1,2045140349789,0,1,7,1986367608,31,5,1,2075838024636,0,1,15,-153488374235,47,5,1,2044643757887,0,1,15,2482959510,63,6,1,2075341432734,0,2,47,-184186049082,31,2979551412,95,6,1,2106535699483,0,1,31,7344663885526]) ++ ([127,7,1,2106039107581,0,2,95,3476143314,63,-214883723929,159,6,1,1615654490874,0,1,31,2761101202572,191,7,1,1615157898972,0,2,159,3476143314,63,3221284736334,223,7,1,1646352165721,0,2,159,7313966210679,95,3221284736334,255,8,1,1645855573819,0,3,223,3972735216,191,-245581398776] ++ [127,3681468270096,351,7,1,460680125664,0,1,95,11520989016733,383,8,1,460183533762,0,2,351,3972735216,127,13166844590552,479,8,1,496591902,0,2,351,3681468270096,223,13166844590552,511,9,1,0,0,3,479,4469327118,383,4141651803858,255,14812700164371]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511],20,511,-20451679256290,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2047126717397,0,16916875499929,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩] [⟨1,2046630125495,0,16916378908027,[(0, 496591902)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,2046630125495,0,16916378908027,[(0, 496591902)],[2,3,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩] [⟨3,2046133533593,0,16915385724223,[(2, 993183804),(1, 993183804)],[3,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2046133533593,0,16915385724223,[(1, 993183804)],[5,7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2045636941691,0,16913895948517,[(5, 1489775706),(3, 1489775706)],[7,15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2045140349789,0,16911909580909,[(7, 1986367608)],[15,31,47,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,2075838024636,0,17096592221893,[(15, -153488374235)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2044643757887,0,16909426621399,[(15, 2482959510)],[47,63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,2075341432734,0,17093612670481,[(47, -184186049082),(31, 2979551412)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,2106535699483,0,15206926613947,[(31, 7344663885526)],[95,127,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,2106039107581,0,17308496394410,[(95, 3476143314),(63, -214883723929)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,1615654490874,0,14570594908909,[(31, 2761101202572)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1615157898972,0,14567118765595,[(159, 3476143314),(63, 3221284736334)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1646352165721,0,13171313917670,[(159, 7313966210679),(95, 3221284736334)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1645855573819,0,14812700164371,[(223, 3972735216),(191, -245581398776),(127, 3681468270096)],[255,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨16,460680125664,0,3685937597214,[(95, 11520989016733)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,460183533762,0,4141651803858,[(351, 3972735216),(127, 13166844590552)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,496591902,0,4469327118,[(351, 3681468270096),(223, 13166844590552)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(479, 4469327118),(383, 4141651803858),(255, 14812700164371)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(19, 45, 23686155735378),(18, 9, 23163663762165),(17, 12, -51412530059496),(16, 3, -5203646427738),(15, 24, -353309827502553),(14, 6, -61678162163697),(13, 9, -157856080439658),(12, 3, -53517301526799),(11, 9, -164722403152374),(10, 3, -39766613477937),(9, 6, -123676915760805),(8, 3, -61332691133280),(7, 3, -61800605134515),(6, 3, -61340140011810),(5, 3, -61346099114634),(4, 1, -20450189480584),(3, 2, -40900378961168),(2, 1, -20451182664388),(1, 1, -20451182664388),(0, 1, -20451679256290)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,6,[]⟩,⟨31,4,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07933

namespace NOTTKernel.R07933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07933

namespace NOTTKernel.R07933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07933

namespace NOTTKernel.R07933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07933

namespace NOTTKernel.R07933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07933

namespace NOTTKernel.R07933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07933

namespace NOTTKernel.R07933
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07933
