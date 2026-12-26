import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,63,9],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003995947854,[],[[826275203532200000,0,2,3],[43006542962400000,4,1,2],[4300654296240000,7,2,3],[10111313061900000,4,6,7],[3459385451870000,7,7,8],[43006542962400000,6,8],[4439942060000000,1,0],[4439942060000000,1,1],[4439942060000000,1,2],[4439942060000000,1,3],[4439942060000000,1,4],[4439942060000000,1,5],[4439942060000000,1,6],[4439942060000000,1,7],[4439942060000000,1,8]]⟩
def wire : List Int := (([9,6,-6941160914100,27,0,0,0,465370140749,0,0,1,1,0,603127672354,0,1,0,-137757531605,2,1,1,3551953643,0,1,0,461818187106,3,2,1,141309485248,0,2,2,-275515063210,1,923636374212,5,2,1,464482152339,0,1,1,277291040030,7,3,1,2663965233] ++ ([0,2,5,1385454561318,3,415936560045,9,2,1,1158728218134,0,1,1,7151550943762,11,3,1,696910031028,0,2,9,1385454561318,3,6595950397982,13,3,1,1020082698119,0,2,9,415936560045,5,-1666801637340,15,4,1,558264511013,0,3,13,1847272748424,11,554582080060,7,-2222402183120,23,4] ++ [1,2219971027,0,1,7,1775976824,31,5,1,565181552717,0,2,23,-2814807908450,15,-34585208520,63,6,1,572098594421,0,1,31,-41502250224,95,6,1,456263391983,0,1,31,653508964404,127,7,1,463180433687,0,2,95,-48419291928,63,762427125138,191,7,1,233485124332,0,1])) ++ ([63,2370294290623,255,8,1,124566963598,0,2,191,871345285872,127,2708907760712,265,3,1,1034161254536,0,1,9,373700890794,267,4,1,572343067430,0,2,265,1847272748424,11,498267854392,269,4,1,895515734521,0,2,265,554582080060,13,498267854392,271,5,1,433697547415,0,3,269,2309090935530] ++ ([267,693227600075,15,622834817990,287,6,1,440614589119,0,2,271,-41502250224,31,747401781588,319,7,1,447531630823,0,2,287,-48419291928,63,871968745186,351,7,1,331696428385,0,2,287,762427125138,95,871968745186,383,8,1,338613470089,0,3,351,-55336333632,319,871345285872,127,996535708784,447,8] ++ [1,108918160734,0,2,319,2708907760712,191,996535708784,511,9,1,0,0,3,447,980263446606,383,3047521230801,255,1121102672382])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,265,267,269,271,287,319,351,383,447,511],27,511,-6941160914100,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,465370140749,0,2094798948104,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,265,267,269,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,603127672354,0,2832132198420,[(0, -137757531605)],[1,3,5,7,9,11,13,15,23,31,63,95,127,191,255,265,267,269,271,287,319,351,383,447,511]⟩] [⟨2,3551953643,0,1632980760998,[(0, 461818187106)],[2,3,7,11,15,23,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,141309485248,0,1908495824208,[(2, -275515063210),(1, 923636374212)],[3,7,11,15,23,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,464482152339,0,2878013825481,[(1, 277291040030)],[5,7,13,15,23,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2663965233,0,1492559264163,[(5, 1385454561318),(3, 415936560045)],[7,15,23,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1158728218134,0,6162121124534,[(1, 7151550943762)],[9,11,13,15,31,63,95,127,191,255,265,267,269,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,696910031028,0,4776666563216,[(9, 1385454561318),(3, 6595950397982)],[11,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1020082698119,0,6069357231580,[(9, 415936560045),(5, -1666801637340)],[13,15,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,558264511013,0,4222084483156,[(13, 1847272748424),(11, 554582080060),(7, -2222402183120)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2219971027,0,1490783287339,[(7, 1775976824)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,565181552717,0,4305591195789,[(23, -2814807908450),(15, -34585208520)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,572098594421,0,4347093446013,[(31, -41502250224)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,456263391983,0,3781591141166,[(31, 653508964404)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,463180433687,0,3830010433094,[(95, -48419291928),(63, 762427125138)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,233485124332,0,1976799155390,[(63, 2370294290623)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,124566963598,0,1121102672382,[(191, 871345285872),(127, 2708907760712)],[255,511]⟩] (List.replicate 9 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1034161254536,0,6139750013665,[(9, 373700890794)],[265,267,269,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,572343067430,0,4292477265241,[(265, 1847272748424),(11, 498267854392)],[267,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,895515734521,0,5908340600696,[(265, 554582080060),(13, 498267854392)],[269,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,433697547415,0,3599249665166,[(269, 2309090935530),(267, 693227600075),(15, 622834817990)],[271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,440614589119,0,3640751915390,[(271, -41502250224),(31, 747401781588)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,447531630823,0,3689171207318,[(287, -48419291928),(63, 871968745186)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,331696428385,0,2992184897169,[(287, 762427125138),(95, 871968745186)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,338613470089,0,3047521230801,[(351, -55336333632),(319, 871345285872),(127, 996535708784)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,108918160734,0,980263446606,[(319, 2708907760712),(191, 996535708784)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 980263446606),(383, 3047521230801),(255, 1121102672382)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,265,267,269,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(26, 177, 117170691145136),(25, 48, -12292097981670),(24, 96, -202771173686012),(23, 37, -69119576725834),(22, 37, -97846706930458),(21, 26, -54469353346343),(20, 15, -10814655751882),(19, 3, -5982408807218),(18, 4, 5528257694093),(17, 1, 446333388851),(16, 33, -44377108969772),(15, 11, -25636870994180),(14, 22, -87921006855848),(13, 11, -44064984830125),(12, 11, -51710108191033),(11, 11, -51253583438569),(10, 3, -17489111655492),(9, 8, -25043366389567),(8, 2, -7979859984913),(7, 3, 1739847993642),(6, 1, 72632498057),(5, 3, -17494439585964),(4, 1, -6801627405675),(3, 2, -12910139861697),(2, 1, -6479342726994),(1, 1, -7078918445705),(0, 1, -6941160914100)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,78,[]⟩]
def batchB001 : List Choice := [⟨3,34,[]⟩,⟨5,59,[20,41,58]⟩]
def batchB003 : List Choice := [⟨7,41,[1,24,40]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,12,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩,⟨265,0,[]⟩,⟨267,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R06580

namespace NOTTKernel.R06580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06580

namespace NOTTKernel.R06580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06580

namespace NOTTKernel.R06580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06580

namespace NOTTKernel.R06580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06580

namespace NOTTKernel.R06580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06580

namespace NOTTKernel.R06580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06580

namespace NOTTKernel.R06580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R06580

namespace NOTTKernel.R06580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,63,9],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06580
