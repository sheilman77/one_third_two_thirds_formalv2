import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,63,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065925270460,[],[[49451232180750000,7,5,6],[890806486217000000000,5,6,8],[5487678192550000,32,7,20000,171607,9245,3],[20271583659290000000,32,8,200,1849,9245,3],[73250300510000000,1,0],[73250300510000000,1,1],[73250300510000000,1,2],[73250300510000000,1,3],[73250300510000000,1,4],[73250300510000000,1,5],[73250300510000000,1,6],[73250300510000000,1,7],[73250300510000000,1,8]]⟩
def wire : List Int := (([9,7,-36165629941375,22,0,0,0,4229995566167,0,0,1,1,0,4222670536116,0,1,0,7325030051,2,1,0,4222670536116,0,1,0,7325030051,3,2,1,4215345506065,0,2,2,14650060102,1,14650060102,5,2,1,4215345506065,0,1,1,14650060102,7,3,1,6327937338084] ++ [0,2,5,-6337775496057,3,-6337775496057,15,4,1,6320612308033,0,1,7,29300120204,23,4,1,6320612308033,0,1,7,29300120204,31,5,1,6313287277982,0,2,23,36625150255,15,36625150255,47,5,1,139053684055,0,1,15,30907793119890,63,6,1,131728654004,0,2,47,43950180306]) ++ ([31,37089351743868,71,4,1,9484122553674,0,1,7,-12624740862360,79,5,1,9476797523623,0,2,71,36625150255,15,-15780926077950,87,5,1,9476797523623,0,2,71,36625150255,23,-15780926077950,95,6,1,9469472493572,0,3,87,43950180306,79,43950180306,31,-18937111293540,111,6,1,3295238899645,0,2] ++ ([79,37089351743868,47,-18937111293540,127,7,1,3287913869594,0,3,111,51275210357,95,43270910367846,63,-22093296509130,191,7,1,14650060102,0,1,63,819550157314,255,8,1,3170835275692,0,2,191,-25249481724720,127,936628751216,351,7,1,6298637217880,0,1,95,22195846929844,383,8,1,117078593902,0,2] ++ [351,49452468991824,127,25366682205536,511,9,1,0,0,2,383,1053707345118,255,28537517481228])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383,511],22,511,-36165629941375,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4229995566167,0,28772828928318,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383,511]⟩] [⟨1,4222670536116,0,28765503898267,[(0, 7325030051)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,4222670536116,0,28765503898267,[(0, 7325030051)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383,511]⟩] (HAppend.hAppend [⟨3,4215345506065,0,28750853838165,[(2, 14650060102),(1, 14650060102)],[3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4215345506065,0,28750853838165,[(1, 14650060102)],[5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6327937338084,0,35088629334222,[(5, -6337775496057),(3, -6337775496057)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6320612308033,0,35059329214018,[(7, 29300120204)],[15,31,47,63,79,95,111,127,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6320612308033,0,41233562807945,[(7, 29300120204)],[23,31,63,87,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6313287277982,0,41196937657690,[(23, 36625150255),(15, 36625150255)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,139053684055,0,4151536094128,[(15, 30907793119890)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,131728654004,0,4107585913822,[(47, 43950180306),(31, 37089351743868)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,9484122553674,0,63597641655134,[(7, -12624740862360)],[71,79,87,95,111,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,9476797523623,0,63561016504879,[(71, 36625150255),(15, -15780926077950)],[79,95,111,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,9476797523623,0,69735250098806,[(71, 36625150255),(23, -15780926077950)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,9469472493572,0,69691299918500,[(87, 43950180306),(79, 43950180306),(31, -18937111293540)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3295238899645,0,26471664761011,[(79, 37089351743868),(47, -18937111293540)],[111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3287913869594,0,26420389550654,[(111, 51275210357),(95, 43270910367846),(63, -22093296509130)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,14650060102,0,3288035756508,[(63, 819550157314)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,3170835275692,0,28537517481228,[(191, -25249481724720),(127, 936628751216)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6298637217880,0,50506176336942,[(95, 22195846929844)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,117078593902,0,1053707345118,[(351, 49452468991824),(127, 25366682205536)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 1053707345118),(255, 28537517481228)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(21, 99, 759586313348355),(20, 54, 413286497821164),(19, 18, -647878665507750),(18, 45, -994788667764441),(17, 9, -59082129362523),(16, 36, -742179837923214),(15, 9, -208816041832194),(14, 18, -1047403910244942),(13, 6, -339907807093227),(12, 6, -339907807093227),(11, 3, -165318513628917),(10, 9, -66458080778349),(9, 3, -34633011321555),(8, 6, -254493030460920),(7, 3, -127356390681225),(6, 3, -127356390681225),(5, 3, -127444291041837),(4, 1, -36143654851222),(3, 2, -72287309702444),(2, 1, -36158304911324),(1, 1, -36158304911324),(0, 1, -36165629941375)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,15,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10233

namespace NOTTKernel.R10233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10233

namespace NOTTKernel.R10233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10233

namespace NOTTKernel.R10233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10233

namespace NOTTKernel.R10233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10233

namespace NOTTKernel.R10233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10233

namespace NOTTKernel.R10233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,63,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10233
