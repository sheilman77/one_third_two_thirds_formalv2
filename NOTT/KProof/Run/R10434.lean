import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002727206451,[],[[870641902900000000,0,4,5],[13196480938400000,32,7,20000,171607,9245,3],[5148256761160000000,32,8,200,1849,9245,3],[3030229390000000,1,0],[3030229390000000,1,1],[3030229390000000,1,2],[3030229390000000,1,3],[3030229390000000,1,4],[3030229390000000,1,5],[3030229390000000,1,6],[3030229390000000,1,7],[3030229390000000,1,8]]⟩
def wire : List Int := (([9,7,-14706412328790,17,0,0,0,1296308177451,0,0,1,1,0,1296005154512,0,1,0,303022939,2,1,0,1296005154512,0,1,0,303022939,3,2,1,1295702131573,0,2,2,606045878,1,606045878,5,2,1,1295702131573,0,1,1,606045878,7,3,1,1295399108634] ++ [0,2,5,909068817,3,909068817,15,4,1,1295096085695,0,1,7,1212091756,23,4,1,1295096085695,0,1,7,1212091756,31,5,1,1294793062756,0,2,23,1515114695,15,1515114695,47,5,1,1294793062756,0,1,15,8707934143695,63,6,1,1294490039817,0,2,47,1818137634]) ++ ([31,1818137634,111,6,1,1294490039817,0,1,47,1818137634,127,7,1,1294187016878,0,2,111,2121160573,63,2121160573,191,7,1,1030257398110,0,1,63,1849628491949,255,8,1,1029954375171,0,2,191,2424183512,127,2113861133656,383,8,1,264232641707,0,1,127,8239635001368,511,9] ++ [1,0,0,2,383,2378093775363,255,9269589376539]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,383,511],17,511,-14706412328790,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1296308177451,0,10626213419023,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,1296005154512,0,10625910396084,[(0, 303022939)],[1,3,5,7,15,23,31,47,63,111,127,191,255,383,511]⟩] [⟨2,1296005154512,0,10625910396084,[(0, 303022939)],[2,3,7,15,23,31,47,63,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1295702131573,0,10625304350206,[(2, 606045878),(1, 606045878)],[3,7,15,23,31,47,63,111,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1295702131573,0,10625304350206,[(1, 606045878)],[5,7,15,23,31,47,63,111,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1295399108634,0,10624395281389,[(5, 909068817),(3, 909068817)],[7,15,23,31,47,63,111,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,1295096085695,0,10623183189633,[(7, 1212091756)],[15,31,47,63,111,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1295096085695,0,10623183189633,[(7, 1212091756)],[23,31,63,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,1294793062756,0,10621668074938,[(23, 1515114695),(15, 1515114695)],[31,63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1294793062756,0,10621668074938,[(15, 8707934143695)],[47,63,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1294490039817,0,10619849937304,[(47, 1818137634),(31, 1818137634)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,1294490039817,0,10619849937304,[(47, 1818137634)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1294187016878,0,10617728776731,[(111, 2121160573),(63, 2121160573)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,1030257398110,0,9272013560051,[(63, 1849628491949)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,1029954375171,0,9269589376539,[(191, 2424183512),(127, 2113861133656)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,264232641707,0,2378093775363,[(127, 8239635001368)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 2378093775363),(255, 9269589376539)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255,383]⟩
def initial : Sparse.Cells := [(16, 33, 9654511246521),(15, 12, -25260998047560),(14, 21, -188282992917594),(13, 9, -89534526109098),(12, 12, -124136618063976),(11, 3, -17980889454213),(10, 9, -106181182536639),(9, 3, -17986343867115),(8, 6, -88211201908230),(7, 3, -44110146298200),(6, 3, -44110146298200),(5, 3, -44113782573468),(4, 1, -14705503259973),(3, 2, -29411006519946),(2, 1, -14706109305851),(1, 1, -14706109305851),(0, 1, -14706412328790)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,14,[]⟩,⟨7,8,[]⟩,⟨15,2,[]⟩,⟨23,5,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10434

namespace NOTTKernel.R10434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10434

namespace NOTTKernel.R10434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10434

namespace NOTTKernel.R10434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10434

namespace NOTTKernel.R10434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10434

namespace NOTTKernel.R10434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10434

namespace NOTTKernel.R10434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10434
